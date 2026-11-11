package arqn.analysis

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Paths

/** The iterations of an analysis side by side: their risks with treatments, and what changed between them. */
class IterationsTest {
    private val security = Paths.get("../docs/examples/SmartHome.Security").toAbsolutePath().normalize()
    private val list = Iterations.list(security)
    private val i1 = Iterations.closed(security, list.first())
    private val live = Iterations.State(list.last(), Register.analysedElements(security), Calculator(YamlDomain.load(security)).compute())

    @Test
    fun `the closed iterations come first, the open one last`() {
        assertEquals(listOf("I1", "I2"), list.map { it.name })
        assertEquals("I1 — Initial risk without controls (closed 2026-09-15 by Alex Example)", list[0].label)
        assertEquals("I2 — Authenticated unlock commands; hub and sensors added (open)", list[1].label)
    }

    @Test
    fun `a closed iteration shows its risks as frozen, the open one with its treatments and coverage`() {
        val replay = Iterations.rows(i1).single { it.risk == "R.BLE.Replay" }
        assertEquals(4, replay.result?.level, "frozen in results.yaml")
        assertEquals("Reduce", replay.decision)
        val rows = Iterations.rows(live)
        assertEquals(rows.map { it.result?.level ?: 0 }.sortedDescending(), rows.map { it.result?.level ?: 0 }, "most severe first")
        val pairing = rows.single { it.risk == "R.BLE.Pairing" }
        assertEquals("Reduce", pairing.decision)
        assertEquals(listOf("G.Unlock.Auth"), pairing.coveredBy)
        assertTrue(pairing.targetText != null, "a planned control lowers it")
        assertEquals(listOf("Cl.Traffic.Protected", "G.Unlock.Auth"), rows.single { it.risk == "R.BLE.Replay" }.coveredBy.sorted())
    }

    @Test
    fun `the comparison shows changed risks and the item's changes with the risks they affect`() {
        val diff = Iterations.diff(i1, live)
        assertEquals("level 4 (High) → 1 (Very low), Reduce → Retain", diff.risks.getValue("R.BLE.Replay").text)
        assertEquals("new", diff.risks.getValue("R.Sensor.Spoof").text)
        val hubRadio = diff.item.single { it.name == "HubRadio" }
        assertEquals(Iterations.Change.ADDED, hubRadio.change)
        assertEquals(listOf("R.HubRadio.Radio.Jam"), hubRadio.affectedRisks)
        assertTrue(diff.item.single { it.name == "MobileApp" }.keys.contains("runsOn"))
        assertTrue(diff.itemSummary()!!.matches(Regex("\\d+ added, \\d+ changed")), diff.itemSummary())
        // Item elements first, then the analysis's own.
        assertEquals(diff.item, diff.elements.take(diff.item.size))
        // Nothing changed between an iteration and itself.
        val same = Iterations.diff(live, live)
        assertTrue(same.risks.isEmpty() && same.elements.isEmpty())
    }

    @Test
    fun `a closed iteration is approved by its roles, and a correction asks for approval again`(@org.junit.jupiter.api.io.TempDir tmp: java.nio.file.Path) {
        val copy = tmp.resolve("SmartHome.Security")
        java.nio.file.Files.walk(security).use { s -> s.toList() }.forEach { f ->
            val target = copy.resolve(security.relativize(f).toString())
            if (java.nio.file.Files.isDirectory(f)) java.nio.file.Files.createDirectories(target) else java.nio.file.Files.copy(f, target)
        }
        val status = Iterations.approvalStatus(copy, "I1")
        assertEquals(listOf("CybersecurityManager", "ProjectManager"), status.required)
        assertEquals("approved", status.text)
        assertTrue(!Iterations.outdated(copy, "I1"), "the frozen results match the snapshot's files")

        // Corrected by hand: the results no longer match until the correction is recorded.
        val consequence = copy.resolve("iterations/I1/model/consequences/DS.Unlock.Unauthorized.yaml")
        java.nio.file.Files.writeString(consequence, java.nio.file.Files.readString(consequence).replace("Impact.Major", "Impact.Moderate").replace(": F.Major", ": F.Moderate").replace(": S.Major", ": S.Moderate"))
        assertTrue(Iterations.outdated(copy, "I1"))
        Iterations.correct(copy, "I1", "2026-11-09", "Impact of DS.Unlock.Unauthorized corrected.")
        assertTrue(!Iterations.outdated(copy, "I1"))
        assertEquals("re-approval needed: CybersecurityManager, ProjectManager", Iterations.approvalStatus(copy, "I1").text)
        Iterations.approve(copy, "I1", Iterations.Approval("CybersecurityManager", "Alex Example", "2026-11-09", null))
        assertEquals("re-approval needed: ProjectManager", Iterations.approvalStatus(copy, "I1").text)

        // A closed iteration is read from its files: an element opens at its line.
        val (file, line) = Iterations.fileOf(copy, "I1", "R.BLE.Replay")!!
        assertTrue(file.toString().endsWith("R.BLE.Replay.yaml"), file.toString())
        assertEquals(1, line)
    }
}
