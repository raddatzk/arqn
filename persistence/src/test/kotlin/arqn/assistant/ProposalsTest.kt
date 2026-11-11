package arqn.assistant

import arqn.analysis.Calculator
import arqn.analysis.YamlDomain
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.io.TempDir
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.readText

/** What the example still has open after the accepted and rejected proposals. */
val OPEN = listOf(
    "threat:TS.Radio.Jam@WindowRadio", "threat:TS.Message.Forged@HubMessage", "threat:TS.Request.Forged@RemoteUnlockRequest",
    "risk:TS.WindowRadio.Radio.Jam", "risk:TS.HubMessage.Message.Forged", "risk:TS.RemoteUnlockRequest.Request.Forged",
)

class ProposalsTest {
    private val smartLock: Path = Paths.get("../docs/examples/SmartHome.Security").toAbsolutePath().normalize()

    private fun elements(folder: Path): List<YMap> = Files.walk(folder).use { s ->
        s.filter { it.isRegularFile() && it.extension == "yaml" && it.name != "arqn.yaml" }
            .filter { val r = folder.relativize(it).toString(); !r.startsWith(".") && !r.startsWith("iterations") }
            .sorted().toList()
    }.flatMap { YamlReader.readAll(it.readText()) }.map { it as YMap }

    // The analysis covers its own elements and those of the architecture it analyses.
    private val own = elements(smartLock) + elements(smartLock.resolveSibling("SmartHome"))
    private val imported = ModelHeader.closure(smartLock).filter { it != "SmartHome" }.flatMap { elements(smartLock.resolveSibling(it)) }

    @Test
    fun `template threats are proposed for what runs on or is an instance of the template's assets`() {
        val all = Proposals.compute(own, imported)
        // LockService runs on Cluster, which is part of CloudTenant (two template levels down).
        val tenant = all.single { it.id == "threat:TS.Tenant.Takeover@LockService" }
        assertEquals("LockService runs on Cluster, Cluster is part of CloudTenant; TS.Tenant.Takeover acts on CloudTenant.", tenant.why)
        // The request is an instance of the platform's generic HTTP request.
        val forged = all.single { it.id == "threat:TS.Request.Forged@RemoteUnlockRequest" }
        assertEquals(
            """
            kind: ThreatScenario
            name: TS.RemoteUnlockRequest.Request.Forged
            title: Attacker sends a request in the name of a client — RemoteUnlockRequest
            description: |
              Applies [[TS.Request.Forged]] to [[RemoteUnlockRequest]]: RemoteUnlockRequest is an instance of HTTPRequest; TS.Request.Forged acts on HTTPRequest.
            basedOn: TS.Request.Forged
            actsOn:
              - RemoteUnlockRequest

            """.trimIndent(),
            CanonicalYamlWriter.write(forged.element),
        )
        assertTrue(forged.why.contains("No consequence"), forged.why)
        // Already applied: LockService has a threat based on TS.Image.Tampered.
        assertTrue(all.none { it.id == "threat:TS.Image.Tampered@LockService" })
        // A risk for the proposed threat; every existing threat already has one.
        assertTrue(
            all.map { it.id }.containsAll(listOf("threat:TS.Tenant.Takeover@LockService", "threat:TS.Request.Forged@RemoteUnlockRequest",
                "risk:TS.LockService.Tenant.Takeover", "risk:TS.RemoteUnlockRequest.Request.Forged")),
        )
    }

    @Test
    fun `a threat on a component type is proposed for each instance, also written in place`() {
        val yaml = """
            kind: Component
            name: BluetoothChip
            ---
            kind: Component
            name: Door
            parts:
              - name: FrontChip
                instanceOf: BluetoothChip
              - name: BackChip
                instanceOf: BluetoothChip
            ---
            kind: Component
            name: App
            type: Software
            runsOn: Door
            ---
            kind: ThreatScenario
            name: TS.Chip.Jam
            actsOn:
              - BluetoothChip
            ---
            kind: ThreatScenario
            name: TS.Door.Pry
            actsOn:
              - Door
            ---
            kind: Risk
            name: R.Door.Pry
            scenario: TS.Door.Pry
        """.trimIndent()
        val own = YamlReader.readAll(yaml).map { it as YMap }
        val ids = Proposals.compute(own, emptyList()).map { it.id }
        assertEquals(
            listOf("threat:TS.Chip.Jam@FrontChip", "threat:TS.Chip.Jam@BackChip", "risk:TS.FrontChip.Chip.Jam", "risk:TS.BackChip.Chip.Jam"),
            ids,
        )
        // The model's own threat on the door is not pushed onto the software that runs on it.
        assertTrue(ids.none { it.contains("Door.Pry@") })
    }

    @Test
    fun `rejected proposals stay rejected`() {
        val rejected = Decisions.read(smartLock)
        assertEquals(setOf("threat:TS.Tenant.Takeover@LockService", "threat:TS.Tenant.Takeover@HubService"), rejected.keys)
        val ids = Proposals.compute(own, imported, rejected.keys).map { it.id }
        assertEquals(OPEN, ids)
    }

    @Test
    fun `decisions are written canonically and read back`(@TempDir tmp: Path) {
        Decisions.reject(tmp, "risk:TS.X", "Covered elsewhere.")
        Decisions.reject(tmp, "threat:TS.A@B", "B keeps no secrets.")
        assertEquals(mapOf("risk:TS.X" to "Covered elsewhere.", "threat:TS.A@B" to "B keeps no secrets."), Decisions.read(tmp))
        assertEquals(
            "rejected:\n  - proposal: risk:TS.X\n    reason: Covered elsewhere.\n  - proposal: threat:TS.A@B\n    reason: B keeps no secrets.\n",
            Decisions.file(tmp).readText(),
        )
    }

    @Test
    fun `a threat based on a template threat is attacked the template's way`() {
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        val own = results.threatScenarios["TS.LockService.Image.Tampered"]
        val template = results.threatScenarios["TS.Image.Tampered"]
        assertTrue(own != null && own == template, "$own vs $template")
        // Its risk has the item's impact (DS.Unlock.Unauthorized), not the platform's.
        assertTrue(results.risks["R.LockService.Image.Tampered"]?.level != null)
    }
}
