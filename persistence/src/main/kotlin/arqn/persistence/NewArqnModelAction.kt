package arqn.persistence

import com.intellij.openapi.actionSystem.ActionUpdateThread
import com.intellij.openapi.actionSystem.AnAction
import com.intellij.openapi.actionSystem.AnActionEvent
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.project.DumbAware
import com.intellij.openapi.ui.ComboBox
import com.intellij.openapi.ui.DialogWrapper
import com.intellij.openapi.ui.Messages
import com.intellij.openapi.ui.ValidationInfo
import com.intellij.ui.components.JBTextField
import com.intellij.util.ui.FormBuilder
import jetbrains.mps.ide.actions.MPSCommonDataKeys
import jetbrains.mps.ide.projectPane.ProjectPane
import jetbrains.mps.project.MPSProject
import jetbrains.mps.smodel.ModelAccessHelper
import jetbrains.mps.smodel.SModelInternal
import org.jetbrains.mps.openapi.model.EditableSModel
import org.jetbrains.mps.openapi.module.SModule
import java.nio.file.Files
import java.nio.file.Path
import java.util.UUID
import javax.swing.JComponent
import javax.swing.JLabel
import kotlin.io.path.isDirectory

/**
 * *New → arqn Model* on a module with an `arqn` model root: asks for the model name, its
 * methodology and the architecture it analyses (language design §3a), and creates the model folder
 * with its `arqn.yaml`. Replaces MPS's generic *New Model* dialog, whose storage-format field lists
 * only XML formats and is ignored for arqn roots anyway.
 */
class NewArqnModelAction : AnAction(), DumbAware {

    override fun getActionUpdateThread(): ActionUpdateThread = ActionUpdateThread.BGT

    override fun update(e: AnActionEvent) {
        val project = e.getData(MPSCommonDataKeys.MPS_PROJECT)
        val module = e.getData(MPSCommonDataKeys.CONTEXT_MODULE)
        e.presentation.isEnabledAndVisible = project != null && module != null && arqnRoot(project, module) != null
    }

    override fun actionPerformed(e: AnActionEvent) {
        val project = e.getData(MPSCommonDataKeys.MPS_PROJECT) ?: return
        val module = e.getData(MPSCommonDataKeys.CONTEXT_MODULE) ?: return
        val root = arqnRoot(project, module) ?: return
        val access = ModelAccessHelper(project.modelAccess)
        val choices = ModelChoices.of(root.sourceFolder())

        val dialog = NewModelDialog(project, choices) { name -> access.runReadAction<Boolean> { root.canCreateModel(name) } }
        if (!dialog.showAndGet()) return
        val name = dialog.modelName
        // A shipped methodology (ISO 26262) the project does not have yet is copied in first.
        dialog.methodology?.let { m -> root.sourceFolder()?.let { BuiltinModels.install(it, m) } }
            ?.takeIf { it.isNotEmpty() }
            ?.let { com.intellij.openapi.vfs.LocalFileSystem.getInstance().refreshNioFiles(it, false, true, null) }

        val model = access.executeCommand<EditableSModel?> {
            val created = root.createModel(name) as? EditableSModel ?: return@executeCommand null
            created.save()
            val source = created.source as? ArqnFolderDataSource
            if (source != null && (dialog.methodology != null || dialog.architecture != null)) {
                // The header names the methodology and the architecture; the model sees their elements.
                val id = UUID.fromString(created.modelId.toString().removePrefix("r:"))
                val header = ModelHeader(name, id, dialog.methodology, emptyList(), dialog.architecture)
                Files.writeString(source.folder.resolve(ArqnModelFolders.MODEL_HEADER), header.toYaml())
                ModelImports.resolve(source, header).forEach { (created as? SModelInternal)?.addModelImport(it) }
                created.save()
            }
            created
        }
        if (model == null) {
            Messages.showErrorDialog(project.project, "Could not create model '$name'. See the IDE log for details.", "New arqn Model")
            return
        }
        // Model creation triggers index updates; navigate afterwards, as MPS's own New Model action does.
        ApplicationManager.getApplication().invokeLater { ProjectPane.getInstance(project.project).selectModel(model, false) }
    }

    private fun arqnRoot(project: MPSProject, module: SModule): ArqnModelRoot? =
        ModelAccessHelper(project.modelAccess).runReadAction<ArqnModelRoot?> {
            if (module.isReadOnly) null
            else module.modelRoots.filterIsInstance<ArqnModelRoot>().firstOrNull { it.canCreateModels() }
        }
}

/**
 * The models next to a new one that it can build on: methodologies (they have risk levels, a risk
 * matrix or a risk formula) and
 * architectures (components, no methodology of their own).
 */
class ModelChoices(val methodologies: List<String>, val architectures: List<String>) {
    companion object {
        fun of(sourceFolder: Path?): ModelChoices {
            if (sourceFolder == null || !sourceFolder.isDirectory()) return ModelChoices(BuiltinModels.methodologies, emptyList())
            val models = Files.list(sourceFolder).use { s ->
                s.filter { Files.exists(it.resolve(ArqnModelFolders.MODEL_HEADER)) }.sorted().toList()
            }
            val methodologies = ArrayList<String>()
            val architectures = ArrayList<String>()
            for (folder in models) {
                val header = runCatching { ModelHeader.read(folder.resolve(ArqnModelFolders.MODEL_HEADER)) }.getOrNull() ?: continue
                val kinds = runCatching { arqn.analysis.Register.ownElements(folder) }.getOrDefault(emptyList())
                    .mapNotNull { (it["kind"] as? arqn.persistence.yaml.YScalar)?.value }.toSet()
                if (kinds.any { it in setOf("RiskMatrix", "RiskFormula", "RiskLevels") }) methodologies += header.name
                if (header.methodology == null && "Component" in kinds) architectures += header.name
            }
            // Methodologies arqn ships (ISO 26262) are offered also where the project does not have them yet.
            methodologies += BuiltinModels.methodologies.filter { it !in methodologies }
            return ModelChoices(methodologies.sorted(), architectures)
        }

        /** Name proposal for an analysis of [architecture]: `SmartHome.Safety` for `SmartHome`. */
        fun suggestedName(architecture: String?, methodology: String?): String? {
            architecture ?: return null
            // The methodology's own name, without a group prefix (`Methods.ISO-26262` → `ISO-26262`).
            val method = methodology?.substringAfterLast('.') ?: return null
            val kind = when {
                method.contains("26262") || method.contains("61508") -> "Safety"
                method.contains("21434") || method.contains("62443") -> "Security"
                method.contains("Project") -> "Project"
                method.contains("RiskManagement") -> "Risks"
                else -> method.substringBefore('-')
            }
            return "$architecture.$kind"
        }
    }
}

private class NewModelDialog(
    project: MPSProject,
    private val choices: ModelChoices,
    private val available: (String) -> Boolean,
) : DialogWrapper(project.project, true) {
    private val none = "(none)"
    private val nameField = JBTextField(24)
    private val methodologyBox = ComboBox(arrayOf(none) + choices.methodologies)
    private val architectureBox = ComboBox(arrayOf(none) + choices.architectures)
    private var nameTouched = false

    val modelName: String get() = nameField.text.trim()
    val methodology: String? get() = (methodologyBox.selectedItem as String).takeIf { it != none }
    val architecture: String? get() = (architectureBox.selectedItem as String).takeIf { it != none }

    init {
        title = "New arqn Model"
        // Until the name is typed, propose one from the architecture and the methodology.
        val propose = { if (!nameTouched) ModelChoices.suggestedName(architecture, methodology)?.let { nameField.text = it } }
        methodologyBox.addActionListener { propose() }
        architectureBox.addActionListener { propose() }
        nameField.addKeyListener(object : java.awt.event.KeyAdapter() {
            override fun keyTyped(e: java.awt.event.KeyEvent) { nameTouched = true }
        })
        init()
    }

    override fun createCenterPanel(): JComponent = FormBuilder.createFormBuilder()
        .addLabeledComponent("Methodology:", methodologyBox)
        .addTooltip("How the model's risks are rated. None for an architecture, a catalog or a methodology.")
        .addLabeledComponent("Architecture:", architectureBox)
        .addTooltip("The items, components and data this model analyses. None for an architecture itself.")
        .addLabeledComponent("Model name:", nameField)
        .addTooltip("Becomes the folder name. Further imports go into arqn.yaml.")
        .addComponent(JLabel(" "))
        .panel

    override fun getPreferredFocusedComponent(): JComponent = methodologyBox

    override fun doValidate(): ValidationInfo? = when {
        modelName.isEmpty() -> ValidationInfo("Enter a model name", nameField)
        !ArqnModelRoot.isValidModelName(modelName) -> ValidationInfo("Only letters, digits, '.', '_' and '-' are allowed", nameField)
        !available(modelName) -> ValidationInfo("A model named '$modelName' already exists", nameField)
        else -> null
    }
}
