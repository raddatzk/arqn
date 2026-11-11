package arqn.analysis

import org.jetbrains.mps.openapi.language.SNamedElement
import org.jetbrains.mps.openapi.language.SProperty
import org.jetbrains.mps.openapi.model.SNode

/** `[[Name]]` links in Markdown text such as descriptions (format spec §5.6). */
object Links {
    /** The Markdown properties of [node]: those of the language's `text` datatype (descriptions, rationales, …). */
    fun textProperties(node: SNode): List<SProperty> =
        node.concept.properties.filter { (it.type as? SNamedElement)?.name == "text" }

    private val LINK = Regex("""\[\[([^\[\]\n]+)]]""")

    /** The names the text links to, in order of first appearance. */
    fun names(text: String?): List<String> =
        if (text == null) emptyList()
        else LINK.findAll(text).map { it.groupValues[1].trim() }.filter { it.isNotEmpty() }.distinct().toList()

    /** The name of the link that [offset] lies in (brackets included), or null. */
    fun at(text: CharSequence, offset: Int): String? =
        LINK.findAll(text).firstOrNull { offset >= it.range.first && offset <= it.range.last + 1 }
            ?.groupValues?.get(1)?.trim()?.takeIf { it.isNotEmpty() }

    /**
     * What has been typed of a link that is still open at [offset] (`see [[TS.Lo` → `TS.Lo`), or null
     * if [offset] is not inside an unclosed `[[`.
     */
    fun openPrefix(text: CharSequence, offset: Int): String? {
        if (offset < 2 || offset > text.length) return null
        val start = text.lastIndexOf("[[", offset - 2)
        if (start < 0) return null
        val typed = text.subSequence(start + 2, offset)
        if (typed.any { it == '[' || it == ']' || it == '\n' }) return null
        return typed.toString()
    }
}
