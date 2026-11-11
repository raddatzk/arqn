package arqn.editor

import arqn.persistence.ArqnFiles
import arqn.persistence.NodeIds
import arqn.persistence.NodeMapper
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.ui.InputValidator
import com.intellij.openapi.ui.Messages
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.smodel.ModelAccessHelper
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode
import java.util.UUID

/**
 * *Create Risk Levels…* (Alt+Enter in a methodology without risk levels, language design §6): asks
 * how many levels the methodology has and creates `risk-levels.yaml` with them, each placed on the
 * common risk scale the methodology imports, spread evenly from its lowest to its highest level. The
 * names, titles and placements are a proposal to edit.
 */
object RiskLevelsAction {
    private val METHODOLOGY = setOf("ImpactScale", "LikelihoodScale", "RiskMatrix", "RiskFormula", "ImpactClass", "LikelihoodFactor")

    /** Call in a read action. */
    fun applicable(node: SNode): Boolean {
        val kinds = node.model?.let { ArqnFiles.elements(it).map { e -> e.concept.name } } ?: return false
        return "RiskLevels" !in kinds && kinds.any { it in METHODOLOGY }
    }

    /** The levels of the common risk scale [model] sees, lowest first. Call in a read action. */
    fun commonLevels(model: SModel): List<String> =
        (listOf(model) + arqn.analysis.SNodeDomain.importedModels(model)).flatMap { ArqnFiles.elements(it) }
            .firstOrNull { it.concept.name == "CommonRiskScale" }
            ?.let { scale -> scale.concept.containmentLinks.firstOrNull { it.name == "levels" }?.let { l -> scale.getChildren(l).mapNotNull { it.name } } }
            .orEmpty()

    /** [count] levels spread evenly over [common] (lowest first): 3 over 5 gives the 1st, 3rd and 5th. */
    fun spread(count: Int, common: List<String>): List<String> = List(count) { i ->
        common[if (count == 1) common.size - 1 else Math.round(i.toDouble() * (common.size - 1) / (count - 1)).toInt()]
    }

    /** The element YAML of [count] risk levels named `<prefix>1` … on [common]. */
    fun yaml(count: Int, common: List<String>, prefix: String = "RL."): YMap {
        val placed = spread(count, common)
        val levels = (1..count).map { i ->
            YMap("name" to YScalar("$prefix$i"), "title" to YScalar("Level $i"), "common" to YScalar(placed[i - 1]))
        }
        return YMap("kind" to YScalar("RiskLevels"), "levels" to YList(levels as List<YNode>))
    }

    fun run(node: SNode) {
        val model = node.model ?: return
        val mps = DescriptionEditor.projectFor(model) ?: return
        val ref = model.reference
        val common = ModelAccessHelper(mps.modelAccess).runReadAction<List<String>> { commonLevels(model) }
        ApplicationManager.getApplication().invokeLater {
            if (common.isEmpty()) {
                Messages.showErrorDialog(mps.project, "The methodology imports no common risk scale (e.g. Catalogs.CommonRiskScale). " +
                    "Add it to the imports in arqn.yaml first.", "Create Risk Levels")
                return@invokeLater
            }
            val answer = Messages.showInputDialog(mps.project,
                "How many risk levels does the methodology have? They are placed evenly on the common scale (${common.joinToString()}).",
                "Create Risk Levels", null, "${common.size}", object : InputValidator {
                    override fun checkInput(input: String) = input.trim().toIntOrNull()?.let { it in 1..20 } == true
                    override fun canClose(input: String) = checkInput(input)
                }) ?: return@invokeLater
            val count = answer.trim().toInt()
            var created: SNode? = null
            mps.modelAccess.executeCommand {
                val m = ref.resolve(mps.repository) ?: return@executeCommand
                val modelId = UUID.fromString(m.reference.modelId.toString().removePrefix("r:"))
                val mapper = NodeMapper()
                val used = HashSet<Long>()
                val element = mapper.fromYaml(yaml(count, common), NodeIds(modelId, "risk-levels", used))
                val file = mapper.newFile(NodeIds(modelId, "risk-levels-file", used).id(""))
                ArqnFiles.addElement(file, element)
                m.addRootNode(file)
                created = element
            }
            created?.let { EditorNavigator(mps).shallFocus(true).shallSelect(true).open(it.reference) }
        }
    }
}
