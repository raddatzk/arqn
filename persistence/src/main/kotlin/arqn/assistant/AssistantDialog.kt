package arqn.assistant

import arqn.analysis.SNodeDomain
import arqn.persistence.ArqnFiles
import arqn.persistence.ArqnFolderDataSource
import arqn.persistence.NodeIds
import arqn.persistence.NodeMapper
import com.intellij.openapi.actionSystem.ActionUpdateThread
import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.openapi.ui.Messages
import com.intellij.ui.components.JBList
import com.intellij.ui.components.JBScrollPane
import com.intellij.util.ui.JBUI
import com.intellij.util.ui.UIUtil
import jetbrains.mps.ide.actions.MPSCommonDataKeys
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import jetbrains.mps.smodel.ModelAccessHelper
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SModelReference
import org.jetbrains.mps.openapi.model.SNode
import java.awt.BorderLayout
import java.awt.Component
import java.awt.Dimension
import java.awt.FlowLayout
import java.util.UUID
import javax.swing.DefaultListModel
import javax.swing.JButton
import javax.swing.JComponent
import javax.swing.JLabel
import javax.swing.JList
import javax.swing.JPanel
import javax.swing.ListCellRenderer
import javax.swing.ListSelectionModel

/**
 * The assistant (language design §5c): shows the [Proposals] for a model. *Accept* creates the
 * proposed element in the model and opens it; *Reject…* asks for a reason and records it in
 * `.assistant/decisions.yaml`, so the proposal does not come back.
 */
object Assistant {

    /** Call in a read action, or on the EDT. */
    fun show(mps: MPSProject, model: SModel) {
        val ref = model.reference
        ApplicationManager.getApplication().invokeLater { AssistantDialog(mps, ref).show() }
    }

    class State(val proposals: List<Proposal>, val rejected: Int)

    fun compute(mps: MPSProject, ref: SModelReference): State? = ModelAccessHelper(mps.modelAccess).runReadAction<State?> {
        val model = ref.resolve(mps.repository) ?: return@runReadAction null
        val folder = (model.source as? ArqnFolderDataSource)?.folder ?: return@runReadAction null
        // The analysis covers its own elements and those of the architecture it analyses.
        val analysed = SNodeDomain.analysedModels(model)
        val mapper = NodeMapper()
        val own = analysed.flatMap { ArqnFiles.elements(it) }.map { mapper.toYaml(it) }
        val imported = SNodeDomain.importedModels(model).filter { it !in analysed }.flatMap { ArqnFiles.elements(it) }.map { mapper.toYaml(it) }
        val decisions = Decisions.read(folder)
        State(Proposals.compute(own, imported, decisions.keys), decisions.size)
    }

    /** Creates [proposal]'s element as a new file root of the model; returns it. */
    fun accept(mps: MPSProject, ref: SModelReference, proposal: Proposal): SNode? {
        var created: SNode? = null
        mps.modelAccess.executeCommand {
            val model = ref.resolve(mps.repository) ?: return@executeCommand
            val modelId = UUID.fromString(model.reference.modelId.toString().removePrefix("r:"))
            val mapper = NodeMapper()
            val used = HashSet<Long>()
            val element = mapper.fromYaml(proposal.element, NodeIds(modelId, "assistant:${proposal.name}", used))
            val file = mapper.newFile(NodeIds(modelId, "assistant-file:${proposal.name}", used).id(""))
            ArqnFiles.addElement(file, element)
            model.addRootNode(file)
            created = element
        }
        return created
    }

    fun reject(mps: MPSProject, ref: SModelReference, proposal: Proposal, reason: String) {
        val folder = ModelAccessHelper(mps.modelAccess).runReadAction<java.nio.file.Path?> {
            (ref.resolve(mps.repository)?.source as? ArqnFolderDataSource)?.folder
        } ?: return
        Decisions.reject(folder, proposal.id, reason)
    }
}

/** *arqn: Assistant Proposals…* on an arqn model (model context menu). */
class AssistantAction : AnAction(), DumbAware {
    override fun getActionUpdateThread(): ActionUpdateThread = ActionUpdateThread.BGT

    override fun update(e: AnActionEvent) {
        e.presentation.isEnabledAndVisible = e.getData(MPSCommonDataKeys.CONTEXT_MODEL)?.source is ArqnFolderDataSource
    }

    override fun actionPerformed(e: AnActionEvent) {
        val mps = e.getData(MPSCommonDataKeys.MPS_PROJECT) ?: return
        val model = e.getData(MPSCommonDataKeys.CONTEXT_MODEL) ?: return
        Assistant.show(mps, model)
    }
}

private class AssistantDialog(private val mps: MPSProject, private val ref: SModelReference) : DialogWrapper(mps.project, false) {
    private val items = DefaultListModel<Proposal>()
    private val list = JBList(items).apply {
        selectionMode = ListSelectionModel.SINGLE_SELECTION
        cellRenderer = Renderer()
    }
    private val status = JLabel().apply { foreground = UIUtil.getLabelDisabledForeground() }
    private val accept = JButton("Accept").apply { addActionListener { acceptSelected() } }
    private val reject = JButton("Reject…").apply { addActionListener { rejectSelected() } }

    init {
        title = "arqn Assistant — ${ref.name.longName}"
        isModal = false
        list.addListSelectionListener { updateButtons() }
        refresh()
        init()
    }

    private fun refresh() {
        val selected = list.selectedIndex
        val state = Assistant.compute(mps, ref)
        items.clear()
        state?.proposals?.forEach { items.addElement(it) }
        status.text = when {
            state == null -> "The model is not available."
            items.isEmpty -> "Nothing to propose." + rejectedText(state.rejected)
            else -> "${items.size()} proposal(s)." + rejectedText(state.rejected)
        }
        if (!items.isEmpty) list.selectedIndex = selected.coerceIn(0, items.size() - 1)
        updateButtons()
    }

    private fun rejectedText(n: Int) = if (n == 0) "" else " $n rejected (.assistant/decisions.yaml)."

    private fun updateButtons() {
        accept.isEnabled = list.selectedValue != null
        reject.isEnabled = list.selectedValue != null
    }

    private fun acceptSelected() {
        val proposal = list.selectedValue ?: return
        val node = Assistant.accept(mps, ref, proposal)
        refresh()
        if (node != null) EditorNavigator(mps).shallFocus(false).shallSelect(true).open(node.reference)
    }

    private fun rejectSelected() {
        val proposal = list.selectedValue ?: return
        val reason = Messages.showInputDialog(
            contentPanel, "Why does “${proposal.summary}” not apply?", "Reject Proposal", null,
        )?.trim()?.takeIf { it.isNotEmpty() } ?: return
        Assistant.reject(mps, ref, proposal, reason)
        refresh()
    }

    override fun createCenterPanel(): JComponent = JPanel(BorderLayout(0, 6)).apply {
        add(JLabel("<html>Proposals follow from the model and the templates it imports. Accepting one creates the element; " +
            "rejecting one needs a reason.</html>"), BorderLayout.NORTH)
        add(JBScrollPane(list).apply { preferredSize = Dimension(640, 360) }, BorderLayout.CENTER)
        add(JPanel(BorderLayout()).apply {
            add(status, BorderLayout.CENTER)
            add(JPanel(FlowLayout(FlowLayout.RIGHT, 6, 0)).apply { add(reject); add(accept) }, BorderLayout.EAST)
        }, BorderLayout.SOUTH)
    }

    override fun createActions() = arrayOf(okAction.apply { putValue(javax.swing.Action.NAME, "Close") })

    private class Renderer : ListCellRenderer<Proposal> {
        private val label = JLabel().apply { border = JBUI.Borders.empty(4, 6) }
        override fun getListCellRendererComponent(list: JList<out Proposal>, value: Proposal, index: Int, selected: Boolean, focus: Boolean): Component {
            val dim = if (selected) "" else " color=gray"
            // A fixed width makes the HTML wrap, so a long reason stays readable.
            val width = (list.width - 40).coerceAtLeast(300)
            label.text = "<html><div style='width:${width}px'><b>${esc(value.summary)}</b> <font$dim>→ ${esc(value.name)}</font><br>" +
                "<font$dim>${esc(value.why)}</font></div></html>"
            label.isOpaque = true
            label.background = if (selected) list.selectionBackground else list.background
            label.foreground = if (selected) list.selectionForeground else list.foreground
            return label
        }

        private fun esc(s: String) = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    }
}
