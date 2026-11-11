package arqn.editor

import arqn.analysis.Links
import com.intellij.codeInsight.navigation.actions.GotoDeclarationHandler
import com.intellij.openapi.editor.Editor
import com.intellij.openapi.fileEditor.FileDocumentManager
import com.intellij.psi.PsiElement
import com.intellij.psi.impl.FakePsiElement
import jetbrains.mps.openapi.navigation.EditorNavigator
import jetbrains.mps.project.MPSProject
import org.jetbrains.mps.openapi.model.SNodeReference

/**
 * Cmd-click (Go to Declaration) on a `[[Name]]` link in a description tab ([DescriptionEditor])
 * opens the named element in the MPS editor. Other Markdown files are left alone.
 */
class LinkGotoDeclarationHandler : GotoDeclarationHandler {
    override fun getGotoDeclarationTargets(source: PsiElement?, offset: Int, editor: Editor): Array<PsiElement>? {
        val parent = source ?: return null
        val file = FileDocumentManager.getInstance().getFile(editor.document) ?: return null
        val from = DescriptionEditor.node(file) ?: return null
        val name = Links.at(editor.document.charsSequence, offset) ?: return null
        val (mps, target) = DescriptionView.find(from, name) ?: return null
        return arrayOf(ElementTarget(parent, name, mps, target))
    }

    /** Stands for the MPS node in the platform's navigation; navigating opens it in the MPS editor. */
    private class ElementTarget(
        private val parent: PsiElement,
        private val label: String,
        private val mps: MPSProject,
        private val target: SNodeReference,
    ) : FakePsiElement() {
        override fun getParent(): PsiElement = parent
        override fun getName(): String = label
        override fun getPresentableText(): String = label
        override fun canNavigate(): Boolean = true
        override fun navigate(requestFocus: Boolean) {
            EditorNavigator(mps).shallFocus(requestFocus).shallSelect(true).open(target)
        }
    }
}
