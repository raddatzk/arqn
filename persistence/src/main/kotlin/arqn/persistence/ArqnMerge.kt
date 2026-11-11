package arqn.persistence

import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import jetbrains.mps.smodel.SModelInternal
import jetbrains.mps.smodel.SNodeId
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeUtil
import java.util.UUID
import kotlin.io.path.name
import kotlin.io.path.readText

/**
 * Merges changes on disk into a model with unsaved changes, element by element (implementation
 * design §5.1). The base of each element is its file text at the last load or save
 * ([ArqnFolderDataSource.baseTexts]):
 *
 * The unit is the file (one element, or several as YAML documents):
 *
 * - changed only on disk → the disk version is taken over,
 * - changed only in MPS → the MPS version is kept,
 * - changed on both sides to the same content → nothing to do,
 * - changed on both sides differently → a conflict the user decides.
 *
 * "Changed" compares canonical text, so a file that differs from its base only in formatting is not
 * a change in MPS. The model header (`arqn.yaml`) is not merged.
 */
object ArqnMerge {

    enum class Resolution { KEEP_MEMORY, TAKE_DISK, AGREED, CONFLICT }

    /**
     * Decides one element. `null` texts mean "no such file / element"; [canonBase] and [canonDisk]
     * are `null` also when that text cannot be read as an element.
     */
    fun decide(rawBase: String?, rawDisk: String?, canonBase: String?, canonDisk: String?, canonMemory: String?): Resolution = when {
        rawDisk == rawBase -> Resolution.KEEP_MEMORY
        canonMemory == canonBase -> Resolution.TAKE_DISK
        rawDisk == null && canonMemory == null -> Resolution.AGREED
        canonDisk != null && canonMemory == canonDisk -> Resolution.AGREED
        else -> Resolution.CONFLICT
    }

    /**
     * One file whose content changed on disk since the last load or save. A file holds one element or
     * several (one per YAML document); it is merged as a whole.
     */
    class Element(
        val stream: String,
        val name: String,
        val resolution: Resolution,
        val baseExists: Boolean,
        /** File text on disk; `null` if the file was deleted. */
        val rawDisk: String?,
        /** The elements as read from disk; empty if deleted or unreadable. */
        val diskRoots: List<SNode>,
        /** Why the disk file cannot be read, if it cannot. */
        val diskError: String?,
        /** Canonical text of the disk version (or the raw text if unreadable), for showing a difference. */
        val diskText: String?,
        /** The file root in MPS, if the file exists there. */
        val memoryFile: SNode?,
        val memoryRoots: List<SNode>,
        val memoryText: String?,
    )

    class Plan(val elements: List<Element>) {
        val conflicts: List<Element> get() = elements.filter { it.resolution == Resolution.CONFLICT }
    }

    /** Compares base, disk and memory of every file. Must run in a read action. */
    fun plan(model: SModel, source: ArqnFolderDataSource): Plan {
        val mapper = NodeMapper()
        val modelId = modelUuid(model)

        val memory = LinkedHashMap<String, ArqnFiles.Unit>()
        for ((unit, stream) in ArqnLayout.streamsFor(ArqnFiles.units(model.rootNodes), mapper)) if (stream != null) memory[stream] = unit
        val disk = source.files()
            .filter { it.name != ArqnModelFolders.MODEL_HEADER }
            .associate { source.streamName(it) to it.readText() }

        val elements = ArrayList<Element>()
        for (stream in (source.baseTexts.keys + disk.keys + memory.keys).toSortedSet()) {
            val rawBase = source.baseTexts[stream]
            val rawDisk = disk[stream]
            if (rawDisk == rawBase) continue

            val canonBase = rawBase?.let { parse(it, modelId, stream, mapper).roots?.let { r -> canonical(r, mapper) } }
            val parsed = rawDisk?.let { parse(it, modelId, stream, mapper) }
            val canonDisk = parsed?.roots?.let { canonical(it, mapper) }
            val memoryUnit = memory[stream]
            val memoryRoots = memoryUnit?.elements ?: emptyList()
            val canonMemory = if (memoryRoots.isEmpty()) null else canonical(memoryRoots, mapper)

            val names = memoryRoots.mapNotNull { it.name }.ifEmpty { parsed?.names ?: emptyList() }
            elements += Element(
                stream = stream,
                name = names.joinToString().ifEmpty { stream },
                resolution = decide(rawBase, rawDisk, canonBase, canonDisk, canonMemory),
                baseExists = rawBase != null,
                rawDisk = rawDisk,
                diskRoots = parsed?.roots ?: emptyList(),
                diskError = parsed?.error,
                diskText = canonDisk ?: rawDisk,
                memoryFile = memoryUnit?.holder,
                memoryRoots = memoryRoots,
                memoryText = canonMemory,
            )
        }
        return Plan(elements)
    }

    /**
     * Applies [plan]; for conflicts, [useDisk] holds the user's choice per file. Must run in a command.
     * Afterwards the model holds the merged state and every file's base is its current disk text, so
     * saving writes exactly the files whose MPS version differs from disk.
     */
    fun apply(model: SModel, source: ArqnFolderDataSource, plan: Plan, useDisk: Map<String, Boolean>) {
        val modelId = modelUuid(model)
        val mapper = NodeMapper()
        for (e in plan.elements) {
            val takeDisk = when (e.resolution) {
                Resolution.TAKE_DISK -> true
                Resolution.CONFLICT -> useDisk[e.stream] == true
                else -> false
            }
            if (takeDisk) takeDiskVersion(model, source, e, modelId, mapper)
            if (e.rawDisk == null) source.baseTexts -= e.stream else source.baseTexts[e.stream] = e.rawDisk
        }
    }

    private fun takeDiskVersion(model: SModel, source: ArqnFolderDataSource, e: Element, modelId: UUID, mapper: NodeMapper) {
        e.memoryFile?.let { model.removeRootNode(it) }
        when {
            e.rawDisk == null -> {
                source.loadedStreams -= e.stream
                source.failedStreams -= e.stream
            }
            e.diskError != null -> {
                // Like a failed load: the elements are missing until the file is fixed, and the file is kept.
                source.loadedStreams -= e.stream
                source.failedStreams += e.stream
            }
            else -> {
                // Read again with the model's node IDs (the parsed copy used throwaway ones), so that the
                // elements get the same IDs they would get when the whole model is loaded.
                val used = HashSet<Long>()
                model.rootNodes.forEach { r -> SNodeUtil.getDescendants(r).forEach { n -> (n.nodeId as? SNodeId.Regular)?.let { used += it.id } } }
                val roots = parse(e.rawDisk, modelId, e.stream, mapper, used).roots ?: return
                val file = mapper.newFile(NodeIds(modelId, "file:${e.stream}", used).id(""))
                roots.forEach { ArqnFiles.addElement(file, it) }
                ArqnFiles.markLoaded(file, e.stream)
                model.addRootNode(file)
                val internal = model as? SModelInternal
                val imported = internal?.importedLanguageIds()?.toMutableSet()
                if (internal != null && imported != null) {
                    SNodeUtil.getDescendants(file).map { it.concept.language }.distinct()
                        .filter { imported.add(it) }
                        .forEach { internal.addLanguage(it) }
                }
                source.loadedStreams += e.stream
                source.failedStreams -= e.stream
            }
        }
    }

    private class Parsed(val roots: List<SNode>?, val names: List<String>, val error: String?)

    private fun parse(text: String, modelId: UUID, stream: String, mapper: NodeMapper, used: MutableSet<Long> = HashSet()): Parsed = try {
        val trees = YamlReader.readAll(text)
        if (trees.isEmpty()) throw LoadProblem("empty file")
        val names = trees.map { ((it as? YMap)?.get("name") as? YScalar)?.value ?: stream }
        Parsed(trees.zip(names).map { (tree, key) -> mapper.fromYaml(tree, NodeIds(modelId, key, used)) }, names, null)
    } catch (e: Exception) {
        Parsed(null, emptyList(), e.message ?: e.toString())
    }

    private fun canonical(roots: List<SNode>, mapper: NodeMapper): String? = try {
        CanonicalYamlWriter.writeAll(roots.map { mapper.toYaml(it) })
    } catch (e: Exception) {
        null
    }

    private fun modelUuid(model: SModel): UUID = UUID.fromString(model.modelId.toString().removePrefix("r:"))
}
