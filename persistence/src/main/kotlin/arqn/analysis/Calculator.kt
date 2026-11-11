package arqn.analysis

/**
 * Attack feasibility, impact and risk (language design §5, persistence-format §8).
 *
 * - A rating is a vector: one level per likelihood factor. Attack potential = sum of the level values;
 *   the feasibility level is the one with the highest minimum attack potential not above it.
 * - `and` (AllOf): per factor the hardest level of the children.
 * - `or` (AnyOf): the rating of the easiest child (lowest attack potential).
 * - An attack step combines its own rating and its refinement like `and`.
 * - A step with a mitigation tree (`mitigatedBy`) additionally needs it defeated: `and` of the step and
 *   the tree. A control in the tree is defeated by breaking it (its break rating) or by one of its
 *   `threatenedBy` threats, whichever is easier; and/or combine as above.
 * - Break rating of a control: per factor its own level, otherwise its class's recommendation.
 * - Impact of a consequence: the highest overall level of its ratings, each class lowered to the
 *   lowest remaining level any `limitsImpact` of a control gives it.
 * - Likelihood of a risk event: its own level, lowered to the least likely level any
 *   `limitsLikelihood` of a control gives it (a level is less likely the higher its minimum score).
 * - Risk: feasibility of its threat, highest impact of the threat's consequences, level from the
 *   risk matrix.
 *
 * - A planned control counts only in the target results ([Results.target]); in the current results
 *   defeating it costs nothing, as if it were not there.
 *
 * Missing elements or levels never invent a value: the affected result is computed from what is
 * there and listed in [Results.incomplete] with the missing names.
 */
class Calculator(private val analysis: Analysis, private val withPlanned: Boolean = false) {
    private val m = analysis.methodology
    private val incomplete = LinkedHashMap<String, MutableSet<String>>()

    private val stepCache = HashMap<String, Rating?>()
    private val threatCache = HashMap<String, Rating?>()
    private val inProgress = HashSet<String>()

    fun compute(): Results {
        val steps = analysis.steps.keys.sorted().associateWith { stepRating(it) }
        val threats = analysis.threats.keys.sorted().associateWith { threatRating(it) }
        val damages = analysis.damages.keys.sorted().associateWith { damageImpact(it) }
        val risks = analysis.risks.values.sortedBy { it.name }.associate { it.name to riskResult(it) }
        val breaks = analysis.controls.keys.sorted().associateWith { breakCache.getOrPut(it) { breakRating(it) } }.filterValues { it.rating.isNotEmpty() }
        return Results(
            consequences = damages,
            attackSteps = steps.mapValues { (_, r) -> r?.let { RatingResult(attackPotential(it), m.feasibilityOf(attackPotential(it))) } },
            threatScenarios = threats.mapValues { (n, r) -> analysis.threats[n]?.let { eventLikelihood(it) } ?: r?.let { m.feasibilityOf(attackPotential(it)) } },
            risks = risks,
            incomplete = incomplete.mapValues { it.value.toSortedSet().toList() },
            stepRatings = steps.mapNotNull { (k, r) -> r?.let { k to ordered(it) } }.toMap(),
            threatRatings = threats.mapNotNull { (k, r) -> r?.let { k to ordered(it) } }.toMap(),
            mitigatedBy = analysis.steps.mapValues { (_, s) -> controlsIn(s.mitigatedBy).distinct() }.filterValues { it.isNotEmpty() },
            breakRatings = breaks,
            warnings = warnings(risks),
            target = if (!withPlanned && analysis.controls.values.any { it.planned }) Calculator(analysis, withPlanned = true).compute() else null,
            dependsOn = dependencies(),
            levelTitles = m.riskLevels.associate { it.name to (it.title ?: it.name) },
            commonScale = m.commonScale,
            treatmentCommon = m.treatmentCommon,
        )
    }

    // ------------------------------------------------------------------ tree view

    /**
     * The attack tree below a threat scenario or attack step, as the attack tree view draws it
     * (language design §8a): every node with its rating as this calculator computes it, controls
     * with the threats that defeat them, fully expanded. A node met again on its own path is a
     * [TreeView.Kind.CYCLE] leaf (only in a model with a cycle error); null if [name] is neither.
     */
    fun view(name: String): TreeView? = when (name) {
        in analysis.threats -> viewThreat(name, emptyList())
        in analysis.steps -> viewStep(name, emptyList())
        else -> null
    }

    private fun box(kind: TreeView.Kind, name: String, rating: Rating?, children: List<TreeView> = emptyList(),
                    combination: Combination? = null, planned: Boolean = false, detail: String? = null) =
        TreeView(kind, name, rating?.let { attackPotential(it) }, rating?.let { m.feasibilityOf(attackPotential(it)) },
            children, combination, planned, detail, rating?.let { ordered(it) })

    /** `High (5)`: feasibility and attack potential of a rating. */
    private fun label(rating: Rating): String = "${m.feasibilityOf(attackPotential(rating)) ?: "?"} (${attackPotential(rating)})"

    private fun viewThreat(name: String, path: List<String>): TreeView {
        if (name in path) return box(TreeView.Kind.CYCLE, name, null)
        val threat = analysis.threats[name] ?: return box(TreeView.Kind.MISSING, name, null)
        return box(TreeView.Kind.THREAT, name, threatRating(name), listOfNotNull(threat.tree?.let { viewTree(name, it, path + name) }))
    }

    private fun viewTree(owner: String, node: TreeNode, path: List<String>): TreeView = when (node) {
        is TreeNode.StepRef -> viewStep(node.step, path)
        is TreeNode.Operation -> box(TreeView.Kind.OPERATION, node.operation, treeRating(owner, node),
            node.nodes.map { viewTree(owner, it, path) }, m.operations[node.operation])
    }

    private fun viewStep(name: String, path: List<String>): TreeView {
        if (name in path) return box(TreeView.Kind.CYCLE, name, null)
        val step = analysis.steps[name] ?: return box(TreeView.Kind.MISSING, name, null)
        val inner = path + name
        val children = listOfNotNull(step.refinedBy?.let { viewTree(name, it, inner) }, step.mitigatedBy?.let { viewMitigation(name, it, inner) })
        val own = step.rating.takeIf { it.isNotEmpty() }?.let { "step alone: ${label(it)}" }
        return box(TreeView.Kind.STEP, name, stepRating(name), children, detail = own)
    }

    private fun viewMitigation(step: String, node: MitigationTree, path: List<String>): TreeView = when (node) {
        is MitigationTree.Defeat -> {
            val control = analysis.controls[node.control]
            when {
                control == null -> box(TreeView.Kind.MISSING, node.control, null)
                node.control in path -> box(TreeView.Kind.CYCLE, node.control, null)
                else -> {
                    val breakIt = breakCache.getOrPut(control.name) { breakRating(control.name) }.rating.takeIf { it.isNotEmpty() }
                    val detail = when {
                        control.planned && !withPlanned -> "planned, not in place yet"
                        breakIt != null -> "breaking it: ${label(breakIt)}"
                        else -> null
                    }
                    box(TreeView.Kind.CONTROL, control.name, defeatRating(step, node),
                        control.threatenedBy.map { viewThreat(it, path + control.name) },
                        Combination.AnyOf, control.planned, detail)
                }
            }
        }
        is MitigationTree.Operation -> box(TreeView.Kind.OPERATION, node.operation, defeatRating(step, node),
            node.nodes.map { viewMitigation(step, it, path) }, m.operations[node.operation])
    }

    /** What each attack step, threat scenario and control needs computed before itself. */
    private fun dependencies(): Map<String, List<String>> {
        val out = LinkedHashMap<String, List<String>>()
        analysis.steps.values.forEach { s -> out[s.name] = (stepsIn(s.refinedBy) + controlsIn(s.mitigatedBy)).distinct() }
        analysis.threats.values.forEach { t ->
            out[t.name] = (stepsIn(t.tree) + analysis.controls.values.filter { t.name in it.limitsLikelihood }.map { it.name }).distinct()
        }
        analysis.controls.values.forEach { c -> out[c.name] = c.threatenedBy.distinct() }
        return out
    }

    private fun stepsIn(node: TreeNode?): List<String> = when (node) {
        null -> emptyList()
        is TreeNode.StepRef -> listOf(node.step)
        is TreeNode.Operation -> node.nodes.flatMap { stepsIn(it) }
    }

    // ------------------------------------------------------------------ feasibility

    /** The rating's levels in the methodology's factor order. */
    private fun ordered(rating: Rating): Rating =
        LinkedHashMap<String, String>().also { out ->
            m.factors.keys.forEach { f -> rating[f]?.let { out[f] = it } }
            rating.forEach { (f, l) -> out.putIfAbsent(f, l) }
        }

    fun attackPotential(rating: Rating): Int = rating.entries.sumOf { (f, l) -> m.value(f, l) ?: 0 }

    private fun missing(element: String, name: String) {
        incomplete.getOrPut(element) { LinkedHashSet() } += name
    }

    private fun stepRating(name: String): Rating? = cached(stepCache, "step:$name") {
        val step = analysis.steps[name] ?: return@cached null
        val own = checked(name, step.rating)
        val refined = step.refinedBy?.let { treeRating(name, it) }
        val base = and(listOfNotNull(own.takeIf { it.isNotEmpty() }, refined))
        val defeat = step.mitigatedBy?.let { defeatRating(name, it) }
        if (defeat == null) base else and(listOfNotNull(base, defeat))
    }

    /**
     * The effort to break a control: per factor its own level, otherwise the recommendation of its
     * class. A class that does not resolve is reported for the control.
     */
    private fun breakRating(name: String): BreakRating {
        val control = analysis.controls[name] ?: return BreakRating(emptyMap(), null, emptySet())
        val cls = control.controlClass?.let { c -> analysis.controlClasses[c].also { if (it == null) missing(name, c) } }
        val inherited = cls?.rating.orEmpty().keys - control.rating.keys
        val rating = ordered(cls?.rating.orEmpty() + control.rating)
        return BreakRating(checked(name, rating), cls?.name, inherited)
    }

    private val breakCache = HashMap<String, BreakRating>()

    /**
     * What it takes to get past the controls at a step: a control is defeated by breaking it or by
     * one of its `threatenedBy` threats, whichever is easier; and/or combine like in attack trees.
     */
    private fun defeatRating(step: String, node: MitigationTree): Rating? = when (node) {
        is MitigationTree.Defeat -> if (analysis.controls[node.control]?.planned == true && !withPlanned) emptyMap() else {
            val control = analysis.controls[node.control]
            if (control == null) missing(step, node.control)
            val breakIt = control?.let { breakCache.getOrPut(it.name) { breakRating(it.name) }.rating }?.takeIf { it.isNotEmpty() }
            val viaThreats = control?.threatenedBy.orEmpty().map { t ->
                threatRating(t).also { if (it == null && t !in analysis.threats) missing(control!!.name, t) }
            }
            or(listOfNotNull(breakIt) + viaThreats.filterNotNull())
                .also { if (it == null) missing(step, "${node.control} (no way to defeat it is rated)") }
        }
        is MitigationTree.Operation -> {
            val children = node.nodes.mapNotNull { defeatRating(step, it) }
            when (m.operations[node.operation]) {
                Combination.AllOf -> and(children)
                Combination.AnyOf -> or(children)
                null -> {
                    missing(step, node.operation)
                    null
                }
            }
        }
    }

    /**
     * Risks decided with a treatment option that expects a planned control (methodology data,
     * `Reduce`) but with no planned control in the mitigation trees of their threat's attack tree.
     */
    private fun warnings(results: Map<String, RiskResult?>): Map<String, List<String>> {
        val out = LinkedHashMap<String, List<String>>()
        assurance(results).forEach { (risk, message) -> out[risk] = out[risk].orEmpty() + message }
        for (risk in analysis.risks.values) {
            val decision = risk.decision ?: continue
            if (decision !in m.expectsPlannedControl) continue
            val scenario = risk.scenario ?: continue
            val threat = analysis.threats[scenario]
            val onPath = stepsReached(threat?.tree)
                .flatMap { controlsIn(analysis.steps[it]?.mitigatedBy) }
                .any { analysis.controls[it]?.planned == true }
            // A risk event has no attack path: a planned control that limits its likelihood or the
            // impact of one of its consequences counts.
            val onEvent = threat?.likelihood != null && analysis.controls.values.any { c ->
                c.planned && (scenario in c.limitsLikelihood || threat.damages.any { it in c.limitsImpact })
            }
            if (!onPath && !onEvent) out[risk.name] = out[risk.name].orEmpty() + listOf(
                if (threat?.likelihood != null) "$decision expects a planned control that limits $scenario or its consequences"
                else "$decision expects a planned control on the attack path of $scenario")
        }
        return out
    }

    /**
     * What the standards behind the language extensions ask of a risk (language design §5g), by the
     * kind of its scenario. ISO/SAE 21434, a threat scenario: a risk reduced needs a cybersecurity goal,
     * one shared or retained a cybersecurity claim (by the common treatment option its decision stands
     * for). ISO 26262, a hazardous event: a risk above the lowest level (an ASIL, not QM) needs a safety
     * goal. Risk events (operations, projects) need neither.
     */
    private fun assurance(results: Map<String, RiskResult?>): List<Pair<String, String>> {
        val covered = { of: Map<String, List<String>> -> of.values.flatten().toSet() }
        val byGoal = covered(analysis.goals)
        val byClaim = covered(analysis.claims)
        val lowest = m.riskLevels.firstOrNull()?.name
        val out = ArrayList<Pair<String, String>>()
        for (risk in analysis.risks.values) {
            val scenario = risk.scenario ?: continue
            when (analysis.threats[scenario]?.kind) {
                "ThreatScenario" -> {
                    val decision = risk.decision ?: continue
                    when (m.treatmentCommon[decision] ?: decision) {
                        "Reduce" -> if (risk.name !in byGoal) out += risk.name to "$decision needs a goal that covers ${risk.name}"
                        "Share", "Retain" -> if (risk.name !in byClaim) out += risk.name to "$decision needs a claim that argues for ${risk.name}"
                    }
                }
                "HazardousEvent" -> {
                    val level = results[risk.name]?.levelName ?: continue
                    if (level != lowest && risk.name !in byGoal) out += risk.name to "${m.levelTitle(level)} needs a safety goal that covers ${risk.name}"
                }
            }
        }
        return out
    }

    /** The steps of a tree and, transitively, of their refinements. */
    private fun stepsReached(tree: TreeNode?): Set<String> {
        val seen = LinkedHashSet<String>()
        val queue = ArrayDeque(stepsIn(tree))
        while (queue.isNotEmpty()) {
            val step = queue.removeFirst()
            if (seen.add(step)) queue += stepsIn(analysis.steps[step]?.refinedBy)
        }
        return seen
    }

    private fun controlsIn(node: MitigationTree?): List<String> = when (node) {
        null -> emptyList()
        is MitigationTree.Defeat -> listOf(node.control)
        is MitigationTree.Operation -> node.nodes.flatMap { controlsIn(it) }
    }

    private fun threatRating(name: String): Rating? = cached(threatCache, "threat:$name") {
        val threat = analysis.threats[name] ?: return@cached null
        threat.tree?.let { treeRating(name, it) } ?: threat.rating.takeIf { it.isNotEmpty() }?.let { checked(name, it) }
    }

    private fun treeRating(owner: String, node: TreeNode): Rating? = when (node) {
        is TreeNode.StepRef -> {
            if (node.step !in analysis.steps) missing(owner, node.step)
            stepRating(node.step)
        }
        is TreeNode.Operation -> {
            val children = node.nodes.map { treeRating(owner, it) }.filterNotNull()
            when (m.operations[node.operation]) {
                Combination.AllOf -> and(children)
                Combination.AnyOf -> or(children)
                null -> {
                    missing(owner, node.operation)
                    null
                }
            }
        }
    }

    /** Per factor the hardest level. */
    private fun and(ratings: List<Rating>): Rating? {
        if (ratings.isEmpty()) return null
        val result = LinkedHashMap<String, String>()
        for (r in ratings) for ((factor, level) in r) {
            val current = result[factor]
            if (current == null || (m.value(factor, level) ?: 0) > (m.value(factor, current) ?: 0)) result[factor] = level
        }
        return result
    }

    /** The easiest alternative. */
    private fun or(ratings: List<Rating>): Rating? = ratings.minByOrNull { attackPotential(it) }

    private fun checked(owner: String, rating: Rating): Rating {
        for ((factor, level) in rating) {
            if (m.factors[factor] == null) missing(owner, factor) else if (m.value(factor, level) == null) missing(owner, level)
        }
        return rating
    }

    private fun cached(cache: HashMap<String, Rating?>, key: String, compute: () -> Rating?): Rating? {
        cache[key]?.let { return it }
        if (cache.containsKey(key)) return null
        if (!inProgress.add(key)) {
            missing(key.substringAfter(':'), "(cycle)")
            return null
        }
        val result = compute()
        inProgress.remove(key)
        cache[key] = result
        return result
    }

    // ------------------------------------------------------------------ impact and risk

    private fun damageImpact(name: String): String? {
        val damage = analysis.damages[name] ?: return null
        val perClass = LinkedHashMap<String, Int>()
        for ((cls, level) in damage.impact) {
            val idx = scaleIndex(name, level) ?: continue
            perClass[cls] = idx
        }
        for (control in analysis.controls.values) {
            if (control.planned && !withPlanned) continue
            val limits = control.limitsImpact[name] ?: continue
            for ((cls, level) in limits) {
                val idx = scaleIndex(control.name, level) ?: continue
                val own = perClass[cls]
                if (own != null && idx < own) perClass[cls] = idx
            }
        }
        return perClass.values.maxOrNull()?.let { m.impactScale[it] }
    }

    /**
     * A risk event's likelihood: its own level, or the least likely level a control in place leaves
     * (planned controls only in the target results); null for a threat rated by its attack tree.
     */
    private fun eventLikelihood(threat: Threat): String? {
        var level = threat.likelihood ?: return null
        val score = m.feasibility.toMap()
        if (level !in score) missing(threat.name, level)
        for (control in analysis.controls.values) {
            if (control.planned && !withPlanned) continue
            val limit = control.limitsLikelihood[threat.name] ?: continue
            val limitScore = score[limit]
            if (limitScore == null) {
                missing(control.name, limit)
                continue
            }
            if (limitScore > (score[level] ?: Int.MIN_VALUE)) level = limit
        }
        return level
    }

    private fun scaleIndex(owner: String, impactLevel: String): Int? {
        val scaleLevel = m.impactRating[impactLevel]
        if (scaleLevel == null) {
            missing(owner, impactLevel)
            return null
        }
        return m.impactIndex(scaleLevel).takeIf { it >= 0 }
    }

    private fun riskResult(risk: Risk): RiskResult? {
        val scenario = risk.scenario ?: return null
        val threat = analysis.threats[scenario]
        if (threat == null) {
            missing(risk.name, scenario)
            return null
        }
        val feasibility = eventLikelihood(threat) ?: threatRating(scenario)?.let { m.feasibilityOf(attackPotential(it)) }
        threat.damages.filter { it !in analysis.damages }.forEach { missing(risk.name, it) }
        val impact = threat.damages.mapNotNull { damageImpact(it) }.maxByOrNull { m.impactIndex(it) }
        val level = if (impact != null && feasibility != null) m.riskLevel(impact, feasibility) else null
        return RiskResult(feasibility, impact, m.commonRank(level), level?.takeIf { it.toIntOrNull() == null })
    }
}

/**
 * One box of the attack tree view. [attackPotential] and [feasibility] are the node's resulting
 * values; [combination] says how the children combine (a control is the easier of breaking it and
 * its threats, so [Combination.AnyOf]); [detail] is a short note (own rating, break rating, planned).
 */
data class TreeView(
    val kind: Kind,
    val name: String,
    val attackPotential: Int?,
    val feasibility: String?,
    val children: List<TreeView> = emptyList(),
    val combination: Combination? = null,
    val planned: Boolean = false,
    val detail: String? = null,
    /** the resulting level per factor, in the methodology's order */
    val rating: Rating? = null,
) {
    enum class Kind { THREAT, STEP, CONTROL, OPERATION, MISSING, CYCLE }
}

data class RatingResult(val attackPotential: Int, val feasibility: String?)
/**
 * [level]: the rank on the common risk scale (1 for its lowest level), which register, bundling and
 * charts compare; [levelName]: the methodology's own risk level (`ASIL.C`), null where it has none.
 */
data class RiskResult(val feasibility: String?, val impact: String?, val level: Int?, val levelName: String? = null)

/** A control's break rating; [inherited] are the factors whose level comes from [controlClass]. */
data class BreakRating(val rating: Rating, val controlClass: String?, val inherited: Set<String>)

class Results(
    val consequences: Map<String, String?>,
    val attackSteps: Map<String, RatingResult?>,
    val threatScenarios: Map<String, String?>,
    val risks: Map<String, RiskResult?>,
    /** element → names it needs but that are missing (unresolved elements, levels, operations) */
    val incomplete: Map<String, List<String>>,
    /** The resulting rating (factor → level) of every attack step and threat scenario that has one. */
    val stepRatings: Map<String, Rating> = emptyMap(),
    val threatRatings: Map<String, Rating> = emptyMap(),
    /** attack step → the controls that mitigate it */
    val mitigatedBy: Map<String, List<String>> = emptyMap(),
    /** control → its break rating, for every control that has one */
    val breakRatings: Map<String, BreakRating> = emptyMap(),
    /** element → warnings (e.g. a `Reduce` without a planned control) */
    val warnings: Map<String, List<String>> = emptyMap(),
    /** The results with planned controls in place; null if there are none. */
    val target: Results? = null,
    /**
     * attack step, threat scenario or control → the elements its result depends on: the steps of its
     * tree, the controls of its mitigation tree, the threats that defeat a control
     */
    val dependsOn: Map<String, List<String>> = emptyMap(),
    /** the methodology's risk levels → their titles */
    val levelTitles: Map<String, String> = emptyMap(),
    /** the common risk scale (name, title), lowest first */
    val commonScale: List<Pair<String, String?>> = emptyList(),
    /** treatment option → the common option it stands for */
    val treatmentCommon: Map<String, String> = emptyMap(),
) {
    /** The same results with other risk results (a closed iteration's frozen values). */
    fun copyWithRisks(risks: Map<String, RiskResult?>): Results = Results(
        consequences, attackSteps, threatScenarios, risks, incomplete, stepRatings, threatRatings, mitigatedBy,
        breakRatings, warnings, target, dependsOn, levelTitles, commonScale, treatmentCommon,
    )

    /** `Tolerate (Retain)`: a decision and the common option it stands for; the decision alone if that is common or unmapped. */
    fun decisionText(decision: String?): String? =
        decision?.let { d -> treatmentCommon[d]?.takeIf { it != d }?.let { "$d ($it)" } ?: d }

    /** The title of a rank on the common scale (`High`); the rank itself where there is no scale. */
    fun commonTitle(rank: Int?): String = rank?.let { r -> commonScale.getOrNull(r - 1)?.let { it.second ?: it.first } ?: "$r" } ?: "?"

    /** Rank of a common risk level on the common scale (1 for the lowest); a number stands for itself. */
    fun commonRank(name: String?): Int? = name?.let { n -> commonScale.indexOfFirst { it.first == n }.takeIf { it >= 0 }?.plus(1) ?: n.toIntOrNull() }

    /** `ASIL C (High)`: the methodology's level and where it lies on the common scale; `4` without levels. */
    fun levelText(result: RiskResult?): String {
        result ?: return "?"
        val own = result.levelName?.let { levelTitles[it] ?: it } ?: return result.level?.toString() ?: "?"
        return "$own (${commonTitle(result.level)})"
    }

    /**
     * The cycle that the dependency [owner] → [target] closes, as the way round from [owner] back to
     * itself (`[AS.A, AS.B, AS.A]`, shortest first); null if [owner] does not depend on [target] or
     * [target] does not lead back.
     */
    fun cycle(owner: String, target: String): List<String>? =
        if (target in dependsOn[owner].orEmpty()) cycleIfAdded(owner, target) else null

    /**
     * The cycle a new dependency [owner] → [target] would close (`[AS.A, AS.B, AS.A]`); null if
     * [target] does not lead back to [owner].
     */
    fun cycleIfAdded(owner: String, target: String): List<String>? {
        val cameFrom = HashMap<String, String>()
        val queue = ArrayDeque(listOf(target))
        val seen = hashSetOf(target)
        while (queue.isNotEmpty()) {
            val current = queue.removeFirst()
            if (current == owner) {
                val path = generateSequence(owner) { cameFrom[it] }.toList().reversed()
                return listOf(owner) + path
            }
            for (next in dependsOn[current].orEmpty()) if (seen.add(next)) {
                cameFrom[next] = current
                queue += next
            }
        }
        return null
    }
}
