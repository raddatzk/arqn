package arqn.assistant

import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path
import kotlin.io.path.exists
import kotlin.io.path.readText
import kotlin.io.path.writeText

/**
 * Something the assistant proposes to add to the model (language design §5c). Accepting it creates
 * [element] in the model, so the analysis never depends on assistant state; rejecting it records the
 * reason in `.assistant/decisions.yaml` (format spec §9), so it is not proposed again.
 *
 * [id] identifies the proposal across runs (`threat:TS.Image.Tampered@LockService`, `risk:TS.BLE.Replay`).
 */
data class Proposal(val id: String, val summary: String, val why: String, val element: YMap) {
    val name: String get() = (element["name"] as YScalar).value
}

/**
 * Computes proposals from the model's own elements and those of the models it imports (templates,
 * methodology, catalogs), as element YAML:
 *
 * - **Template threats.** A threat scenario of an imported model acts on an asset that an element of
 *   the model is tied to: a component that runs on it or is part of it (also through other
 *   components, e.g. a service runs on a cluster that is part of a cloud tenant), or data that is an
 *   instance of it. Proposed: a threat scenario based on the template threat, acting on the element,
 *   with the model's consequences that concern the element or the data it stores or exchanges.
 * - **Component types.** A threat scenario of the model acting on a component type (a child
 *   template): the same proposal for each instance of the type.
 * - **Risk events** work the same way: a risk event acting on a template (`RE.KeyPersonLeaves` on a
 *   development team) is proposed for each instance (`RE.Team.Cloud.KeyPersonLeaves`), with the
 *   template's likelihood and consequences.
 * - **Risks.** A threat scenario or risk event of the model without a risk: one risk for it (not for
 *   a threat on types only, which is a template for its instances).
 *
 * Proposals already covered by an element (a threat based on the same template threat acting on the
 * element, a risk on the scenario) or rejected are left out.
 */
object Proposals {

    fun compute(ownElements: List<YMap>, importedElements: List<YMap>, rejected: Set<String> = emptySet()): List<Proposal> {
        // Components written in place under `parts` count like any other.
        val own = arqn.diagram.Parts.flatten(ownElements)
        val imported = arqn.diagram.Parts.flatten(importedElements)
        val all = own + imported
        val byName = all.mapNotNull { e -> e.str("name")?.let { it to e } }.toMap()
        val ownNames = own.mapNotNull { it.str("name") }.toSet()
        val taken = HashSet(byName.keys)
        val out = ArrayList<Proposal>()

        fun unique(base: String): String {
            if (taken.add(base)) return base
            var i = 2
            while (!taken.add("$base.$i")) i++
            return "$base.$i"
        }

        // What each element is tied to upwards, with the path that explains it.
        fun reached(start: YMap, typesOnly: Boolean = false): Map<String, List<String>> {
            val paths = LinkedHashMap<String, List<String>>()
            val queue = ArrayDeque(listOf(start))
            val pathOf = hashMapOf(start.str("name")!! to emptyList<String>())
            while (queue.isNotEmpty()) {
                val e = queue.removeFirst()
                val name = e.str("name") ?: continue
                val links = when (e.str("kind")) {
                    "Component" -> if (typesOnly) listOfNotNull(e.str("instanceOf")?.let { "is an instance of" to it })
                    else listOfNotNull(e.str("runsOn")?.let { "runs on" to it }, e.str("partOf")?.let { "is part of" to it }, e.str("instanceOf")?.let { "is an instance of" to it })
                    "Data" -> listOfNotNull(e.str("instanceOf")?.let { "is an instance of" to it })
                    else -> emptyList()
                }
                for ((how, target) in links) {
                    if (target in pathOf) continue
                    val path = pathOf.getValue(name) + "$name $how $target"
                    pathOf[target] = path
                    paths[target] = path
                    byName[target]?.let { queue.add(it) }
                }
            }
            return paths
        }

        val items = own.filter { it.str("kind") in setOf("Component", "Data") }
        val templateKinds = setOf("ThreatScenario", "RiskEvent")
        val ownThreats = own.filter { it.str("kind") in templateKinds }
        // Threats of imported templates apply along every tie; the model's own threats on a component
        // type apply to its instances (a child template: several components with the same part).
        val templateThreats = imported.filter { it.str("kind") in templateKinds }.map { it to false } +
            ownThreats.filter { it.str("basedOn") == null }.map { it to true }
        val damages = own.filter { it.str("kind") == "Consequence" }
        val flows = own.filter { it.str("kind") == "Channel" }.flatMap { (it["dataFlows"] as? YList)?.items.orEmpty().mapNotNull { f -> f as? YMap } }

        for (x in items) {
            val xName = x.str("name") ?: continue
            val reachAll = reached(x)
            if (reachAll.isEmpty()) continue
            val reachTypes = reached(x, typesOnly = true)
            for ((t, ownThreat) in templateThreats) {
                val reach = if (ownThreat) reachTypes else reachAll
                val tName = t.str("name") ?: continue
                if (xName in t.names("actsOn")) continue
                val via = t.names("actsOn").firstOrNull { it in reach } ?: continue
                val id = "threat:$tName@$xName"
                if (id in rejected) continue
                if (ownThreats.any { it.str("basedOn") == tName && xName in it.names("actsOn") }) continue
                val related = buildSet {
                    add(xName)
                    addAll(x.names("stores"))
                    flows.filter { it.str("source") == xName || it.str("target") == xName }.forEach { addAll(it.names("transfers")) }
                }
                val ds = damages.filter { d -> (d["concerns"] as? YList)?.items.orEmpty().any { (it as? YMap)?.str("asset") in related } }
                    .mapNotNull { it.str("name") }
                val why = reach.getValue(via).joinToString(", ") + "; $tName acts on $via."
                val kind = t.str("kind")!!
                // TS.Image.Tampered on LockService → TS.LockService.Image.Tampered; RE.KeyPersonLeaves → RE.<x>.KeyPersonLeaves
                val prefix = tName.substringBefore('.', if (kind == "RiskEvent") "RE" else "TS")
                val element = YMap(
                    "kind" to YScalar(kind),
                    "name" to YScalar(unique("$prefix.$xName." + tName.substringAfter('.'))),
                )
                t.str("title")?.let { element.entries["title"] = YScalar("$it — $xName") }
                element.entries["description"] = YScalar("Applies [[$tName]] to [[$xName]]: $why\n", ScalarKind.TEXT)
                element.entries["basedOn"] = YScalar(tName)
                element.entries["actsOn"] = YList(listOf(YScalar(xName)))
                // A risk event is rated directly: the instance starts with the template's likelihood and consequences.
                val consequences = if (kind == "RiskEvent") (t.names("consequences") + ds).distinct() else ds
                if (kind == "RiskEvent") t.str("likelihood")?.let { element.entries["likelihood"] = YScalar(it) }
                if (consequences.isNotEmpty()) element.entries["consequences"] = YList(consequences.map { YScalar(it) })
                out += Proposal(id, "Apply $tName to $xName", why + if (consequences.isEmpty()) " No consequence of the model concerns $xName yet; add one." else "", element)
            }
        }

        // One risk per threat scenario, also for those proposed above — but not for a threat on
        // component types only: that one is a template for the instances, which get the risks.
        val risked = own.filter { it.str("kind") == "Risk" }.mapNotNull { it.str("scenario") }.toSet()
        val types = all.mapNotNull { e -> e.str("instanceOf")?.takeIf { e.str("kind") == "Component" } }.toSet()
        val threats = ownThreats.filter { t -> t.names("actsOn").let { it.isEmpty() || !types.containsAll(it) } }.mapNotNull { it.str("name") } +
            out.filter { it.element.str("kind") in templateKinds }.map { it.name } +
            own.filter { it.str("kind") == "HazardousEvent" }.mapNotNull { it.str("name") }
        for (ts in threats) {
            if (ts in risked) continue
            val id = "risk:$ts"
            if (id in rejected) continue
            val element = YMap("kind" to YScalar("Risk"), "name" to YScalar(unique("R." + ts.substringAfter(".", ts))), "scenario" to YScalar(ts))
            out += Proposal(id, "Risk for $ts", "$ts has no risk yet.", element)
        }
        return out.filter { it.element.str("name") !in ownNames }
    }

    private fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
    private fun YMap.names(key: String) = (this[key] as? YList)?.items?.mapNotNull { (it as? YScalar)?.value }.orEmpty()
}

/** Rejected proposals with their reasons, kept in `.assistant/decisions.yaml` of the model folder (format spec §9). */
object Decisions {
    const val FOLDER = ".assistant"
    const val FILE = "decisions.yaml"

    fun file(modelFolder: Path): Path = modelFolder.resolve(FOLDER).resolve(FILE)

    /** proposal id → reason */
    fun read(modelFolder: Path): Map<String, String> {
        val f = file(modelFolder)
        if (!f.exists()) return emptyMap()
        val root = YamlReader.read(f.readText()) as? YMap ?: return emptyMap()
        return (root["rejected"] as? YList)?.items.orEmpty().mapNotNull { it as? YMap }.mapNotNull { m ->
            val id = (m["proposal"] as? YScalar)?.value ?: return@mapNotNull null
            id to ((m["reason"] as? YScalar)?.value ?: "")
        }.toMap(LinkedHashMap())
    }

    fun reject(modelFolder: Path, proposal: String, reason: String) {
        val all = LinkedHashMap(read(modelFolder))
        all[proposal] = reason
        write(modelFolder, all)
    }

    fun write(modelFolder: Path, rejected: Map<String, String>) {
        val f = file(modelFolder)
        Files.createDirectories(f.parent)
        val list = rejected.entries.sortedBy { it.key }.map { (id, reason) ->
            YMap("proposal" to YScalar(id), "reason" to YScalar(reason))
        }
        f.writeText(CanonicalYamlWriter.write(YMap("rejected" to YList(list as List<YNode>))))
    }
}
