package arqn.cli

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertThrows
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.io.TempDir
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.name
import kotlin.io.path.readText

/** The command line builds what the tool shows, from the YAML files alone. */
class ArqnCliTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()

    @TempDir
    lateinit var out: Path

    private fun run(vararg args: String) = ArqnCli.run(ArqnCli.parse(args.toList() + listOf("--out", out.toString(), "--date", "2026-11-09"))) {}

    @Test
    fun `all builds every report, system diagram and attack tree of a model`() {
        val files = run("all", examples.resolve("SmartHome.Security").toString()).map { out.relativize(it).toString() }
        assertTrue("reports/RP.Pairing.html" in files, files.toString())
        // The architecture's diagrams count: the analysis draws the item it analyses.
        assertTrue("diagrams/SD.Lock.svg" in files, files.toString())
        assertTrue("trees/TS.BLE.Pairing.svg" in files, files.toString())
        val report = out.resolve("reports/RP.Pairing.html").readText()
        assertTrue(report.contains("2026-11-09") && report.contains("<svg"), "the report has its date and its diagrams")
        assertTrue(out.resolve("trees/TS.BLE.Pairing.svg").readText().startsWith("<svg"))
    }

    @Test
    fun `named elements only, and a risk stands for its scenario's tree`() {
        val files = run("tree", examples.resolve("SmartHome.Security").toString(), "--of", "R.BLE.Pairing")
        assertEquals(listOf("R.BLE.Pairing.svg"), files.map { it.name })
        assertEquals(listOf("SD.Delivery.svg"), run("diagram", examples.resolve("SmartHome.Project").toString()).map { it.name })
    }

    @Test
    fun `mistakes end with an exit code and a message`() {
        val unknown = assertThrows(ArqnCli.Failure::class.java) { run("diagram", examples.resolve("SmartHome.Security").toString(), "--diagram", "SD.Nope") }
        assertEquals(1, unknown.code)
        assertTrue(unknown.message!!.contains("no system diagram named 'SD.Nope'"), unknown.message)
        assertEquals(2, assertThrows(ArqnCli.Failure::class.java) { ArqnCli.parse(listOf("bogus", examples.toString())) }.code)
        assertEquals(2, assertThrows(ArqnCli.Failure::class.java) { ArqnCli.parse(listOf("report", examples.toString())) }.code, "a folder without arqn.yaml")
    }
}
