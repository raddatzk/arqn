package arqn.analysis

import arqn.assistant.Proposals
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertNull
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

/** Operational events: the same architecture as the security analysis, another methodology, no attacker. */
class OperationsExampleTest {
    private val operations = Paths.get("../docs/examples/SmartHome.Operations").toAbsolutePath().normalize()
    private val results = Calculator(YamlDomain.load(operations)).compute()

    private fun name(e: YMap) = (e["name"] as? YScalar)?.value

    @Test
    fun `the analysis shares the architecture with the security analysis`() {
        assertEquals("SmartHome", ModelHeader.read(operations.resolve("arqn.yaml")).architecture)
        val analysed = Register.analysedElements(operations).mapNotNull { name(it) }
        assertTrue("LockService" in analysed && "OE.LockService.EveningPeak" in analysed)
        // Every name is unique across everything the analysis sees.
        val all = arqn.diagram.Parts.flatten(YamlDomain.elements(operations)).mapNotNull { name(it) }
        assertEquals(all.size, all.toSet().size, all.groupBy { it }.filter { it.value.size > 1 }.keys.toString())
    }

    @Test
    fun `a control lowers an event's likelihood, a planned one only in the target`() {
        assertEquals("L.Likely", results.threatScenarios["OE.LockService.EveningPeak"])
        assertEquals("L.Unlikely", results.target!!.threatScenarios["OE.LockService.EveningPeak"])
        assertEquals(RiskResult("L.Likely", "I.Major", 5, "RL.High"), results.risks["R.LockService.EveningPeak"])
        assertEquals(RiskResult("L.Unlikely", "I.Major", 3, "RL.Medium"), results.target!!.risks["R.LockService.EveningPeak"])
        // An implemented control counts at once: automatic renewal makes the expiry remote.
        assertEquals(RiskResult("L.Rare", "I.Major", 2, "RL.Low"), results.risks["R.LockService.CertificateExpired"])
    }

    @Test
    fun `a control limits the impact of an event's consequence, a planned one only in the target`() {
        // The circuit breaker is in place: stopped automation is minor. The event queue is planned.
        assertEquals("I.Minor", results.consequences["DS.Automation.Stopped"])
        assertEquals("I.Moderate", results.consequences["DS.Events.Lost"])
        assertEquals("I.Minor", results.target!!.consequences["DS.Events.Lost"])
        assertEquals(RiskResult("L.Possible", "I.Moderate", 3, "RL.Medium"), results.risks["R.Cloud.Unreachable"])
        assertEquals(2, results.target!!.risks["R.Cloud.Unreachable"]?.level)
    }

    @Test
    fun `an Improve decision is satisfied by a planned control on the event or its consequences`() {
        assertNull(results.warnings["R.LockService.EveningPeak"])
        assertNull(results.warnings["R.Cloud.Unreachable"])
        assertTrue(results.incomplete.isEmpty(), results.incomplete.toString())
    }

    @Test
    fun `nothing is proposed, and an event without a risk would get one`() {
        val own = Register.analysedElements(operations)
        val imported = ModelHeader.closure(operations).filter { it != "SmartHome" }
            .flatMap { Register.ownElements(operations.resolveSibling(it)) }
        assertEquals(emptyList<String>(), Proposals.compute(own, imported).map { it.id })
        val withoutRisk = own.filter { name(it) != "R.Cloud.Unreachable" }
        val proposal = Proposals.compute(withoutRisk, imported).single()
        assertEquals("risk:OE.Cloud.Unreachable", proposal.id)
        assertEquals("R.Cloud.Unreachable", proposal.name)
    }

    @Test
    fun `the report lists the events and what the controls limit`() {
        val elements = YamlDomain.elements(operations)
        val report = elements.single { name(it) == "RP.Operations" }
        val analysis = YamlDomain.load(operations)
        val html = arqn.report.ReportHtml.build(
            report, elements, analysis, Calculator(analysis).compute(), "SmartHome.Operations", "2026-11-09",
            arqn.diagram.Parts.names(Register.analysedElements(operations)),
        )
        for (expected in listOf(
            ">Risk events</h2>",
            "L.Likely → L.Unlikely",                       // likelihood now and with planned controls
            "System diagram SD.Home.Software",              // a diagram of the shared architecture
        )) assertTrue(html.contains(expected), "missing: $expected")
        // The control's row names the event it makes less likely.
        assertTrue(Regex("C\\.LockService\\.Autoscaling</td>(?:(?!</tr>).)*OE\\.LockService\\.EveningPeak").containsMatchIn(html))
        java.nio.file.Files.createDirectories(Paths.get("build/reports"))
        java.nio.file.Files.writeString(Paths.get("build/reports/RP.Operations.html"), html)
    }

    @Test
    fun `the project register shows security, operations and project risks side by side`() {
        val models = Register.load(operations.resolveSibling("SmartHome.Project"))
        assertEquals(listOf("SmartHome.Project", "SmartHome.Security", "SmartHome.Operations", "SmartHome.Safety", "VendorCloud.Security"), models.map { it.model })
        assertEquals("Methods.RiskManagement", models[2].methodology)
        assertEquals(5, models[2].entries.single { it.risk == "R.LockService.EveningPeak" }.level)
    }

    @Test
    fun `every analysis decides with the common treatment options, ISO 26262 with its safety goals`() {
        val entries = Register.entries(Register.load(operations.resolveSibling("SmartHome.Project")))
        val renewal = entries.single { it.risk == "R.LockService.CertificateExpired" }
        assertEquals("Retain", renewal.decision)
        assertEquals("Retain", renewal.decisionText)
        // A hazardous event's risk has no decision: the safety goal that covers it is its treatment.
        val night = entries.single { it.risk == "R.Lock.OpensUnintended.Night" }
        assertNull(night.decision)
        assertEquals("Goal SG.Lock.NoUnintendedOpening", night.decisionText)
        assertEquals("Reduce", night.commonDecision)
        assertNull(entries.single { it.risk == "R.Bolt.Pinch" }.decisionText, "QM: neither a decision nor a goal")
        // Retained risks of every analysis together.
        val retained = entries.filter { it.commonDecision == "Retain" }.map { it.model }.toSet()
        assertTrue(retained.containsAll(listOf("SmartHome.Operations", "SmartHome.Security", "SmartHome.Project")), retained.toString())
    }
}
