package arqn.assistant

import arqn.analysis.Calculator
import arqn.analysis.YamlDomain
import arqn.diagram.ArchitectureView
import arqn.diagram.ItemModel
import arqn.diagram.SystemScene
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.extension
import kotlin.io.path.isRegularFile
import kotlin.io.path.name
import kotlin.io.path.nameWithoutExtension
import kotlin.io.path.readText

/** The example: a lock, a hub with sensors, hardware, platform and software trees, a cloud template. */
class SmartHomeExampleTest {
    private val hub: Path = Paths.get("../docs/examples/SmartHome.Security").toAbsolutePath().normalize()
    private val architecture: Path = hub.resolveSibling("SmartHome")

    private fun files(folder: Path) = Files.walk(folder).use { s ->
        s.filter { it.isRegularFile() && it.extension == "yaml" && it.name != "arqn.yaml" }
            .filter { val r = folder.relativize(it).toString(); !r.startsWith(".") && !r.startsWith("iterations") }
            .sorted().toList()
    }

    private fun elements(folder: Path): List<YMap> = files(folder).flatMap { YamlReader.readAll(it.readText()) }.map { it as YMap }

    // The analysis covers its own elements and those of the architecture it analyses.
    private val own = elements(hub) + elements(architecture)
    private val imported = ModelHeader.closure(hub).filter { it != "SmartHome" }.flatMap { elements(hub.resolveSibling(it)) }

    @Test
    fun `the item sees the template and every file is named after its element`() {
        assertEquals(listOf("Methods.ISO-SAE-21434", "SmartHome", "Catalogs.STRIDE", "Catalogs.ControlClasses", "VendorCloud.Security", "Catalogs.CommonRiskScale", "Catalogs.TreatmentOptions", "Catalogs.ComponentTypes", "VendorCloud"), ModelHeader.closure(hub))
        // The architecture has no methodology: security, safety or project analyses can share it.
        assertEquals(listOf("Catalogs.ComponentTypes", "VendorCloud"), ModelHeader.closure(architecture))
        // What the analysis covers: its own elements and the architecture's, not the template's.
        val analysed = arqn.analysis.Register.analysedElements(hub).mapNotNull { (it["name"] as? YScalar)?.value }
        assertEquals(own.mapNotNull { (it["name"] as? YScalar)?.value }.toSet(), analysed.toSet())
        assertTrue("LockService" in analysed && "TS.BLE.Pairing" in analysed && "Cluster" !in analysed)
        for (f in files(hub) + files(architecture)) {
            val name = (YamlReader.readAll(f.readText()).singleOrNull() as? YMap)?.get("name") as? YScalar
            if (name != null) assertEquals(f.nameWithoutExtension, name.value, "$f")
        }
        val names = arqn.diagram.Parts.flatten(own + imported).mapNotNull { (it["name"] as? YScalar)?.value }
        assertEquals(names.size, names.toSet().size, "names are unique: ${names.groupBy { it }.filter { it.value.size > 1 }.keys}")
    }

    @Test
    fun `every component has a type, parts through their template or their parent`() {
        val types = arqn.diagram.Parts.types(elements(architecture))
        assertEquals(emptyList<String>(), types.filterValues { it == null }.keys.sorted(), "components without a type")
        assertEquals("Hardware", types["BoltSensor"])     // part of a part of the lock
        assertEquals("Hardware", types["LockBluetooth"])  // instance of the BluetoothChip type
        assertEquals("Software", types["RuleEngine"])     // part of the hub firmware, typed itself
        assertEquals("Platform", types["HubLinux"])
    }

    @Test
    fun `every risk is rated, also those on template and type threats`() {
        val results = Calculator(YamlDomain.load(hub)).compute()
        val ownRisks = own.filter { (it["kind"] as YScalar).value == "Risk" }.map { (it["name"] as YScalar).value }
        assertEquals(11, ownRisks.size)
        // R.Lock.Force names a threat outside the example's slice (README).
        for (r in ownRisks - "R.Lock.Force") assertTrue(results.risks[r]?.level != null, "$r: ${results.risks[r]}")
        // A radio instance is attacked the way the type's threat says.
        assertEquals(results.threatScenarios["TS.Radio.Jam"], results.threatScenarios["TS.DoorRadio.Radio.Jam"])
        assertTrue(results.incomplete.keys.none { it in ownRisks - "R.Lock.Force" }, results.incomplete.toString())
    }

    @Test
    fun `the assistant still proposes the window radio and the hub's messages`() {
        val ids = Proposals.compute(own, imported, Decisions.read(hub).keys).map { it.id }
        assertEquals(OPEN, ids)
    }

    @Test
    fun `the diagrams draw the hardware tree, the software tree and the backend`() {
        val item = ItemModel.build(own + imported)
        val hardware = SystemScene.build(item, "HomeHub")
        val byId = hardware.boxes.associateBy { it.id }
        // Frames in frames: hub > main board > radio; the sensors outside show only where their software runs.
        assertTrue(byId.getValue("HomeHub").frame && byId.getValue("MainBoard").frame && byId.getValue("DoorSensor").frame)
        assertEquals(listOf("Application", "DoorSensorFirmware"), byId.getValue("DoorSensor/Application").lines.map { it.text })
        assertTrue("HubRadio" in byId && "FlashMemory" in byId && "WindowRadio" !in byId)
        assertTrue(byId.getValue("CloudTenant").frame && "Cluster" in byId)
        assertEquals(setOf(listOf("Zigbee"), listOf("Internet")), hardware.edges.map { it.label }.toSet())
        assertTrue(hardware.boxes.none { it.id in setOf("HubFirmware", "RuleEngine", "MobileApp") })
        // Top-level boxes do not overlap.
        val tops = listOf("HomeHub", "DoorSensor", "WindowSensor", "CloudTenant").map { byId.getValue(it) }
        for (a in tops) for (b in tops) if (a !== b)
            assertFalse(a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h, "${a.id} overlaps ${b.id}")

        // A platform runs on hardware and is drawn inside it; software that runs on the platform
        // connects to the platform, also from its parts (the rule engine is part of the firmware).
        val soc = byId.getValue("HubSoC")
        val linux = byId.getValue("HubLinux")
        assertTrue(soc.frame && linux.x >= soc.x && linux.x + linux.w <= soc.x + soc.w)
        val application = byId.getValue("HubLinux/Application")
        assertEquals(listOf("Application", "HubFirmware"), application.lines.map { it.text })
        assertTrue(application.x >= linux.x && application.x + application.w <= linux.x + linux.w)
        assertTrue(hardware.edges.any { e -> e.label == listOf("Zigbee") && e.points.last().let { p -> p.x >= application.x - 2 && p.x <= application.x + application.w + 2 } })

        // The whole home: all devices in one frame, the phone and the cloud outside.
        val home = SystemScene.build(item, "Home").boxes.associateBy { it.id }
        assertTrue(listOf("Home", "SmartLock", "HomeHub", "DoorSensor", "WindowSensor", "Phone", "CloudTenant", "Cluster").all { it in home }, home.keys.toString())
        assertTrue(home.getValue("Home").frame && home.getValue("SmartLock").frame && home.getValue("CloudTenant").frame)

        val software = SystemScene.build(item, "HomeHub", view = ArchitectureView.Application)
        val sw = software.boxes.associateBy { it.id }
        assertTrue(sw.getValue("HubFirmware").frame && "RuleEngine" in sw && "UpdateAgent" in sw)
        assertTrue("DoorSensorFirmware" in sw && "DeviceGateway" in sw)
        assertTrue(software.edges.any { it.label == listOf("SensorEvent", "via Zigbee") })

        val backend = SystemScene.build(item, "HubService", view = ArchitectureView.Application)
        assertEquals(setOf("HubService", "MobileApp", "DeviceGateway"), backend.boxes.map { it.id }.toSet())
    }

    @Test
    fun `the overview report renders`() {
        val report = own.single { (it["name"] as? YScalar)?.value == "RP.Overview" }
        val analysis = YamlDomain.load(hub)
        val html = arqn.report.ReportHtml.build(report, own + imported, analysis, Calculator(analysis).compute(), "SmartHome", "2026-11-09", arqn.diagram.Parts.names(own))
        assertTrue(html.contains("Devices in the home and the vendor cloud") && html.contains("R.DoorRadio.Radio.Jam"))
        assertFalse(html.contains(">R.Update.Malicious<"), "template risk listed as the item's")
        Files.createDirectories(Paths.get("build/reports"))
        Files.writeString(Paths.get("build/reports/RP.Overview.html"), html)
    }
}
