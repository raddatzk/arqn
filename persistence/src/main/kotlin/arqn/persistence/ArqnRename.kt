package arqn.persistence

import com.intellij.openapi.command.undo.UndoManager
import com.intellij.openapi.diagnostic.Logger
import com.intellij.openapi.project.ProjectManager
import jetbrains.mps.smodel.DynamicReference
import jetbrains.mps.smodel.SModelInternal
import jetbrains.mps.smodel.constraints.ModelConstraints
import org.jetbrains.mps.openapi.event.SNodeAddEvent
import org.jetbrains.mps.openapi.event.SNodeRemoveEvent
import org.jetbrains.mps.openapi.event.SPropertyChangeEvent
import org.jetbrains.mps.openapi.model.EditableSModel
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeChangeListener
import org.jetbrains.mps.openapi.model.SNodeUtil
import org.jetbrains.mps.openapi.module.SRepository

/**
 * Keeps references in step when a named node of an arqn model is renamed (implementation design §5.2).
 *
 * References are stored by name. After loading they are MPS dynamic references, which resolve by
 * name; a plain change of `name` would leave every reference to the old name unresolved and, once
 * saved, dangling in the referencing files. This listener runs on every name change, in the same
 * command (so undo reverts both), and points each reference that resolved to the renamed node at it
 * directly. Saving then writes the new name into the referencing files. A reference that already
 * targets the node (after an earlier rename) follows by itself; its model is marked changed so that its
 * file is written again, also on undo and redo. Covered are the node's own model and every arqn model
 * that imports it.
 */
object ArqnRenameListener : SNodeChangeListener {

    private val LOG = Logger.getInstance(ArqnRenameListener::class.java)

    override fun propertyChanged(event: SPropertyChangeEvent) {
        if (event.property != jetbrains.mps.smodel.SNodeUtil.property_INamedConcept_name) return
        val renamed = event.node
        // The project view names a file by its file root or its single element; it only picks up a
        // changed name on structural changes, so ask it to refresh (also on undo and redo).
        if (ArqnFiles.isFile(renamed) || renamed.parent?.let { ArqnFiles.isFile(it) } == true) ProjectViewRefresh.request()
        val oldName = event.oldValue ?: return
        val newName = event.newValue ?: return
        if (oldName == newName) return
        // A file root's name is its file name; nothing references it.
        if (ArqnFiles.isFile(renamed)) return
        val model = event.model ?: return
        val repository = model.repository ?: return
        val undoOrRedo = isUndoOrRedo()
        try {
            var updated = 0
            for (m in affectedModels(model, repository)) {
                var follows = false
                for (root in m.rootNodes) for (node in SNodeUtil.getDescendants(root)) {
                    if (!undoOrRedo && retarget(node, renamed, oldName, newName)) updated++
                    if (m !== model && !follows && followsByTarget(node, renamed)) follows = true
                }
                // A reference that already targets the node follows the rename without changing its own
                // model, which would then keep the old name in its file; mark that model for saving.
                if (follows) (m as EditableSModel).setChanged(true)
            }
            if (updated > 0) LOG.info("arqn: renamed $oldName to $newName, $updated references updated")
        } catch (e: Exception) {
            LOG.warn("arqn: updating references after renaming $oldName to $newName failed", e)
        }
    }

    /** True if one of [node]'s references targets [renamed] directly, i.e. writes its name from the target. */
    private fun followsByTarget(node: SNode, renamed: SNode): Boolean =
        node.references.any { it !is DynamicReference && it.targetNodeReference == renamed.reference }

    // A file (a root) appearing or disappearing, or an element added to or removed from a file, changes
    // what the project view shows; it does not pick that up by itself until something else changes.
    override fun nodeAdded(event: SNodeAddEvent) {
        if (event.isRoot || event.parent?.let { ArqnFiles.isFile(it) } == true) ProjectViewRefresh.request()
    }

    override fun nodeRemoved(event: SNodeRemoveEvent) {
        if (event.isRoot || event.parent?.let { ArqnFiles.isFile(it) } == true) ProjectViewRefresh.request()
    }

    /** True if one of [node]'s references pointed at [renamed] by its old name and now targets it. */
    private fun retarget(node: SNode, renamed: SNode, oldName: String, newName: String): Boolean {
        var changed = false
        for (ref in node.references.toList()) {
            // Static references follow their target by ID; their text is written from the target's name.
            if (ref !is DynamicReference || ref.resolveInfo != oldName) continue
            val scope = ModelConstraints.getScope(ref)
            // The reference meant the renamed node only if nothing else answers to the old name now and
            // the renamed node is visible to it (also when the new name clashes with another element).
            if (scope.resolve(node, oldName) != null || !scope.contains(renamed)) continue
            node.setReferenceTarget(ref.link, renamed)
            changed = true
        }
        return changed
    }

    /** [model] and the editable arqn models importing it. */
    private fun affectedModels(model: SModel, repository: SRepository): List<SModel> {
        val result = mutableListOf(model)
        for (module in repository.modules) for (m in module.models) {
            if (m === model || m !is EditableSModel || m.isReadOnly || m.source !is ArqnFolderDataSource) continue
            if ((m as? SModelInternal)?.modelImports?.contains(model.reference) == true) result += m
        }
        return result
    }

    /** During undo and redo the reference changes are replayed by the platform itself. */
    private fun isUndoOrRedo(): Boolean =
        UndoManager.getGlobalInstance().isUndoOrRedoInProgress ||
            ProjectManager.getInstance().openProjects.any { !it.isDisposed && UndoManager.getInstance(it).isUndoOrRedoInProgress }
}

/** Refreshes the project view of every open project once, after the current change. */
object ProjectViewRefresh {
    private val pending = java.util.concurrent.atomic.AtomicBoolean()

    fun request() {
        if (!pending.compareAndSet(false, true)) return
        com.intellij.openapi.application.ApplicationManager.getApplication().invokeLater {
            pending.set(false)
            ProjectManager.getInstance().openProjects
                .filter { !it.isDisposed }
                .forEach { com.intellij.ide.projectView.ProjectView.getInstance(it).refresh() }
        }
    }
}
