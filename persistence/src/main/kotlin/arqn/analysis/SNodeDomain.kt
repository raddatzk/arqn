package arqn.analysis

import arqn.persistence.ArqnFiles
import arqn.persistence.NodeMapper
import jetbrains.mps.smodel.SModelInternal
import org.jetbrains.mps.openapi.model.SModel

/**
 * Builds an [Analysis] from MPS models: the model itself plus the models it imports (methodology,
 * catalogs); a closed iteration has no imports, it contains its own copies. Must run in a read action.
 *
 * Every root is turned into exactly the YAML tree the persistence would write, and read by the same
 * [YamlDomain] the tests use, so there is one reading of the format.
 */
object SNodeDomain {
    /** The analysis of [model], computed with its own methodology only (see [YamlDomain.METHODOLOGY_KINDS]). */
    fun load(model: SModel): Analysis {
        val methodology = (model.source as? arqn.persistence.ArqnFolderDataSource)?.takeIf { !it.snapshot }?.folder
            ?.resolve(arqn.persistence.ArqnModelFolders.MODEL_HEADER)?.takeIf { java.nio.file.Files.exists(it) }
            ?.let { arqn.persistence.ModelHeader.read(it).methodology }
        val snapshot = (model.source as? arqn.persistence.ArqnFolderDataSource)?.snapshot == true
        val mapper = NodeMapper()
        val elements = (listOf(model) + importedModels(model)).flatMap { m ->
            val foreign = m != model && m.name.longName != methodology
            ArqnFiles.units(m.rootNodes).flatMap { unit ->
                // In a snapshot, imports/ holds copies of other models with their own methodology.
                val copiedImport = snapshot && (unit.holder.getUserObject(arqn.persistence.STREAM_KEY) as? String)?.startsWith("imports/") == true
                unit.elements.map { mapper.toYaml(it) }.filter { e ->
                    !((foreign || copiedImport) && (e["kind"] as? arqn.persistence.yaml.YScalar)?.value in YamlDomain.METHODOLOGY_KINDS)
                }
            }
        }
        return YamlDomain.build(elements)
    }

    /** Every element of [model] (and of the models it imports) as the YAML the persistence writes. */
    fun elements(model: SModel, withImports: Boolean): List<arqn.persistence.yaml.YMap> {
        val models = LinkedHashSet<SModel>()
        models += model
        if (withImports) models += importedModels(model)
        val mapper = NodeMapper()
        return models.flatMap { ArqnFiles.elements(it) }.map { mapper.toYaml(it) }
    }

    /**
     * The models whose elements an analysis covers: [model] and the architecture model it analyses
     * (`architecture` in `arqn.yaml`, language design §3a). Call in a read action.
     */
    fun analysedModels(model: SModel): List<SModel> {
        val header = (model.source as? arqn.persistence.ArqnFolderDataSource)?.takeIf { !it.snapshot }?.folder
            ?.resolve(arqn.persistence.ArqnModelFolders.MODEL_HEADER)?.takeIf { java.nio.file.Files.exists(it) }
            ?.let { arqn.persistence.ModelHeader.read(it) }
        val architecture = header?.architecture?.let { name -> importedModels(model).firstOrNull { it.name.longName == name } }
        return listOfNotNull(model, architecture)
    }

    /** The elements of [analysedModels] as the YAML the persistence writes. */
    fun analysedElements(model: SModel): List<arqn.persistence.yaml.YMap> {
        val mapper = NodeMapper()
        return analysedModels(model).flatMap { ArqnFiles.elements(it) }.map { mapper.toYaml(it) }
    }

    /** The models [model] imports (methodology, catalogs), as far as they resolve. */
    fun importedModels(model: SModel): List<SModel> {
        val repository = model.repository ?: return emptyList()
        return (model as? SModelInternal)?.modelImports?.mapNotNull { it.resolve(repository) } ?: emptyList()
    }
}
