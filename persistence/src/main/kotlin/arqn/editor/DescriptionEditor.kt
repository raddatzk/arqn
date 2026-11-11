package arqn.editor

import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.command.WriteCommandAction
import com.intellij.openapi.editor.event.DocumentEvent
import com.intellij.openapi.editor.event.DocumentListener
import com.intellij.openapi.fileEditor.FileDocumentManager
import com.intellij.openapi.fileEditor.FileEditorManager
import com.intellij.openapi.fileTypes.FileTypeManager
import com.intellij.openapi.project.ProjectManager
import com.intellij.openapi.util.Key
import com.intellij.openapi.vfs.VirtualFile
import com.intellij.testFramework.LightVirtualFile
import com.intellij.util.Alarm
import jetbrains.mps.ide.project.ProjectHelper
import jetbrains.mps.project.MPSProject
import org.jetbrains.mps.openapi.language.SProperty
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeReference
import java.util.function.BiFunction

/**
 * Edits a Markdown text (an element's description, a risk's rationale, …) in a Markdown editor tab
 * (language design §8a): the platform's Markdown editor with preview, plus `[[` completion
 * ([LinkCompletionContributor]) and Cmd-click on links. Every change is written back to the node
 * shortly after typing stops, as an ordinary MPS command.
 */
object DescriptionEditor {
    private val NODE = Key.create<SNodeReference>("arqn.description.node")
    private val PROJECT = Key.create<MPSProject>("arqn.description.project")
    private val files = HashMap<Pair<SNodeReference, String>, LightVirtualFile>()

    /** The element whose description [file] edits, if it is such a tab. */
    fun node(file: VirtualFile): SNodeReference? = file.getUserData(NODE)
    fun project(file: VirtualFile): MPSProject? = file.getUserData(PROJECT)

    /** Opens (or brings to front) the tab for the text [propertyName] of [node]. Call in a read action. */
    fun open(node: SNode, propertyName: String = "description") {
        val property = node.concept.properties.firstOrNull { it.name == propertyName } ?: return
        val model = node.model ?: return
        val mps = projectFor(model) ?: return
        val ref = node.reference
        val text = node.getProperty(property).orEmpty()
        val title = (if (propertyName == "description") node.name else null)
            ?: "${owner(node)?.name ?: "text"} – $propertyName"
        val key = ref to propertyName
        ApplicationManager.getApplication().invokeLater {
            val file = files[key]?.takeIf { it.isValid } ?: create(mps, key, property, "$title.md", text)
            val document = FileDocumentManager.getInstance().getDocument(file)
            // The element may have changed since the tab was last open.
            if (document != null && document.text != text) {
                WriteCommandAction.runWriteCommandAction(mps.project) { document.setText(text) }
            }
            FileEditorManager.getInstance(mps.project).openFile(file, true)
        }
    }

    /** The open MPS projects. */
    fun projects(): List<MPSProject> = ProjectManager.getInstance().openProjects.mapNotNull { ProjectHelper.fromIdeaProject(it) }

    /** The open MPS project that contains [model] (the first one if none claims it). */
    fun projectFor(model: SModel): MPSProject? = projects().let { all -> all.firstOrNull { model.module in it.projectModules } ?: all.firstOrNull() }

    /** The nearest named node at or above [node]: the element a rationale or comment belongs to. */
    private fun owner(node: SNode): SNode? = generateSequence(node) { it.parent }.firstOrNull { it.name != null }

    private fun create(mps: MPSProject, key: Pair<SNodeReference, String>, property: SProperty, title: String, text: String): LightVirtualFile {
        val ref = key.first
        val type = FileTypeManager.getInstance().getFileTypeByExtension("md")
        val file = LightVirtualFile(title, type, text)
        file.putUserData(NODE, ref)
        file.putUserData(PROJECT, mps)
        files[key] = file
        val document = FileDocumentManager.getInstance().getDocument(file) ?: return file
        val alarm = Alarm(Alarm.ThreadToUse.SWING_THREAD, mps.project)
        document.addDocumentListener(object : DocumentListener {
            override fun documentChanged(event: DocumentEvent) {
                alarm.cancelAllRequests()
                alarm.addRequest({ writeBack(mps, ref, property, document.text) }, WRITE_DELAY_MS)
            }
        }, mps.project)
        return file
    }

    private fun writeBack(mps: MPSProject, ref: SNodeReference, property: SProperty, text: String) {
        mps.modelAccess.executeCommand {
            val node = ref.resolve(mps.repository) ?: return@executeCommand
            if (node.getProperty(property) != text) node.setProperty(property, text)
        }
    }

    private const val WRITE_DELAY_MS = 300
}

/**
 * Actions and components the language's editors and intentions get from this plugin, published like
 * [arqn.analysis.EditorValues] under [KEY]:
 * - `editDescription` / `editText` open [DescriptionEditor] for the description / the node's other
 *   Markdown text (`textProperty` names it, null if the node has none besides a description);
 * - `descriptionView` / `textView:<property>` return the rendered text ([DescriptionView]) as a `JComponent`;
 * - `riskMatrixView` returns the risk matrix as a table ([RiskMatrixView]);
 * - `canCreateRiskLevels` / `createRiskLevels` offer and run *Create Risk Levels…* ([RiskLevelsAction]);
 * - `treeElement` names the threat scenario or attack step whose tree `drawTree` draws, `itemElement` is
 *   non-null on an item element, `drawItem` draws the item ([DiagramPanel]);
 * - `exportReport` exports a report to PDF ([arqn.report.ReportExporter]);
 * - `showProposals` opens the assistant for the node's model ([arqn.assistant.Assistant]).
 */
object EditorActions : BiFunction<Any?, String, Any?> {
    const val KEY = "arqn.editor.actions"
    private const val TEXT_VIEW = "textView:"

    /** The node's Markdown text other than a description (a rationale, comment or reason). */
    private fun textProperty(node: SNode): String? =
        arqn.analysis.Links.textProperties(node).map { it.name }.firstOrNull { it != "description" }

    fun install() {
        System.getProperties()[KEY] = this
    }

    override fun apply(node: Any?, what: String): Any? {
        val n = node as? SNode ?: return null
        return when {
            what == "editDescription" -> DescriptionEditor.open(n).let { null }
            what == "editText" -> textProperty(n)?.let { DescriptionEditor.open(n, it) }.let { null }
            what == "textProperty" -> textProperty(n)
            what == "treeElement" -> DiagramPanel.treeElement(n)
            what == "drawTree" -> DiagramToolWindowFactory.drawTree(n).let { null }
            what == "itemElement" -> if (DiagramPanel.isItemElement(n)) "item" else null
            what == "drawItem" -> DiagramToolWindowFactory.drawItem(n).let { null }
            what == "exportReport" -> arqn.report.ReportExporter.export(n).let { null }
            what == "showProposals" -> n.model?.let { m -> DescriptionEditor.projectFor(m)?.let { p -> arqn.assistant.Assistant.show(p, m) } }.let { null }
            what == "descriptionView" -> DescriptionView.component(n)
            what == "riskMatrixView" -> RiskMatrixView.component(n)
            what == "canCreateRiskLevels" -> if (RiskLevelsAction.applicable(n)) "yes" else null
            what == "createRiskLevels" -> RiskLevelsAction.run(n).let { null }
            what.startsWith(TEXT_VIEW) -> DescriptionView.component(n, what.removePrefix(TEXT_VIEW))
            else -> null
        }
    }
}
