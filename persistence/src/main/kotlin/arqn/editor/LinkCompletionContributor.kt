package arqn.editor

import arqn.analysis.EditorValues
import arqn.analysis.Links
import com.intellij.codeInsight.completion.CompletionContributor
import com.intellij.codeInsight.completion.CompletionParameters
import com.intellij.codeInsight.completion.CompletionResultSet
import com.intellij.codeInsight.completion.InsertHandler
import com.intellij.codeInsight.completion.InsertionContext
import com.intellij.codeInsight.completion.PlainPrefixMatcher
import com.intellij.codeInsight.lookup.LookupElement
import com.intellij.codeInsight.lookup.LookupElementBuilder
import com.intellij.psi.PsiElement
import jetbrains.mps.smodel.ModelAccessHelper

/**
 * Completes `[[Name]]` links in a description tab ([DescriptionEditor]) with the names of the
 * element's model and its imports. Registered for the Markdown language when the platform's Markdown
 * plugin is present; other Markdown files are left alone.
 */
class LinkCompletionContributor : CompletionContributor() {

    override fun fillCompletionVariants(parameters: CompletionParameters, result: CompletionResultSet) {
        val file = parameters.originalFile.virtualFile ?: return
        val ref = DescriptionEditor.node(file) ?: return
        val mps = DescriptionEditor.project(file) ?: return
        val prefix = Links.openPrefix(parameters.editor.document.charsSequence, parameters.offset) ?: return
        val names = ModelAccessHelper(mps.modelAccess).runReadAction<Set<String>> {
            ref.resolve(mps.repository)?.model?.let { EditorValues.names(it) } ?: emptySet()
        }
        // Names that start with what was typed (ignoring case); no camel-hump or infix matches.
        val matching = result.withPrefixMatcher(PlainPrefixMatcher(prefix, true))
        names.sorted().forEach { matching.addElement(LookupElementBuilder.create(it).withInsertHandler(CloseLink)) }
        matching.stopHere()
    }

    /** Typing the second `[` of `[[` opens completion. */
    override fun invokeAutoPopup(position: PsiElement, typeChar: Char): Boolean = typeChar == '['

    /** Adds the closing `]]` unless it is already there, and puts the caret after it. */
    private object CloseLink : InsertHandler<LookupElement> {
        override fun handleInsert(context: InsertionContext, item: LookupElement) {
            val document = context.document
            val tail = context.tailOffset
            val after = document.charsSequence.subSequence(tail, minOf(tail + 2, document.textLength))
            if (after != "]]") document.insertString(tail, "]]")
            context.editor.caretModel.moveToOffset(tail + 2)
        }
    }
}
