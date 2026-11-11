package arqn.analysis

import arqn.persistence.ArqnModelRoot
import arqn.persistence.yaml.CanonicalYamlWriter
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertThrows
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.io.TempDir
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import java.time.LocalDate
import kotlin.io.path.exists
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.readText
import kotlin.io.path.relativeTo

class IterationCloserTest {
    private val examples: Path = Paths.get("../docs/examples").toAbsolutePath().normalize()

    @TempDir
    lateinit var tmp: Path

    private fun copyExamples(): Path {
        for (model in listOf("SmartHome.Security", "SmartHome", "Methods.ISO-SAE-21434", "Catalogs.STRIDE", "Catalogs.ControlClasses", "VendorCloud.Security", "VendorCloud", "Catalogs.ComponentTypes", "Catalogs.CommonRiskScale", "Catalogs.TreatmentOptions")) {
            examples.resolve(model).toFile().copyRecursively(tmp.resolve(model).toFile())
        }
        return tmp.resolve("SmartHome.Security")
    }

    private fun elementFiles(folder: Path): Map<String, String> = Files.walk(folder).use { paths ->
        paths.filter { it.isRegularFile() && it.name.endsWith(".yaml") && it.name != "arqn.yaml" && !it.relativeTo(folder).startsWith("iterations") && !it.relativeTo(folder).toString().startsWith(".") }
            .toList().associate { it.relativeTo(folder).toString() to it.readText() }
    }

    private val closing = IterationCloser.Closing("Alex Example", LocalDate.of(2026, 11, 6), "arqn 0.1.0", "I3", null)

    @Test
    fun `closing I2 copies the model, methodology and imports and freezes the results`() {
        val live = copyExamples()
        val liveResults = YamlDomain.resultsYaml(Calculator(YamlDomain.load(live)).compute())

        val closed = IterationCloser.close(live, closing)

        val snapshot = live.resolve("iterations/I2")
        assertEquals(snapshot, closed.folder)
        assertEquals(elementFiles(live), elementFiles(snapshot.resolve("model")))
        assertEquals(elementFiles(tmp.resolve("Methods.ISO-SAE-21434")), elementFiles(snapshot.resolve("methodology")))
        assertEquals(elementFiles(tmp.resolve("Catalogs.STRIDE")), elementFiles(snapshot.resolve("imports/Catalogs.STRIDE")))
        assertEquals(elementFiles(tmp.resolve("Catalogs.ControlClasses")), elementFiles(snapshot.resolve("imports/Catalogs.ControlClasses")))
        // The architecture it analyses, the template and the template's architecture are frozen too.
        for (model in listOf("SmartHome", "VendorCloud.Security", "VendorCloud", "Catalogs.ComponentTypes"))
            assertEquals(elementFiles(tmp.resolve(model)), elementFiles(snapshot.resolve("imports/$model")), model)
        assertFalse(snapshot.resolve("model/arqn.yaml").exists())

        assertEquals(
            """
            kind: Iteration
            title: Authenticated unlock commands; hub and sensors added
            model: SmartHome.Security
            closed: 2026-11-06
            closedBy: Alex Example
            tool: arqn 0.1.0

            """.trimIndent(),
            snapshot.resolve("iteration.yaml").readText(),
        )
        // The frozen values are those of the live model at closing time.
        assertEquals(CanonicalYamlWriter.write(liveResults), snapshot.resolve("results.yaml").readText())

        // The next iteration is open; everything else in the header stays as it was.
        val header = live.resolve("arqn.yaml").readText()
        assertEquals(
            examples.resolve("SmartHome.Security/arqn.yaml").readText()
                .replace("iteration:\n  name: I2\n  title: Authenticated unlock commands; hub and sensors added\n", "iteration:\n  name: I3\n"),
            header,
        )
        // The example already marks iterations/ as generated; the line is not added twice.
        assertEquals(examples.resolve("SmartHome.Security/.gitattributes").readText(), live.resolve(".gitattributes").readText())

        // The model root finds the new snapshot next to I1.
        val found = ArqnModelRoot.findDataSources(tmp).filter { it.snapshot }.map { it.folder.name }
        assertEquals(listOf("I1", "I2"), found)
    }

    @Test
    fun `a closed iteration cannot be closed again, and nothing changes`() {
        val live = copyExamples()
        IterationCloser.close(live, closing)
        val header = live.resolve("arqn.yaml").readText()
        // Pretend the header still names I2.
        Files.writeString(live.resolve("arqn.yaml"), header.replace("name: I3", "name: I2"))
        val e = assertThrows(IllegalArgumentException::class.java) {
            IterationCloser.close(live, IterationCloser.Closing(null, LocalDate.of(2026, 11, 7), "arqn", "I3", null))
        }
        assertTrue(e.message!!.contains("already closed"))
        assertTrue(live.resolve("iterations/I2/results.yaml").exists())
    }

    @Test
    fun `next iteration names count up`() {
        assertEquals("I3", IterationCloser.nextName("I2"))
        assertEquals("I10", IterationCloser.nextName("I9"))
        assertEquals("Release-2.1", IterationCloser.nextName("Release-2.0"))
        assertEquals("Draft2", IterationCloser.nextName("Draft"))
    }
}
