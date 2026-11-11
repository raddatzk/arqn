package arqn.analysis

import arqn.persistence.ArqnModelFolders
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.readText

/**
 * Builds an [Analysis] straight from arqn YAML files, without MPS: for tests and headless checks.
 * Reads the format as specified (persistence-format §5), not through the language.
 */
object YamlDomain {

    /**
     * The element kinds that make up a methodology. A model is computed with its own methodology
     * only: these kinds are taken from the model and its `methodology`, never from other imports
     * (an imported analysis that uses another methodology brings its own along).
     */
    val METHODOLOGY_KINDS = setOf(
        "LikelihoodFactor", "LikelihoodScale", "ImpactScale", "ImpactClass", "RiskMatrix", "TreatmentOptions",
        "PropagationOperations", "Roles", "SecurityProperties", "RiskLevels", "RiskFormula",
    )

    /** A live model with its methodology and imports (sibling folders), or a self-contained snapshot. */
    fun load(modelFolder: Path, snapshot: Boolean = false): Analysis = build(elements(modelFolder, snapshot, forComputation = true))

    /**
     * Every element of a live model and the models it imports (sibling folders), or of a snapshot.
     * [forComputation]: methodology elements only from the model's own methodology (see [METHODOLOGY_KINDS]).
     */
    fun elements(modelFolder: Path, snapshot: Boolean = false, forComputation: Boolean = false): List<YMap> {
        val methodology = if (snapshot) null else ModelHeader.read(modelFolder.resolve(ArqnModelFolders.MODEL_HEADER)).methodology
        val folders = mutableListOf(modelFolder)
        if (!snapshot) ModelHeader.closure(modelFolder).forEach { folders.add(modelFolder.resolveSibling(it)) }
        return folders.flatMap { folder ->
            val files = Files.walk(folder).use { s ->
                s.filter { it.isRegularFile() && it.extension == "yaml" && it.name != ArqnModelFolders.MODEL_HEADER }
                    .filter { snapshot || !folder.relativize(it).startsWith(ArqnModelFolders.ITERATIONS_FOLDER) }
                    .filter { !folder.relativize(it).toString().startsWith(".") } // .layout/, .assistant/: not content
                    .sorted().toList()
            }
            files.flatMap { f ->
                // In a snapshot, imports/ holds copies of other models; their methodology is not this one.
                val foreign = if (snapshot) folder.relativize(f).startsWith("imports") else folder != modelFolder && folder.name != methodology
                YamlReader.readAll(f.readText()).mapNotNull { it as? YMap }
                    .filter { !(forComputation && foreign && (it["kind"] as? YScalar)?.value in METHODOLOGY_KINDS) }
            }
        }
    }

    fun build(elements: List<YMap>): Analysis {
        val factors = LinkedHashMap<String, Map<String, Int>>()
        val factorOrder = ArrayList<String>()
        val feasibility = ArrayList<Pair<String, Int>>()
        val impactScale = ArrayList<String>()
        val impactRating = LinkedHashMap<String, String>()
        val matrix = LinkedHashMap<Pair<String, String>, String>()
        val operations = LinkedHashMap<String, Combination>()
        val expectsPlanned = LinkedHashSet<String>()
        val steps = LinkedHashMap<String, Step>()
        val threats = LinkedHashMap<String, Threat>()
        val controls = LinkedHashMap<String, Control>()
        val controlClasses = LinkedHashMap<String, ControlClass>()
        val damages = LinkedHashMap<String, Damage>()
        val risks = LinkedHashMap<String, Risk>()
        val goals = LinkedHashMap<String, List<String>>()
        val claims = LinkedHashMap<String, List<String>>()
        val situations = LinkedHashMap<String, Rating>()
        val situationOf = LinkedHashMap<String, String>()
        val riskLevels = ArrayList<MethodRiskLevel>()
        val commonScale = ArrayList<Pair<String, String?>>()
        val commonTreatments = ArrayList<Pair<String, String?>>()
        val treatmentCommon = LinkedHashMap<String, String>()
        var formula: RiskFormula? = null
        val impactValues = LinkedHashMap<String, Int>()
        val likelihoodValues = LinkedHashMap<String, Int>()

        for (e in elements) {
            val name = e.str("name")
            val kind = e.str("kind")
            when (kind) {
                "LikelihoodFactor" -> factors[name!!] = e.list("levels").associate { it.str("name")!! to it.str("value")!!.toInt() }
                "LikelihoodScale" -> {
                    factorOrder += e.names("factors")
                    e.list("levels").forEach {
                        feasibility += it.str("name")!! to it.str("minScore")!!.toInt()
                        it.str("value")?.toIntOrNull()?.let { v -> likelihoodValues[it.str("name")!!] = v }
                    }
                }
                "ImpactScale" -> e.list("levels").forEach {
                    impactScale += it.str("name")!!
                    it.str("value")?.toIntOrNull()?.let { v -> impactValues[it.str("name")!!] = v }
                }
                "RiskLevels" -> e.list("levels").forEach { riskLevels += MethodRiskLevel(it.str("name")!!, it.str("title"), it.str("common")) }
                "CommonRiskScale" -> e.list("levels").forEach { commonScale += it.str("name")!! to it.str("title") }
                "RiskFormula" -> formula = RiskFormula(e.str("combine") ?: "product",
                    e.list("bands").mapNotNull { b -> b.str("minScore")?.toIntOrNull()?.let { s -> b.str("level")?.let { s to it } } })
                "ImpactClass" -> e.list("levels").forEach { l -> l.str("rating")?.let { impactRating[l.str("name")!!] = it } }
                "RiskMatrix" -> e.map("rows").forEach { (impact, levels) ->
                    (levels as YMap).entries.forEach { (feasibility, level) -> matrix[impact to feasibility] = (level as YScalar).value }
                }
                "TreatmentOptions" -> e.list("options").forEach { o ->
                    val n = o.str("name") ?: return@forEach
                    if (o.str("expectsPlannedControl") == "true") expectsPlanned += n
                    o.str("common")?.let { treatmentCommon[n] = it }
                }
                // The common options of a catalog: a methodology may decide with them directly (ISO/SAE 21434).
                "CommonTreatmentOptions" -> e.list("options").forEach { o ->
                    val n = o.str("name") ?: return@forEach
                    commonTreatments += n to o.str("title")
                    treatmentCommon[n] = n
                    if (o.str("expectsPlannedControl") == "true") expectsPlanned += n
                }
                "PropagationOperations" -> e.list("operations").forEach { operations[it.str("name")!!] = Combination.valueOf(it.str("combine")!!) }
                "AttackStep" -> steps[name!!] = Step(name, e.rating("feasibility"), e["refinedBy"]?.let { tree(it) }, e["mitigatedBy"]?.let { mitigation(it) })
                "ThreatScenario" -> threats[name!!] = Threat(name, e["threatenedBy"]?.let { tree(it) }, e.names("consequences"), e.str("basedOn")?.takeIf { it.isNotEmpty() }, kind = kind)
                "RiskEvent" -> threats[name!!] = Threat(name, null, e.names("consequences"),
                    likelihood = e.str("likelihood")?.takeIf { it.isNotEmpty() }, actsOn = e.names("actsOn"), kind = kind)
                "OperationalSituation" -> situations[name!!] = e.rating("rating")
                "HazardousEvent" -> {
                    threats[name!!] = Threat(name, null, e.names("consequences"), actsOn = e.names("actsOn"), rating = e.rating("rating"), kind = kind)
                    e.str("situation")?.takeIf { it.isNotEmpty() }?.let { situationOf[name] = it }
                }
                "Control" -> controls[name!!] = Control(
                    name,
                    e.names("threatenedBy"),
                    e.map("limitsImpact").mapValues { (_, v) -> (v as YMap).toRating() },
                    e.str("controlClass")?.takeIf { it.isNotEmpty() },
                    e.rating("feasibility"),
                    planned = e.str("status") == "Planned",
                    limitsLikelihood = e.map("limitsLikelihood").mapValues { (_, v) -> (v as YScalar).value },
                )
                "ControlClass" -> controlClasses[name!!] = ControlClass(name, e.rating("feasibility"))
                "Consequence" -> damages[name!!] = Damage(name, e.rating("impact"))
                "Risk" -> risks[name!!] = Risk(name, e.str("scenario"), (e["treatment"] as? YMap)?.str("decision"))
                "Goal" -> goals[name!!] = e.names("risks")
                "Claim" -> claims[name!!] = e.names("risks")
            }
        }
        // A threat based on a template threat and without a tree of its own is attacked the template's way.
        fun inherited(name: String, seen: Set<String>): TreeNode? {
            val t = threats[name] ?: return null
            return t.tree ?: t.basedOn?.takeIf { it !in seen }?.let { inherited(it, seen + name) }
        }
        for ((name, t) in threats.entries.toList()) if (t.tree == null && t.basedOn != null) threats[name] = t.copy(tree = inherited(name, emptySet()))
        // A hazardous event is rated with its situation's factors (exposure) and its own (controllability).
        for ((name, situation) in situationOf) {
            val t = threats.getValue(name)
            threats[name] = t.copy(rating = situations[situation].orEmpty() + t.rating)
        }
        return Analysis(
            Methodology(ordered(factors, factorOrder), feasibility, impactScale, impactRating, matrix, operations, expectsPlanned,
                riskLevels, commonScale, formula, impactValues, likelihoodValues, commonTreatments, treatmentCommon),
            steps, threats, controls, damages, risks, controlClasses, goals, claims,
        )
    }

    /**
     * The factors in the order the feasibility scale lists them; factors it does not list follow in
     * file order.
     */
    private fun <V> ordered(factors: Map<String, V>, order: List<String>): Map<String, V> {
        val out = LinkedHashMap<String, V>()
        order.forEach { f -> factors[f]?.let { out[f] = it } }
        factors.forEach { (f, v) -> out.putIfAbsent(f, v) }
        return out
    }

    /** Empty entries (still being edited) are left out. */
    private fun tree(node: YNode): TreeNode? = when (node) {
        is YScalar -> node.value.takeIf { it.isNotEmpty() }?.let { TreeNode.StepRef(it) }
        is YMap -> node.entries.entries.singleOrNull()?.let { (op, children) ->
            TreeNode.Operation(op, (children as? YList)?.items.orEmpty().mapNotNull { tree(it) })
        }
        is YList -> null
    }

    /** `C.X` (a control) or `and: [...]` (an operation); empty entries are left out. */
    private fun mitigation(node: YNode): MitigationTree? = when (node) {
        is YScalar -> node.value.takeIf { it.isNotEmpty() }?.let { MitigationTree.Defeat(it) }
        is YMap -> node.entries.entries.singleOrNull()?.let { (op, children) ->
            MitigationTree.Operation(op, (children as? YList)?.items.orEmpty().mapNotNull { mitigation(it) })
        }
        is YList -> null
    }

    private fun YMap.str(key: String): String? = (this[key] as? YScalar)?.value
    private fun YMap.list(key: String): List<YMap> = (this[key] as? YList)?.items?.map { it as YMap } ?: emptyList()
    private fun YMap.map(key: String): Map<String, YNode> = (this[key] as? YMap)?.entries ?: emptyMap()
    private fun YMap.names(key: String): List<String> = (this[key] as? YList)?.items?.map { (it as YScalar).value } ?: emptyList()
    private fun YMap.rating(key: String): Rating = (this[key] as? YMap)?.toRating() ?: emptyMap()
    private fun YMap.toRating(): Rating = entries.mapValues { (_, v) -> (v as YScalar).value }

    /** The results in the format of `iterations/<I>/results.yaml` (format spec §10.2). */
    fun resultsYaml(results: Results): YMap {
        fun plain(i: Int) = YScalar(i.toString(), ScalarKind.PLAIN)
        val root = YMap("kind" to YScalar("IterationResults"))
        fun section(key: String, entries: Map<String, YNode>) {
            if (entries.isNotEmpty()) root.entries[key] = YMap(LinkedHashMap(entries))
        }
        section("consequences", results.consequences.mapNotNull { (k, v) -> v?.let { k to YScalar(it) } }.toMap())
        section("attackSteps", results.attackSteps.mapNotNull { (k, v) ->
            v?.let {
                val m = YMap()
                it.feasibility?.let { f -> m.entries["feasibility"] = YScalar(f) }
                m.entries["attackPotential"] = plain(it.attackPotential)
                k to m
            }
        }.toMap())
        section("threatScenarios", results.threatScenarios.mapNotNull { (k, v) -> v?.let { k to YScalar(it) } }.toMap())
        section("risks", results.risks.mapNotNull { (k, v) ->
            v?.let {
                val m = YMap()
                it.feasibility?.let { f -> m.entries["feasibility"] = YScalar(f) }
                it.impact?.let { i -> m.entries["impact"] = YScalar(i) }
                it.level?.let { l -> m.entries["level"] = plain(l) }
                if (m.entries.isEmpty()) null else k to m
            }
        }.toMap())
        return root
    }
}
