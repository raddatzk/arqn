package arqn.persistence

import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import jetbrains.mps.smodel.ConceptDescendantsCache
import jetbrains.mps.smodel.SNodeId
import jetbrains.mps.smodel.adapter.structure.types.SPrimitiveTypes
import jetbrains.mps.smodel.language.LanguageRegistry
import org.jetbrains.mps.openapi.language.SAbstractConcept
import org.jetbrains.mps.openapi.language.SConcept
import org.jetbrains.mps.openapi.language.SConceptFeature
import org.jetbrains.mps.openapi.language.SContainmentLink
import org.jetbrains.mps.openapi.language.SEnumeration
import org.jetbrains.mps.openapi.language.SEnumerationLiteral
import org.jetbrains.mps.openapi.language.SInterfaceConcept
import org.jetbrains.mps.openapi.language.SLanguage
import org.jetbrains.mps.openapi.language.SNamedElement
import org.jetbrains.mps.openapi.language.SProperty
import org.jetbrains.mps.openapi.language.SReferenceLink
import org.jetbrains.mps.openapi.model.ResolveInfo
import org.jetbrains.mps.openapi.model.SNode
import java.util.UUID

/** A feature of a concept as it appears in a file. */
sealed class Feature(val name: String) {
    class Prop(val property: SProperty) : Feature(property.name)
    class Ref(val link: SReferenceLink) : Feature(link.name)
    class Child(val link: SContainmentLink) : Feature(link.name)
}

/** What the persistence needs to know about a concept, derived from the language structure only. */
class ConceptInfo(val concept: SAbstractConcept) {
    /** Format spec §4: inherited features first, then own references, properties, children. */
    val features: List<Feature> = orderedFeatures(concept)
    val byName: Map<String, Feature> = features.associateBy { it.name }

    /** Format spec §5.4: exactly one reference and nothing else. */
    val isSmartReference: Boolean = !concept.isAbstract && features.size == 1 && features[0] is Feature.Ref

    /** Format spec §5.5: implements `IKeyed`; the first declared reference is the key. */
    val isKeyed: Boolean = implements(concept, Metamodel.IKEYED)
    val key: Feature.Ref? = if (isKeyed) features.filterIsInstance<Feature.Ref>().firstOrNull() else null
    val rest: List<Feature> = features.filter { it !== key }

    val isSingleton: Boolean = implements(concept, Metamodel.ISINGLETON_ROOT)

    /** Stored as one document of a file (format spec §2). */
    val isFileElement: Boolean = implements(concept, Metamodel.IFILE_ELEMENT)

    companion object {
        private fun orderedFeatures(concept: SAbstractConcept): List<Feature> {
            val visited = HashSet<SAbstractConcept>()
            val result = ArrayList<Feature>()
            fun visit(c: SAbstractConcept) {
                if (!visited.add(c)) return
                when (c) {
                    is SConcept -> {
                        c.superConcept?.let { visit(it) }
                        c.superInterfaces.forEach { visit(it) }
                    }
                    is SInterfaceConcept -> c.superInterfaces.forEach { visit(it) }
                }
                c.referenceLinks.filter { it.owner == c && isPersisted(it) }.forEach { result += Feature.Ref(it) }
                c.properties.filter { it.owner == c && isPersisted(it) }.forEach { result += Feature.Prop(it) }
                c.containmentLinks.filter { it.owner == c && isPersisted(it) }.forEach { result += Feature.Child(it) }
            }
            visit(concept)
            return result
        }

        /** Features `jetbrains.mps.lang.core` adds to every node are not content — except `INamedConcept.name`. */
        private fun isPersisted(feature: SConceptFeature): Boolean {
            if (feature.owner.language.qualifiedName != Metamodel.LANG_CORE) return true
            return feature is SProperty && feature.name == "name" && feature.owner.qualifiedName == Metamodel.INAMED_CONCEPT
        }

        fun implements(concept: SAbstractConcept, qualifiedName: String): Boolean {
            val visited = HashSet<SAbstractConcept>()
            fun visit(c: SAbstractConcept): Boolean {
                if (!visited.add(c)) return false
                if (c.qualifiedName == qualifiedName) return true
                return when (c) {
                    is SConcept -> (c.superConcept?.let { visit(it) } ?: false) || c.superInterfaces.any { visit(it) }
                    is SInterfaceConcept -> c.superInterfaces.any { visit(it) }
                    else -> false
                }
            }
            return visit(concept)
        }
    }
}

object Metamodel {
    const val LANG_CORE = "jetbrains.mps.lang.core"
    const val INAMED_CONCEPT = "jetbrains.mps.lang.core.structure.INamedConcept"
    const val IKEYED = "arqn.core.structure.IKeyed"
    const val ISINGLETON_ROOT = "arqn.core.structure.ISingletonRoot"
    const val IFILE_ELEMENT = "arqn.core.structure.IFileElement"
    const val ELEMENT_FILE = "arqn.core.structure.ElementFile"
    const val LANGUAGE_PREFIX = "arqn."
}

class LoadProblem(message: String) : RuntimeException(message)

/**
 * Generic mapping between nodes and the YAML tree (format spec §5). Knows nothing about TARA: every
 * decision comes from the concept structure of the arqn languages.
 */
class NodeMapper {
    private val infos = HashMap<SAbstractConcept, ConceptInfo>()

    fun info(concept: SAbstractConcept): ConceptInfo = infos.getOrPut(concept) { ConceptInfo(concept) }

    /** Concept short names are unique across all arqn languages (format spec §4). */
    private val conceptsByName: Map<String, SConcept> by lazy {
        val result = HashMap<String, SConcept>()
        for (language in arqnLanguages()) {
            for (c in language.concepts) {
                if (c is SConcept && !c.isAbstract) {
                    result.putIfAbsent(c.name, c)?.let { throw LoadProblem("concept name '${c.name}' is not unique: ${it.qualifiedName}, ${c.qualifiedName}") }
                }
            }
        }
        result
    }

    fun arqnLanguages(): List<SLanguage> =
        LanguageRegistry.getInstance().allLanguages.filter { it.qualifiedName.startsWith(Metamodel.LANGUAGE_PREFIX) }

    /** A new, empty file root (see [ArqnFiles]). */
    fun newFile(id: SNodeId): SNode =
        jetbrains.mps.smodel.SNode(conceptsByName[ArqnFiles.FILE_CONCEPT_NAME] ?: throw LoadProblem("arqn.core is not loaded"), id)

    // ---------------------------------------------------------------- node → YAML

    fun toYaml(root: SNode): YMap {
        val map = YMap(linkedMapOf("kind" to YScalar(root.concept.name)))
        writeFeatures(root, info(root.concept).features, map)
        return map
    }

    private fun writeFeatures(node: SNode, features: List<Feature>, map: YMap) {
        for (f in features) featureValue(node, f)?.let { map.entries[f.name] = it }
    }

    private fun featureValue(node: SNode, f: Feature): YNode? = when (f) {
        is Feature.Prop -> node.getProperty(f.property)?.let { propertyScalar(f.property, it) }
        is Feature.Ref -> referenceText(node, f.link)?.let { YScalar(it) }
        is Feature.Child -> {
            val children = node.getChildren(f.link).toList()
            when {
                children.isEmpty() -> null
                f.link.isMultiple -> childrenValue(children, f.link.targetConcept)
                else -> childValue(children[0], f.link.targetConcept)
            }
        }
    }

    private fun childrenValue(children: List<SNode>, target: SAbstractConcept): YNode {
        // A list of keyed children becomes a mapping, unless two of them share a key (format spec §5.5).
        if (info(target).isKeyed && children.all { info(it.concept).isKeyed }) {
            val keys = children.map { keyText(it) }
            if (keys.none { it == null } && keys.toSet().size == keys.size) {
                return YMap(LinkedHashMap(children.associate { keyText(it)!! to keyedValue(it) }))
            }
        }
        return YList(children.map { childValue(it, target) })
    }

    private fun childValue(child: SNode, target: SAbstractConcept): YNode {
        val ci = info(child.concept)
        return when {
            // Only a smart reference that is the single one under [target] can be a bare name; with
            // several (e.g. report blocks that each reference one element) the entry needs its kind.
            ci.isSmartReference && smartReferenceFor(target) == child.concept ->
                YScalar(referenceText(child, (ci.features[0] as Feature.Ref).link) ?: "")
            ci.isKeyed && ci.key != null && keyedFor(target, keyedValue(child)) == child.concept ->
                YMap(linkedMapOf((keyText(child) ?: "") to keyedValue(child)))
            else -> {
                val map = YMap()
                if (child.concept != target && !identifiedByShape(child.concept, target)) map.entries["kind"] = YScalar(child.concept.name)
                writeFeatures(child, ci.features, map)
                map
            }
        }
    }

    private fun keyText(node: SNode): String? = info(node.concept).key?.let { referenceText(node, it.link) }

    /** The value of a keyed entry: inlined if the concept has exactly one further feature. */
    private fun keyedValue(node: SNode): YNode {
        val rest = info(node.concept).rest
        if (rest.size == 1) return featureValue(node, rest[0]) ?: YScalar("")
        val map = YMap()
        writeFeatures(node, rest, map)
        return map
    }

    private fun identifiedByShape(concept: SAbstractConcept, target: SAbstractConcept): Boolean {
        val ci = info(concept)
        return when {
            ci.isSmartReference -> smartReferenceFor(target) == concept
            ci.isKeyed -> keyedFor(target) == concept
            else -> plainFor(target) == concept
        }
    }

    private object SILENT : jetbrains.mps.smodel.SReference.ProblemReporter

    private fun referenceText(node: SNode, link: SReferenceLink): String? {
        val ref = node.getReference(link) ?: return null
        // A reference by name (as arqn loads them) is written as that name without resolving it:
        // resolving goes through the reference scope, which may itself need this conversion.
        if (ref is jetbrains.mps.smodel.DynamicReference) ref.resolveInfo?.let { return it }
        val target = try {
            // Unresolved references are expected (elements outside the model); resolve without logging them.
            if (ref is jetbrains.mps.smodel.SReference) ref.getTargetNode(SILENT) else ref.targetNode
        } catch (e: RuntimeException) {
            null
        }
        target?.name?.let { return it }
        // Unresolved: keep the name as it was written.
        return (ref as? jetbrains.mps.smodel.SReference)?.resolveInfo
    }

    private fun propertyScalar(property: SProperty, raw: String): YScalar {
        val type = property.type
        if (type is SEnumeration) {
            val literal = type.fromString(raw) as? SEnumerationLiteral
            return YScalar(literal?.name ?: raw, ScalarKind.STRING)
        }
        return YScalar(raw, scalarKind(property))
    }

    private fun scalarKind(property: SProperty): ScalarKind {
        val type = property.type
        if (type == SPrimitiveTypes.INTEGER || type == SPrimitiveTypes.BOOLEAN) return ScalarKind.PLAIN
        return when ((type as? SNamedElement)?.name) {
            "text" -> ScalarKind.TEXT
            "date" -> ScalarKind.PLAIN
            else -> ScalarKind.STRING
        }
    }

    // ---------------------------------------------------------------- YAML → node

    /** Builds a root from one file. [rootKey] (name or stream name) seeds deterministic node IDs. */
    fun fromYaml(tree: YNode, ids: NodeIds): SNode {
        val map = tree as? YMap ?: throw LoadProblem("a file must contain a mapping")
        val kind = (map["kind"] as? YScalar)?.value ?: throw LoadProblem("missing 'kind'")
        val concept = conceptsByName[kind] ?: throw LoadProblem("unknown kind '$kind'")
        if (!info(concept).isFileElement) throw LoadProblem("'$kind' is not an element that can be stored in a file")
        val node = jetbrains.mps.smodel.SNode(concept, ids.id(""))
        fill(node, map, "", ids)
        return node
    }

    private fun fill(node: SNode, map: YMap, path: String, ids: NodeIds) {
        val ci = info(node.concept)
        for ((key, value) in map.entries) {
            if (key == "kind") continue
            val f = ci.byName[key] ?: throw LoadProblem("${node.concept.name} has no feature '$key'")
            setFeature(node, f, value, "$path/$key", ids)
        }
    }

    private fun setFeature(node: SNode, f: Feature, value: YNode, path: String, ids: NodeIds) {
        when (f) {
            // null = the enumeration's default, which MPS stores implicitly (unset)
            is Feature.Prop -> propertyRaw(f.property, scalar(value, f.name))?.let { node.setProperty(f.property, it) }
            is Feature.Ref -> node.setReference(f.link, ResolveInfo.of(scalar(value, f.name)))
            is Feature.Child -> {
                val target = f.link.targetConcept
                if (f.link.isMultiple) {
                    val children = when (value) {
                        is YList -> value.items.mapIndexed { i, item -> childFromYaml(item, target, "$path/$i", ids) }
                        is YMap -> {
                            if (!info(target).isKeyed) throw LoadProblem("'${f.name}' must be a list")
                            value.entries.entries.mapIndexed { i, (k, v) -> keyedFromYaml(keyedFor(target) ?: target, k, v, "$path/$i", ids) }
                        }
                        is YScalar -> throw LoadProblem("'${f.name}' must be a list")
                    }
                    children.forEach { node.addChild(f.link, it) }
                } else {
                    node.addChild(f.link, childFromYaml(value, target, "$path/0", ids))
                }
            }
        }
    }

    private fun childFromYaml(value: YNode, target: SAbstractConcept, path: String, ids: NodeIds): SNode = when (value) {
        is YScalar -> {
            val concept = smartReferenceFor(target) ?: throw LoadProblem("a plain name is not allowed for ${target.name}")
            jetbrains.mps.smodel.SNode(concept as SConcept, ids.id(path)).also {
                it.setReference((info(concept).features[0] as Feature.Ref).link, ResolveInfo.of(value.value))
            }
        }
        is YMap -> {
            val explicit = (value["kind"] as? YScalar)?.value
            val keyed = value.entries.values.singleOrNull()?.let { keyedFor(target, it) }
            when {
                explicit != null -> {
                    val concept = conceptsByName[explicit] ?: throw LoadProblem("unknown kind '$explicit'")
                    if (!concept.isSubConceptOf(target)) throw LoadProblem("'$explicit' is not a ${target.name}")
                    jetbrains.mps.smodel.SNode(concept, ids.id(path)).also { fill(it, value, path, ids) }
                }
                keyed != null && value.entries.size == 1 && (target.isAbstract || info(target).isKeyed) -> {
                    val (k, v) = value.entries.entries.first()
                    keyedFromYaml(keyed, k, v, path, ids)
                }
                !target.isAbstract && target is SConcept -> jetbrains.mps.smodel.SNode(target, ids.id(path)).also { fill(it, value, path, ids) }
                plainFor(target) != null -> jetbrains.mps.smodel.SNode(plainFor(target) as SConcept, ids.id(path)).also { fill(it, value, path, ids) }
                else -> throw LoadProblem("cannot tell which ${target.name} this is; add 'kind'")
            }
        }
        is YList -> throw LoadProblem("unexpected list for ${target.name}")
    }

    private fun keyedFromYaml(concept: SAbstractConcept, key: String, value: YNode, path: String, ids: NodeIds): SNode {
        val ci = info(concept)
        val node = jetbrains.mps.smodel.SNode(concept as SConcept, ids.id(path))
        node.setReference(ci.key!!.link, ResolveInfo.of(key))
        if (ci.rest.size == 1) {
            setFeature(node, ci.rest[0], value, "$path/${ci.rest[0].name}", ids)
        } else {
            val map = value as? YMap ?: throw LoadProblem("'$key' must be a mapping")
            for ((k, v) in map.entries) {
                val f = ci.rest.firstOrNull { it.name == k } ?: throw LoadProblem("${concept.name} has no feature '$k'")
                setFeature(node, f, v, "$path/$k", ids)
            }
        }
        return node
    }

    private fun scalar(value: YNode, feature: String): String =
        (value as? YScalar)?.value ?: throw LoadProblem("'$feature' must be a single value")

    private fun propertyRaw(property: SProperty, text: String): String? {
        val type = property.type
        if (type is SEnumeration) {
            val literal = type.literals.firstOrNull { it.name == text }
                ?: throw LoadProblem("'$text' is not a value of ${type.name} (${type.literals.joinToString { it.name ?: "" }})")
            return type.toString(literal)
        }
        return text
    }

    // ---------------------------------------------------------------- shape rules (format spec §5.5)

    private fun candidates(target: SAbstractConcept): List<SConcept> =
        (ConceptDescendantsCache.getInstance().getDescendants(target) + target)
            .filterIsInstance<SConcept>().filter { !it.isAbstract }.distinct()

    /**
     * The unique concrete concept a mapping without `kind` under an abstract [target] stands for, when
     * all others are smart references or keyed (`parts`: a component written in place, or a name).
     */
    fun plainFor(target: SAbstractConcept): SAbstractConcept? =
        if (!target.isAbstract) null else candidates(target).filter { !info(it).isSmartReference && !info(it).isKeyed }.singleOrNull()

    /** The unique concrete smart-reference concept a scalar under [target] stands for. */
    fun smartReferenceFor(target: SAbstractConcept): SAbstractConcept? =
        candidates(target).filter { info(it).isSmartReference }.singleOrNull()

    /**
     * The unique concrete keyed concept a single-key mapping under [target] stands for. If several
     * keyed concepts fit [target] (e.g. `and: [...]` and `C.X: {ET: Day}` in a mitigation tree), the
     * shape of the entry's [value] decides: a list for a list of plain children, a mapping for keyed
     * children or several features, a scalar for a single property or reference.
     */
    fun keyedFor(target: SAbstractConcept, value: YNode? = null): SAbstractConcept? {
        val keyed = candidates(target).filter { info(it).isKeyed }
        if (keyed.size <= 1 || value == null) return keyed.singleOrNull()
        return keyed.filter { fitsKeyedValue(it, value) }.singleOrNull()
    }

    private fun fitsKeyedValue(concept: SAbstractConcept, value: YNode): Boolean {
        val rest = info(concept).rest
        if (rest.size != 1) return value is YMap
        val f = rest[0]
        return when {
            f is Feature.Child && f.link.isMultiple -> when (value) {
                is YList -> !info(f.link.targetConcept).isKeyed
                is YMap -> info(f.link.targetConcept).isKeyed
                is YScalar -> false
            }
            f is Feature.Child -> value !is YList
            else -> value is YScalar
        }
    }
}

/** Deterministic node IDs: model ID + root key + role/index path (format spec §6). */
class NodeIds(private val modelId: UUID, private val rootKey: String, private val used: MutableSet<Long>) {
    fun id(path: String): SNodeId {
        val uuid = UUID.nameUUIDFromBytes("$modelId/$rootKey$path".toByteArray(Charsets.UTF_8))
        val value = (uuid.mostSignificantBits xor uuid.leastSignificantBits) and Long.MAX_VALUE
        if (!used.add(value)) throw LoadProblem("node ID collision at $rootKey$path")
        return SNodeId.Regular(value)
    }
}
