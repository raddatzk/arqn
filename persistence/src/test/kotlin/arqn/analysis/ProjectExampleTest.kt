package arqn.analysis

import arqn.assistant.Proposals
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

/** Project risks on the project's structure: work packages, deliverables, teams and suppliers as the item. */
class ProjectExampleTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()
    private val project = examples.resolve("SmartHome.Project")

    private fun name(e: YMap) = (e["name"] as? YScalar)?.value
    private fun names(e: YMap, key: String) = (e[key] as? YList)?.items?.mapNotNull { (it as? YScalar)?.value }.orEmpty()

    @Test
    fun `the project analyses its delivery structure, typed from the project structure catalog`() {
        assertEquals("SmartHome.Delivery", ModelHeader.read(project.resolve("arqn.yaml")).architecture)
        val delivery = arqn.diagram.Parts.flatten(Register.analysedElements(project))
        val types = arqn.diagram.Parts.types(delivery)
        assertEquals("Deliverable", types["D.OneTimePin"])
        assertEquals("Team", types["Team.Cloud"], "a team takes its type from the template it is an instance of")
        // Every risk event names what it hits; a supplier delay also hits the product's component.
        val events = delivery.filter { (it["kind"] as? YScalar)?.value == "RiskEvent" }.associateBy { name(it) }
        assertEquals(listOf("Supplier.ChipVendor", "RadioChip"), names(events.getValue("RE.Supplier.ChipLate"), "actsOn"))
        // All names stay unique across everything the project sees.
        val all = arqn.diagram.Parts.flatten(YamlDomain.elements(project)).mapNotNull { name(it) }
        assertEquals(all.size, all.toSet().size, all.groupBy { it }.filter { it.value.size > 1 }.keys.toString())
    }

    @Test
    fun `a risk event on a template is proposed for every instance, with the template's likelihood and consequences`() {
        val own = Register.analysedElements(project)
        val imported = ModelHeader.closure(project).filter { it != "SmartHome.Delivery" }
            .flatMap { Register.ownElements(project.resolveSibling(it)) }
        assertEquals(emptyList<String>(), Proposals.compute(own, imported).map { it.id })

        val withoutCloud = own.filter { name(it) !in setOf("RE.Team.Cloud.KeyPersonLeaves", "R.Team.Cloud.KeyPersonLeaves") }
        val proposals = Proposals.compute(withoutCloud, imported)
        assertEquals(listOf("threat:RE.KeyPersonLeaves@Team.Cloud", "risk:RE.Team.Cloud.KeyPersonLeaves"), proposals.map { it.id })
        val event = proposals.first().element
        assertEquals("RiskEvent", (event["kind"] as YScalar).value)
        assertEquals("RE.Team.Cloud.KeyPersonLeaves", name(event))
        assertEquals("L.Possible", (event["likelihood"] as YScalar).value)
        assertEquals(listOf("DS.Launch.Delayed"), names(event, "consequences"))
        // The firmware team is covered by an event based on the template; the template itself gets no risk.
        assertTrue(proposals.none { "Team.Firmware" in it.id || it.id == "risk:RE.KeyPersonLeaves" })
    }

    @Test
    fun `the project report draws the delivery structure`() {
        val elements = YamlDomain.elements(project)
        val analysis = YamlDomain.load(project)
        val html = arqn.report.ReportHtml.build(
            elements.single { name(it) == "RP.ProjectRisks" }, elements, analysis, Calculator(analysis).compute(),
            "SmartHome.Project", "2026-11-09", arqn.diagram.Parts.names(Register.analysedElements(project)),
        )
        for (expected in listOf("System diagram SD.Delivery", ">Risk events</h2>", "<td>Reduce</td>"))
            assertTrue(html.contains(expected), "missing: $expected")
        java.nio.file.Files.createDirectories(Paths.get("build/reports"))
        java.nio.file.Files.writeString(Paths.get("build/reports/RP.ProjectRisks.html"), html)
    }
}
