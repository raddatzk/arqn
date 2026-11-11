package arqn.analysis

import arqn.persistence.ArqnFolderDataSource
import arqn.persistence.yaml.CanonicalYamlWriter
import com.intellij.openapi.actionSystem.ActionUpdateThread
import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.ui.components.JBScrollPane
import jetbrains.mps.ide.actions.MPSCommonDataKeys
import jetbrains.mps.smodel.ModelAccessHelper
import java.awt.Dimension
import java.awt.Font
import javax.swing.JComponent
import javax.swing.JTextArea

/**
 * *arqn: Show Results* on an arqn model: computes feasibility, impact and risk and shows them in
 * the format of a closed iteration's `results.yaml`, plus the elements whose result is incomplete.
 */
class ShowResultsAction : AnAction(), DumbAware {

    override fun getActionUpdateThread(): ActionUpdateThread = ActionUpdateThread.BGT

    override fun update(e: AnActionEvent) {
        val model = e.getData(MPSCommonDataKeys.CONTEXT_MODEL)
        e.presentation.isEnabledAndVisible = model?.source is ArqnFolderDataSource
    }

    override fun actionPerformed(e: AnActionEvent) {
        val project = e.getData(MPSCommonDataKeys.MPS_PROJECT) ?: return
        val model = e.getData(MPSCommonDataKeys.CONTEXT_MODEL) ?: return
        val text = ModelAccessHelper(project.modelAccess).runReadAction<String> {
            val results = Calculator(SNodeDomain.load(model)).compute()
            val yaml = CanonicalYamlWriter.write(YamlDomain.resultsYaml(results))
            val incomplete = if (results.incomplete.isEmpty()) "" else
                "\n# Incomplete (missing elements or levels):\n" +
                    results.incomplete.entries.joinToString("\n") { (k, v) -> "#   $k: ${v.joinToString(", ")}" } + "\n"
            yaml + incomplete
        }
        ResultsDialog(project.project, "arqn results — ${model.name.value}", text).show()
    }

    private class ResultsDialog(project: com.intellij.openapi.project.Project, title: String, private val text: String) :
        DialogWrapper(project) {
        init {
            this.title = title
            init()
        }

        override fun createCenterPanel(): JComponent {
            val area = JTextArea(text).apply {
                isEditable = false
                font = Font(Font.MONOSPACED, Font.PLAIN, font.size)
            }
            return JBScrollPane(area).apply { preferredSize = Dimension(560, 480) }
        }

        override fun createActions() = arrayOf(okAction)
    }
}
