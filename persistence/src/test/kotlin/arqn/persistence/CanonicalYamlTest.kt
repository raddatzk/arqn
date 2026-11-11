package arqn.persistence

import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.DynamicTest
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.TestFactory
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.readText

class CanonicalYamlTest {
    private val examples: Path = Paths.get("../docs/examples").toAbsolutePath().normalize()

    private fun exampleFiles(): List<Path> = Files.walk(examples).use { s ->
        s.filter { it.isRegularFile() && it.extension == "yaml" }.sorted().toList()
    }

    @TestFactory
    fun `every example file is canonical`(): List<DynamicTest> = exampleFiles().map { file ->
        DynamicTest.dynamicTest(examples.relativize(file).toString()) {
            val text = file.readText()
            // A file holds one element or several, one per YAML document.
            val documents = YamlReader.readAll(text, keepStyle = true)
            assertEquals(text, CanonicalYamlWriter.writeAll(documents), "writer output differs")
            // A plain scalar the writer would quote as a string must be a typed value.
            documents.flatMap { plainScalars(it) }.filter { !CanonicalYamlWriter.isPlainSafe(it) }.forEach {
                assertTrue(it.matches(TYPED_PLAIN), "'$it' is written plain but is not unambiguous")
            }
        }
    }

    @Test
    fun `several documents are separated by a single marker line`() {
        val text = "kind: A\nname: a\n---\nkind: B\nname: b\n"
        val documents = YamlReader.readAll(text)
        assertEquals(2, documents.size)
        assertEquals(text, CanonicalYamlWriter.writeAll(YamlReader.readAll(text, keepStyle = true)))
        // A leading marker and an empty document are accepted on reading.
        assertEquals(2, YamlReader.readAll("---\n$text---\n").size)
    }

    private fun plainScalars(node: YNode): List<String> = when (node) {
        is YScalar -> if (node.kind == ScalarKind.PLAIN) listOf(node.value) else emptyList()
        is YList -> node.items.flatMap { plainScalars(it) }
        is YMap -> node.entries.flatMap { (k, v) -> listOf(k).filter { false } + plainScalars(v) }
    }

    @Test
    fun `ambiguous strings are quoted`() {
        for (s in listOf("true", "No", "~", "17", "1.5", "2026-09-15", "> 6 months", "a: b", "x #y", " lead", "", "-x", "ends:")) {
            assertFalse(CanonicalYamlWriter.isPlainSafe(s), s)
        }
        for (s in listOf("S.Moderate", "≤ 1 day", "arqn 0.1.0", "I", "a:b", "Day")) {
            assertTrue(CanonicalYamlWriter.isPlainSafe(s), s)
        }
        assertEquals("\"say \\\"hi\\\"\\n\"", CanonicalYamlWriter.scalarText("say \"hi\"\n"))
    }

    @Test
    fun `text is always a literal block`() {
        val tree = YMap("a" to YScalar("one line", ScalarKind.TEXT), "b" to YScalar("two\n\nlines\n", ScalarKind.TEXT))
        assertEquals("a: |-\n  one line\nb: |\n  two\n\n  lines\n", CanonicalYamlWriter.write(tree))
    }

    companion object {
        private val TYPED_PLAIN = Regex("-?[0-9]+|true|false|[0-9]{4}-[0-9]{2}-[0-9]{2}")
    }

    @Test
    fun `an empty list item is a bare dash and does not swallow the next key`() {
        val tree = YMap(
            "refinedBy" to YMap("and" to YList(listOf(YScalar("AS.A"), YMap()))),
            "mitigatedBy" to YScalar("C.X"),
        )
        val text = CanonicalYamlWriter.write(tree)
        assertEquals("refinedBy:\n  and:\n    - AS.A\n    -\nmitigatedBy: C.X\n", text)
        val back = YamlReader.read(text) as YMap
        assertEquals(YScalar("C.X"), back["mitigatedBy"])
        assertEquals(2, ((back["refinedBy"] as YMap)["and"] as YList).items.size)
    }
}
