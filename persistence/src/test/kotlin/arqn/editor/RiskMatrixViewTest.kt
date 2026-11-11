package arqn.editor

import arqn.analysis.YamlDomain
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

class RiskMatrixViewTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()

    private fun html(model: String) = RiskMatrixView.html(YamlDomain.load(examples.resolve(model)).methodology)!!

    @Test
    fun `the matrix is a table with the likelihood levels as column heads, highest impact on top`() {
        val html = html("Methods.ISO-SAE-21434")
        assertTrue(html.indexOf("<b>High</b>") < html.indexOf("<b>VeryLow</b>"), "columns in the scale's order")
        assertTrue(html.indexOf("<b>Severe</b>") < html.indexOf("<b>Negligible</b>"), "highest impact on top, without the prefix")
        assertTrue(!html.contains("Impact."), "no prefix on either axis")
        assertTrue(html.contains("bgcolor='#ec9a9a'"), "the highest common level is red")
        assertTrue(html.contains(">RV.5<") && html.contains("RV.5 → Critical"), "where the levels lie on the common scale")
    }

    @Test
    fun `a formula shows the matrix it computes, with the methodology's own levels`() {
        val safety = html("Methods.ISO-26262")
        assertTrue(safety.contains(">ASIL.D<") && safety.contains(">ASIL.QM<"), safety)
        assertTrue(safety.contains("ASIL.C → High"), safety)
        val project = html("Methods.RiskManagement")
        assertTrue(project.contains(">RL.High<") && project.contains(">RL.Low<") && project.contains("RL.High → Critical"), project)
    }

    @Test
    fun `new risk levels are spread evenly over the common scale`() {
        val common = listOf("CR.VeryLow", "CR.Low", "CR.Medium", "CR.High", "CR.Critical")
        org.junit.jupiter.api.Assertions.assertEquals(listOf("CR.VeryLow", "CR.Medium", "CR.Critical"), RiskLevelsAction.spread(3, common))
        org.junit.jupiter.api.Assertions.assertEquals(listOf("CR.VeryLow", "CR.Low", "CR.High", "CR.Critical"), RiskLevelsAction.spread(4, common))
        org.junit.jupiter.api.Assertions.assertEquals(common, RiskLevelsAction.spread(5, common))
        val yaml = arqn.persistence.yaml.CanonicalYamlWriter.write(RiskLevelsAction.yaml(3, common))
        assertTrue(yaml.contains("name: RL.3") && yaml.contains("common: CR.Critical"), yaml)
    }

    @Test
    fun `ISO 26262 shows the ASIL table in its usual form, exposure by controllability`() {
        val m = YamlDomain.load(examples.resolve("Methods.ISO-26262")).methodology
        val html = RiskMatrixView.factorTable(m)!!
        assertTrue(html.contains("colspan='3'><b>E1</b>") && html.contains("<td align='center'>C3</td>"), html)
        assertTrue(!html.contains("<b>S0</b>") && !html.contains(">E0<"), "S0, E0 and C0 are not columns or rows")
        assertTrue(html.contains("S0, E0, C0 always give ASIL.QM"), html)
        // S3 row: E4 C3 is ASIL D, E1 C1 is QM; 12 cells per row.
        val s3 = html.substringAfter("<b>S3</b></td>").substringBefore("</tr>")
        assertEquals(12, Regex("<td ").findAll(s3).count())
        assertTrue(s3.trimEnd().endsWith(">ASIL.D</font></td>") && s3.contains(">ASIL.QM<"), s3)
        // Other methodologies keep the impact × likelihood table.
        assertEquals(null, RiskMatrixView.factorTable(YamlDomain.load(examples.resolve("Methods.ISO-SAE-21434")).methodology))
    }
}
