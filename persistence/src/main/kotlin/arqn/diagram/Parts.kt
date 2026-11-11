package arqn.diagram

import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar

/**
 * Component hierarchies as written (language design §3): a component lists its `parts`, each either a
 * component written in place (a mapping, which may have parts again) or the name of a component that
 * has its own file (embedded). [flatten] turns that into one element per component with `partOf`
 * filled in, which is what diagrams, reports and the assistant work with.
 */
object Parts {

    fun flatten(elements: List<YMap>): List<YMap> {
        val out = ArrayList<YMap>()
        val embeddedIn = HashMap<String, String>()
        fun visit(e: YMap, parent: String?) {
            val entries = LinkedHashMap<String, arqn.persistence.yaml.YNode>()
            entries["kind"] = e["kind"] ?: YScalar("Component")
            entries.putAll(e.entries)
            if (parent != null && entries["partOf"] == null) entries["partOf"] = YScalar(parent)
            // Parts written in place become elements of their own; the parent keeps their names, so
            // flattening again changes nothing.
            (e["parts"] as? YList)?.let { parts ->
                entries["parts"] = YList(parts.items.map { p -> (p as? YMap)?.let { m -> m["name"] as? YScalar ?: YScalar("") } ?: p })
            }
            out += YMap(entries)
            val name = (e["name"] as? YScalar)?.value ?: return
            for (part in (e["parts"] as? YList)?.items.orEmpty()) when (part) {
                is YScalar -> embeddedIn.putIfAbsent(part.value, name)
                is YMap -> visit(part, name)
                else -> Unit
            }
        }
        elements.forEach { visit(it, null) }
        return out.map { e ->
            val name = (e["name"] as? YScalar)?.value
            val parent = name?.let { embeddedIn[it] }
            if (parent == null || e["kind"] != YScalar("Component") || e["partOf"] != null) e
            else YMap(LinkedHashMap(e.entries).apply { put("partOf", YScalar(parent)) })
        }
    }

    /**
     * The type of every component of [elements] (flattened or not): its own, otherwise that of the
     * component it is an instance of, otherwise that of the component it is part of (language design §3).
     * So only the top of a tree needs a type; a part is what its parent is unless it says otherwise.
     */
    fun types(elements: List<YMap>): Map<String, String?> {
        fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
        val components = flatten(elements).filter { it.str("kind") == "Component" }.mapNotNull { e -> e.str("name")?.let { it to e } }.toMap()
        val out = HashMap<String, String?>()
        fun typeOf(name: String, seen: Set<String>): String? {
            if (name in out) return out[name]
            val e = components[name] ?: return null
            if (name in seen) return null
            val type = e.str("type")
                ?: e.str("instanceOf")?.let { typeOf(it, seen + name) }
                ?: e.str("partOf")?.let { typeOf(it, seen + name) }
            out[name] = type
            return type
        }
        components.keys.forEach { typeOf(it, emptySet()) }
        return out
    }

    /**
     * Where software runs because of where it sits in the tree (language design §3): software without
     * `runsOn` that is part of a component that is not software — firmware in a device, a service in
     * a cluster — runs on that component. Name → host. Software that is part of software runs where
     * that one runs, which the diagrams follow themselves.
     */
    fun hosts(elements: List<YMap>): Map<String, String> {
        fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
        val layers = elements.filter { it.str("kind") == "ComponentTypes" }
            .flatMap { (it["types"] as? YList)?.items.orEmpty().mapNotNull { t -> t as? YMap } }
            .mapNotNull { t -> t.str("name")?.let { it to t.str("layer") } }.toMap()
        val types = types(elements)
        fun software(name: String?) = name != null && layers[types[name]] == "Application"
        return flatten(elements).filter { it.str("kind") == "Component" && it.str("runsOn") == null }
            .mapNotNull { e ->
                val name = e.str("name") ?: return@mapNotNull null
                val parent = e.str("partOf") ?: return@mapNotNull null
                if (software(name) && !software(parent)) name to parent else null
            }.toMap()
    }

    /** Every element name of [elements], components written in place included. */
    fun names(elements: List<YMap>): Set<String> = flatten(elements).mapNotNull { (it["name"] as? YScalar)?.value }.toSet()
}
