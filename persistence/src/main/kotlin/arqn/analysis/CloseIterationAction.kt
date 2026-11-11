package arqn.analysis

import arqn.persistence.ArqnFolderDataSource
import com.intellij.ide.plugins.PluginManagerCore
import com.intellij.notification.Notification
import com.intellij.notification.NotificationType
import com.intellij.notification.Notifications
import com.intellij.openapi.actionSystem.ActionUpdateThread
import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.extensions.PluginId
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.openapi.ui.Messages
import com.intellij.openapi.vfs.LocalFileSystem
import com.intellij.openapi.vfs.VfsUtil
import com.intellij.ui.components.JBLabel
import com.intellij.ui.components.JBTextField
import com.intellij.util.ui.FormBuilder
import jetbrains.mps.ide.actions.MPSCommonDataKeys
import jetbrains.mps.project.MPSProject
import jetbrains.mps.smodel.ModelAccessHelper
import jetbrains.mps.smodel.SModelInternal
import org.jetbrains.mps.openapi.model.EditableSModel
import org.jetbrains.mps.openapi.model.SModel
import java.nio.file.Path
import java.time.LocalDate
import java.util.concurrent.TimeUnit
import javax.swing.JComponent

/**
 * *arqn: Close Iteration* on a live arqn model (persistence format §10.2): saves the model and its
 * imports, asks for the closing details and the next iteration, then runs [IterationCloser]. MPS picks
 * up the new snapshot model and the changed header from disk.
 */
class CloseIterationAction : AnAction() {

    override fun getActionUpdateThread(): ActionUpdateThread = ActionUpdateThread.BGT

    override fun update(e: AnActionEvent) {
        val source = e.getData(MPSCommonDataKeys.CONTEXT_MODEL)?.source as? ArqnFolderDataSource
        e.presentation.isEnabledAndVisible = source != null && !source.snapshot
    }

    override fun actionPerformed(e: AnActionEvent) {
        val project = e.getData(MPSCommonDataKeys.MPS_PROJECT) ?: return
        val model = e.getData(MPSCommonDataKeys.CONTEXT_MODEL) ?: return
        run(project, model)
    }

    /** Asks for the closing details and closes [model]'s open iteration (also from the risk overview). Returns whether it was closed. */
    fun run(project: MPSProject, model: SModel): Boolean {
        val source = model.source as? ArqnFolderDataSource ?: return false
        val ideaProject = project.project
        val title = "Close Iteration"

        val (iteration, iterationTitle) = IterationCloser.openIteration(source.folder) ?: run {
            Messages.showErrorDialog(ideaProject, "arqn.yaml of ${model.name.value} names no open iteration.", title)
            return false
        }

        val models = withImports(project, model)
        project.modelAccess.runWriteAction {
            models.filterIsInstance<EditableSModel>().filter { it.isChanged }.forEach { it.save() }
        }
        val unsaved = models.filterIsInstance<EditableSModel>().filter { it.isChanged }.map { it.name.value }
        if (unsaved.isNotEmpty()) {
            Messages.showErrorDialog(ideaProject, "These models could not be saved: ${unsaved.joinToString()}.", title)
            return false
        }
        val failed = models.flatMap { m ->
            (m.source as? ArqnFolderDataSource)?.failedStreams?.map { "${m.name.value}: $it" } ?: emptyList()
        }
        if (failed.isNotEmpty()) {
            Messages.showErrorDialog(ideaProject,
                "These files could not be loaded, so the snapshot would be incomplete:\n" + failed.joinToString("\n"), title)
            return false
        }

        val incomplete = ModelAccessHelper(project.modelAccess).runReadAction<Int> {
            Calculator(SNodeDomain.load(model)).compute().incomplete.size
        }
        val dialog = CloseDialog(project, model.name.value, iteration, iterationTitle, incomplete, defaultUser(source.folder))
        if (!dialog.showAndGet()) return false

        val closed = try {
            IterationCloser.close(
                source.folder,
                IterationCloser.Closing(dialog.closedBy, LocalDate.now(), toolVersion(), dialog.nextName, dialog.nextTitle),
            )
        } catch (ex: Exception) {
            Messages.showErrorDialog(ideaProject, "Iteration $iteration was not closed: ${ex.message}", title)
            return false
        }
        LocalFileSystem.getInstance().refreshAndFindFileByNioFile(source.folder)?.let { VfsUtil.markDirtyAndRefresh(true, true, true, it) }
        Notifications.Bus.notify(
            Notification("arqn", "arqn: iteration $iteration closed",
                "Snapshot in ${source.folder.relativize(closed.folder)}; ${dialog.nextName} is now open.",
                NotificationType.INFORMATION),
            ideaProject,
        )
        return true
    }

    /** The model and the models it imports (methodology, catalogs). */
    private fun withImports(project: MPSProject, model: SModel): List<SModel> =
        ModelAccessHelper(project.modelAccess).runReadAction<List<SModel>> {
            listOf(model) + ((model as? SModelInternal)?.modelImports?.mapNotNull { it.resolve(project.repository) } ?: emptyList())
        }

    private fun toolVersion(): String =
        "arqn " + (PluginManagerCore.getPlugin(PluginId.getId("arqn.persistence"))?.version ?: "unknown")

    /** `git config user.name` in the model's repository, else the system user. */
    private fun defaultUser(folder: Path): String = try {
        val process = ProcessBuilder("git", "config", "user.name").directory(folder.toFile()).redirectErrorStream(true).start()
        val name = process.inputStream.bufferedReader().readText().trim()
        if (process.waitFor(2, TimeUnit.SECONDS) && process.exitValue() == 0 && name.isNotEmpty()) name else System.getProperty("user.name")
    } catch (e: Exception) {
        System.getProperty("user.name")
    }

    private class CloseDialog(
        project: MPSProject,
        modelName: String,
        private val iteration: String,
        private val iterationTitle: String?,
        private val incomplete: Int,
        user: String,
    ) : DialogWrapper(project.project) {
        private val closedByField = JBTextField(user)
        private val nextNameField = JBTextField(IterationCloser.nextName(iteration))
        private val nextTitleField = JBTextField()

        val closedBy: String get() = closedByField.text.trim()
        val nextName: String get() = nextNameField.text.trim()
        val nextTitle: String? get() = nextTitleField.text.trim().ifEmpty { null }

        init {
            title = "arqn: Close Iteration $iteration of $modelName"
            setOKButtonText("Close Iteration")
            init()
        }

        override fun createCenterPanel(): JComponent {
            val text = buildString {
                append("<html>Iteration <b>$iteration</b>")
                iterationTitle?.let { append(" — $it") }
                append(" is copied to <code>iterations/$iteration/</code> with its methodology and imports,<br>")
                append("and its computed results are frozen.")
                if (incomplete > 0) append("<br><br>$incomplete elements have incomplete results (missing elements or ratings).")
                append("</html>")
            }
            return FormBuilder.createFormBuilder()
                .addComponent(JBLabel(text))
                .addLabeledComponent("Closed by:", closedByField)
                .addLabeledComponent("Next iteration:", nextNameField)
                .addLabeledComponent("Next title:", nextTitleField)
                .panel
        }

        override fun doValidate() = when {
            !nextName.matches(Regex("[A-Za-z0-9._-]+")) -> com.intellij.openapi.ui.ValidationInfo("Use letters, digits, '.', '_' or '-'", nextNameField)
            nextName == iteration -> com.intellij.openapi.ui.ValidationInfo("Must differ from $iteration", nextNameField)
            else -> null
        }
    }
}
