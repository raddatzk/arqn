package arqn.persistence

import org.jetbrains.mps.openapi.language.SAbstractConcept
import org.jetbrains.mps.openapi.model.SNode

/**
 * Where a root's file lives (format spec §2). An existing root keeps the file it was loaded from;
 * only the name of a single-element file follows the element name. A new root goes to its concept's default folder,
 * a singleton to its fixed file name.
 *
 * Folder names follow a convention (kebab-case plural of the concept name, singleton = kebab-case
 * concept name). The few exceptions are listed below until the languages declare their layout
 * themselves (behavior of `IArqnRoot` / `ISingletonRoot`).
 */
object ArqnLayout {
    private val FOLDER_OVERRIDES = mapOf(
        "Component" to "item/components",
        "Data" to "item/data",
        "Function" to "item/functions",
        "Channel" to "item/channels",
        "SystemDiagram" to "diagrams",
        // Methodology data: a methodology has a handful of each, kept together in one file at the model's top.
        "ImpactClass" to "",
        "LikelihoodFactor" to "",
    )
    private val FILE_OVERRIDES = mapOf(
        "IterationResults" to "results.yaml",
    )

    /**
     * The file of every unit (file root), in root order; `null` for a file without elements. A file with
     * one element follows that element's name; a file with several keeps its name.
     */
    fun streamsFor(units: List<ArqnFiles.Unit>, mapper: NodeMapper): Map<ArqnFiles.Unit, String?> {
        val result = LinkedHashMap<ArqnFiles.Unit, String?>()
        for (unit in units) {
            val current = unit.holder.getUserObject(STREAM_KEY) as? String
            result[unit] = when (unit.elements.size) {
                0 -> null
                1 -> streamFor(unit.elements[0], current, mapper)
                else -> {
                    // A file with several elements is named by its file root (renamable in MPS).
                    val dir = current?.substringBeforeLast('/', "") ?: defaultFolder(unit.elements[0].concept)
                    val name = unit.holder.name?.takeIf { it.isNotEmpty() } ?: current?.substringAfterLast('/')?.removeSuffix(".yaml")
                        ?: unit.elements[0].name ?: "unnamed-${unit.holder.nodeId}"
                    if (dir.isEmpty()) "$name.yaml" else "$dir/$name.yaml"
                }
            }
        }
        return result
    }

    fun streamFor(root: SNode, current: String?, mapper: NodeMapper): String {
        val concept = root.concept
        if (mapper.info(concept).isSingleton) return current ?: fixedFileName(concept)
        val fileName = "${root.name ?: "unnamed-${root.nodeId}"}.yaml"
        if (current == null) return defaultFolder(concept).let { if (it.isEmpty()) fileName else "$it/$fileName" }
        val dir = current.substringBeforeLast('/', "")
        return if (dir.isEmpty()) fileName else "$dir/$fileName"
    }

    fun defaultFolder(concept: SAbstractConcept): String = FOLDER_OVERRIDES[concept.name] ?: plural(kebab(concept.name))

    fun fixedFileName(concept: SAbstractConcept): String = FILE_OVERRIDES[concept.name] ?: "${kebab(concept.name)}.yaml"

    fun kebab(name: String): String = name.replace(Regex("([a-z0-9])([A-Z])"), "$1-$2").lowercase()

    fun plural(word: String): String = when {
        word.endsWith("s") || word.endsWith("x") -> word + "es"
        word.endsWith("y") && word.length > 1 && word[word.length - 2] !in "aeiou" -> word.dropLast(1) + "ies"
        else -> word + "s"
    }
}
