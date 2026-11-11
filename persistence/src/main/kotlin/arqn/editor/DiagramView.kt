package arqn.editor

import arqn.analysis.Calculator
import arqn.analysis.EditorValues
import arqn.analysis.SNodeDomain
import arqn.analysis.TreeView
import arqn.diagram.BoxKind
import arqn.diagram.ItemModel
import arqn.diagram.ItemScene
import arqn.diagram.Mermaid
import arqn.diagram.Scene
import arqn.diagram.Svg
import arqn.diagram.Tone
import arqn.diagram.TreeScene
import com.intellij.notification.NotificationGroupManager
import com.intellij.notification.NotificationType
import com.intellij.openapi.Disposable
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.fileChooser.FileChooserFactory
import com.intellij.openapi.fileChooser.FileSaverDescriptor
import com.intellij.openapi.ide.CopyPasteManager
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.project.Project
import com.intellij.openapi.util.Disposer
import com.intellij.openapi.wm.ToolWindow
import com.intellij.openapi.wm.ToolWindowFactory
import com.intellij.openapi.wm.ToolWindowManager
import com.intellij.ui.JBColor
import com.intellij.ui.components.JBLabel
import com.intellij.ui.components.JBScrollPane
import com.intellij.ui.content.ContentFactory
import com.intellij.util.ui.JBUI
import com.intellij.util.ui.UIUtil
import jetbrains.mps.ide.project.ProjectHelper
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeReference
import java.awt.BasicStroke
import java.awt.BorderLayout
import java.awt.Color
import java.awt.Dimension
import java.awt.FlowLayout
import java.awt.Font
import java.awt.Graphics
import java.awt.Graphics2D
import java.awt.MouseInfo
import java.awt.Point
import java.awt.RenderingHints
import java.awt.datatransfer.StringSelection
import java.awt.event.MouseAdapter
import java.awt.event.MouseEvent
import java.awt.geom.Path2D
import java.lang.reflect.Proxy
import java.util.Collections
import java.util.WeakHashMap
import javax.swing.JButton
import javax.swing.JComponent
import javax.swing.JPanel
import javax.swing.JViewport
import javax.swing.SwingUtilities
import javax.swing.Timer
import javax.swing.ToolTipManager
import kotlin.math.atan2

/** Registers the diagram view (attack trees, items) as a tool window (language design §8a). */
class DiagramToolWindowFactory : ToolWindowFactory, DumbAware {
    override fun createToolWindowContent(project: Project, toolWindow: ToolWindow) {
        val mps = ProjectHelper.fromIdeaProject(project) ?: return
        val panel = DiagramPanel(mps)
        panels[project] = panel
        Disposer.register(toolWindow.disposable, panel)
        Disposer.register(toolWindow.disposable) { panels.remove(project) }
        toolWindow.contentManager.addContent(ContentFactory.getInstance().createContent(panel, "", false))
    }

    companion object {
        const val ID = "arqn Diagram"
        private val panels = Collections.synchronizedMap(WeakHashMap<Project, DiagramPanel>())

        /** *Draw attack tree*: the tree of [node]'s threat scenario or attack step (a risk's scenario). Call in a read action. */
        fun drawTree(node: SNode) {
            val name = DiagramPanel.treeElement(node) ?: return
            show(node) { it.draw(DiagramPanel.Source.Tree(name, node.reference)) }
        }

        /** *Draw item*: the item of [node]'s model. Call in a read action. */
        fun drawItem(node: SNode) {
            if (!DiagramPanel.isItemElement(node)) return
            val diagram = DiagramPanel.systemDiagram(node)
            show(node) {
                it.draw(if (diagram != null) DiagramPanel.Source.System(diagram.name, diagram.root, diagram.view, node.reference) else DiagramPanel.Source.Item(node.reference))
            }
        }

        private fun show(node: SNode, action: (DiagramPanel) -> Unit) {
            val model = node.model ?: return
            val mps = DescriptionEditor.projectFor(model) ?: return
            ApplicationManager.getApplication().invokeLater {
                val window = ToolWindowManager.getInstance(mps.project).getToolWindow(ID) ?: return@invokeLater
                window.activate { panels[mps.project]?.let(action) }
            }
        }
    }
}

/**
 * Draws one diagram on request — an attack tree (*Draw attack tree*) or the item (*Draw item*) —
 * and redraws it when the model changes. Read-only: a click opens the element, the triangle folds a
 * subtree, pinch, Cmd/Ctrl + mouse wheel or the buttons zoom; *Copy Mermaid* and *Save SVG* export it.
 */
class DiagramPanel(private val mps: MPSProject) : JPanel(BorderLayout()), Disposable {

    sealed interface Source {
        val from: SNodeReference
        data class Tree(val element: String, override val from: SNodeReference) : Source
        data class Item(override val from: SNodeReference) : Source
        data class System(val diagram: String, val root: String, val view: arqn.diagram.ArchitectureView, override val from: SNodeReference) : Source
    }

    private val title = JBLabel().apply { border = JBUI.Borders.empty(6, 8, 0, 8) }
    private val legend = JBLabel().apply {
        border = JBUI.Borders.empty(0, 8, 6, 8)
        foreground = UIUtil.getLabelDisabledForeground()
        font = UIUtil.getLabelFont().deriveFont(UIUtil.getLabelFont().size2D - 1f)
    }
    private val canvas = SceneCanvas()
    private val scroll = JBScrollPane(canvas)
    private var source: Source? = null
    private var version = -1L
    private var current: TreeView? = null
    private var target: TreeView? = null
    private var item: ItemModel? = null
    private val folded = HashSet<String>()
    /** System diagrams: moved boxes (top-left), kept in `.layout/<diagram>.yaml` of the model folder. */
    private val positions = LinkedHashMap<String, arqn.diagram.Point>()
    private var layoutFile: java.nio.file.Path? = null
    private val timer = Timer(700) { if (isShowing) recompute(force = false) }

    init {
        val buttons = JPanel(FlowLayout(FlowLayout.RIGHT, JBUI.scale(2), 0)).apply {
            isOpaque = false
            add(button("−", "Zoom out") { canvas.zoomBy(1 / ZOOM_STEP) })
            add(button("+", "Zoom in") { canvas.zoomBy(ZOOM_STEP) })
            add(button("Fit", "Fit to window") { canvas.fit(scroll.viewport.extentSize) })
            add(button("1:1", "Actual size") { canvas.zoomTo(1.0) })
            add(button("Copy Mermaid", "Copy the diagram as Mermaid text") { copyMermaid() })
            add(button("Save SVG…", "Save the diagram as SVG") { saveSvg() })
        }
        add(JPanel(BorderLayout()).apply {
            add(JPanel(BorderLayout()).apply {
                isOpaque = false
                add(title, BorderLayout.NORTH)
                add(legend, BorderLayout.SOUTH)
            }, BorderLayout.CENTER)
            add(buttons, BorderLayout.EAST)
        }, BorderLayout.NORTH)
        add(scroll, BorderLayout.CENTER)
        title.text = HINT
        timer.start()
    }

    private fun button(text: String, tip: String, action: () -> Unit) = JButton(text).apply {
        toolTipText = tip
        isFocusable = false
        margin = JBUI.insets(1, 6)
        addActionListener { action() }
    }

    override fun dispose() = timer.stop()

    fun draw(source: Source) {
        if (source != this.source) folded.clear()
        this.source = source
        recompute(force = true)
    }

    /** Recomputes the diagram when the model changed since (or always, [force]). */
    private fun recompute(force: Boolean) {
        val src = source ?: return
        var changed = false
        mps.modelAccess.runReadAction {
            val model = src.from.resolve(mps.repository)?.model ?: return@runReadAction
            EditorValues.watch(model)
            SNodeDomain.importedModels(model).forEach { EditorValues.watch(it) }
            if (!force && EditorValues.version == version) return@runReadAction
            version = EditorValues.version
            changed = true
            when (src) {
                is Source.Tree -> {
                    val analysis = SNodeDomain.load(model)
                    current = Calculator(analysis).view(src.element)
                    target = if (analysis.controls.values.any { it.planned }) Calculator(analysis, withPlanned = true).view(src.element) else null
                    item = null
                }
                is Source.Item -> {
                    // The item of the analysis (its architecture), with the component types it imports.
                    val types = SNodeDomain.elements(model, withImports = true).filter { (it["kind"] as? arqn.persistence.yaml.YScalar)?.value == "ComponentTypes" }
                    item = ItemModel.build(SNodeDomain.analysedElements(model) + types)
                    current = null
                    target = null
                }
                is Source.System -> {
                    // A diagram may reach into imported models (a platform from a template).
                    item = ItemModel.build(SNodeDomain.elements(model, withImports = true))
                    current = null
                    target = null
                    val folder = (model.source as? arqn.persistence.ArqnFolderDataSource)?.folder
                    layoutFile = folder?.resolve(".layout")?.resolve("${src.diagram}.yaml")
                    if (force) {
                        positions.clear()
                        positions.putAll(DiagramLayout.read(layoutFile))
                    }
                }
            }
        }
        if (changed) rebuild()
    }

    /** Lays the diagram out again (after a recompute or a fold). */
    private fun rebuild() {
        when (val src = source) {
            is Source.Tree -> {
                val view = current
                title.text = if (view == null) "<html><b>${src.element}</b> <font color=gray>is no threat scenario or attack step</font></html>"
                else "<html>Attack tree <b>${src.element}</b></html>"
                legend.text = "<html>Feasibility (attack potential, higher = harder)" +
                    (if (target != null) " · → value with planned controls" else "") +
                    " · <font color=#2F6FD6>blue</font>: the path that decides the result · dashed: planned control</html>"
                canvas.show(view?.let { TreeScene.build(it, target, folded) })
            }
            is Source.System -> {
                title.text = "<html>System diagram <b>${src.diagram}</b> <font color=gray>of ${src.root}, ${src.view.name.lowercase()} view</font></html>"
                legend.text = "<html>Frames: a component with its parts · arrows: " +
                    (if (src.view == arqn.diagram.ArchitectureView.Infrastructure) "connections by channel" else "data flows with their data and channel") + " · ▪ stored data · " +
                    (if (src.view == arqn.diagram.ArchitectureView.Infrastructure) "hover: software running on it" else "on: where it runs") + " · dashed: not of this view · drag a box to move it</html>"
                canvas.show(item?.let { arqn.diagram.SystemScene.build(it, src.root, positions, src.view) })
            }
            is Source.Item -> {
                val model = item
                title.text = "<html>Item</html>"
                legend.text = "<html>Components; arrows are data flows, labelled with the data and the channel · below: data and functions</html>"
                canvas.show(model?.let { ItemScene.build(it) })
            }
            null -> canvas.show(null)
        }
    }

    private fun mermaid(): String? = when (source) {
        is Source.Tree -> current?.let { Mermaid.tree(it, target) }
        is Source.Item -> item?.let { Mermaid.item(it) }
        is Source.System -> item?.let { (source as Source.System).let { src -> Mermaid.system(it, src.root, src.view) } }
        null -> null
    }

    private fun copyMermaid() {
        val text = mermaid() ?: return
        CopyPasteManager.getInstance().setContents(StringSelection(text))
        notify("Mermaid copied to the clipboard.")
    }

    private fun saveSvg() {
        val scene = canvas.scene ?: return
        val name = when (val src = source) {
            is Source.Tree -> src.element
            is Source.System -> src.diagram
            else -> "item"
        }
        val wrapper = FileChooserFactory.getInstance()
            .createSaveFileDialog(FileSaverDescriptor("Save Diagram as SVG", "", "svg"), mps.project)
            .save("$name.svg") ?: return
        wrapper.file.writeText(Svg.write(scene))
        notify("Saved ${wrapper.file.path}")
    }

    private fun notify(text: String) =
        NotificationGroupManager.getInstance().getNotificationGroup("arqn").createNotification(text, NotificationType.INFORMATION).notify(mps.project)

    private fun open(name: String) {
        val from = source?.from ?: return
        val (owner, target) = DescriptionView.find(from, name) ?: return
        EditorNavigator(owner).shallFocus(true).shallSelect(true).open(target)
    }

    private fun toggle(id: String) {
        if (!folded.add(id)) folded.remove(id)
        rebuild()
    }

    /**
     * Trackpad pinch on macOS: the platform's gesture API (`com.apple.eawt.event`, opened to plugins
     * by the IDE launcher), used by reflection because it is not part of the public JDK. Elsewhere
     * nothing happens.
     */
    private fun installPinch(component: JComponent, onMagnify: (Double) -> Unit) {
        try {
            val listener = Class.forName("com.apple.eawt.event.MagnificationListener")
            val gestureListener = Class.forName("com.apple.eawt.event.GestureListener")
            val proxy = Proxy.newProxyInstance(javaClass.classLoader, arrayOf(listener)) { self, method, args ->
                when (method.name) {
                    "magnify" -> {
                        val event = args!![0]
                        (event.javaClass.getMethod("getMagnification").invoke(event) as? Double)?.let(onMagnify)
                        null
                    }
                    "hashCode" -> System.identityHashCode(self)
                    "equals" -> self === args?.get(0)
                    "toString" -> "arqn pinch zoom"
                    else -> null
                }
            }
            Class.forName("com.apple.eawt.event.GestureUtilities")
                .getMethod("addGestureListenerTo", JComponent::class.java, gestureListener)
                .invoke(null, component, proxy)
        } catch (_: Throwable) {
            // Not on macOS, or the gesture API is not available: zoom with Cmd/Ctrl + wheel instead.
        }
    }

    // ------------------------------------------------------------------ drawing

    private inner class SceneCanvas : JPanel() {
        var scene: Scene? = null
            private set
        private var zoom = 1.0
        private val unit get() = JBUI.scale(1f).toDouble() * zoom

        init {
            background = UIUtil.getPanelBackground()
            ToolTipManager.sharedInstance().registerComponent(this)
            installPinch(this) { magnification ->
                // The gesture carries no position: zoom around the pointer.
                val pointer = MouseInfo.getPointerInfo()?.location?.also { SwingUtilities.convertPointFromScreen(it, this) }
                zoomBy(1 + magnification, pointer)
            }
            addMouseWheelListener { e ->
                if (e.isMetaDown || e.isControlDown) zoomBy(if (e.preciseWheelRotation < 0) ZOOM_STEP else 1 / ZOOM_STEP, e.point)
                else parent?.dispatchEvent(SwingUtilities.convertMouseEvent(this, e, parent))
            }
            val drag = object : MouseAdapter() {
                var moving: String? = null
                var start: Point? = null
                var origin: Map<String, arqn.diagram.Point> = emptyMap()
                var moved = false

                override fun mousePressed(e: MouseEvent) {
                    val src = source as? Source.System ?: return
                    val x = (e.x / unit).toInt()
                    val y = (e.y / unit).toInt()
                    val hit = scene?.boxes?.lastOrNull { it.contains(x, y) } ?: return
                    moving = hit.id
                    start = Point(x, y)
                    moved = false
                    // The box and everything drawn inside it move together.
                    val model = item ?: return
                    val group = arqn.diagram.SystemScene.inside(model, src.root, hit.id, src.view).ifEmpty { setOf(hit.id) }
                    origin = scene!!.boxes.filter { it.id in group }.associate { it.id to arqn.diagram.Point(it.x, it.y) }
                    if (src.root == hit.id) origin = origin.filterKeys { it == hit.id || it in positions }
                }

                override fun mouseDragged(e: MouseEvent) {
                    val id = moving ?: return
                    val s = start ?: return
                    val dx = (e.x / unit).toInt() - s.x
                    val dy = (e.y / unit).toInt() - s.y
                    if (!moved && kotlin.math.abs(dx) + kotlin.math.abs(dy) < 4) return
                    moved = true
                    for ((name, p) in origin) if (name == id || name in positions) positions[name] = arqn.diagram.Point(p.x + dx, p.y + dy)
                    rebuild()
                }

                override fun mouseReleased(e: MouseEvent) {
                    if (moving != null && moved) DiagramLayout.write(layoutFile, positions)
                    moving = null
                }
            }
            addMouseListener(drag)
            addMouseMotionListener(drag)
            addMouseListener(object : MouseAdapter() {
                override fun mouseClicked(e: MouseEvent) {
                    val x = (e.x / unit).toInt()
                    val y = (e.y / unit).toInt()
                    val hit = scene?.boxes?.lastOrNull { it.contains(x, y) } ?: return
                    when {
                        hit.inToggle(x, y) -> toggle(hit.id)
                        hit.element != null -> open(hit.element)
                    }
                }
            })
        }

        override fun getToolTipText(e: MouseEvent): String? {
            val x = (e.x / unit).toInt()
            val y = (e.y / unit).toInt()
            return scene?.boxes?.lastOrNull { it.contains(x, y) }?.tooltip?.let { "<html>" + it.replace("\n", "<br>") + "</html>" }
        }

        fun show(scene: Scene?) {
            this.scene = scene
            applyZoom()
        }

        fun zoomTo(value: Double) {
            zoom = value.coerceIn(0.2, 3.0)
            applyZoom()
        }

        /** Zooms by [factor], keeping [anchor] (component coordinates) in place; default: the middle of the view. */
        fun zoomBy(factor: Double, anchor: Point? = null) {
            val viewport = parent as? JViewport ?: return zoomTo(zoom * factor)
            val view = viewport.viewPosition
            val extent = viewport.extentSize
            val at = anchor ?: Point(view.x + extent.width / 2, view.y + extent.height / 2)
            val onScreen = Point(at.x - view.x, at.y - view.y)
            val lx = at.x / unit
            val ly = at.y / unit
            zoomTo(zoom * factor)
            size = preferredSize
            val x = (lx * unit - onScreen.x).toInt().coerceIn(0, maxOf(0, preferredSize.width - extent.width))
            val y = (ly * unit - onScreen.y).toInt().coerceIn(0, maxOf(0, preferredSize.height - extent.height))
            viewport.viewPosition = Point(x, y)
        }

        fun fit(view: Dimension) {
            val s = scene ?: return
            if (s.width == 0 || s.height == 0) return
            val scale = JBUI.scale(1f).toDouble()
            zoomTo(minOf(view.width / (s.width * scale), view.height / (s.height * scale), 1.0))
        }

        private fun applyZoom() {
            val s = scene
            preferredSize = if (s == null) Dimension(0, 0) else Dimension((s.width * unit).toInt(), (s.height * unit).toInt())
            revalidate()
            repaint()
        }

        override fun paintComponent(g: Graphics) {
            super.paintComponent(g)
            val s = scene ?: return
            val g2 = g.create() as Graphics2D
            g2.scale(unit, unit)
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON)
            g2.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON)
            // Frames below the arrows (an arrow may end inside one), other boxes above them.
            for (b in s.boxes) if (b.frame) box(g2, b)
            for (e in s.edges) {
                g2.color = if (e.highlighted) ACCENT else EDGE
                g2.stroke = BasicStroke(if (e.highlighted) 2f else 1f)
                val path = Path2D.Double()
                e.points.forEachIndexed { i, p -> if (i == 0) path.moveTo(p.x.toDouble(), p.y.toDouble()) else path.lineTo(p.x.toDouble(), p.y.toDouble()) }
                g2.draw(path)
                if (e.arrow && e.points.size >= 2) arrowHead(g2, e.points[e.points.size - 2], e.points.last())
                val at = e.labelAt
                if (at != null && e.label.isNotEmpty()) label(g2, at, e.label)
            }
            for (b in s.boxes) if (!b.frame) box(g2, b)
            g2.dispose()
        }

        private fun arrowHead(g: Graphics2D, from: arqn.diagram.Point, to: arqn.diagram.Point) {
            val angle = atan2((to.y - from.y).toDouble(), (to.x - from.x).toDouble())
            val len = 9.0
            val path = Path2D.Double()
            path.moveTo(to.x.toDouble(), to.y.toDouble())
            path.lineTo(to.x - len * Math.cos(angle - 0.4), to.y - len * Math.sin(angle - 0.4))
            path.lineTo(to.x - len * Math.cos(angle + 0.4), to.y - len * Math.sin(angle + 0.4))
            path.closePath()
            g.fill(path)
        }

        private fun label(g: Graphics2D, at: arqn.diagram.Point, lines: List<String>) {
            val font = UIUtil.getLabelFont().deriveFont(11f)
            g.font = font
            val fm = g.fontMetrics
            val w = lines.maxOf { fm.stringWidth(it) } + 10
            val h = lines.size * fm.height + 4
            g.color = UIUtil.getPanelBackground()
            g.fillRoundRect(at.x - w / 2, at.y - h / 2, w, h, 6, 6)
            lines.forEachIndexed { i, text ->
                g.color = if (i == lines.lastIndex && lines.size > 1) UIUtil.getLabelDisabledForeground() else UIUtil.getLabelForeground()
                g.drawString(text, at.x - fm.stringWidth(text) / 2, at.y - h / 2 + 2 + fm.ascent + i * fm.height)
            }
        }

        private fun box(g: Graphics2D, b: arqn.diagram.Box) {
            val arc = if (b.pill) 22 else 10
            g.color = if (b.frame) FRAME_FILL else UIUtil.getPanelBackground()
            g.fillRoundRect(b.x, b.y, b.w, b.h, arc, arc)
            g.color = when {
                b.kind == BoxKind.ERROR -> ERROR_COLOR
                b.highlighted -> ACCENT
                else -> BORDER
            }
            g.stroke = if (b.dashed) BasicStroke(1.5f, BasicStroke.CAP_BUTT, BasicStroke.JOIN_ROUND, 1f, floatArrayOf(5f, 4f), 0f)
            else BasicStroke(if (b.highlighted && !b.pill) 2f else 1f)
            g.drawRoundRect(b.x, b.y, b.w, b.h, arc, arc)
            val font = UIUtil.getLabelFont()
            if (b.pill) {
                g.font = font.deriveFont(Font.BOLD, 12f)
                g.color = UIUtil.getLabelForeground()
                val fm = g.fontMetrics
                val text = b.lines.firstOrNull()?.text.orEmpty()
                g.drawString(text, b.x + (b.w - fm.stringWidth(text)) / 2, b.y + (b.h + fm.ascent - fm.descent) / 2)
                return
            }
            if (!b.frame) {
                g.color = stripe(b.kind)
                g.fillRect(b.x + 1, b.y + 6, 3, b.h - 12)
            }
            if (b.foldable) {
                g.color = UIUtil.getLabelDisabledForeground()
                val t = b.x + 5
                val u = b.y + 5
                val xs = if (b.folded) intArrayOf(t, t + 8, t) else intArrayOf(t, t + 9, t + 4)
                val ys = if (b.folded) intArrayOf(u, u + 4, u + 8) else intArrayOf(u + 1, u + 1, u + 8)
                g.fillPolygon(xs, ys, 3)
            }
            b.lines.forEachIndexed { i, line ->
                g.font = when (line.tone) {
                    Tone.TITLE -> font.deriveFont(Font.BOLD, 12f)
                    else -> font.deriveFont(11f)
                }
                g.color = when (line.tone) {
                    Tone.ERROR -> ERROR_COLOR
                    Tone.DIM -> UIUtil.getLabelDisabledForeground()
                    else -> UIUtil.getLabelForeground()
                }
                g.drawString(clip(g, line.text, b.w - 22), b.x + 18, b.y + 18 + i * 16)
            }
        }

        private fun clip(g: Graphics2D, text: String, width: Int): String {
            val fm = g.fontMetrics
            if (fm.stringWidth(text) <= width) return text
            var t = text
            while (t.isNotEmpty() && fm.stringWidth("$t…") > width) t = t.dropLast(1)
            return "$t…"
        }

        private fun stripe(kind: BoxKind): Color = Color.decode(Svg.stripe(kind))
    }

    companion object {
        /** The threat scenario or attack step whose tree to draw for [node]: its element, or a risk's scenario. */
        fun treeElement(node: SNode): String? {
            val element = elementOf(node) ?: return null
            val name = when (element.concept.name) {
                "Risk" -> element.references.firstOrNull { it.link.name == "scenario" }?.let {
                    (it as? jetbrains.mps.smodel.DynamicReference)?.resolveInfo ?: it.targetNode?.name
                }
                else -> element.name
            } ?: return null
            val results = node.model?.let { EditorValues.resultsOf(it) } ?: return null
            return name.takeIf { it in results.threatScenarios || it in results.attackSteps }
        }

        /** Whether [node] is part of the item (component, channel, data, function). */
        fun isItemElement(node: SNode): Boolean = elementOf(node)?.concept?.name in ITEM_CONCEPTS

        data class Diagram(val name: String, val root: String, val view: arqn.diagram.ArchitectureView)

        /** For a system diagram: its name, its root component's name and its view. */
        fun systemDiagram(node: SNode): Diagram? {
            val element = elementOf(node)?.takeIf { it.concept.name == "SystemDiagram" } ?: return null
            val root = element.references.firstOrNull { it.link.name == "root" }?.let {
                (it as? jetbrains.mps.smodel.DynamicReference)?.resolveInfo ?: it.targetNode?.name
            } ?: return null
            val view = element.concept.properties.firstOrNull { it.name == "view" }?.let { p ->
                element.getProperty(p)?.let { raw ->
                    ((p.type as? org.jetbrains.mps.openapi.language.SEnumeration)?.fromString(raw) as? org.jetbrains.mps.openapi.language.SEnumerationLiteral)?.name ?: raw
                }
            }
            return Diagram(element.name ?: return null, root, arqn.diagram.ArchitectureView.of(view))
        }

        private fun elementOf(node: SNode): SNode? =
            generateSequence(node) { it.parent }.firstOrNull { it.parent == null || it.parent?.concept?.name == "ElementFile" }

        private val ITEM_CONCEPTS = setOf("Component", "Channel", "Data", "Function", "SystemDiagram")
        private const val HINT = "Alt+Enter → Draw attack tree (threat scenario, attack step, risk) or Draw diagram (system diagram, component, channel, data, function)."
        private const val ZOOM_STEP = 1.15
        private val FRAME_FILL: Color = JBColor(Color(0xF3F4F6), Color(0x2F3236))
        private val ACCENT: Color = JBColor(Color(0x2F6FD6), Color(0x5A9BF0))
        private val EDGE: Color = JBColor(Color(0xB0B4BA), Color(0x5C6066))
        private val BORDER: Color = JBColor(Color(0x9AA0A6), Color(0x6E7378))
        private val ERROR_COLOR: Color = JBColor(Color(0xD9534F), Color(0xE06C69))
    }
}
