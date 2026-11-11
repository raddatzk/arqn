package arqn.analysis

import arqn.persistence.ArqnFiles
import arqn.persistence.ArqnFolderDataSource
import com.intellij.openapi.actionSystem.ActionUpdateThread
import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.ui.ComboBox
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.ui.components.JBScrollPane
import com.intellij.ui.table.JBTable
import jetbrains.mps.ide.actions.MPSCommonDataKeys
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import jetbrains.mps.smodel.ModelAccessHelper
import org.jetbrains.mps.openapi.model.SModelReference
import org.jetbrains.mps.openapi.model.SNodeReference
import java.awt.BorderLayout
import java.awt.Dimension
import java.awt.FlowLayout
import java.awt.event.MouseAdapter
import java.awt.event.MouseEvent
import javax.swing.JComponent
import javax.swing.JLabel
import javax.swing.JPanel
import javax.swing.table.DefaultTableModel

/**
 * *arqn: Risk Register…* on an arqn model (language design §5d): every risk of the model and of
 * the analyses it imports, each computed with its own methodology, on the common level scale, with
 * filters. A double click opens the risk.
 */
class RegisterAction : AnAction(), DumbAware {
    override fun getActionUpdateThread(): ActionUpdateThread = ActionUpdateThread.BGT

    override fun update(e: AnActionEvent) {
        e.presentation.isEnabledAndVisible = e.getData(MPSCommonDataKeys.CONTEXT_MODEL)?.source is ArqnFolderDataSource
    }

    override fun actionPerformed(e: AnActionEvent) {
        val mps = e.getData(MPSCommonDataKeys.MPS_PROJECT) ?: return
        val model = e.getData(MPSCommonDataKeys.CONTEXT_MODEL) ?: return
        RegisterDialog(mps, model.reference).show()
    }
}

private class RegisterDialog(private val mps: MPSProject, private val ref: SModelReference) : DialogWrapper(mps.project, false) {
    private class Row(val entry: RegisterEntry, val bundledIn: List<String>, val node: SNodeReference?)

    private val rows: List<Row> = ModelAccessHelper(mps.modelAccess).runReadAction<List<Row>> {
        val model = ref.resolve(mps.repository) ?: return@runReadAction emptyList()
        val models = EditorValues.registerOf(model)
        val bundledBy = models.firstOrNull()?.let { Register.bundled(it, models) }.orEmpty()
            .flatMap { (event, entries) -> entries.map { it.risk to event } }.groupBy({ it.first }, { it.second })
        val nodes = (listOf(model) + SNodeDomain.importedModels(model)).flatMap { ArqnFiles.elements(it) }
            .mapNotNull { n -> n.name?.let { it to n.reference } }.toMap()
        Register.entries(models).map { Row(it, bundledBy[it.risk].orEmpty(), nodes[it.risk]) }
    }

    private val columns = arrayOf("Level", "Risk", "Model", "Methodology", "Scenario", "Likelihood × impact", "Decision", "Bundled in")
    private val table = object : JBTable(object : DefaultTableModel(columns, 0) {
        override fun isCellEditable(row: Int, column: Int) = false
    }) {}
    private val modelFilter = ComboBox(arrayOf("All models") + rows.map { it.entry.model }.distinct())
    private val methodologyFilter = ComboBox(arrayOf("All methodologies") + rows.mapNotNull { it.entry.methodology }.distinct())
    /** The levels of the common scale the risks have, lowest first. */
    private val levels = rows.mapNotNull { r -> r.entry.level?.let { it to (r.entry.commonTitle ?: Register.LEVELS[it] ?: "") } }.distinct().sortedBy { it.first }
    private val levelFilter = ComboBox(arrayOf("Any level") + levels.map { (k, v) -> "≥ $k $v" })
    /** The common treatment options the risks are decided with (a decision without one counts as itself). */
    private val treatments = rows.mapNotNull { it.entry.commonDecision ?: it.entry.decision }.distinct()
    private val treatmentFilter = ComboBox(arrayOf("Any treatment") + treatments)
    private val count = JLabel()
    private var shown: List<Row> = emptyList()

    init {
        title = "arqn Risk Register — ${ref.name.longName}"
        isModal = false
        listOf(modelFilter, methodologyFilter, levelFilter, treatmentFilter).forEach { it.addActionListener { refresh() } }
        table.addMouseListener(object : MouseAdapter() {
            override fun mouseClicked(e: MouseEvent) {
                if (e.clickCount != 2) return
                val row = shown.getOrNull(table.rowAtPoint(e.point))?.node ?: return
                EditorNavigator(mps).shallFocus(true).shallSelect(true).open(row)
            }
        })
        refresh()
        init()
    }

    private fun refresh() {
        val model = modelFilter.selectedItem as String
        val methodology = methodologyFilter.selectedItem as String
        val minLevel = levelFilter.selectedIndex.takeIf { it > 0 }?.let { levels[it - 1].first } ?: 0
        shown = rows.filter { r ->
            (modelFilter.selectedIndex == 0 || r.entry.model == model) &&
                (methodologyFilter.selectedIndex == 0 || r.entry.methodology == methodology) &&
                (r.entry.level ?: 0) >= minLevel &&
                (treatmentFilter.selectedIndex == 0 || (r.entry.commonDecision ?: r.entry.decision) == treatmentFilter.selectedItem)
        }
        val data = table.model as DefaultTableModel
        data.rowCount = 0
        for (r in shown) {
            val e = r.entry
            data.addRow(arrayOf<Any?>(
                Register.levelText(e), e.risk, e.model, e.methodology ?: "–",
                listOfNotNull(e.scenario, e.scenarioTitle).joinToString(" — "),
                "${e.result?.feasibility ?: "?"} × ${e.result?.impact ?: "?"}", e.decisionText ?: "–", r.bundledIn.joinToString(),
            ))
        }
        count.text = "${shown.size} of ${rows.size} risks · levels on the common scale 1–5 · double click opens a risk"
    }

    override fun createCenterPanel(): JComponent = JPanel(BorderLayout(0, 6)).apply {
        add(JPanel(FlowLayout(FlowLayout.LEFT, 6, 0)).apply { add(modelFilter); add(methodologyFilter); add(levelFilter); add(treatmentFilter) }, BorderLayout.NORTH)
        add(JBScrollPane(table).apply { preferredSize = Dimension(980, 420) }, BorderLayout.CENTER)
        add(count, BorderLayout.SOUTH)
    }

    override fun createActions() = arrayOf(okAction.apply { putValue(javax.swing.Action.NAME, "Close") })
}
