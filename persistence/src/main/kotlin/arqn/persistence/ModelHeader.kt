package arqn.persistence

import org.snakeyaml.engine.v2.api.Load
import org.snakeyaml.engine.v2.api.LoadSettings
import org.snakeyaml.engine.v2.schema.FailsafeSchema
import java.nio.file.Files
import java.nio.file.Path
import java.util.UUID

/** The parts of `arqn.yaml` the persistence itself needs (format spec §3). */
data class ModelHeader(
    val name: String,
    val id: UUID,
    val methodology: String? = null,
    val imports: List<String> = emptyList(),
    /** The architecture model this analysis analyses (items, components, channels, data), if separate. */
    val architecture: String? = null,
    /** A model that is not edited, such as a methodology shipped with arqn (ISO 26262): opened read-only. */
    val readOnly: Boolean = false,
) {
    /** Models whose elements this model references by name: the methodology, the architecture, then the imports. */
    val importedModels: List<String> get() = listOfNotNull(methodology, architecture) + imports

    /** Canonical text of a header, as written for a newly created model. */
    fun toYaml(): String = buildString {
        append("model: $name\nid: $id\n")
        if (readOnly) append("readOnly: true\n")
        methodology?.let { append("methodology: $it\n") }
        architecture?.let { append("architecture: $it\n") }
        if (imports.isNotEmpty()) append("imports:\n" + imports.joinToString("") { "  - $it\n" })
    }

    companion object {
        fun read(file: Path): ModelHeader {
            val map = Yaml.readMap(file)
            val name = map["model"] ?: error("$file: missing 'model'")
            val id = map["id"] ?: error("$file: missing 'id'")
            val imports = when (val value = map["imports"]) {
                null -> emptyList()
                is List<*> -> value.map { it.toString() }
                else -> error("$file: 'imports' must be a list")
            }
            return ModelHeader(name.toString(), UUID.fromString(id.toString()), map["methodology"]?.toString(), imports, map["architecture"]?.toString(),
                map["readOnly"]?.toString() == "true")
        }

        /**
         * Every model [folder]'s model references by name, directly or through its imports (a template
         * that builds on a template, format spec §3): breadth-first, the direct ones first, each once.
         * Imported models are sibling folders; a missing one is listed but not followed.
         */
        fun closure(folder: Path): List<String> {
            val own = read(folder.resolve(ArqnModelFolders.MODEL_HEADER))
            val out = LinkedHashSet<String>()
            val queue = ArrayDeque(own.importedModels)
            while (queue.isNotEmpty()) {
                val name = queue.removeFirst()
                if (name == own.name || !out.add(name)) continue
                val header = folder.resolveSibling(name).resolve(ArqnModelFolders.MODEL_HEADER)
                if (Files.exists(header)) queue.addAll(read(header).importedModels)
            }
            return out.toList()
        }
    }
}

/** YAML 1.2 reading without implicit typing: every scalar stays a string (format spec §7). */
object Yaml {
    private fun loader() = Load(LoadSettings.builder().setSchema(FailsafeSchema()).build())

    fun read(file: Path): Any? = Files.newInputStream(file).use { loader().loadFromInputStream(it) }

    fun readMap(file: Path): Map<*, *> = read(file) as? Map<*, *> ?: error("$file: expected a mapping at top level")
}
