package arqn.analysis

import arqn.persistence.ArqnModelFolders
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.readText

/**
 * The risks of one model, computed with its own methodology (language design §5d): the model's own
 * elements and its results.
 */
class ModelRisks(val model: String, val methodology: String?, val elements: List<YMap>, val results: Results) {

    private val byName = elements.mapNotNull { e -> (e["name"] as? YScalar)?.value?.let { it to e } }.toMap()

    /** risk → the goal that covers it (ISO 26262: the safety goal is the treatment, there is no decision) */
    private val goalOf: Map<String, String> = elements.filter { it.str("kind") == "Goal" }.flatMap { g ->
        (g["risks"] as? YList)?.items.orEmpty().mapNotNull { (it as? YScalar)?.value }.map { it to g.str("name")!! }
    }.toMap()

    val entries: List<RegisterEntry> = elements.filter { it.str("kind") == "Risk" }.mapNotNull { r ->
        val name = r.str("name") ?: return@mapNotNull null
        val scenario = r.str("scenario")
        RegisterEntry(
            model, methodology, name, scenario, scenario?.let { byName[it]?.str("title") },
            results.risks[name], (r["treatment"] as? YMap)?.str("decision"),
            results.risks[name]?.levelName?.let { results.levelTitles[it] ?: it },
            results.risks[name]?.level?.let { results.commonTitle(it) },
            (r["treatment"] as? YMap)?.str("decision")?.let { results.treatmentCommon[it] },
            goalOf[name],
        )
    }

    /**
     * The risk events of this model that bundle risks of other models, with their rules: the model
     * and the rank on the common scale of the level `atLeast` names (1 when it names none).
     */
    val bundles: Map<String, List<Pair<String?, Int>>> = elements.filter { it.str("kind") == "RiskEvent" }.mapNotNull { e ->
        val rules = (e["bundles"] as? YList)?.items.orEmpty().mapNotNull { it as? YMap }
            .map { it.str("from") to (results.commonRank(it.str("atLeast")) ?: 1) }
        e.str("name")?.takeIf { rules.isNotEmpty() }?.let { it to rules }
    }.toMap()
}

private fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }

/**
 * One risk in a register: of the model itself or of an imported analysis, with the result its own
 * methodology gives it. [level] is the rank on the common risk scale every methodology places its
 * levels on, [commonTitle] its title there, [levelName] the methodology's own level (`ASIL C`).
 */
data class RegisterEntry(
    val model: String,
    val methodology: String?,
    val risk: String,
    val scenario: String?,
    val scenarioTitle: String?,
    val result: RiskResult?,
    val decision: String?,
    /** the methodology's own level (`ASIL C`), if it has risk levels */
    val levelName: String? = null,
    /** the title of the level on the common scale (`High`) */
    val commonTitle: String? = null,
    /** the common treatment option the decision stands for (`Retain` for `Tolerate`) */
    private val decisionCommon: String? = null,
    /** the goal that covers the risk */
    val goal: String? = null,
) {
    /** The common option the risk is treated with: its decision's, or `Reduce` for a risk without a decision that a goal covers. */
    val commonDecision: String? get() = decisionCommon ?: if (decision == null && goal != null) "Reduce" else null

    /** `Tolerate (Retain)`, the decision alone when it is a common option itself or maps to none, or `Goal SG.x` without a decision. */
    val decisionText: String? get() = decision?.let { d -> decisionCommon?.takeIf { it != d }?.let { "$d ($it)" } ?: d } ?: goal?.let { "Goal $it" }

    val level: Int? get() = result?.level

    /** `ASIL C · High`, or the common level alone. */
    val levelText: String get() = listOfNotNull(levelName, commonTitle ?: level?.toString()).distinct().joinToString(" · ").ifEmpty { "?" }
}

/**
 * A risk register (language design §5d): every risk of a model and of the analyses it imports, each
 * computed with its own methodology, on the common level scale; and the risk events that bundle risks
 * of other models dynamically (`bundles`: all risks of a model at or above a level).
 */
object Register {
    /** Names of the common risk levels. */
    val LEVELS = mapOf(1 to "Very low", 2 to "Low", 3 to "Medium", 4 to "High", 5 to "Critical")

    fun levelText(level: Int?): String = level?.let { "$it ${LEVELS[it] ?: ""}".trim() } ?: "?"

    /** `4 High`, with the methodology's own level where it has one: `4 High (ASIL C)`. */
    fun levelText(entry: RegisterEntry): String =
        "${entry.level ?: "?"} ${entry.commonTitle ?: LEVELS[entry.level] ?: ""}".trim() + (entry.levelName?.let { " ($it)" } ?: "")

    /** The risks of [models], most severe first. */
    fun entries(models: List<ModelRisks>): List<RegisterEntry> =
        models.flatMap { it.entries }.sortedWith(compareByDescending<RegisterEntry> { it.level ?: 0 }.thenBy { it.model }.thenBy { it.risk })

    /** For each risk event of [own] with `bundles`: the risks of the other [models] its rules select. */
    fun bundled(own: ModelRisks, models: List<ModelRisks>): Map<String, List<RegisterEntry>> =
        own.bundles.mapValues { (_, rules) ->
            models.filter { it !== own }.flatMap { m ->
                m.entries.filter { e -> rules.any { (from, atLeast) -> (from == null || from == m.model) && (e.level ?: 0) >= atLeast } }
            }.sortedWith(compareByDescending<RegisterEntry> { it.level ?: 0 }.thenBy { it.risk })
        }

    /**
     * From files: the model in [folder] and every model it imports that has risks, each computed with
     * its own methodology and imports.
     */
    fun load(folder: Path): List<ModelRisks> {
        fun risksOf(f: Path): ModelRisks {
            val header = ModelHeader.read(f.resolve(ArqnModelFolders.MODEL_HEADER))
            return ModelRisks(header.name, header.methodology, ownElements(f), Calculator(YamlDomain.load(f)).compute())
        }
        val imported = ModelHeader.closure(folder).map { folder.resolveSibling(it) }
            .filter { Files.exists(it.resolve(ArqnModelFolders.MODEL_HEADER)) && ownElements(it).any { e -> e.str("kind") == "Risk" } }
        return listOf(risksOf(folder)) + imported.map { risksOf(it) }
    }

    /**
     * The elements an analysis in [folder] covers: its own and those of the architecture model it
     * analyses (`architecture` in `arqn.yaml`, language design §3a).
     */
    fun analysedElements(folder: Path): List<YMap> {
        val architecture = ModelHeader.read(folder.resolve(ArqnModelFolders.MODEL_HEADER)).architecture
            ?.let { folder.resolveSibling(it) }?.takeIf { Files.exists(it.resolve(ArqnModelFolders.MODEL_HEADER)) }
        return ownElements(folder) + (architecture?.let { ownElements(it) } ?: emptyList())
    }

    /** The elements stored in [folder] itself (not its imports, iterations or hidden folders). */
    fun ownElements(folder: Path): List<YMap> = Files.walk(folder).use { s ->
        s.filter { it.isRegularFile() && it.extension == "yaml" && it.name != ArqnModelFolders.MODEL_HEADER }
            .filter { val r = folder.relativize(it).toString(); !r.startsWith(".") && !r.startsWith(ArqnModelFolders.ITERATIONS_FOLDER) }
            .sorted().toList()
    }.flatMap { YamlReader.readAll(it.readText()) }.mapNotNull { it as? YMap }
}
