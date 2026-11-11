package arqn.persistence

import com.intellij.openapi.diagnostic.Logger
import jetbrains.mps.smodel.SModelId
import org.jetbrains.mps.openapi.model.SModelReference
import org.jetbrains.mps.openapi.persistence.PersistenceFacade
import kotlin.io.path.exists

/**
 * Turns the model names in `arqn.yaml` (`methodology`, `imports`) into MPS model references, so that
 * element names of those models resolve (format spec §3, §6).
 *
 * An imported model is looked up as a sibling folder of the importing model, i.e. in the same source
 * root of the solution; its own `arqn.yaml` supplies the model ID. Models in other source roots or
 * solutions are not found yet. Imports are transitive: a model sees what its imports import, so an
 * item can name the elements of every template level below the one it imports.
 */
object ModelImports {
    private val LOG = Logger.getInstance(ModelImports::class.java)

    /** All models the model references, directly or through its imports (templates on templates). */
    fun resolve(source: ArqnFolderDataSource, header: ModelHeader): List<SModelReference> =
        ModelHeader.closure(source.folder).mapNotNull { name ->
            val headerFile = source.folder.resolveSibling(name).resolve(ArqnModelFolders.MODEL_HEADER)
            if (!headerFile.exists()) {
                LOG.warn("arqn: ${header.name} imports '$name', but there is no model folder $name next to it")
                return@mapNotNull null
            }
            val imported = ModelHeader.read(headerFile)
            if (imported.name != name) LOG.warn("arqn: folder $name holds model '${imported.name}'")
            PersistenceFacade.getInstance().createModelReference(null, SModelId.regular(imported.id), imported.name)
        }
}
