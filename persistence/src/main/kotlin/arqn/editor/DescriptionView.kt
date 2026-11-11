package arqn.editor

import arqn.analysis.EditorValues
import arqn.analysis.SNodeDomain
import com.intellij.ide.BrowserUtil
import com.intellij.util.ui.JBUI
import com.intellij.util.ui.UIUtil
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import org.intellij.markdown.flavours.gfm.GFMFlavourDescriptor
import org.intellij.markdown.html.HtmlGenerator
import org.intellij.markdown.parser.MarkdownParser
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeReference
import org.jetbrains.mps.openapi.model.SNodeUtil
import java.awt.Dimension
import javax.swing.JComponent
import javax.swing.JEditorPane
import javax.swing.JPanel
import javax.swing.event.HyperlinkEvent

/**
 * A Markdown text (an element's description, a risk's rationale, …) rendered for the form (language
 * design §8a): read-only, with `[[Name]]` links that open the named element and unresolved ones
 * marked. Editing happens in a Markdown tab ([DescriptionEditor]).
 */
object DescriptionView {
    private const val SCHEME = "arqn:"
    private val LINK = Regex("""\[\[([^\[\]\n]+)]]""")
    private const val WIDTH = 720
    private const val BROKEN_COLOR = "#d9534f"

    /** Markdown → HTML body; links to [known] names become `arqn:` links, others are marked. */
    fun html(markdown: String, known: (String) -> Boolean): String {
        val linked = LINK.replace(markdown) { m ->
            val name = m.groupValues[1].trim()
            if (known(name)) "[$name]($SCHEME$name)" else "<font color=\"$BROKEN_COLOR\">[[$name]]</font>"
        }
        val flavour = GFMFlavourDescriptor()
        val tree = MarkdownParser(flavour).buildMarkdownTreeFromString(linked)
        return HtmlGenerator(linked, tree, flavour, false).generateHtml()
    }

    /**
     * The Markdown text property [propertyName] of [node] rendered; an empty, minimal component when
     * it is empty. Call in a read action.
     */
    fun component(node: SNode, propertyName: String = "description"): JComponent {
        val property = node.concept.properties.firstOrNull { it.name == propertyName }
        val text = property?.let { node.getProperty(it) }.orEmpty()
        if (text.isBlank()) return JPanel().apply { isOpaque = false; preferredSize = Dimension(1, 1) }
        val known = node.model?.let { EditorValues.names(it) } ?: emptySet()
        val width = JBUI.scale(WIDTH)
        val pane = JEditorPane("text/html", "").apply {
            isEditable = false
            isOpaque = false
            border = null
            putClientProperty(JEditorPane.HONOR_DISPLAY_PROPERTIES, true)
            font = UIUtil.getLabelFont()
            foreground = UIUtil.getLabelForeground()
            this.text = "<html><head><style>body { margin: 0 } p { margin-top: 0; margin-bottom: 4px }</style></head>" +
                "<body>${html(text, known::contains)}</body></html>"
            setSize(width, Short.MAX_VALUE.toInt())
            preferredSize = Dimension(width, preferredSize.height)
        }
        val ref = node.reference
        pane.addHyperlinkListener { e ->
            if (e.eventType != HyperlinkEvent.EventType.ACTIVATED) return@addHyperlinkListener
            val target = e.description.orEmpty()
            if (target.startsWith(SCHEME)) open(ref, target.removePrefix(SCHEME)) else e.url?.let { BrowserUtil.browse(it) }
        }
        return pane
    }

    /**
     * The element or element file named [name] (see [matcher]), looked up in the model of [from] and
     * the models it imports, with the project that holds it; null if there is none.
     */
    fun find(from: SNodeReference, name: String): Pair<MPSProject, SNodeReference>? {
        for (mps in DescriptionEditor.projects()) {
            var target: SNodeReference? = null
            mps.modelAccess.runReadAction {
                val model = from.resolve(mps.repository)?.model ?: return@runReadAction
                target = (listOf(model) + SNodeDomain.importedModels(model)).asSequence()
                    .flatMap { it.rootNodes.asSequence() }
                    .flatMap { SNodeUtil.getDescendants(it).asSequence() }
                    .firstOrNull(matcher(name))?.reference
            }
            target?.let { return mps to it }
        }
        return null
    }

    /**
     * `[[X.yaml]]` means the element file X, `[[X]]` the element X. A file holding one element is
     * named like it, so files only match the first form.
     */
    private fun matcher(name: String): (SNode) -> Boolean =
        if (name.endsWith(EditorValues.FILE_SUFFIX)) {
            val file = name.removeSuffix(EditorValues.FILE_SUFFIX);
            { it.concept.name == EditorValues.ELEMENT_FILE && it.name == file }
        } else {
            { it.concept.name != EditorValues.ELEMENT_FILE && it.name == name }
        }

    /** Opens the element or file named [name] (see [find]) in the editor. */
    fun open(from: SNodeReference, name: String) {
        val (mps, target) = find(from, name) ?: return
        EditorNavigator(mps).shallFocus(true).shallSelect(true).open(target)
    }
}
