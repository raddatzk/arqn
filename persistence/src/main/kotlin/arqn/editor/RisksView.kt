package arqn.editor

import arqn.analysis.CloseIterationAction
import arqn.analysis.EditorValues
import arqn.analysis.Iterations
import arqn.analysis.SNodeDomain
import arqn.persistence.ArqnFiles
import arqn.persistence.ArqnFolderDataSource
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import com.intellij.openapi.Disposable
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.project.Project
import com.intellij.openapi.ui.ComboBox
import com.intellij.openapi.util.Disposer
import com.intellij.openapi.wm.ToolWindow
import com.intellij.openapi.wm.ToolWindowFactory
import com.intellij.ui.components.JBLabel
import com.intellij.ui.components.JBScrollPane
import com.intellij.ui.components.JBTabbedPane
import com.intellij.ui.content.ContentFactory
import com.intellij.ui.table.JBTable
import jetbrains.mps.ide.project.ProjectHelper
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import jetbrains.mps.smodel.ModelAccessHelper
import org.jetbrains.mps.openapi.language.SConcept
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeUtil
import java.awt.BorderLayout
import java.awt.FlowLayout
import java.awt.event.HierarchyEvent
import java.awt.event.MouseAdapter
import java.awt.event.MouseEvent
import javax.swing.DefaultCellEditor
import javax.swing.JButton
import javax.swing.JPanel
import javax.swing.table.AbstractTableModel

/** Registers the risk overview as a tool window (format spec §10, language design §5d). */
class RisksToolWindowFactory : ToolWindowFactory, DumbAware {
    override fun createToolWindowContent(project: Project, toolWindow: ToolWindow) {
        val mps = ProjectHelper.fromIdeaProject(project) ?: return
        val panel = RisksPanel(mps)
        Disposer.register(toolWindow.disposable, panel)
        toolWindow.contentManager.addContent(ContentFactory.getInstance().createContent(panel, "", false))
    }
}

/**
 * Every risk of an analysis with its treatment, iteration by iteration: in the open iteration the
 * decision and its rationale are edited right in the table; a closed one shows its frozen state.
 * *Close Iteration…* closes the open one. Compared with another iteration, the table marks what
 * changed for each risk, and *Changes* lists what changed in the item and the analysis, with the
 * risks each change affects. A double click opens the risk or element (in a closed iteration, in its
 * snapshot).
 */
class RisksPanel(private val mps: MPSProject) : JPanel(BorderLayout()), Disposable {
    private val access = ModelAccessHelper(mps.modelAccess)

    private val modelBox = ComboBox<String>()
    private val iterationBox = ComboBox<String>()
    private val compareBox = ComboBox<String>()
    private val info = JBLabel()
    private val closeButton = JButton("Close Iteration…")
    private val approveButton = JButton("Approve…")
    private val correctButton = JButton("Record Correction…")

    private var models: Map<String, SModel> = emptyMap()
    private var iterations: List<Iterations.Info> = emptyList()
    private var state: Iterations.State? = null
    private var diff: Iterations.Diff? = null
    /** The older and the newer side of the comparison. */
    private var older: Iterations.State? = null
    private var newer: Iterations.State? = null
    /** The closed iteration shown as a read-only model right now. */
    private var shown: Pair<org.jetbrains.mps.openapi.module.SModule, java.nio.file.Path>? = null
    private val takeOverButton = JButton("Take Over")
    private var rows: List<Iterations.RiskRow> = emptyList()
    private var options: List<String> = emptyList()
    private var updating = false

    private val risks = object : AbstractTableModel() {
        val columns = listOf("Risk", "Scenario", "Likelihood × impact", "Level", "With planned controls", "Decision", "Rationale", "Covered by", "Warnings", "Change")
        override fun getRowCount() = rows.size
        override fun getColumnCount() = if (diff != null) columns.size else columns.size - 1
        override fun getColumnName(column: Int) = columns[column]
        override fun isCellEditable(row: Int, column: Int) = state?.info?.open == true && (column == 5 || column == 6)
        override fun getValueAt(row: Int, column: Int): Any? {
            val r = rows[row]
            return when (column) {
                0 -> r.risk
                1 -> listOfNotNull(r.scenario, r.scenarioTitle).joinToString(" — ")
                2 -> "${r.result?.feasibility ?: "?"} × ${r.result?.impact ?: "?"}"
                3 -> r.levelText
                4 -> r.targetText ?: ""
                5 -> r.decision ?: ""
                6 -> r.rationale?.lines()?.firstOrNull().orEmpty()
                7 -> r.coveredBy.joinToString()
                8 -> r.warnings.joinToString("; ")
                else -> diff?.risks?.get(r.risk)?.text.orEmpty()
            }
        }
        override fun setValueAt(value: Any?, row: Int, column: Int) {
            val r = rows[row]
            val text = (value as? String)?.trim().orEmpty()
            when (column) {
                5 -> if (text != (r.decision ?: "")) edit(r.risk, decision = text.ifEmpty { null }, rationale = r.rationale)
                6 -> if (text != (r.rationale?.lines()?.firstOrNull() ?: "")) edit(r.risk, decision = r.decision, rationale = text.ifEmpty { null })
            }
        }
    }

    private val changes = object : AbstractTableModel() {
        val columns = listOf("Kind", "Element", "Change", "Fields", "Affects risks")
        val list get() = diff?.elements.orEmpty()
        override fun getRowCount() = list.size
        override fun getColumnCount() = columns.size
        override fun getColumnName(column: Int) = columns[column]
        override fun getValueAt(row: Int, column: Int): Any = list[row].let { c ->
            when (column) {
                0 -> c.kind
                1 -> c.name
                2 -> c.change.name.lowercase()
                3 -> c.keys.joinToString()
                else -> c.affectedRisks.joinToString()
            }
        }
    }

    private val riskTable = JBTable(risks)
    private val changeTable = JBTable(changes)
    private val tabs = JBTabbedPane()

    init {
        val top = JPanel(FlowLayout(FlowLayout.LEFT, 6, 2))
        top.add(JBLabel("Analysis:")); top.add(modelBox)
        top.add(JBLabel("Iteration:")); top.add(iterationBox)
        top.add(JBLabel("Compare with:")); top.add(compareBox)
        top.add(closeButton)
        top.add(approveButton)
        top.add(correctButton)
        top.add(JButton("Refresh").apply { addActionListener { reload() } })
        add(JPanel(BorderLayout()).apply { add(top, BorderLayout.NORTH); add(info, BorderLayout.SOUTH) }, BorderLayout.NORTH)
        tabs.addTab("Risks", JBScrollPane(riskTable))
        tabs.addTab("Changes", JPanel(BorderLayout()).apply {
            add(JPanel(FlowLayout(FlowLayout.LEFT, 6, 2)).apply { add(takeOverButton) }, BorderLayout.NORTH)
            add(JBScrollPane(changeTable), BorderLayout.CENTER)
        })
        add(tabs, BorderLayout.CENTER)

        modelBox.addActionListener { if (!updating) loadIterations() }
        iterationBox.addActionListener { if (!updating) loadCompareChoices() }
        compareBox.addActionListener { if (!updating) loadState() }
        closeButton.addActionListener { closeIteration() }
        approveButton.addActionListener { approve() }
        takeOverButton.addActionListener { takeOver() }
        changeTable.selectionModel.addListSelectionListener { updateTakeOver() }
        correctButton.addActionListener { correct() }
        riskTable.addMouseListener(doubleClick(riskTable) { row -> open(rows[row].risk, removed = diff?.risks?.get(rows[row].risk)?.change == Iterations.Change.REMOVED) })
        changeTable.addMouseListener(doubleClick(changeTable) { row -> changes.list[row].let { open(it.name, removed = it.change == Iterations.Change.REMOVED) } })
        // Up to date whenever the window is shown again.
        addHierarchyListener { e -> if (e.changeFlags and HierarchyEvent.SHOWING_CHANGED.toLong() != 0L && isShowing) reload() }
        reload()
    }

    override fun dispose() {
        show(null)
    }

    /** Loads the closed iteration in [snapshot] as a read-only model while it is selected; null hides it. */
    private fun show(snapshot: java.nio.file.Path?) {
        val module = currentModel()?.module
        val next = if (snapshot != null && module != null) module to snapshot else null
        if (next == shown) return
        mps.modelAccess.runWriteAction {
            shown?.let { (m, f) -> arqn.persistence.ArqnModelRoot.showSnapshot(m, f, false) }
            next?.let { (m, f) -> arqn.persistence.ArqnModelRoot.showSnapshot(m, f, true) }
        }
        shown = next
    }

    // ------------------------------------------------------------ loading

    /** Analyses (live arqn models with risks), keeping the current choices where they still exist. */
    private fun reload() {
        val keep = modelBox.selectedItem as? String
        models = access.runReadAction<Map<String, SModel>> {
            mps.projectModules.flatMap { it.models }
                .filter { m -> (m.source as? ArqnFolderDataSource)?.snapshot == false && ArqnFiles.elements(m).any { it.concept.name == "Risk" } }
                .sortedBy { it.name.longName }.associateBy { it.name.longName }
        }
        updating = true
        modelBox.removeAllItems()
        models.keys.forEach { modelBox.addItem(it) }
        if (keep != null && keep in models) modelBox.selectedItem = keep
        updating = false
        loadIterations(iterationBox.selectedItem as? String, compareBox.selectedItem as? String)
    }

    private fun currentModel(): SModel? = models[modelBox.selectedItem as? String]
    private fun folder(model: SModel) = (model.source as? ArqnFolderDataSource)?.folder

    private fun loadIterations(keepIteration: String? = null, keepCompare: String? = null) {
        val folder = currentModel()?.let { folder(it) }
        iterations = folder?.let { Iterations.list(it) }.orEmpty()
        updating = true
        iterationBox.removeAllItems()
        iterations.forEach { iterationBox.addItem(it.label) }
        // The open iteration by default.
        iterationBox.selectedItem = keepIteration?.takeIf { k -> iterations.any { it.label == k } } ?: iterations.lastOrNull()?.label
        updating = false
        loadCompareChoices(keepCompare)
    }

    private fun loadCompareChoices(keep: String? = null) {
        val selected = iterations.firstOrNull { it.label == iterationBox.selectedItem }
        updating = true
        compareBox.removeAllItems()
        compareBox.addItem(NONE)
        iterations.filter { it != selected }.forEach { compareBox.addItem(it.label) }
        // By default the iteration before the selected one.
        val previous = iterations.indexOf(selected).takeIf { it > 0 }?.let { iterations[it - 1].label }
        compareBox.selectedItem = keep?.takeIf { k -> k == NONE || iterations.any { it.label == k && it != selected } } ?: previous ?: NONE
        updating = false
        loadState()
    }

    private fun stateOf(model: SModel, info: Iterations.Info): Iterations.State? = if (info.open) {
        access.runReadAction<Iterations.State?> {
            val results = EditorValues.resultsOf(model) ?: return@runReadAction null
            Iterations.State(info, SNodeDomain.analysedElements(model), results)
        }
    } else folder(model)?.let { runCatching { Iterations.closed(it, info) }.getOrNull() }

    private fun loadState() {
        val model = currentModel()
        val selected = iterations.firstOrNull { it.label == iterationBox.selectedItem }
        state = if (model != null && selected != null) stateOf(model, selected) else null
        // A closed iteration is loaded as a read-only model while selected: its elements open in the editor, its diagrams draw.
        show(if (model != null && selected != null && !selected.open) folder(model)?.resolve(arqn.persistence.ArqnModelFolders.ITERATIONS_FOLDER)?.resolve(selected.name) else null)
        val base = iterations.firstOrNull { it.label == compareBox.selectedItem }
        val baseState = if (model != null && base != null && state != null) stateOf(model, base) else null
        // Changes always read forward in time: from the older to the newer iteration.
        val baseFirst = base != null && iterations.indexOf(base) < iterations.indexOf(selected)
        older = if (baseState == null) null else if (baseFirst) baseState else state
        newer = if (baseState == null) null else if (baseFirst) state else baseState
        diff = if (older != null && newer != null) Iterations.diff(older!!, newer!!) else null
        rows = state?.let { s ->
            val own = Iterations.rows(s)
            // A risk that is gone since the compared iteration stays visible, marked as removed.
            val removed = diff?.risks?.values?.filter { it.change == Iterations.Change.REMOVED }?.map { it.risk }.orEmpty()
            own + removed.filter { r -> own.none { it.risk == r } }.map { Iterations.RiskRow(it, null, null, null, null, "", null, null, null, emptyList(), emptyList()) }
        }.orEmpty()
        options = model?.takeIf { state?.info?.open == true }?.let { decisionOptions(it) }.orEmpty()
        risks.fireTableStructureChanged()
        changes.fireTableDataChanged()
        riskTable.columnModel.takeIf { it.columnCount > 5 }?.getColumn(5)?.cellEditor = DefaultCellEditor(ComboBox(arrayOf("") + options.toTypedArray()))
        closeButton.isVisible = state?.info?.open == true
        approveButton.isVisible = state?.info?.open == false
        correctButton.isVisible = state?.info?.open == false
        tabs.setTitleAt(1, "Changes" + (diff?.elements?.size?.let { " ($it)" } ?: ""))
        takeOverButton.text = older?.let { "Take Over from ${it.info.name}" } ?: "Take Over"
        updateTakeOver()
        info.text = describe(selected, base)
    }

    private fun describe(selected: Iterations.Info?, base: Iterations.Info?): String {
        selected ?: return "No analysis with risks."
        val closed = if (selected.open) "" else currentModel()?.let { folder(it) }?.let { f ->
            val approval = runCatching { Iterations.approvalStatus(f, selected.name).text }.getOrDefault("")
            val outdated = runCatching { Iterations.outdated(f, selected.name) }.getOrDefault(false)
            "  Closed iteration, as frozen; $approval." + if (outdated) " Its files no longer give the frozen results: record the correction." else ""
        }.orEmpty()
        val d = diff ?: return if (selected.open) "  Open iteration: decisions and rationales are edited in the table." else closed
        if (!selected.open) return closed + " Since ${base?.name}: " + (d.itemSummary()?.let { "item $it" } ?: "item unchanged") + "."
        val item = d.itemSummary()?.let { "item: $it" } ?: "item unchanged"
        val changedRisks = d.risks.size.takeIf { it > 0 }?.let { "$it risks changed" } ?: "no risk changed"
        return "  Since ${base?.name}: $item; $changedRisks."
    }

    /** The treatment options a decision can name: the methodology's own, else the common ones. */
    private fun decisionOptions(model: SModel): List<String> = access.runReadAction<List<String>> {
        val elements = SNodeDomain.elements(model, withImports = true)
        fun options(kind: String) = elements.filter { (it["kind"] as? YScalar)?.value == kind }
            .flatMap { (it["options"] as? YList)?.items.orEmpty() }.mapNotNull { ((it as? YMap)?.get("name") as? YScalar)?.value }
        options("TreatmentOptions") + options("CommonTreatmentOptions")
    }

    // ------------------------------------------------------------ editing

    /** Sets a risk's decision and rationale in the open iteration (no decision: no treatment). */
    private fun edit(risk: String, decision: String?, rationale: String?) {
        val model = currentModel() ?: return
        mps.modelAccess.executeCommand {
            val node = find(model, risk, listOf(model)) ?: return@executeCommand
            val link = node.concept.containmentLinks.firstOrNull { it.name == "treatment" } ?: return@executeCommand
            val existing = node.getChildren(link).firstOrNull()
            if (decision == null) {
                existing?.let { node.removeChild(it) }
                return@executeCommand
            }
            val treatment = existing ?: model.createNode(link.targetConcept as SConcept).also { node.addChild(link, it) }
            val option = find(model, decision, listOf(model) + SNodeDomain.importedModels(model))
            treatment.concept.referenceLinks.firstOrNull { it.name == "decision" }?.let { treatment.setReferenceTarget(it, option) }
            treatment.concept.properties.firstOrNull { it.name == "rationale" }?.let { treatment.setProperty(it, rationale) }
        }
        loadState()
    }

    private fun find(model: SModel, name: String, among: List<SModel>): SNode? =
        among.asSequence().flatMap { it.rootNodes.asSequence() }.flatMap { SNodeUtil.getDescendants(it).asSequence() }.firstOrNull { it.name == name }

    // ------------------------------------------------------------ navigation and closing

    /**
     * Opens [name] in the selected iteration; one that is gone, in the compared one. In the open
     * iteration that is the element in the editor; a closed one is no model, so its file opens.
     */
    private fun open(name: String, removed: Boolean) {
        val model = currentModel() ?: return
        val info = if (removed) iterations.firstOrNull { it.label == compareBox.selectedItem } else state?.info
        info ?: return
        if (!info.open) {
            // In the snapshot model while it is shown, else in the snapshot's file.
            val inSnapshot = access.runReadAction<SNode?> {
                mps.repository.modules.asSequence().flatMap { it.models.asSequence() }
                    .firstOrNull { it.name.longName == "${model.name.longName}@${info.name}" }?.let { find(it, name, listOf(it)) }
            }
            if (inSnapshot != null) {
                EditorNavigator(mps).shallFocus(true).shallSelect(true).open(inSnapshot.reference)
                return
            }
            val (file, line) = folder(model)?.let { Iterations.fileOf(it, info.name, name) } ?: return
            val vfile = com.intellij.openapi.vfs.LocalFileSystem.getInstance().refreshAndFindFileByNioFile(file) ?: return
            com.intellij.openapi.fileEditor.OpenFileDescriptor(mps.project, vfile, line, 0).navigate(true)
            return
        }
        val node = access.runReadAction<SNode?> { find(model, name, SNodeDomain.analysedModels(model)) } ?: return
        EditorNavigator(mps).shallFocus(true).shallSelect(true).open(node.reference)
    }

    private fun selectedClosed(): Pair<java.nio.file.Path, String>? {
        val info = state?.info?.takeIf { !it.open } ?: return null
        return currentModel()?.let { folder(it) }?.let { it to info.name }
    }

    /** Records an approval of the selected closed iteration (format spec §10.4). */
    private fun approve() {
        val (folder, iteration) = selectedClosed() ?: return
        val status = Iterations.approvalStatus(folder, iteration)
        val roles = (status.missing + status.required + status.valid.map { it.role }).distinct()
        if (roles.isEmpty()) {
            com.intellij.openapi.ui.Messages.showInfoMessage(this, "The iteration's methodology names no roles.", "Approve $iteration")
            return
        }
        val role = com.intellij.openapi.ui.Messages.showEditableChooseDialog(
            "Approve iteration $iteration as:", "Approve $iteration", null, roles.toTypedArray(), status.missing.firstOrNull() ?: roles.first(), null,
        ) ?: return
        val by = com.intellij.openapi.ui.Messages.showInputDialog(this, "Approved by:", "Approve $iteration", null, System.getProperty("user.name"), null)
            ?.trim()?.takeIf { it.isNotEmpty() } ?: return
        val comment = com.intellij.openapi.ui.Messages.showMultilineInputDialog(mps.project, "Comment (optional):", "Approve $iteration", "", null, null)
        Iterations.approve(folder, iteration, Iterations.Approval(role, by, java.time.LocalDate.now().toString(), comment))
        loadState()
    }

    /** After the snapshot's files were corrected by hand: records why and recomputes its results (format spec §10.3). */
    private fun correct() {
        val (folder, iteration) = selectedClosed() ?: return
        val reason = com.intellij.openapi.ui.Messages.showMultilineInputDialog(
            mps.project, "What was corrected in $iteration, and why? The results are recomputed from its files.", "Record Correction", "", null, null,
        )?.trim()?.takeIf { it.isNotEmpty() } ?: return
        Iterations.correct(folder, iteration, java.time.LocalDate.now().toString(), reason)
        loadState()
    }

    private fun closeIteration() {
        val model = currentModel() ?: return
        if (CloseIterationAction().run(mps, model)) reload()
    }

    /**
     * The selected change can be taken over from the older iteration into the open one: the element
     * was changed or removed since, and is a whole element of a file there (a part written in place is
     * taken over with the element it belongs to).
     */
    private fun takeOverCandidate(): Iterations.ElementChange? {
        val row = changeTable.selectedRow.takeIf { it >= 0 } ?: return null
        val change = changes.list.getOrNull(changeTable.convertRowIndexToModel(row)) ?: return null
        if (newer?.info?.open != true || change.change == Iterations.Change.ADDED) return null
        return change.takeIf { older?.topLevel(it.name) != null }
    }

    private fun updateTakeOver() {
        takeOverButton.isEnabled = takeOverCandidate() != null
        takeOverButton.isVisible = newer?.info?.open == true
    }

    /** Takes the selected element over from the older iteration into the open one, as it was there (undoable). */
    private fun takeOver() {
        val change = takeOverCandidate() ?: return
        val from = older ?: return
        val yaml = from.topLevel(change.name) ?: return
        val model = currentModel() ?: return
        mps.modelAccess.executeCommand {
            val models = SNodeDomain.analysedModels(model)
            val existing = models.asSequence().flatMap { ArqnFiles.elements(it).asSequence() }.firstOrNull { it.name == change.name }
            // A removed element goes back where it was: the architecture or the analysis.
            val target = existing?.model ?: (if (change.name in from.architecture) models.getOrNull(1) else null) ?: model
            val modelId = java.util.UUID.fromString(target.reference.modelId.toString().removePrefix("r:"))
            val ids = arqn.persistence.NodeIds(modelId, "takeover/${change.name}/${System.nanoTime()}", HashSet())
            val mapper = arqn.persistence.NodeMapper()
            val restored = mapper.fromYaml(yaml, ids)
            if (existing != null && existing.concept == restored.concept) copyInto(existing, restored)
            else {
                existing?.parent?.let { p -> p.removeChild(existing) } ?: existing?.let { target.removeRootNode(it) }
                val file = mapper.newFile(ids.id("file"))
                ArqnFiles.addElement(file, restored)
                target.addRootNode(file)
            }
        }
        loadState()
    }

    /** Makes [old] what [restored] is, keeping [old]'s identity so that references to it stay. */
    private fun copyInto(old: SNode, restored: SNode) {
        old.concept.properties.forEach { p -> old.setProperty(p, restored.getProperty(p)) }
        old.concept.containmentLinks.forEach { link ->
            old.getChildren(link).toList().forEach { old.removeChild(it) }
            restored.getChildren(link).toList().forEach { restored.removeChild(it); old.addChild(link, it) }
        }
        old.concept.referenceLinks.forEach { link ->
            val ref = restored.getReference(link)
            val name = (ref as? jetbrains.mps.smodel.DynamicReference)?.resolveInfo ?: ref?.targetNode?.name
            if (name == null) old.setReferenceTarget(link, null) else old.setReference(link, org.jetbrains.mps.openapi.model.ResolveInfo.of(name))
        }
    }

    private fun doubleClick(table: JBTable, action: (Int) -> Unit) = object : MouseAdapter() {
        override fun mouseClicked(e: MouseEvent) {
            if (e.clickCount != 2) return
            val row = table.rowAtPoint(e.point).takeIf { it >= 0 } ?: return
            if (table.isCellEditable(row, table.columnAtPoint(e.point))) return
            action(table.convertRowIndexToModel(row))
        }
    }

    companion object {
        const val ID = "arqn Risks"
        private const val NONE = "no comparison"
    }
}
