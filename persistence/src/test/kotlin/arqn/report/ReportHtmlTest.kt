package arqn.report

import arqn.analysis.Calculator
import arqn.analysis.YamlDomain
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.extension
import kotlin.io.path.name
import kotlin.io.path.readText

class ReportHtmlTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()

    private fun elements(folder: Path): List<YMap> = Files.walk(folder).use { s ->
        s.filter { it.extension == "yaml" && it.name != "arqn.yaml" && !folder.relativize(it).startsWith("iterations") && !folder.relativize(it).toString().startsWith(".") }.sorted().toList()
    }.flatMap { YamlReader.readAll(it.readText()) }.mapNotNull { it as? YMap }

    @Test
    fun `the example report renders its blocks in order`() {
        val smartLock = examples.resolve("SmartHome.Security")
        // The analysis covers its own elements and those of the architecture it analyses.
        val own = elements(smartLock) + elements(examples.resolve("SmartHome"))
        val all = own + listOf("Methods.ISO-SAE-21434", "Catalogs.STRIDE", "Catalogs.ControlClasses", "VendorCloud.Security", "Catalogs.ComponentTypes", "VendorCloud").flatMap { elements(examples.resolve(it)) }
        val report = all.single { (it["name"] as? arqn.persistence.yaml.YScalar)?.value == "RP.Pairing" }
        val analysis = YamlDomain.load(smartLock)
        val html = ReportHtml.build(
            report, all, analysis, Calculator(analysis).compute(), "SmartHome.Security", "2026-11-08",
            arqn.diagram.Parts.names(own),
        )
        for (expected in listOf(
            "<h1>Pairing a foreign phone</h1>",
            "<nav><h2>Contents</h2>",                     // contents block, filled with every heading
            ">Scope</a></li>",
            "href=\"#R.BLE.Pairing\"",                    // link in a text block to an element with details
            "class=\"ref\">DeviceKey</a>",                 // link to an element without a section
            "The smart lock and the phone",               // system diagram block
            "System diagram SD.Lock of SmartLock, infrastructure view",
            ">BoltSensor<",                               // a part of a part, written in place
            "<td>R.LockService.Image.Tampered</td>",       // the item's risk on the template threat
            "Attack tree of TS.BLE.Pairing",
            "<h2 id=\"s",                                  // tables
            ">Controls</h2>",
            "Planned",
            ">Risks</h2>",
            "Risk distribution",
            "<circle",
            "id=\"C.BLE.OneTimePin\"",
            "level 3 (Medium) · Medium × Impact.Major → level 1 (Very low) · VeryLow × Impact.Major <span class=\"dim\">with planned controls",
            "Break rating",
            "<svg",
        )) assertTrue(html.contains(expected), "missing: $expected")
        val afterContents = html.indexOf("</nav>")
        val order = listOf(">Scope</h2>", "System diagram SD.Lock", "Attack tree of TS.BLE.Pairing", ">Controls</h2>", ">Risks</h2>", "Risk distribution", "id=\"TS.BLE.Pairing\"")
            .map { html.indexOf(it, afterContents) }
        assertTrue(afterContents > 0 && order.all { it > 0 }, "all blocks after the contents: $order")
        assertEquals(order.sorted(), order, "blocks in report order")
        assertFalse(html.contains("<!--arqn:contents-->"))
        // The template's own risks are not the item's: they are not in its tables.
        assertFalse(html.contains("R.Image.Tampered<"), "template risk listed as the item's")
        Files.createDirectories(Paths.get("build/reports"))
        Files.writeString(Paths.get("build/reports/RP.Pairing.html"), html)
    }
}
