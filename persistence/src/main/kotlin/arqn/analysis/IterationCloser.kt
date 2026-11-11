package arqn.analysis

import arqn.persistence.ArqnModelFolders
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path
import java.time.LocalDate
import kotlin.io.path.exists
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.readText
import kotlin.io.path.relativeTo
import kotlin.io.path.writeText

/**
 * Closes the open iteration of a live model (persistence format §10.2), on files only:
 *
 * 1. copies every element file to `iterations/<I>/model/`, the methodology to `methodology/` and every
 *    further import to `imports/<Model>/` (without their `arqn.yaml` headers),
 * 2. writes `iteration.yaml` and the frozen `results.yaml`, computed from the copies,
 * 3. opens the next iteration in `arqn.yaml`.
 *
 * The caller makes sure every model involved is saved. If anything fails before the header is
 * updated, the snapshot folder is removed again.
 */
object IterationCloser {

    class Closing(
        val closedBy: String?,
        val date: LocalDate,
        val tool: String,
        val nextName: String,
        val nextTitle: String?,
    )

    class Closed(val name: String, val folder: Path, val results: Results)

    /** The open iteration in `arqn.yaml`: name and title (`null` if not set). */
    fun openIteration(liveFolder: Path): Pair<String, String?>? {
        val header = readHeaderTree(liveFolder)
        val iteration = header["iteration"] as? YMap ?: return null
        val name = (iteration["name"] as? YScalar)?.value ?: return null
        return name to (iteration["title"] as? YScalar)?.value
    }

    /** `I2` → `I3`; a name without a trailing number gets `2`. */
    fun nextName(name: String): String {
        val digits = name.takeLastWhile { it.isDigit() }
        return if (digits.isEmpty()) "${name}2" else name.dropLast(digits.length) + (digits.toBigInteger() + 1.toBigInteger())
    }

    fun close(liveFolder: Path, closing: Closing): Closed {
        val header = ModelHeader.read(liveFolder.resolve(ArqnModelFolders.MODEL_HEADER))
        val (name, title) = openIteration(liveFolder) ?: error("arqn.yaml names no open iteration")
        require(name.matches(NAME)) { "iteration name '$name' is not a valid folder name" }
        require(closing.nextName.matches(NAME)) { "'${closing.nextName}' is not a valid iteration name" }
        val snapshot = liveFolder.resolve(ArqnModelFolders.ITERATIONS_FOLDER).resolve(name)
        require(!snapshot.exists()) { "iteration $name is already closed (${liveFolder.relativize(snapshot)} exists)" }
        require(!liveFolder.resolve(ArqnModelFolders.ITERATIONS_FOLDER).resolve(closing.nextName).exists()) {
            "iteration ${closing.nextName} already exists"
        }
        // Every model the item sees, also the templates its templates build on.
        val imported = ModelHeader.closure(liveFolder).associateWith { liveFolder.resolveSibling(it) }
        imported.forEach { (model, folder) ->
            require(folder.resolve(ArqnModelFolders.MODEL_HEADER).exists()) { "imported model $model not found at $folder" }
        }

        try {
            copyElements(liveFolder, snapshot.resolve("model"), skipIterations = true)
            header.methodology?.let { copyElements(imported.getValue(it), snapshot.resolve("methodology"), skipIterations = true) }
            imported.keys.filter { it != header.methodology }.forEach {
                copyElements(imported.getValue(it), snapshot.resolve("imports").resolve(it), skipIterations = true)
            }

            val iteration = YMap("kind" to YScalar("Iteration"))
            title?.let { iteration.entries["title"] = YScalar(it) }
            iteration.entries["model"] = YScalar(header.name)
            iteration.entries["closed"] = YScalar(closing.date.toString(), ScalarKind.PLAIN)
            closing.closedBy?.takeIf { it.isNotBlank() }?.let { iteration.entries["closedBy"] = YScalar(it) }
            iteration.entries["tool"] = YScalar(closing.tool)
            snapshot.resolve(ArqnModelFolders.ITERATION_HEADER).writeText(CanonicalYamlWriter.write(iteration))

            // Computed from the copies, so the frozen values describe exactly the snapshot's content.
            val results = Calculator(YamlDomain.load(snapshot, snapshot = true)).compute()
            snapshot.resolve(RESULTS).writeText(CanonicalYamlWriter.write(YamlDomain.resultsYaml(results)))

            markGenerated(liveFolder)
            openNext(liveFolder, closing.nextName, closing.nextTitle)
            return Closed(name, snapshot, results)
        } catch (e: Exception) {
            if (snapshot.exists()) snapshot.toFile().deleteRecursively()
            throw e
        }
    }

    private val NAME = Regex("[A-Za-z0-9._-]+")
    private const val RESULTS = "results.yaml"

    /** Element files of a model folder (not its header, not `iterations/`, not hidden folders). */
    private fun copyElements(from: Path, to: Path, skipIterations: Boolean) {
        Files.walk(from).use { paths ->
            paths.filter { it.isRegularFile() && it.extension == "yaml" && it.name != ArqnModelFolders.MODEL_HEADER }
                .filter { file ->
                    val first = file.relativeTo(from).getName(0).toString()
                    !first.startsWith(".") && !(skipIterations && first == ArqnModelFolders.ITERATIONS_FOLDER)
                }
                .forEach { file ->
                    val target = to.resolve(file.relativeTo(from).toString())
                    Files.createDirectories(target.parent)
                    Files.copy(file, target)
                }
        }
    }

    private fun readHeaderTree(liveFolder: Path): YMap =
        YamlReader.read(liveFolder.resolve(ArqnModelFolders.MODEL_HEADER).readText(), keepStyle = true) as? YMap
            ?: error("arqn.yaml is not a mapping")

    private fun openNext(liveFolder: Path, name: String, title: String?) {
        val header = readHeaderTree(liveFolder)
        val iteration = YMap("name" to YScalar(name))
        title?.takeIf { it.isNotBlank() }?.let { iteration.entries["title"] = YScalar(it) }
        header.entries["iteration"] = iteration
        liveFolder.resolve(ArqnModelFolders.MODEL_HEADER).writeText(CanonicalYamlWriter.write(header))
    }

    /** Snapshots are generated copies; code review collapses them (format §10.5). */
    private fun markGenerated(liveFolder: Path) {
        val attributes = liveFolder.resolve(".gitattributes")
        val line = "${ArqnModelFolders.ITERATIONS_FOLDER}/** linguist-generated"
        val text = if (attributes.exists()) attributes.readText() else ""
        if (text.lines().any { it.trim() == line }) return
        attributes.writeText(text + (if (text.isEmpty() || text.endsWith("\n")) "" else "\n") + line + "\n")
    }
}
