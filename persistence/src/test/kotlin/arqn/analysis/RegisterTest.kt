package arqn.analysis

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

/** Two methodologies side by side: the project's risks and the security analysis it builds on. */
class RegisterTest {
    private val project = Paths.get("../docs/examples/SmartHome.Project").toAbsolutePath().normalize()
    private val models = Register.load(project)

    @Test
    fun `each model is computed with its own methodology`() {
        assertEquals(listOf("SmartHome.Project", "SmartHome.Security", "SmartHome.Operations", "SmartHome.Safety", "VendorCloud.Security"), models.map { it.model })
        assertEquals(listOf("Methods.RiskManagement", "Methods.ISO-SAE-21434", "Methods.RiskManagement", "Methods.ISO-26262", "Methods.ISO-SAE-21434"), models.map { it.methodology })
        val project = models.first()
        // A risk event is rated directly: likelihood × the worst impact class.
        val staff = project.results.risks.getValue("R.Staff.Shortage")
        assertEquals(RiskResult("L.Likely", "I.Major", 5, "RL.High"), staff)
        // The project's methodology did not leak into the analysis it imports, and the other way round.
        val pairing = models[1].results.risks.getValue("R.BLE.Pairing")
        assertEquals("Impact.Major", pairing?.impact)
        assertTrue(project.entries.all { it.result?.impact?.startsWith("I.") == true && it.level != null }, project.entries.toString())
    }

    @Test
    fun `the register lists every risk, most severe first`() {
        val entries = Register.entries(models)
        assertEquals(models.sumOf { it.entries.size }, entries.size)
        assertEquals(entries.map { it.level ?: 0 }.sortedDescending(), entries.map { it.level ?: 0 })
        assertTrue(entries.any { it.model == "SmartHome.Security" && it.risk == "R.BLE.Pairing" })
        assertTrue(entries.any { it.model == "SmartHome.Project" && it.risk == "R.Staff.KeyPersonLeaves" })
    }

    @Test
    fun `a risk event bundles the risks its rule selects, as the analysis changes`() {
        val bundled = Register.bundled(models.first(), models).getValue("RE.Cyber.Major")
        assertTrue(bundled.isNotEmpty())
        assertTrue(bundled.all { it.model == "SmartHome.Security" && (it.level ?: 0) >= 3 }, bundled.toString())
        val expected = models[1].entries.filter { (it.level ?: 0) >= 3 }.map { it.risk }.toSet()
        assertEquals(expected, bundled.map { it.risk }.toSet())
    }

    @Test
    fun `the project report shows the register with the bundling event`() {
        val own = Register.ownElements(project)
        val all = YamlDomain.elements(project)
        val report = own.single { (it["name"] as? arqn.persistence.yaml.YScalar)?.value == "RP.ProjectRisks" }
        val analysis = YamlDomain.load(project)
        val html = arqn.report.ReportHtml.build(
            report, all, analysis, Calculator(analysis).compute(), "SmartHome.Project", "2026-11-09",
            arqn.diagram.Parts.names(own), { models },
        )
        assertTrue(html.contains(">Risk register</h2>"), html.take(500))
        assertTrue(html.contains("Methods.ISO-SAE-21434") && html.contains("Methods.RiskManagement"))
        assertTrue(html.contains("4 High"))
        assertTrue(html.contains(">RE.Cyber.Major<"), "bundled risks name the event that bundles them")
        java.nio.file.Files.createDirectories(Paths.get("build/reports"))
        java.nio.file.Files.writeString(Paths.get("build/reports/RP.ProjectRisks.html"), html)
    }
}
