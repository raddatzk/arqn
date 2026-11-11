package arqn.persistence.yaml

import org.snakeyaml.engine.v2.api.LoadSettings
import org.snakeyaml.engine.v2.common.ScalarStyle
import org.snakeyaml.engine.v2.composer.Composer
import org.snakeyaml.engine.v2.nodes.MappingNode
import org.snakeyaml.engine.v2.nodes.Node
import org.snakeyaml.engine.v2.nodes.ScalarNode
import org.snakeyaml.engine.v2.nodes.SequenceNode
import org.snakeyaml.engine.v2.parser.ParserImpl
import org.snakeyaml.engine.v2.scanner.StreamReader
import org.snakeyaml.engine.v2.schema.FailsafeSchema

/**
 * The YAML subset arqn reads and writes: mappings (ordered), sequences and string scalars.
 * Every scalar is a string; typing happens against the language (format spec §5.1, §7).
 */
sealed interface YNode

/** How the canonical writer emits a scalar. */
enum class ScalarKind {
    /** Plain if unambiguous for YAML 1.1 and 1.2 readers, otherwise double-quoted. */
    STRING,

    /** Always plain: integers, booleans, dates (format spec §7). */
    PLAIN,

    /** Always a literal block scalar: `text` properties (format spec §5.6). */
    TEXT,
}

data class YScalar(val value: String, val kind: ScalarKind = ScalarKind.STRING) : YNode

data class YList(val items: List<YNode>) : YNode

data class YMap(val entries: LinkedHashMap<String, YNode>) : YNode {
    constructor(vararg pairs: Pair<String, YNode>) : this(linkedMapOf(*pairs))

    operator fun get(key: String): YNode? = entries[key]
}

class YamlFormatException(message: String) : RuntimeException(message)

/** YAML 1.2 reader. Accepts any valid YAML; anchors and aliases are resolved, tags ignored. */
object YamlReader {
    fun read(text: String): YNode? = read(text, keepStyle = false)

    /**
     * [keepStyle]: plain scalars become [ScalarKind.PLAIN] and literal blocks [ScalarKind.TEXT], so
     * that writing the tree reproduces the source. Used to test the writer; the loader types
     * scalars from the language instead.
     */
    fun read(text: String, keepStyle: Boolean): YNode? {
        val settings = LoadSettings.builder().setSchema(FailsafeSchema()).build()
        val composer = Composer(settings, ParserImpl(settings, StreamReader(settings, text)))
        val node = composer.singleNode.orElse(null) ?: return null
        return convert(node, keepStyle)
    }

    /** All documents of a stream (`---` separated); empty documents are skipped (format spec §2). */
    fun readAll(text: String, keepStyle: Boolean = false): List<YNode> {
        val settings = LoadSettings.builder().setSchema(FailsafeSchema()).build()
        val composer = Composer(settings, ParserImpl(settings, StreamReader(settings, text)))
        val documents = ArrayList<YNode>()
        while (composer.hasNext()) {
            val node = composer.next()
            if (node is ScalarNode && node.value.isEmpty()) continue
            documents += convert(node, keepStyle)
        }
        return documents
    }

    private fun convert(node: Node, keepStyle: Boolean): YNode = when (node) {
        is ScalarNode -> YScalar(node.value, when {
            !keepStyle -> ScalarKind.STRING
            node.scalarStyle == ScalarStyle.LITERAL -> ScalarKind.TEXT
            node.scalarStyle == ScalarStyle.PLAIN -> ScalarKind.PLAIN
            else -> ScalarKind.STRING
        })
        is SequenceNode -> YList(node.value.map { convert(it, keepStyle) })
        is MappingNode -> {
            val entries = LinkedHashMap<String, YNode>()
            for (tuple in node.value) {
                val key = tuple.keyNode as? ScalarNode
                    ?: throw YamlFormatException("line ${tuple.keyNode.startMark.map { it.line + 1 }.orElse(0)}: keys must be scalars")
                if (entries.containsKey(key.value)) {
                    throw YamlFormatException("line ${key.startMark.map { it.line + 1 }.orElse(0)}: duplicate key '${key.value}'")
                }
                entries[key.value] = convert(tuple.valueNode, keepStyle)
            }
            YMap(entries)
        }
        else -> throw YamlFormatException("unsupported YAML node ${node.nodeType}")
    }
}

/**
 * Writes the canonical subset (format spec §7): UTF-8 text with LF, final newline, two-space
 * indentation, sequences indented under their key, block style only, no comments.
 */
object CanonicalYamlWriter {
    private const val INDENT = "  "

    /** Several documents in one file: separated by a `---` line, none before the first (format spec §7). */
    fun writeAll(documents: List<YNode>): String = documents.joinToString("---\n") { write(it) }

    fun write(root: YNode): String {
        val out = StringBuilder()
        when (root) {
            is YMap -> writeMapEntries(root, "", false, out)
            is YList -> writeListItems(root, "", out)
            is YScalar -> out.append(scalarInline(root, "")).append('\n')
        }
        return out.toString()
    }

    /** [continuesLine]: the first entry goes on an already started `- ` line. */
    private fun writeMapEntries(map: YMap, indent: String, continuesLine: Boolean, out: StringBuilder) {
        map.entries.entries.forEachIndexed { i, (key, value) ->
            if (!(i == 0 && continuesLine)) out.append(indent)
            out.append(scalarText(key)).append(':')
            writeValue(value, indent, out)
        }
    }

    /** Writes what follows `key:` of a map at [indent]: inline scalar, block scalar, or nested block. */
    private fun writeValue(value: YNode, indent: String, out: StringBuilder) {
        when (value) {
            is YScalar -> out.append(' ').append(scalarInline(value, indent + INDENT)).append('\n')
            is YMap -> {
                out.append('\n')
                writeMapEntries(value, indent + INDENT, false, out)
            }
            is YList -> {
                out.append('\n')
                writeListItems(value, indent + INDENT, out)
            }
        }
    }

    private fun writeListItems(list: YList, indent: String, out: StringBuilder) {
        for (item in list.items) {
            out.append(indent).append('-')
            when (item) {
                is YScalar -> out.append(' ').append(scalarInline(item, indent + INDENT)).append('\n')
                // An empty item (an entry still being edited) is a bare `-` line.
                is YMap -> if (item.entries.isEmpty()) out.append('\n') else {
                    out.append(' ')
                    writeMapEntries(item, indent + INDENT, true, out)
                }
                is YList -> {
                    out.append('\n')
                    writeListItems(item, indent + INDENT, out)
                }
            }
        }
    }

    private fun scalarInline(scalar: YScalar, blockIndent: String): String = when (scalar.kind) {
        ScalarKind.TEXT -> literalBlock(scalar.value, blockIndent)
        ScalarKind.PLAIN -> scalar.value
        ScalarKind.STRING -> scalarText(scalar.value)
    }

    fun scalarText(value: String): String = if (isPlainSafe(value)) value else doubleQuoted(value)

    /** `|` keeps one final newline, `|-` none, `|+` several; an indentation indicator if the text starts with a space. */
    private fun literalBlock(value: String, indent: String): String {
        val body = value.trimEnd('\n')
        val trailing = value.length - body.length
        val chomp = when (trailing) {
            0 -> "-"
            1 -> ""
            else -> "+"
        }
        val indicator = if (body.startsWith(" ") || body.startsWith("\n")) "2" else ""
        val sb = StringBuilder("|").append(indicator).append(chomp)
        val lines = if (trailing > 1) (body + "\n".repeat(trailing - 1)).split('\n') else body.split('\n')
        for (line in lines) {
            sb.append('\n')
            if (line.isNotEmpty()) sb.append(indent).append(line)
        }
        return sb.toString()
    }

    private val RESERVED = setOf("true", "false", "yes", "no", "on", "off", "y", "n", "null", "~")
    private const val INDICATORS = "-?:,[]{}#&*!|>'\"%@`"
    private val NUMBER_LIKE = listOf(
        Regex("[-+]?(\\.[0-9_]+|[0-9][0-9_]*(\\.[0-9_]*)?)([eE][-+]?[0-9]+)?"),
        Regex("[-+]?\\.(inf|Inf|INF)|\\.(nan|NaN|NAN)"),
        Regex("0x[0-9a-fA-F_]+|0o?[0-7_]+|0b[01_]+"),
        Regex("[-+]?[0-9][0-9_]*(:[0-5]?[0-9])+(\\.[0-9_]*)?"),
        Regex("[0-9]{4}-[0-9]{1,2}-[0-9]{1,2}([Tt ].*)?"),
    )

    /** Plain only if both YAML 1.1 and 1.2 readers see exactly this string (format spec §7). */
    fun isPlainSafe(value: String): Boolean {
        if (value.isEmpty() || value != value.trim()) return false
        if (value[0] in INDICATORS) return false
        if (value.endsWith(":") || ": " in value || " #" in value) return false
        if (value.any { it < ' ' || it == '\u007f' }) return false
        if (value.lowercase() in RESERVED) return false
        return NUMBER_LIKE.none { it.matches(value) }
    }

    private fun doubleQuoted(value: String): String {
        val sb = StringBuilder("\"")
        for (c in value) {
            when {
                c == '"' -> sb.append("\\\"")
                c == '\\' -> sb.append("\\\\")
                c == '\n' -> sb.append("\\n")
                c == '\t' -> sb.append("\\t")
                c < ' ' || c == '\u007f' -> sb.append("\\x").append("%02x".format(c.code))
                else -> sb.append(c)
            }
        }
        return sb.append('"').toString()
    }
}
