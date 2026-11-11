package arqn.persistence

import com.intellij.openapi.diagnostic.Logger
import jetbrains.mps.extapi.model.GeneratableSModel
import jetbrains.mps.persistence.LazyLoadFacility
import jetbrains.mps.smodel.DefaultSModel
import jetbrains.mps.smodel.DefaultSModelDescriptor
import jetbrains.mps.smodel.SModelHeader
import jetbrains.mps.smodel.SModelId
import jetbrains.mps.smodel.loading.ModelLoadResult
import jetbrains.mps.smodel.loading.ModelLoadingState
import jetbrains.mps.smodel.persistence.def.ModelPersistence
import jetbrains.mps.smodel.persistence.def.ModelReadException
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SModelName
import org.jetbrains.mps.openapi.model.SaveResult
import org.jetbrains.mps.openapi.persistence.DataSource
import org.jetbrains.mps.openapi.persistence.ModelFactory
import org.jetbrains.mps.openapi.persistence.ModelFactoryType
import org.jetbrains.mps.openapi.persistence.ModelLoadException
import org.jetbrains.mps.openapi.persistence.ModelLoadingOption
import org.jetbrains.mps.openapi.persistence.ModelSaveException
import org.jetbrains.mps.openapi.persistence.ModelSaveOption
import org.jetbrains.mps.openapi.persistence.PersistenceFacade
import org.jetbrains.mps.openapi.persistence.UnsupportedDataSourceException
import org.jetbrains.mps.openapi.persistence.datasource.DataSourceType
import java.nio.file.Files
import java.util.UUID
import kotlin.io.path.exists
import kotlin.io.path.name

object ArqnModelFactoryType : ModelFactoryType {
    override fun getFormatTitle(): String = "arqn YAML"
    override fun toString(): String = formatTitle
}

/**
 * Loads, creates and saves arqn models: one folder per model, one YAML file per element. Used by
 * [ArqnModelRoot] directly; deliberately not registered with MPS (implementation design §2).
 */
class ArqnModelFactory : ModelFactory {

    override fun supports(dataSource: DataSource): Boolean = dataSource is ArqnFolderDataSource

    override fun getType(): ModelFactoryType = ArqnModelFactoryType

    @Suppress("OVERRIDE_DEPRECATION")
    override fun getPreferredDataSourceTypes(): List<DataSourceType> = listOf(ArqnDataSourceType)

    override fun load(dataSource: DataSource, vararg options: ModelLoadingOption): SModel {
        val source = dataSource as? ArqnFolderDataSource ?: throw UnsupportedDataSourceException(dataSource)
        val facility = ArqnLoadFacility(this, source)
        val header = try {
            facility.readHeader()
        } catch (e: ModelReadException) {
            throw ModelLoadException("arqn: cannot read model header in ${source.folder}: ${e.message}", emptyList(), e)
        }
        LOG.info("arqn: loading ${header.modelReference} from ${source.folder} (${source.files().size} files)")
        return DefaultSModelDescriptor(facility, header).apply {
            addModelListener(ArqnConflictListener)
            addChangeListener(ArqnRenameListener)
        }
    }

    override fun create(dataSource: DataSource, modelName: SModelName, vararg options: ModelLoadingOption): SModel {
        val source = dataSource as? ArqnFolderDataSource ?: throw UnsupportedDataSourceException(dataSource)
        // The model name is the plain folder name (`Demo`), not the module-qualified name the dialog
        // proposes (`arqn.sandbox.Demo`), which would nest the model under a namespace in the project view.
        val header = sModelHeader(modelName.longName, UUID.randomUUID())
        LOG.info("arqn: creating ${header.modelReference} in ${source.folder}")
        return DefaultSModelDescriptor(ArqnLoadFacility(this, source), header).apply {
            addModelListener(ArqnConflictListener)
            addChangeListener(ArqnRenameListener)
        }
    }

    override fun save(model: SModel, dataSource: DataSource, vararg options: ModelSaveOption?) {
        val source = dataSource as? ArqnFolderDataSource
            ?: throw ModelSaveException("arqn: unsupported data source $dataSource", emptyList())
        // A closed iteration cannot be edited (its data source is read-only), so there is never anything to
        // write. MPS still calls save on it, e.g. when a migration force-saves every model.
        if (source.isReadOnly) return
        val headerFile = source.folder.resolve(ArqnModelFolders.MODEL_HEADER)
        if (!headerFile.exists()) {
            val uuid = UUID.fromString(model.modelId.toString().removePrefix("r:"))
            Files.createDirectories(source.folder)
            Files.writeString(headerFile, ModelHeader(model.name.value, uuid).toYaml())
        }
        val result = ElementWriter(source).write(model.rootNodes.toList())
        if (result.problems.isNotEmpty()) {
            // Nothing was written and the model stays unsaved; MPS only logs a failed save, so tell the user.
            LOG.info("arqn: not saved ${model.reference}: ${result.problems.joinToString("; ")}")
            SaveProblems.report(model.name.value, result.problems)
            clearSaveProblemTrace()
            throw ModelSaveException("arqn: ${model.reference}: " + result.problems.joinToString("; "), emptyList())
        }
        source.streamsWritten()
        LOG.info("arqn: saved ${model.reference}: ${result.written.size} written, ${result.deleted.size} deleted, ${result.unchanged} unchanged")
        SaveProblems.clear(model.name.value)
    }

    companion object {
        private val LOG = Logger.getInstance(ArqnModelFactory::class.java)

        /**
         * MPS attaches the exception of a failed save to the enum constant `SaveResult.SAVE_PROBLEM` and
         * asserts that no trace is attached yet, so from the second refused save in a session on, every
         * refusal also shows an AssertionError in the IDE. Clearing the stale trace before refusing
         * keeps it to the save problem itself.
         */
        private fun clearSaveProblemTrace() {
            runCatching {
                val field = SaveResult::class.java.getDeclaredField("myTrace")
                field.isAccessible = true
                field.set(SaveResult.SAVE_PROBLEM, null)
            }
        }

        fun sModelHeader(name: String, id: UUID): SModelHeader {
            val header = SModelHeader.create(ModelPersistence.LAST_VERSION)
            header.modelReference = PersistenceFacade.getInstance().createModelReference(null, SModelId.regular(id), name)
            // arqn models are analysis content, never generator input.
            header.setOptionalProperty(GeneratableSModel.DO_NOT_GENERATE, "true")
            return header
        }

        /** Snapshot model ID, derived from live model ID and iteration name (implementation design §6). */
        fun snapshotId(liveId: UUID, iteration: String): UUID =
            UUID.nameUUIDFromBytes("$liveId/$iteration".toByteArray(Charsets.UTF_8))
    }
}

class ArqnLoadFacility(factory: ArqnModelFactory, private val source: ArqnFolderDataSource) :
    LazyLoadFacility(factory, source, true) {

    override fun readHeader(): SModelHeader = try {
        if (source.snapshot) {
            // <model>/iterations/<I>/ → the live header two levels up supplies name and ID.
            val live = ModelHeader.read(source.folder.parent.parent.resolve(ArqnModelFolders.MODEL_HEADER))
            val iteration = source.folder.name
            ArqnModelFactory.sModelHeader("${live.name}@$iteration", ArqnModelFactory.snapshotId(live.id, iteration))
        } else {
            val header = ModelHeader.read(source.folder.resolve(ArqnModelFolders.MODEL_HEADER))
            ArqnModelFactory.sModelHeader(header.name, header.id)
        }
    } catch (e: Exception) {
        throw ModelReadException(e.message ?: e.toString(), e)
    }

    override fun readModel(header: SModelHeader, state: ModelLoadingState): ModelLoadResult {
        val reference = header.modelReference!!
        val model = DefaultSModel(reference, header)
        ElementReader(source, UUID.fromString(reference.modelId.toString().removePrefix("r:"))).read(model)
        // A snapshot is self-contained (its methodology and imports are copied into it); a live model
        // references its methodology and imports by name (format spec §3, §6).
        if (!source.snapshot) {
            val live = ModelHeader.read(source.folder.resolve(ArqnModelFolders.MODEL_HEADER))
            ModelImports.resolve(source, live).forEach { model.addModelImport(jetbrains.mps.smodel.SModel.ImportElement(it)) }
        }
        return ModelLoadResult(model, ModelLoadingState.FULLY_LOADED)
    }

    // The default hash expects a single stream; an arqn model is a folder.
    override fun getModelHash(): String? = null
}
