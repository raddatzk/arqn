package arqn.analysis

/**
 * What the risk computation needs from an analysis, by element name (names are globally unique,
 * format spec §6). Filled either from the YAML files ([YamlDomain]) or from MPS models ([SNodeDomain]).
 */
class Analysis(
    val methodology: Methodology,
    val steps: Map<String, Step>,
    val threats: Map<String, Threat>,
    val controls: Map<String, Control>,
    val damages: Map<String, Damage>,
    val risks: Map<String, Risk>,
    val controlClasses: Map<String, ControlClass> = emptyMap(),
    /** goal → the risks it covers */
    val goals: Map<String, List<String>> = emptyMap(),
    /** claim → the risks it argues for */
    val claims: Map<String, List<String>> = emptyMap(),
)

/** Risk factor ratings: factor name → level name (`ET: Day`). */
typealias Rating = Map<String, String>

sealed interface TreeNode {
    data class StepRef(val step: String) : TreeNode
    data class Operation(val operation: String, val nodes: List<TreeNode>) : TreeNode
}

/** What an attacker must defeat at a step (format spec §5.5): a control, or an and/or over such nodes. */
sealed interface MitigationTree {
    data class Defeat(val control: String) : MitigationTree
    data class Operation(val operation: String, val nodes: List<MitigationTree>) : MitigationTree
}

data class Step(val name: String, val rating: Rating, val refinedBy: TreeNode?, val mitigatedBy: MitigationTree? = null)
/** [basedOn]: the template threat whose attack tree applies when the threat has no tree of its own. */
data class Threat(
    val name: String,
    val tree: TreeNode?,
    val damages: List<String>,
    val basedOn: String? = null,
    /** a risk event's likelihood: a level of the feasibility scale, rated directly instead of computed from a tree */
    val likelihood: String? = null,
    /** what a risk event acts on: components, channels, data */
    val actsOn: List<String> = emptyList(),
    /**
     * a hazardous event's factor rating (ISO 26262: exposure from its operational situation,
     * controllability of its own), rated directly instead of through an attack tree
     */
    val rating: Rating = emptyMap(),
    /** the element's kind (`ThreatScenario`, `RiskEvent`, `HazardousEvent`): what its risks must be covered by */
    val kind: String? = null,
)
data class Control(
    val name: String,
    val threatenedBy: List<String>,
    /** consequence → impact class → remaining impact level */
    val limitsImpact: Map<String, Map<String, String>>,
    /** the catalog class whose recommended break rating applies where [rating] names no level */
    val controlClass: String? = null,
    /** the control's own break rating; per factor it overrides the class's recommendation */
    val rating: Rating = emptyMap(),
    /** decided but not yet in place: left out of the current results, counted in the target results */
    val planned: Boolean = false,
    /** risk event → the likelihood level that remains with this control (operational events, language design §5e) */
    val limitsLikelihood: Map<String, String> = emptyMap(),
)
/** A catalog class of controls with the recommended effort to break one (language design §7). */
data class ControlClass(val name: String, val rating: Rating)
data class Damage(val name: String, val impact: Map<String, String>)
data class Risk(val name: String, val scenario: String?, val decision: String? = null)
/** A risk level of a methodology (`ASIL.C`, titled `ASIL C`) and the common level it stands for. */
data class MethodRiskLevel(val name: String, val title: String?, val common: String?)
/** A risk score from impact and likelihood values ([combine]: product, sum or max), then bands (minimum score → risk level). */
data class RiskFormula(val combine: String, val bands: List<Pair<Int, String>>)

enum class Combination { AllOf, AnyOf }

class Methodology(
    /** factor name → (level name → attack potential value), in the methodology's factor order */
    val factors: Map<String, Map<String, Int>>,
    /** feasibility levels with their minimum attack potential, any order */
    val feasibility: List<Pair<String, Int>>,
    /** overall impact levels, lowest first */
    val impactScale: List<String>,
    /** impact class level (`S.Moderate`) → overall impact level (`Impact.Moderate`) */
    val impactRating: Map<String, String>,
    /** (overall impact level, likelihood level) → risk level (a level of [riskLevels]) */
    val riskMatrix: Map<Pair<String, String>, String>,
    /** propagation operation name → how it combines */
    val operations: Map<String, Combination>,
    /** treatment options that expect a planned control on the risk's path (`Reduce`) */
    val expectsPlannedControl: Set<String> = emptySet(),
    /** the methodology's own risk levels, lowest first, each placed on the common scale */
    val riskLevels: List<MethodRiskLevel> = emptyList(),
    /** the common risk scale (name, title), lowest first */
    val commonScale: List<Pair<String, String?>> = emptyList(),
    /** the risk formula, when the methodology computes the level instead of looking it up in [riskMatrix] */
    val formula: RiskFormula? = null,
    /** overall impact level → its value in the formula */
    val impactValues: Map<String, Int> = emptyMap(),
    /** likelihood level → its value in the formula */
    val likelihoodValues: Map<String, Int> = emptyMap(),
    /** the common treatment options (name, title), in catalog order */
    val commonTreatments: List<Pair<String, String?>> = emptyList(),
    /** treatment option → the common option it stands for (a common option stands for itself) */
    val treatmentCommon: Map<String, String> = emptyMap(),
) {
    /** The risk level for an overall impact and a likelihood level: from the formula, else the matrix. */
    fun riskLevel(impact: String, likelihood: String): String? {
        val f = formula ?: return riskMatrix[impact to likelihood]
        val i = impactValues[impact] ?: return null
        val l = likelihoodValues[likelihood] ?: return null
        val score = when (f.combine) {
            "sum" -> i + l
            "max" -> maxOf(i, l)
            else -> i * l
        }
        return f.bands.filter { it.first <= score }.maxByOrNull { it.first }?.second
    }

    /**
     * Rank of a risk level on the common scale, 1 for its lowest level. A methodology without risk
     * levels writes the rank itself into its matrix (`4`).
     */
    fun commonRank(level: String?): Int? {
        level ?: return null
        val common = riskLevels.firstOrNull { it.name == level }?.common ?: return level.toIntOrNull()
        return commonScale.indexOfFirst { it.first == common }.takeIf { it >= 0 }?.plus(1)
    }

    /** How a risk level reads: its title, else its name. */
    fun levelTitle(level: String): String = riskLevels.firstOrNull { it.name == level }?.title ?: level
    fun value(factor: String, level: String): Int? = factors[factor]?.get(level)

    fun feasibilityOf(attackPotential: Int): String? =
        feasibility.filter { it.second <= attackPotential }.maxByOrNull { it.second }?.first

    fun impactIndex(scaleLevel: String): Int = impactScale.indexOf(scaleLevel)
}
