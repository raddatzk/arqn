package arqn.persistence

import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode

/**
 * Every file of an arqn model is one root of concept `ElementFile` (format spec §2); its children
 * are the file's elements, one per YAML document. The file root itself never appears in a file and
 * its editor shows only the elements.
 */
object ArqnFiles {
    const val FILE_CONCEPT_NAME = "ElementFile"
    private const val ELEMENTS = "elements"

    fun isFile(node: SNode): Boolean = node.concept.qualifiedName == Metamodel.ELEMENT_FILE

    /** The elements of a file root, in document order. */
    fun elementsOf(file: SNode): List<SNode> =
        file.concept.containmentLinks.firstOrNull { it.name == ELEMENTS }?.let { file.getChildren(it).toList() }
            ?.filter { !isPlaceholder(it) } ?: emptyList()

    /**
     * An element slot not filled in yet (Enter in a file's editor adds one): its concept is the
     * interface or an abstract concept. It has no kind to write, so it is not written.
     */
    fun isPlaceholder(node: SNode): Boolean {
        val concept = node.concept
        return concept is org.jetbrains.mps.openapi.language.SInterfaceConcept ||
            (concept as? org.jetbrains.mps.openapi.language.SConcept)?.isAbstract == true
    }

    fun addElement(file: SNode, element: SNode) {
        file.addChild(file.concept.containmentLinks.first { it.name == ELEMENTS }, element)
    }

    /**
     * What is stored per root: a file root with its elements, or (from older models or other tools) a
     * root that is itself an element, which is stored as a file of its own.
     */
    class Unit(val holder: SNode, val elements: List<SNode>)

    fun units(roots: Iterable<SNode>): List<Unit> =
        roots.map { if (isFile(it)) Unit(it, elementsOf(it)) else Unit(it, listOf(it)) }

    /** All elements of a model, across its files. */
    fun elements(model: SModel): List<SNode> = units(model.rootNodes).flatMap { it.elements }

    /**
     * Marks a loaded file root with its stream: the virtual folder (`attack-steps/ble/x.yaml` →
     * `attack-steps.ble`, so the project view shows the folders) and its name, the file name without
     * `.yaml`. A file with several elements is shown and stored under that name, so renaming the file
     * root renames the file; a file with one element follows the element's name. Neither is written
     * into the file.
     */
    fun markLoaded(file: SNode, stream: String) {
        file.putUserObject(STREAM_KEY, stream)
        virtualFolder(stream)?.let { file.setProperty(jetbrains.mps.smodel.SNodeUtil.property_BaseConcept_virtualPackage, it) }
        file.setProperty(jetbrains.mps.smodel.SNodeUtil.property_INamedConcept_name, stream.substringAfterLast('/').removeSuffix(".yaml"))
    }

    /** `attack-steps/ble/AS.BLE.Replay.yaml` → `attack-steps.ble`: the project view shows the folders. */
    fun virtualFolder(stream: String): String? = stream.substringBeforeLast('/', "").ifEmpty { null }?.replace('/', '.')
}
