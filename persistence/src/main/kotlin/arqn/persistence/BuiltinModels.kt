package arqn.persistence

import java.nio.file.Files
import java.nio.file.Path
import kotlin.io.path.exists

/**
 * Models arqn ships (language design §5f): the ISO 26262 methodology, fixed by the standard and
 * therefore read-only, and the common risk scale it places its ASILs on. A project gets them when a
 * new model is to build on one that is not there yet; they are copied from the plugin into the
 * model folder like any other model.
 */
object BuiltinModels {
    private const val ROOT = "arqn/builtin/"

    /** model name → its files (relative paths), as the build packed them */
    private val files: Map<String, List<String>> by lazy {
        val index = javaClass.classLoader.getResourceAsStream("${ROOT}index.txt")?.bufferedReader()?.readText().orEmpty()
        index.lines().filter { it.isNotBlank() }.groupBy({ it.substringBefore('/') }, { it.substringAfter('/') })
    }

    /** The shipped models, by name. */
    val names: List<String> get() = files.keys.sorted()

    /** The shipped methodologies (their names start with `Methods.`). */
    val methodologies: List<String> get() = names.filter { it.startsWith("Methods.") }

    /** The text of one file of a shipped model; null if there is none. */
    fun text(model: String, path: String): String? =
        javaClass.classLoader.getResourceAsStream("$ROOT$model/$path")?.use { String(it.readAllBytes(), Charsets.UTF_8) }

    /**
     * Copies [model] and the shipped models it builds on into [sourceFolder] where they are missing;
     * returns the folders created. A model that is there already is left as it is.
     */
    fun install(sourceFolder: Path, model: String): List<Path> {
        val created = ArrayList<Path>()
        fun copy(name: String) {
            val folder = sourceFolder.resolve(name)
            if (folder.resolve(ArqnModelFolders.MODEL_HEADER).exists()) return
            for (path in files[name].orEmpty()) {
                val target = folder.resolve(path)
                Files.createDirectories(target.parent)
                Files.writeString(target, text(name, path) ?: continue)
            }
            created.add(folder)
            // What it builds on (the common risk scale) comes along, if arqn ships that too.
            ModelHeader.read(folder.resolve(ArqnModelFolders.MODEL_HEADER)).importedModels.filter { it in files }.forEach { copy(it) }
        }
        if (model in files) copy(model)
        return created
    }
}
