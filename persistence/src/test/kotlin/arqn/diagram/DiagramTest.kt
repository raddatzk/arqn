package arqn.diagram

import arqn.analysis.Calculator
import arqn.analysis.YamlDomain
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Files
import java.nio.file.Paths
import kotlin.io.path.extension
import kotlin.io.path.readText

class DiagramTest {
    /** The architecture; the security analysis of it is a model of its own. */
    private val smartLock = Paths.get("../docs/examples/SmartHome").toAbsolutePath().normalize()
    private val analysis = YamlDomain.load(smartLock.resolveSibling("SmartHome.Security"))
    private val current = Calculator(analysis).view("TS.BLE.Pairing")!!
    private val target = Calculator(analysis, withPlanned = true).view("TS.BLE.Pairing")!!

    @Test
    fun `tree boxes say feasibility and attack potential, with the target where it differs`() {
        val scene = TreeScene.build(current, target)
        val observe = scene.boxes.single { it.element == "AS.BLE.PinObserve" }
        assertEquals(listOf("AS.BLE.PinObserve", "Medium (17)  →  VeryLow (27)", "step alone: High (5)"), observe.lines.map { it.text })
        assertTrue(observe.highlighted)
        assertFalse(scene.boxes.single { it.element == "AS.BLE.PinGuess" }.highlighted)
        val pin = scene.boxes.single { it.element == "C.BLE.OneTimePin" }
        assertTrue(pin.dashed)
        assertEquals("–  →  VeryLow (27)", pin.lines[1].text)
        assertTrue(observe.tooltip!!.contains("now: ET Week"), observe.tooltip)
        // Boxes do not overlap.
        for (a in scene.boxes) for (b in scene.boxes) if (a !== b)
            assertFalse(a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h, "${a.id} overlaps ${b.id}")
    }

    @Test
    fun `a folded subtree hides its children`() {
        val all = TreeScene.build(current, target).boxes.size
        val folded = TreeScene.build(current, target, setOf("/0/1")).boxes.size
        assertEquals(all - 3, folded) // AS.BLE.PinObserve keeps its box; its and and both controls go
    }

    @Test
    fun `mermaid tree has every node, the deciding path and planned controls`() {
        val text = Mermaid.tree(current, target)
        assertTrue(text.startsWith("flowchart TD"))
        assertTrue(text.contains("<b>AS.BLE.PinObserve</b><br/>Medium (17) → VeryLow (27)"), text)
        assertTrue(text.contains("linkStyle"), text)
        assertTrue(text.contains("class ") && text.contains(" planned"), text)
    }

    /** The item with the templates it runs on (their components appear as hosts). */
    private val item: ItemModel = ItemModel.build(
        listOf(smartLock, smartLock.resolveSibling("VendorCloud")).flatMap { m ->
            Files.walk(m.resolve("item")).use { s -> s.filter { it.extension == "yaml" }.toList() }.map { YamlReader.read(it.readText()) as YMap }
        } + types,
    )

    /** Component types come from a catalog the architecture imports. */
    private val types: YMap get() = YamlReader.read(smartLock.resolveSibling("Catalogs.ComponentTypes").resolve("component-types.yaml").readText()) as YMap

    @Test
    fun `item has components, flows with data and channel, data and functions`() {
        val elements = Files.walk(smartLock.resolve("item")).use { s -> s.filter { it.extension == "yaml" }.toList() }
            .map { YamlReader.read(it.readText()) as YMap }
        val item = ItemModel.build(elements + types)
        // Parts written in place are components of their own, with their parent.
        assertTrue(
            item.components.map { it.name }.containsAll(listOf("MobileApp", "Phone", "LockController", "LockBluetooth", "BluetoothChip", "LockFirmware", "LockService", "SmartLock", "BoltMotor", "BoltSensor")),
        )
        val byName = item.components.associateBy { it.name }
        assertEquals("SmartLock", byName.getValue("BoltMotor").partOf)
        assertEquals("BoltMotor", byName.getValue("BoltSensor").partOf)
        assertEquals("SmartLock", byName.getValue("LockController").partOf) // embedded by name, own file
        assertEquals("BluetoothChip", byName.getValue("LockBluetooth").instanceOf)
        val flow = item.channels.single { it.name == "BLE" }.flows.single()
        assertEquals("MobileApp" to "LockFirmware", flow.source to flow.target)
        assertEquals("Phone", byName.getValue("MobileApp").runsOn)
        assertTrue(byName.getValue("MobileApp").software)
        val scene = ItemScene.build(item)
        assertTrue(scene.edges.any { it.label == listOf("UnlockCommand", "via BLE") }, scene.edges.map { it.label }.toString())
        assertTrue(scene.boxes.any { it.kind == BoxKind.DATA && it.element == "DeviceKey" })
        val mermaid = Mermaid.item(item)
        assertTrue(mermaid.contains("e_MobileApp -->|\"UnlockCommand<br/>via BLE\"| e_LockFirmware"), mermaid)
        val svg = Svg.write(scene)
        assertTrue(svg.startsWith("<svg") && svg.contains("UnlockCommand") && svg.endsWith("</svg>"))
    }

    @Test
    fun `software that is part of a cluster runs on it`() {
        // DeviceGateway is written in place under Cluster, without runsOn.
        val gateway = item.components.single { it.name == "DeviceGateway" }
        assertEquals("Cluster", gateway.runsOn)
        assertEquals(null, gateway.partOf) // deployment, not composition
        val app = SystemScene.build(item, "CloudTenant").boxes.single { it.id == "Cluster/Application" }
        assertTrue(app.lines.any { it.text.contains("DeviceGateway") && it.text.contains("UpdateServer") }, app.lines.toString())
        // Software that is part of software keeps its parent: it runs where that one runs.
        assertEquals("HubFirmware", item.components.single { it.name == "RuleEngine" }.partOf)
    }

    @Test
    fun `flattening parts twice changes nothing`() {
        val elements = Files.walk(smartLock.resolve("item")).use { s -> s.filter { it.extension == "yaml" }.toList() }
            .map { YamlReader.read(it.readText()) as YMap }
        val once = Parts.flatten(elements)
        assertEquals(once, Parts.flatten(once))
    }

    @Test
    fun `hardware view nests parts in frames and connects the devices the software runs on`() {
        assertEquals(setOf("SmartLock", "LockController", "LockBluetooth", "LockController/Application", "BoltMotor", "BoltSensor"), SystemScene.inside(item, "SmartLock"))
        val scene = SystemScene.build(item, "SmartLock")
        val frame = scene.boxes.single { it.element == "SmartLock" }
        assertTrue(frame.frame)
        fun inside(b: Box, f: Box) = b.x >= f.x && b.y >= f.y && b.x + b.w <= f.x + f.w && b.y + b.h <= f.y + f.h
        for (part in listOf("LockController", "BoltMotor")) assertTrue(inside(scene.boxes.single { it.element == part }, frame), "$part inside the frame")
        // Frames in frames, as deep as the parts go.
        val motor = scene.boxes.single { it.element == "BoltMotor" }
        assertTrue(motor.frame && inside(scene.boxes.single { it.element == "BoltSensor" }, motor))
        // Software has no box of its own: an Application box stands for all software on a host.
        assertTrue(scene.boxes.none { it.id in setOf("MobileApp", "LockFirmware", "LockService") })
        val controller = scene.boxes.single { it.id == "LockController" }
        assertEquals(listOf("LockController", "▪ DeviceKey"), controller.lines.map { it.text })
        assertTrue(controller.tooltip!!.contains("runs: LockFirmware"), controller.tooltip)
        val firmware = scene.boxes.single { it.id == "LockController/Application" }
        assertEquals(listOf("Application", "LockFirmware"), firmware.lines.map { it.text })
        assertEquals("LockFirmware", firmware.element) // a click opens the software
        val phone = scene.boxes.single { it.id == "Phone" }
        assertTrue(phone.frame && scene.boxes.any { it.id == "Phone/Application" })
        // Connections carry their channel only; the cluster comes from the platform template.
        assertEquals(setOf(listOf("BLE"), listOf("Internet")), scene.edges.map { it.label }.toSet())
        val cluster = scene.boxes.single { it.id == "Cluster" }
        assertTrue(cluster.tooltip!!.contains("runs: LockService"))
        // An outside box is drawn in its context: the cluster inside the cloud tenant it is part of
        // (two template levels down), without the tenant's other parts.
        val tenant = scene.boxes.single { it.id == "CloudTenant" }
        assertTrue(tenant.frame && inside(cluster, tenant))
        assertTrue(scene.boxes.none { it.element == "Registry" })
        assertTrue(Mermaid.system(item, "SmartLock").contains("subgraph e_CloudTenant"))
        // No outside box overlaps another or the root frame.
        val outside = scene.boxes.filter { it.element in setOf("Phone", "CloudTenant") }
        for (a in outside + frame) for (b in outside + frame) if (a !== b)
            assertFalse(a.x < b.x + b.w && b.x < a.x + a.w && a.y < b.y + b.h && b.y < a.y + a.h, "${a.id} overlaps ${b.id}")
        // The part the outside talks to is placed on its side, so the arrows do not cross BoltMotor.
        assertTrue(controller.x < motor.x)
        // Frames are drawn before the arrows, leaf boxes after them.
        val svg = Svg.write(scene)
        assertTrue(svg.indexOf("#F3F4F6") < svg.indexOf("<polyline") && svg.indexOf("<polyline") < svg.indexOf(">BoltSensor<"))
        assertTrue(phone.x + phone.w <= frame.x || phone.x >= frame.x + frame.w, "the sender stays outside")
        // A moved box keeps its new place.
        val moved = SystemScene.build(item, "SmartLock", mapOf("Phone" to Point(phone.x, phone.y + 200)))
        assertEquals(phone.y + 200, moved.boxes.single { it.element == "Phone" }.y)
        val mermaid = Mermaid.system(item, "SmartLock")
        assertTrue(mermaid.contains("subgraph e_SmartLock") && mermaid.contains("subgraph e_BoltMotor"), mermaid)
        assertTrue(mermaid.contains("▪ DeviceKey") && mermaid.contains("<b>Application</b><br/>LockFirmware"), mermaid)
        assertTrue(mermaid.contains("e_Phone_Application -->|\"BLE\"| e_LockController_Application"), mermaid)
    }

    @Test
    fun `software view shows the software inside the root and the flows as modelled`() {
        val view = ArchitectureView.Application
        assertEquals(setOf("SmartLock", "LockFirmware"), SystemScene.inside(item, "SmartLock", view = view))
        val scene = SystemScene.build(item, "SmartLock", view = view)
        val boundary = scene.boxes.single { it.element == "SmartLock" }
        assertTrue(boundary.frame)
        assertEquals("software that runs in it", boundary.lines[1].text)
        val firmware = scene.boxes.single { it.element == "LockFirmware" }
        assertTrue(firmware.lines.any { it.text == "on LockController" }, firmware.lines.toString())
        assertEquals(setOf("SmartLock", "LockFirmware", "MobileApp", "LockService"), scene.boxes.map { it.element }.toSet())
        assertEquals(
            setOf(listOf("UnlockCommand", "via BLE"), listOf("UnlockCommand", "via Internet")),
            scene.edges.map { it.label }.toSet(),
        )
        // A software root: its flows in and out.
        val service = SystemScene.build(item, "LockService", view = view)
        assertEquals(setOf("LockService", "MobileApp", "LockFirmware"), service.boxes.map { it.element }.toSet())
        assertEquals(setOf(listOf("RemoteUnlockRequest", "via Internet"), listOf("UnlockCommand", "via Internet")), service.edges.map { it.label }.toSet())
        assertTrue(Mermaid.system(item, "SmartLock", view).contains("e_MobileApp -->|\"UnlockCommand<br/>via BLE\"| e_LockFirmware"))
    }
}
