package arqn.analysis

import arqn.assistant.Proposals
import arqn.persistence.ModelChoices
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

/** ISO 26262 hazard analysis of the same architecture: S, E and C as methodology data, ASIL as level names. */
class SafetyExampleTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()
    private val safety = examples.resolve("SmartHome.Safety")
    private val results = Calculator(YamlDomain.load(safety)).compute()

    private fun name(e: YMap) = (e["name"] as? YScalar)?.value

    @Test
    fun `a hazardous event is rated with its situation's exposure and its own controllability`() {
        assertEquals(mapOf("Exposure" to "E1", "Controllability" to "C3"), results.threatRatings["HE.Lock.StaysShut.Fire"])
        assertEquals("EC4", results.threatScenarios["HE.Lock.StaysShut.Fire"])
        assertEquals("EC7", results.threatScenarios["HE.Lock.OpensUnintended.Night"])
        assertTrue(results.incomplete.isEmpty(), results.incomplete.toString())
    }

    @Test
    fun `the ASIL is the sum S + E + C, a risk level of the methodology on the common scale`() {
        // S3 + E1 + C3 = 7: ASIL A. S2 + E4 + C3 = 9: ASIL C. S1 + E3 + C2 = 6: QM.
        assertEquals(RiskResult("EC4", "S3", 2, "ASIL.A"), results.risks["R.Lock.StaysShut.Fire"])
        assertEquals(RiskResult("EC7", "S2", 4, "ASIL.C"), results.risks["R.Lock.OpensUnintended.Night"])
        assertEquals(RiskResult("EC5", "S1", 1, "ASIL.QM"), results.risks["R.Bolt.Pinch"])
        assertEquals("ASIL C (High)", results.levelText(results.risks["R.Lock.OpensUnintended.Night"]))
        assertEquals("QM (Very low)", results.levelText(results.risks["R.Bolt.Pinch"]))
        // The formula gives the ASIL table of the standard for every combination.
        val m = YamlDomain.load(safety).methodology
        val asil = listOf("ASIL.QM", "ASIL.A", "ASIL.B", "ASIL.C", "ASIL.D")
        for (s in 0..3) for ((ec, sum) in listOf("EC7" to 7, "EC6" to 6, "EC5" to 5, "EC4" to 4, "EC3" to 3, "EC2" to 2, "EC0" to 0)) {
            val total = s + sum
            val expected = if (s == 0 || ec == "EC0" || total < 7) "ASIL.QM" else asil[total - 6]
            assertEquals(expected, m.riskLevel("S$s", ec), "S$s $ec")
        }
    }

    @Test
    fun `the report shows hazardous events, ASILs and the safety goals' ASIL`() {
        val elements = YamlDomain.elements(safety)
        val analysis = YamlDomain.load(safety)
        val html = arqn.report.ReportHtml.build(
            elements.single { name(it) == "RP.Safety" }, elements, analysis, Calculator(analysis).compute(),
            "SmartHome.Safety", "2026-11-09", arqn.diagram.Parts.names(Register.analysedElements(safety)),
        )
        for (expected in listOf(">Hazardous events</h2>", "Exposure E1 · Controllability C3", "ASIL C (High)", "ASIL A (Low)", ">Goals</h2>",
            "System diagram SD.Lock")) assertTrue(html.contains(expected), "missing: $expected")
        java.nio.file.Files.createDirectories(Paths.get("build/reports"))
        java.nio.file.Files.writeString(Paths.get("build/reports/RP.Safety.html"), html)
    }

    @Test
    fun `every hazardous event has its risk, and the names stay unique next to the other analyses`() {
        val own = Register.analysedElements(safety)
        val imported = ModelHeader.closure(safety).filter { it != "SmartHome" }.flatMap { Register.ownElements(safety.resolveSibling(it)) }
        assertEquals(emptyList<String>(), Proposals.compute(own, imported).map { it.id })
        assertEquals("risk:HE.Bolt.Pinch", Proposals.compute(own.filter { name(it) != "R.Bolt.Pinch" }, imported).single().id)
        // The project sees all three analyses and their methodologies.
        val all = arqn.diagram.Parts.flatten(YamlDomain.elements(examples.resolve("SmartHome.Project"))).mapNotNull { name(it) }
        assertEquals(all.size, all.toSet().size, all.groupBy { it }.filter { it.value.size > 1 }.keys.toString())
    }

    @Test
    fun `the project register names the ASIL next to the common level`() {
        val models = Register.load(examples.resolve("SmartHome.Project"))
        val night = Register.entries(models).single { it.risk == "R.Lock.OpensUnintended.Night" }
        assertEquals("SmartHome.Safety", night.model)
        assertEquals("4 High (ASIL C)", Register.levelText(night))
    }

    @Test
    fun `a new model offers methodologies and architectures to build on`() {
        val choices = ModelChoices.of(examples)
        assertEquals(listOf("Methods.ISO-26262", "Methods.ISO-SAE-21434", "Methods.RiskManagement"), choices.methodologies)
        assertEquals(listOf("SmartHome", "SmartHome.Delivery", "VendorCloud"), choices.architectures)
        assertEquals("SmartHome.Safety", ModelChoices.suggestedName("SmartHome", "Methods.ISO-26262"))
        assertEquals("SmartHome.Security", ModelChoices.suggestedName("SmartHome", "Methods.ISO-SAE-21434"))
        assertEquals("SmartHome.Risks", ModelChoices.suggestedName("SmartHome", "Methods.RiskManagement"))
    }

    @Test
    fun `a hazardous event's risk with an ASIL needs a safety goal, a QM one does not`() {
        val a = YamlDomain.load(safety)
        assertTrue(results.warnings.isEmpty(), results.warnings.toString())
        val withoutGoals = Calculator(Analysis(a.methodology, a.steps, a.threats, a.controls, a.damages, a.risks, a.controlClasses)).compute()
        assertEquals(listOf("ASIL C needs a safety goal that covers R.Lock.OpensUnintended.Night"), withoutGoals.warnings["R.Lock.OpensUnintended.Night"])
        assertTrue("R.Lock.StaysShut.Fire" in withoutGoals.warnings)
        assertTrue("R.Bolt.Pinch" !in withoutGoals.warnings, "QM")
    }
}
