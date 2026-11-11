package arqn.persistence

import com.intellij.openapi.diagnostic.Logger
import jetbrains.mps.extapi.model.EditableSModelBase
import jetbrains.mps.extapi.model.SModelBase
import jetbrains.mps.extapi.module.SModuleBase
import jetbrains.mps.extapi.persistence.FileBasedModelRoot
import jetbrains.mps.extapi.persistence.SourceRoot
import jetbrains.mps.extapi.persistence.SourceRootKind
import jetbrains.mps.extapi.persistence.SourceRootKinds
import jetbrains.mps.smodel.language.LanguageRegistry
import jetbrains.mps.smodel.language.LanguageRegistryListener
import jetbrains.mps.smodel.language.LanguageRuntime
import jetbrains.mps.vfs.IFile
import jetbrains.mps.vfs.refresh.FileSystemEvent
import org.jetbrains.mps.openapi.util.ProgressMonitor
import org.jetbrains.mps.openapi.model.EditableSModel
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SModelId
import org.jetbrains.mps.openapi.model.SModelName
import org.jetbrains.mps.openapi.persistence.ModelRoot
import org.jetbrains.mps.openapi.persistence.ModelRootFactory
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.exists
import kotlin.io.path.isDirectory
import kotlin.io.path.isRegularFile
import kotlin.io.path.name

/**
 * Model root of an arqn analysis solution (`<modelRoot type="arqn">` in the `.msd`).
 *
 * Every model below its source roots is an arqn model: a folder with `arqn.yaml` (live model) or
 * `iterations/<I>/iteration.yaml` (closed iteration). Other files, including MPS's own `.mps` models,
 * are ignored. Because this is not a `DefaultModelRoot`, MPS's *New Model* dialog shows no storage
 * format choice and calls [createModel], which always creates an arqn YAML model.
 */
class ArqnModelRoot : FileBasedModelRoot() {

    override fun getType(): String = TYPE

    override fun getSupportedFileKinds1(): List<SourceRootKind> = listOf(SourceRootKinds.SOURCES)

    override fun getModel(id: SModelId): SModel? = module?.getModel(id)

    /**
     * MPS may read the models before the project's arqn languages are deployed; every element then
     * fails with an unknown `kind` (and is left untouched on disk). Once an arqn language is loaded,
     * models with failed elements are read again.
     */
    private val languageListener = object : LanguageRegistryListener {
        override fun afterLanguagesLoaded(languages: Iterable<LanguageRuntime>) {
            if (languages.none { it.namespace.startsWith(Metamodel.LANGUAGE_PREFIX) }) return
            val repository = repository ?: return
            repository.modelAccess.runWriteInEDT {
                for (model in models) {
                    val source = model.source as? ArqnFolderDataSource ?: continue
                    if (source.failedStreams.isEmpty() || model !is EditableSModelBase || model.isChanged) continue
                    LOG.info("arqn: arqn languages loaded, reloading ${model.reference}")
                    model.reloadFromSource()
                }
            }
        }
    }

    override fun attach() {
        super.attach()
        LanguageRegistry.getInstance().addRegistryListener(languageListener)
    }

    override fun dispose() {
        LanguageRegistry.getInstance().removeRegistryListener(languageListener)
        super.dispose()
    }

    /**
     * MPS reloads all models of the root whenever a file below a source root is created or removed.
     * An element file only concerns its own model, whose data source handles it; only model headers
     * and folders (which may hold or have held a model) can add or remove models.
     */
    override fun update(monitor: ProgressMonitor, event: FileSystemEvent) {
        if ((event.created + event.removed).any { mayAddOrRemoveModels(it) }) super.update(monitor, event)
    }

    private fun mayAddOrRemoveModels(file: IFile): Boolean {
        val name = file.name
        if (name == ArqnModelFolders.MODEL_HEADER || name == ArqnModelFolders.ITERATION_HEADER) return true
        if (name.endsWith(".yaml")) return false
        // A removed entry can no longer tell whether it was a folder or what it held.
        if (!file.exists()) return true
        return file.isDirectory && containsHeader(Paths.get(file.path))
    }

    private fun containsHeader(folder: Path): Boolean = Files.walk(folder).use { paths ->
        paths.anyMatch { it.name == ArqnModelFolders.MODEL_HEADER || it.name == ArqnModelFolders.ITERATION_HEADER }
    }

    override fun loadModels(): Iterable<SModel> {
        val sourceRoots = getSourceRoots(SourceRootKinds.SOURCES)
        if (sourceRoots.isEmpty()) {
            LOG.warn("arqn: model root of $module has no source roots, no models loaded")
            return emptyList()
        }
        return sourceRoots.flatMap { root ->
            val vfs = root.absolutePath.fileSystem
            // Closed iterations are not models of their own: the risk overview reads them from their files
            // (format spec §10), so they stay in the background instead of filling the project.
            findDataSources(root.path()).filter { !it.snapshot || it.folder in shownSnapshots }.map { it.withVfs(vfs.getFile(it.folder.toString())) }
        }.mapNotNull { ds ->
            try {
                FACTORY.load(ds)
            } catch (e: Exception) {
                LOG.error("arqn: cannot load ${ds.folder}", e)
                null
            }
        }
    }

    override fun canCreateModels(): Boolean = super.canCreateModels() && getSourceRoots(SourceRootKinds.SOURCES).isNotEmpty()

    override fun canCreateModel(modelName: String): Boolean = canCreateModel(SModelName(modelName))

    override fun canCreateModel(modelName: SModelName): Boolean {
        if (!canCreateModels()) return false
        val folder = defaultSourceRoot().resolve(modelName.longName)
        return isValidModelName(modelName.longName) && !folder.resolve(ArqnModelFolders.MODEL_HEADER).exists()
    }

    override fun createModel(modelName: String): SModel? = createModel(SModelName(modelName))

    override fun createModel(modelName: SModelName): SModel? {
        if (!canCreateModel(modelName)) return null
        val sourceRoot = getSourceRoots(SourceRootKinds.SOURCES).first()
        val folder = sourceRoot.path().resolve(modelName.longName)
        val source = ArqnFolderDataSource(folder, snapshot = false, sourceRoot.absolutePath.fileSystem.getFile(folder.toString()))
        val model = FACTORY.create(source, modelName)
        (model as? EditableSModel)?.setChanged(true)
        (model as? SModelBase)?.setModelRoot(this)
        val owner = module
        if (owner is SModuleBase && model is SModelBase) owner.registerModel(model)
        return model
    }

    private fun defaultSourceRoot(): Path = getSourceRoots(SourceRootKinds.SOURCES).first().path()

    /** The folder new models are created in, whose model folders a new model can import. */
    fun sourceFolder(): Path? = getSourceRoots(SourceRootKinds.SOURCES).firstOrNull()?.path()

    private fun SourceRoot.path(): Path = Paths.get(absolutePath.path)

    companion object {
        const val TYPE = "arqn"

        private val LOG = Logger.getInstance(ArqnModelRoot::class.java)

        /** Closed iterations the risk overview shows right now: loaded as read-only models while shown. */
        private val shownSnapshots: MutableSet<Path> = java.util.concurrent.ConcurrentHashMap.newKeySet()

        /**
         * Shows or hides the closed iteration in [snapshotFolder] as a read-only model of [module], so
         * its elements open in the editor and its diagrams draw. Call in a write action.
         */
        fun showSnapshot(module: org.jetbrains.mps.openapi.module.SModule, snapshotFolder: Path, show: Boolean) {
            val changed = if (show) shownSnapshots.add(snapshotFolder) else shownSnapshots.remove(snapshotFolder)
            if (changed) (module as? jetbrains.mps.project.AbstractModule)?.updateModelsSet()
        }

        /** The factory is used directly by this root; it is deliberately not registered with MPS. */
        val FACTORY = ArqnModelFactory()

        /** Model names are folder names (format spec §2). */
        fun isValidModelName(name: String): Boolean = name.matches(Regex("[A-Za-z0-9._-]+"))

        /** All arqn model folders below [sourceRoot]: live models and their closed iterations. */
        fun findDataSources(sourceRoot: Path): List<ArqnFolderDataSource> {
            if (!sourceRoot.isDirectory()) return emptyList()
            Files.walk(sourceRoot).use { paths ->
                return paths
                    .filter { it.isRegularFile() && !isHidden(sourceRoot, it) }
                    .map { ArqnModelFolders.classify(it) }
                    .toList()
                    .filterNotNull()
                    .distinct()
                    .sortedBy { it.folder }
            }
        }

        private fun isHidden(sourceRoot: Path, file: Path): Boolean =
            sourceRoot.relativize(file).any { it.name.startsWith(".") }
    }
}

class ArqnModelRootFactory : ModelRootFactory {
    override fun create(): ModelRoot {
        // Before any arqn model loads, so editors restored at startup already get computed values.
        arqn.analysis.EditorValues.install()
        arqn.editor.EditorActions.install()
        return ArqnModelRoot()
    }
}
