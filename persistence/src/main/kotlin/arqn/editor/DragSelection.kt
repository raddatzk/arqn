package arqn.editor

import arqn.persistence.ArqnFolderDataSource
import jetbrains.mps.openapi.editor.EditorComponent
import jetbrains.mps.openapi.editor.cells.EditorCell
import jetbrains.mps.openapi.editor.extensions.EditorExtension
import jetbrains.mps.openapi.editor.extensions.EditorExtensionRegistry
import org.jetbrains.mps.openapi.model.SNode
import java.awt.Point
import java.awt.event.MouseAdapter
import java.awt.event.MouseEvent
import javax.swing.JComponent
import javax.swing.SwingUtilities

/**
 * Selecting whole elements with the mouse in an arqn editor: dragging from one element to another of
 * the same list (the elements of a file, the levels of a scale, …) selects both and everything in
 * between, ready to cut, copy or delete. A drag within one element keeps MPS's own behaviour.
 *
 * MPS's editor does not handle mouse drags itself; this extension adds that to every editor whose node
 * lies in an arqn model.
 */
object DragSelection : EditorExtension {
    private const val KEY = "arqn.dragSelection"
    private const val THRESHOLD = 4

    @Volatile private var registered = false

    /** Registers the extension once per application (called for every opened project). */
    fun install(project: jetbrains.mps.project.Project) {
        if (registered) return
        registered = true
        // The registry extends open editors right away, which is allowed on the EDT only.
        com.intellij.openapi.application.ApplicationManager.getApplication().invokeLater {
            runCatching { project.platform.findComponent(EditorExtensionRegistry::class.java)?.registerExtension(this) }
                .onFailure { com.intellij.openapi.diagnostic.Logger.getInstance(DragSelection::class.java).warn("arqn: drag selection not installed", it) }
        }
    }

    override fun isApplicable(editor: EditorComponent): Boolean = editor is JComponent

    override fun install(editor: EditorComponent) {
        val component = editor as? JComponent ?: return
        if (component.getClientProperty(KEY) != null) return
        val listener = Listener(editor)
        component.putClientProperty(KEY, listener)
        component.addMouseListener(listener)
        component.addMouseMotionListener(listener)
    }

    override fun uninstall(editor: EditorComponent) {
        val component = editor as? JComponent ?: return
        val listener = component.getClientProperty(KEY) as? Listener ?: return
        component.removeMouseListener(listener)
        component.removeMouseMotionListener(listener)
        component.putClientProperty(KEY, null)
    }

    private class Listener(private val editor: EditorComponent) : MouseAdapter() {
        private var start: Point? = null
        private var startCell: EditorCell? = null
        private var ranged = false

        override fun mousePressed(e: MouseEvent) {
            if (!SwingUtilities.isLeftMouseButton(e) || e.isPopupTrigger) return reset()
            start = e.point
            startCell = cellAt(e)
            ranged = false
        }

        override fun mouseReleased(e: MouseEvent) = reset()

        override fun mouseDragged(e: MouseEvent) {
            val from = start ?: return
            val first = startCell ?: return
            if (!ranged && from.distance(e.point) < THRESHOLD) return
            val last = cellAt(e) ?: return
            // Selections read the model (parents, roles), so all of it runs in a read action.
            editor.editorContext.repository.modelAccess.runReadAction {
                val r = range(first.sNode, last.sNode)
                val selection = editor.selectionManager
                if (r != null) {
                    selection.setSelection(selection.createRangeSelection(r.first, r.second))
                    ranged = true
                } else if (ranged) {
                    // Back within one element: MPS's selection of the cell the drag started in.
                    selection.setSelection(first)
                    ranged = false
                }
            }
        }

        private fun cellAt(e: MouseEvent): EditorCell? =
            (editor as? jetbrains.mps.nodeEditor.EditorComponent)?.findCellWeak(e.x, e.y)

        private fun reset() {
            start = null
            startCell = null
            ranged = false
        }
    }

    /**
     * The first and last of the sibling elements spanned by a drag from [a] to [b]: the children of their
     * closest common ancestor that hold them, if both are in the same list and differ; null otherwise.
     */
    fun range(a: SNode?, b: SNode?): Pair<SNode, SNode>? {
        if (a == null || b == null || a == b) return null
        if (a.model?.source !is ArqnFolderDataSource) return null
        val pathA = generateSequence(a) { it.parent }.toList().asReversed()
        val pathB = generateSequence(b) { it.parent }.toList().asReversed()
        if (pathA.first() != pathB.first()) return null
        var i = 0
        while (i < pathA.size && i < pathB.size && pathA[i] == pathB[i]) i++
        // One is inside the other: nothing to span.
        if (i >= pathA.size || i >= pathB.size) return null
        val x = pathA[i]
        val y = pathB[i]
        if (x.containmentLink != y.containmentLink) return null
        val siblings = x.parent?.getChildren(x.containmentLink!!)?.toList() ?: return null
        return if (siblings.indexOf(x) <= siblings.indexOf(y)) x to y else y to x
    }
}
