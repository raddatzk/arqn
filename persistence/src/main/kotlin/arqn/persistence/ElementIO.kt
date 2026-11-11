package arqn.persistence

import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import com.intellij.openapi.diagnostic.Logger
import jetbrains.mps.smodel.DefaultSModel
import org.jetbrains.mps.openapi.language.SLanguage
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeUtil
import java.nio.file.Files
import java.util.UUID
import kotlin.io.path.deleteIfExists
import kotlin.io.path.exists
import kotlin.io.path.name
import kotlin.io.path.readText

/** User object on a root: the stream (relative file path) it was loaded from or last saved to. */
const val STREAM_KEY = "arqn.persistence.stream"

/** Reads every element file of a model folder into roots (implementation design §3). */
class ElementReader(private val source: ArqnFolderDataSource, private val modelId: UUID) {

    fun read(model: DefaultSModel) {
        val mapper = NodeMapper()
        val usedIds = HashSet<Long>()
        val languages = LinkedHashSet<SLanguage>()
        source.loadedStreams.clear()
        source.failedStreams.clear()
        source.baseTexts.clear()
        for (file in source.files()) {
            // Model headers (and their copies inside a snapshot) are not elements.
            if (file.name == ArqnModelFolders.MODEL_HEADER) continue
            val stream = source.streamName(file)
            try {
                val text = file.readText()
                source.baseTexts[stream] = text
                // A file holds one element or several, one per YAML document. It loads completely or not
                // at all, so that a file with one bad document is never rewritten without the others.
                val fileIds = HashSet(usedIds)
                val elements = YamlReader.readAll(text).map { tree ->
                    val rootKey = ((tree as? YMap)?.get("name") as? YScalar)?.value ?: stream
                    mapper.fromYaml(tree, NodeIds(modelId, rootKey, fileIds))
                }
                if (elements.isEmpty()) continue
                // Every file is one root holding its elements (format spec §2).
                val file = mapper.newFile(NodeIds(modelId, "file:$stream", fileIds).id(""))
                elements.forEach { ArqnFiles.addElement(file, it) }
                ArqnFiles.markLoaded(file, stream)
                usedIds += fileIds
                model.addRootNode(file)
                SNodeUtil.getDescendants(file).forEach { languages += it.concept.language }
                source.loadedStreams += stream
            } catch (e: Exception) {
                // The file stays untouched on disk until it is fixed (implementation design §5, rule 4).
                source.failedStreams += stream
                LOG.warn("arqn: cannot load $stream in ${source.folder}: ${e.message}")
            }
        }
        // Files record no language versions: element files are always read with the current languages,
        // so the current version is recorded (otherwise MPS asks to migrate every load).
        languages.forEach { model.addLanguage(it, it.languageVersion) }
        LOG.info("arqn: loaded ${source.loadedStreams.size} elements from ${source.folder}" +
            if (source.failedStreams.isEmpty()) "" else ", ${source.failedStreams.size} failed")
    }

    companion object {
        private val LOG = Logger.getInstance(ElementReader::class.java)
    }
}

/**
 * Writes roots back, touching only files whose canonical text changed (implementation design §5).
 *
 * All-or-nothing: every root is serialized and every target file checked first. If anything is wrong
 * (two elements for one file, a file that failed to load, a file not belonging to the model, an element
 * that cannot be written), nothing is written or deleted, so the files stay at the last saved state.
 */
class ElementWriter(private val source: ArqnFolderDataSource) {

    class Result(val written: List<String>, val deleted: List<String>, val unchanged: Int, val problems: List<String>)

    private class Planned(val holder: SNode, val stream: String, val text: String)

    fun write(roots: List<SNode>): Result {
        val mapper = NodeMapper()
        val problems = ArrayList<String>()
        val planned = ArrayList<Planned>()
        val present = LinkedHashSet<String>()
        for ((unit, stream) in ArqnLayout.streamsFor(ArqnFiles.units(roots), mapper)) {
            // A file without elements is not written; its old file, if any, is deleted below.
            if (stream == null) continue
            val names = unit.elements.joinToString { it.name ?: it.concept.name }
            val fileName = stream.substringAfterLast('/').removeSuffix(".yaml")
            if (!fileName.matches(Regex("[A-Za-z0-9._-]+"))) {
                problems += "'$fileName' is not a valid file name; use letters, digits, '.', '_' or '-' ($names)"
                continue
            }
            if (!present.add(stream)) {
                problems += "two files would be written to $stream ($names)"
                continue
            }
            if (stream in source.failedStreams) {
                problems += "$stream could not be loaded and is not overwritten"
                continue
            }
            if (stream !in source.loadedStreams && source.folder.resolve(stream).exists()) {
                problems += "$stream already exists and does not belong to this model ($names)"
                continue
            }
            try {
                planned += Planned(unit.holder, stream, CanonicalYamlWriter.writeAll(unit.elements.map { mapper.toYaml(it) }))
            } catch (e: Exception) {
                problems += "$stream: ${e.message}"
            }
        }
        if (problems.isNotEmpty()) return Result(emptyList(), emptyList(), 0, problems)

        val written = ArrayList<String>()
        val deleted = ArrayList<String>()
        var unchanged = 0
        for (p in planned) {
            val file = source.folder.resolve(p.stream)
            if (file.exists() && file.readText() == p.text) {
                unchanged++
            } else {
                Files.createDirectories(file.parent)
                Files.writeString(file, p.text)
                written += p.stream
            }
            source.baseTexts[p.stream] = p.text
            p.holder.putUserObject(STREAM_KEY, p.stream)
        }
        // Files of removed or renamed elements; files that failed to load are kept.
        for (stream in source.loadedStreams - present - source.failedStreams) {
            if (source.folder.resolve(stream).deleteIfExists()) deleted += stream
            source.baseTexts -= stream
        }
        source.loadedStreams.clear()
        source.loadedStreams += present
        return Result(written, deleted, unchanged, problems)
    }
}
