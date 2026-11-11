package arqn.analysis

import arqn.diagram.Parts
import arqn.persistence.ArqnModelFolders
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path
import kotlin.io.path.exists
import kotlin.io.path.isDirectory
import kotlin.io.path.name
import kotlin.io.path.readText

/**
 * The iterations of an analysis side by side (format spec §10): the open one in the live model and
 * the closed ones in `iterations/`, each as the elements it analysed — the model's own and the
 * architecture's, as they were — and its results; the risks with their treatment; and what changed
 * from one iteration to another, matched by name.
 */
object Iterations {

    /** One iteration: [open] is the live model's; a closed one has its closing date and who closed it. */
    data class Info(val name: String, val title: String?, val open: Boolean, val closed: String? = null, val closedBy: String? = null) {
        val label: String get() = name + (title?.let { " — $it" } ?: "") + when {
            open -> " (open)"
            else -> listOfNotNull(closed, closedBy?.let { "by $it" }).joinToString(" ", prefix = " (closed ", postfix = ")")
        }
    }

    /** An iteration's content: the analysed elements (the model's and the architecture's) and the results. */
    class State(val info: Info, val elements: List<YMap>, val results: Results, val architecture: Set<String> = emptySet()) {
        /** The element's YAML if it is a whole element of a file (not a part written in place), else null. */
        fun topLevel(name: String): YMap? = elements.firstOrNull { it.str("name") == name }
        val flat: List<YMap> = Parts.flatten(elements)
        val byName: Map<String, YMap> = flat.mapNotNull { e -> e.str("name")?.let { it to e } }.toMap()
    }

    /** The open iteration (from `arqn.yaml`) and the closed ones, oldest first, newest last. */
    fun list(liveFolder: Path): List<Info> {
        val closed = liveFolder.resolve(ArqnModelFolders.ITERATIONS_FOLDER).takeIf { it.isDirectory() }?.let { dir ->
            Files.list(dir).use { s -> s.filter { it.resolve(ArqnModelFolders.ITERATION_HEADER).exists() }.toList() }
        }.orEmpty().map { folder ->
            val y = YamlReader.read(folder.resolve(ArqnModelFolders.ITERATION_HEADER).readText()) as? YMap ?: YMap()
            Info(folder.name, y.str("title"), open = false, closed = y.str("closed"), closedBy = y.str("closedBy"))
        }.sortedWith(compareBy<Info>({ it.closed ?: "" }, { it.name }))
        val open = IterationCloser.openIteration(liveFolder)?.let { (n, t) -> Info(n, t, open = true) }
        return closed + listOfNotNull(open)
    }

    /** A closed iteration from its snapshot: its own elements, the architecture's copy, and its results. */
    fun closed(liveFolder: Path, info: Info): State {
        val snapshot = liveFolder.resolve(ArqnModelFolders.ITERATIONS_FOLDER).resolve(info.name)
        val architecture = ModelHeader.read(liveFolder.resolve(ArqnModelFolders.MODEL_HEADER)).architecture
        val own = Register.ownElements(snapshot.resolve("model"))
        val arch = architecture?.let { snapshot.resolve("imports").resolve(it) }?.takeIf { it.exists() }?.let { Register.ownElements(it) }.orEmpty()
        val computed = Calculator(YamlDomain.load(snapshot, snapshot = true)).compute()
        return State(info, own + arch, frozen(snapshot, computed), Parts.flatten(arch).mapNotNull { it.str("name") }.toSet())
    }

    /**
     * The results of a closed iteration: the risks' feasibility, impact and level as frozen in
     * `results.yaml` when it was closed, everything else recomputed from the snapshot.
     */
    private fun frozen(snapshot: Path, computed: Results): Results {
        val file = snapshot.resolve("results.yaml").takeIf { it.exists() } ?: return computed
        val risks = ((YamlReader.read(file.readText()) as? YMap)?.get("risks") as? YMap)?.entries.orEmpty()
        if (risks.isEmpty()) return computed
        val merged = computed.risks.toMutableMap()
        for ((name, value) in risks) {
            val r = value as? YMap ?: continue
            val level = r.str("level")?.toIntOrNull()
            val now = computed.risks[name]
            merged[name] = RiskResult(r.str("feasibility"), r.str("impact"), level, now?.levelName?.takeIf { now.level == level })
        }
        return computed.copyWithRisks(merged)
    }

    // ------------------------------------------------------------ approvals and corrections (format spec §10.3, §10.4)

    data class Approval(val role: String, val by: String, val date: String, val comment: String?)

    /** Who has to approve, who did, and whether it holds (an approval before the latest correction does not). */
    data class ApprovalStatus(val required: List<String>, val valid: List<Approval>, val outdated: List<Approval>) {
        val missing: List<String> get() = required.filter { r -> valid.none { it.role == r } }
        val text: String get() = when {
            missing.isEmpty() -> "approved"
            outdated.any { it.role in missing } -> "re-approval needed: ${missing.joinToString()}"
            else -> "approval pending: ${missing.joinToString()}"
        }
    }

    private fun snapshot(liveFolder: Path, iteration: String) = liveFolder.resolve(ArqnModelFolders.ITERATIONS_FOLDER).resolve(iteration)
    private fun header(snapshot: Path) = YamlReader.read(snapshot.resolve(ArqnModelFolders.ITERATION_HEADER).readText()) as? YMap ?: YMap()

    /** The roles the iteration's own methodology copy requires for closing, and its approvals. */
    fun approvalStatus(liveFolder: Path, iteration: String): ApprovalStatus {
        val snapshot = snapshot(liveFolder, iteration)
        val required = Register.ownElements(snapshot.resolve("methodology")).filter { it.str("kind") == "Roles" }
            .flatMap { (it["roles"] as? YList)?.items.orEmpty().mapNotNull { r -> r as? YMap } }
            .filter { it.str("requiredForClosing") == "true" }.mapNotNull { it.str("name") }
        val h = header(snapshot)
        val approvals = (h["approvals"] as? YList)?.items.orEmpty().mapNotNull { it as? YMap }.mapNotNull { a ->
            Approval(a.str("role") ?: return@mapNotNull null, a.str("by") ?: "", a.str("date") ?: "", a.str("comment"))
        }
        val corrected = (h["corrections"] as? YList)?.items.orEmpty().mapNotNull { (it as? YMap)?.str("date") }.maxOrNull()
        val (valid, outdated) = approvals.partition { corrected == null || it.date >= corrected }
        return ApprovalStatus(required, valid, outdated)
    }

    /** Records an approval of a closed iteration in its `iteration.yaml`. */
    fun approve(liveFolder: Path, iteration: String, approval: Approval) {
        val snapshot = snapshot(liveFolder, iteration)
        val h = header(snapshot)
        val list = ((h["approvals"] as? YList)?.items.orEmpty()).toMutableList()
        val entry = YMap("role" to YScalar(approval.role), "by" to YScalar(approval.by), "date" to YScalar(approval.date, arqn.persistence.yaml.ScalarKind.PLAIN))
        approval.comment?.takeIf { it.isNotBlank() }?.let { entry.entries["comment"] = YScalar(it, arqn.persistence.yaml.ScalarKind.TEXT) }
        list += entry
        h.entries["approvals"] = YList(list)
        Files.writeString(snapshot.resolve(ArqnModelFolders.ITERATION_HEADER), CanonicalYamlWriter.write(h))
    }

    /**
     * True if the snapshot's files no longer give its frozen risk results (feasibility, impact,
     * level): it was corrected by hand and needs [correct]. Other computed values are not compared,
     * so a newer tool's additions to `results.yaml` do not count as a change.
     */
    fun outdated(liveFolder: Path, iteration: String): Boolean {
        val snapshot = snapshot(liveFolder, iteration)
        val file = snapshot.resolve("results.yaml").takeIf { it.exists() } ?: return false
        val frozen = ((YamlReader.read(file.readText()) as? YMap)?.get("risks") as? YMap)?.entries.orEmpty()
        val now = Calculator(YamlDomain.load(snapshot, snapshot = true)).compute().risks
        // A risk that cannot be recomputed (its scenario is missing from the snapshot) is not compared.
        if (now.any { (name, c) -> c?.level != null && name !in frozen }) return true
        return frozen.any { (name, v) ->
            val r = v as? YMap
            val c = now[name]?.takeIf { it.level != null } ?: return@any false
            r?.str("feasibility") != c.feasibility || r?.str("impact") != c.impact || r?.str("level")?.toIntOrNull() != c.level
        }
    }

    /** After the snapshot's files were corrected: recomputes `results.yaml` and records the correction with its [reason]. */
    fun correct(liveFolder: Path, iteration: String, date: String, reason: String) {
        val snapshot = snapshot(liveFolder, iteration)
        val results = Calculator(YamlDomain.load(snapshot, snapshot = true)).compute()
        Files.writeString(snapshot.resolve("results.yaml"), CanonicalYamlWriter.write(YamlDomain.resultsYaml(results)))
        val h = header(snapshot)
        val list = ((h["corrections"] as? YList)?.items.orEmpty()).toMutableList()
        list += YMap("date" to YScalar(date, arqn.persistence.yaml.ScalarKind.PLAIN), "reason" to YScalar(reason, arqn.persistence.yaml.ScalarKind.TEXT))
        h.entries["corrections"] = YList(list)
        Files.writeString(snapshot.resolve(ArqnModelFolders.ITERATION_HEADER), CanonicalYamlWriter.write(h))
    }

    /** The file of a closed iteration that holds the element [name], with the line of its name (0-based). */
    fun fileOf(liveFolder: Path, iteration: String, name: String): Pair<Path, Int>? {
        val line = Regex("^\\s*(- )?name: ${Regex.escape(name)}\\s*$")
        return Files.walk(snapshot(liveFolder, iteration)).use { s ->
            s.filter { it.toString().endsWith(".yaml") }.sorted().toList()
        }.firstNotNullOfOrNull { f -> f.readText().lines().indexOfFirst { line.matches(it) }.takeIf { it >= 0 }?.let { f to it } }
    }

    // ------------------------------------------------------------ the risks of an iteration

    /** A risk as the overview lists it. */
    data class RiskRow(
        val risk: String,
        val scenario: String?,
        val scenarioTitle: String?,
        val result: RiskResult?,
        val target: RiskResult?,
        val levelText: String,
        val targetText: String?,
        val decision: String?,
        val rationale: String?,
        /** goals and claims that cover the risk */
        val coveredBy: List<String>,
        val warnings: List<String>,
    )

    fun rows(state: State): List<RiskRow> {
        val r = state.results
        val covers = state.flat.filter { it.str("kind") in setOf("Goal", "Claim") }.flatMap { g -> g.names("risks").map { it to g.str("name")!! } }
            .groupBy({ it.first }, { it.second })
        return state.flat.filter { it.str("kind") == "Risk" }.mapNotNull { e ->
            val name = e.str("name") ?: return@mapNotNull null
            val scenario = e.str("scenario")
            val treatment = e["treatment"] as? YMap
            val now = r.risks[name]
            val target = r.target?.risks?.get(name)
            RiskRow(
                name, scenario, scenario?.let { state.byName[it]?.str("title") }, now, target,
                r.levelText(now), target?.takeIf { it != now }?.let { r.target!!.levelText(it) },
                treatment?.str("decision"), treatment?.str("rationale"), covers[name].orEmpty(), r.warnings[name].orEmpty(),
            )
        }.sortedWith(compareByDescending<RiskRow> { it.result?.level ?: 0 }.thenBy { it.risk })
    }

    // ------------------------------------------------------------ what changed

    enum class Change { ADDED, REMOVED, CHANGED }

    /** An element that is new, gone or different in [to] compared with [from]; [keys] are the changed fields. */
    data class ElementChange(val kind: String, val name: String, val change: Change, val keys: List<String>, val affectedRisks: List<String>)

    /** How a risk differs: its level and its decision before and after (null = not there). */
    data class RiskChange(val risk: String, val change: Change, val levelBefore: String?, val levelAfter: String?, val decisionBefore: String?, val decisionAfter: String?) {
        val text: String get() = when (change) {
            Change.ADDED -> "new"
            Change.REMOVED -> "removed"
            Change.CHANGED -> listOfNotNull(
                if (levelBefore != levelAfter) "level ${levelBefore ?: "–"} → ${levelAfter ?: "–"}" else null,
                if (decisionBefore != decisionAfter) "${decisionBefore ?: "–"} → ${decisionAfter ?: "–"}" else null,
            ).joinToString(", ")
        }
    }

    class Diff(val risks: Map<String, RiskChange>, val elements: List<ElementChange>) {
        /** The changes of the item: components, channels, data and functions. */
        val item: List<ElementChange> get() = elements.filter { it.kind in ITEM }
        fun itemSummary(): String? = item.takeIf { it.isNotEmpty() }?.groupBy { it.change }?.let { g ->
            listOfNotNull(
                g[Change.ADDED]?.let { "${it.size} added" }, g[Change.CHANGED]?.let { "${it.size} changed" }, g[Change.REMOVED]?.let { "${it.size} removed" },
            ).joinToString(", ")
        }
    }

    private val ITEM = setOf("Component", "Channel", "Data", "Function")

    /** What changed from [from] to [to], matched by name (a rename is removed + added). */
    fun diff(from: State, to: State): Diff {
        val before = from.byName
        val after = to.byName
        val elements = ArrayList<ElementChange>()
        for (name in (before.keys + after.keys).sorted()) {
            val b = before[name]
            val a = after[name]
            val kind = (a ?: b)!!.str("kind") ?: continue
            if (kind == "Risk") continue
            val affected = affectedRisks(name, if (a != null) to else from)
            when {
                b == null -> elements += ElementChange(kind, name, Change.ADDED, emptyList(), affected)
                a == null -> elements += ElementChange(kind, name, Change.REMOVED, emptyList(), affected)
                else -> {
                    val keys = (a.entries.keys + b.entries.keys).filter { k -> text(a[k]) != text(b[k]) }
                    if (keys.isNotEmpty()) elements += ElementChange(kind, name, Change.CHANGED, keys, affected)
                }
            }
        }
        val risksBefore = rows(from).associateBy { it.risk }
        val risksAfter = rows(to).associateBy { it.risk }
        val risks = (risksBefore.keys + risksAfter.keys).mapNotNull { n ->
            val b = risksBefore[n]
            val a = risksAfter[n]
            val change = when {
                b == null -> Change.ADDED
                a == null -> Change.REMOVED
                b.levelText != a.levelText || b.decision != a.decision -> Change.CHANGED
                else -> return@mapNotNull null
            }
            n to RiskChange(n, change, b?.levelText, a?.levelText, b?.decision, a?.decision)
        }.toMap()
        return Diff(risks, elements.sortedWith(compareBy({ if (it.kind in ITEM) 0 else 1 }, { it.kind }, { it.name })))
    }

    /** The risks whose scenario acts on [element] or has a consequence that concerns it. */
    private fun affectedRisks(element: String, state: State): List<String> {
        val consequences = state.flat.filter { c ->
            c.str("kind") == "Consequence" && (c["concerns"] as? YList)?.items.orEmpty().any { (it as? YMap)?.str("asset") == element }
        }.mapNotNull { it.str("name") }.toSet()
        val scenarios = state.flat.filter { t -> element in t.names("actsOn") || t.names("consequences").any { it in consequences } }
            .mapNotNull { it.str("name") }.toSet()
        return state.flat.filter { it.str("kind") == "Risk" && it.str("scenario") in scenarios }.mapNotNull { it.str("name") }.sorted()
    }

    private fun text(node: YNode?): String? = node?.let { CanonicalYamlWriter.write(YMap("v" to it)) }
    private fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
    private fun YMap.names(key: String) = (this[key] as? YList)?.items?.mapNotNull { (it as? YScalar)?.value }.orEmpty()
}
