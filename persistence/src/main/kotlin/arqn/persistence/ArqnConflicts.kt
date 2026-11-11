package arqn.persistence

import com.intellij.diff.DiffContentFactory
import com.intellij.diff.DiffManager
import com.intellij.diff.requests.SimpleDiffRequest
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.application.ModalityState
import com.intellij.openapi.diagnostic.Logger
import com.intellij.openapi.project.Project
import com.intellij.openapi.startup.ProjectActivity
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.ui.components.JBLabel
import com.intellij.ui.components.JBScrollPane
import com.intellij.ui.table.JBTable
import jetbrains.mps.extapi.model.StorageMemoryConflictResolver
import jetbrains.mps.extapi.model.StorageMemoryConflictResolver.ConflictResolved
import jetbrains.mps.extapi.module.SRepositoryExt
import jetbrains.mps.ide.project.ProjectHelper
import jetbrains.mps.project.MPSProject
import jetbrains.mps.project.ProjectRepository
import jetbrains.mps.smodel.ModelAccessHelper
import org.jetbrains.mps.openapi.model.EditableSModel
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SModelListener
import org.jetbrains.mps.openapi.model.SModelReference
import org.jetbrains.mps.openapi.model.SaveOptions
import java.awt.BorderLayout
import java.awt.Dimension
import java.awt.event.ActionEvent
import java.util.concurrent.CompletableFuture
import java.util.concurrent.CompletionStage
import java.util.concurrent.ConcurrentHashMap
import javax.swing.AbstractAction
import javax.swing.Action
import javax.swing.JComponent
import javax.swing.JPanel
import javax.swing.ListSelectionModel
import javax.swing.table.AbstractTableModel

/**
 * Resolves conflicts between unsaved changes and changes on disk for arqn models by merging element
 * by element ([ArqnMerge]); conflicts of other models go to MPS's own resolver.
 *
 * MPS asks the repository's resolver when a model with unsaved changes is saved after its files
 * changed. When MPS only notices the change on disk (window activation, file watcher), it merely
 * reports [SModelListener.conflictDetected]; [ArqnConflictListener] then starts the same merge, so
 * changes on disk arrive right away.
 */
class ArqnConflictResolver(
    private val project: MPSProject,
    private val delegate: StorageMemoryConflictResolver<EditableSModel>?,
) : StorageMemoryConflictResolver<EditableSModel> {

    private val inProgress = ConcurrentHashMap.newKeySet<SModelReference>()

    override fun resolveConflict(model: EditableSModel): CompletionStage<ConflictResolved> {
        val source = model.source as? ArqnFolderDataSource
            ?: return delegate?.resolveConflict(model) ?: CompletableFuture.completedFuture(ConflictResolved.NOTHING_HAPPENED)
        if (!inProgress.add(model.reference)) return CompletableFuture.completedFuture(ConflictResolved.NOTHING_HAPPENED)
        val result = CompletableFuture<ConflictResolved>()
        // Called inside MPS's save or reload (a write action); the dialog must not open there.
        ApplicationManager.getApplication().invokeLater({
            try {
                result.complete(resolveNow(model, source))
            } catch (e: Throwable) {
                LOG.error("arqn: merging changes on disk into ${model.reference} failed", e)
                result.complete(ConflictResolved.NOTHING_HAPPENED)
            } finally {
                inProgress.remove(model.reference)
            }
        }, ModalityState.defaultModalityState())
        return result
    }

    private fun resolveNow(model: EditableSModel, source: ArqnFolderDataSource): ConflictResolved {
        val access = project.modelAccess
        val plan = ModelAccessHelper(access).runReadAction<ArqnMerge.Plan> { ArqnMerge.plan(model, source) }
        val conflicts = plan.conflicts
        val useDisk = if (conflicts.isEmpty()) emptyMap() else
            ConflictDialog(project.project, model.name.value, conflicts).ask() ?: return ConflictResolved.NOTHING_HAPPENED
        access.executeCommand { ArqnMerge.apply(model, source, plan, useDisk) }
        // Writes the merged state and records the new disk state as the model's own.
        access.runWriteAction { model.save(SaveOptions.FORCE_SAVE_MEMORY) }
        val taken = plan.elements.count { it.resolution == ArqnMerge.Resolution.TAKE_DISK } + useDisk.count { it.value }
        LOG.info("arqn: merged changes on disk into ${model.reference}: ${plan.elements.size} changed on disk, " +
            "$taken taken from disk, ${conflicts.size} conflicts")
        return ConflictResolved.MEMORY_CHOSEN
    }

    companion object {
        private val LOG = Logger.getInstance(ArqnConflictResolver::class.java)
    }
}

/** Starts the merge when MPS notices changes on disk of an arqn model with unsaved changes. */
object ArqnConflictListener : SModelListener {
    override fun conflictDetected(model: SModel) {
        val editable = model as? EditableSModel ?: return
        val resolver = (model.repository as? SRepositoryExt)?.conflictResolver as? ArqnConflictResolver ?: return
        resolver.resolveConflict(editable)
    }
}

/** Puts [ArqnConflictResolver] in front of MPS's resolver when a project opens. */
class ArqnConflictInstaller : ProjectActivity {
    override suspend fun execute(project: Project) {
        arqn.analysis.EditorValues.install()
        arqn.editor.EditorActions.install()
        val mpsProject = ProjectHelper.fromIdeaProject(project) ?: return
        arqn.editor.DragSelection.install(mpsProject)
        val repository = mpsProject.repository as? ProjectRepository ?: return
        val current = repository.conflictResolver
        if (current is ArqnConflictResolver) return
        repository.setConflictResolver(ArqnConflictResolver(mpsProject, current))
    }
}

/** Lists the elements changed on both sides and asks which version to keep for each. */
private class ConflictDialog(
    private val project: Project,
    modelName: String,
    private val conflicts: List<ArqnMerge.Element>,
) : DialogWrapper(project) {

    private val useDisk = BooleanArray(conflicts.size)

    private val table = JBTable(object : AbstractTableModel() {
        override fun getRowCount() = conflicts.size
        override fun getColumnCount() = 4
        override fun getColumnName(column: Int) = listOf("Element", "On disk", "In arqn", "Use disk version")[column]
        override fun getColumnClass(column: Int): Class<*> = if (column == 3) java.lang.Boolean::class.java else String::class.java
        override fun isCellEditable(row: Int, column: Int) = column == 3
        override fun getValueAt(row: Int, column: Int): Any {
            val e = conflicts[row]
            return when (column) {
                0 -> e.name
                1 -> when {
                    e.rawDisk == null -> "deleted"
                    e.diskError != null -> "unreadable"
                    !e.baseExists -> "added"
                    else -> "changed"
                }
                2 -> when {
                    e.memoryText == null -> "deleted"
                    !e.baseExists -> "added"
                    else -> "changed"
                }
                else -> useDisk[row]
            }
        }
        override fun setValueAt(value: Any?, row: Int, column: Int) {
            useDisk[row] = value == true
        }
    }).apply {
        setSelectionMode(ListSelectionModel.SINGLE_SELECTION)
        if (conflicts.isNotEmpty()) setRowSelectionInterval(0, 0)
    }

    init {
        title = "arqn: Conflicting Changes in $modelName"
        setOKButtonText("Apply")
        init()
    }

    /** Stream → take the disk version; `null` if cancelled. */
    fun ask(): Map<String, Boolean>? =
        if (showAndGet()) conflicts.indices.associate { conflicts[it].stream to useDisk[it] } else null

    override fun createCenterPanel(): JComponent = JPanel(BorderLayout(0, 8)).apply {
        add(JBLabel("<html>These elements changed on disk and in arqn since the last save.<br>" +
            "Choose the version to keep for each. All other changes on disk are taken over,<br>" +
            "all other changes in arqn are kept.</html>"), BorderLayout.NORTH)
        add(JBScrollPane(table).apply { preferredSize = Dimension(560, 220) }, BorderLayout.CENTER)
    }

    override fun createLeftSideActions(): Array<Action> = arrayOf(object : AbstractAction("Show Difference") {
        override fun actionPerformed(event: ActionEvent) {
            val e = conflicts.getOrNull(table.selectedRow) ?: return
            val factory = DiffContentFactory.getInstance()
            val request = SimpleDiffRequest(
                "${e.name} (${e.stream})",
                factory.create(project, e.diskText ?: ""),
                factory.create(project, e.memoryText ?: ""),
                if (e.diskError != null) "On disk (unreadable: ${e.diskError})" else "On disk",
                "In arqn",
            )
            DiffManager.getInstance().showDiff(project, request)
        }
    })
}
