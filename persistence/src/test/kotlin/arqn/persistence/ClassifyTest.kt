package arqn.persistence

import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertNull
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Path
import java.nio.file.Paths

class ClassifyTest {
    private val examples: Path = Paths.get("../docs/examples").toAbsolutePath().normalize()
    private val smartLock = examples.resolve("SmartHome.Security")

    @Test
    fun `model header starts a live model`() {
        val ds = ArqnModelFolders.classify(smartLock.resolve("arqn.yaml"))!!
        assertEquals(smartLock, ds.folder)
        assertFalse(ds.snapshot)
    }

    @Test
    fun `iteration header starts a snapshot`() {
        val ds = ArqnModelFolders.classify(smartLock.resolve("iterations/I1/iteration.yaml"))!!
        assertEquals(smartLock.resolve("iterations/I1"), ds.folder)
        assertTrue(ds.snapshot)
    }

    @Test
    fun `element files and copied headers start nothing`() {
        assertNull(ArqnModelFolders.classify(smartLock.resolve("goals/G.Unlock.Auth.yaml")))
        assertNull(ArqnModelFolders.classify(smartLock.resolve("iterations/I1/model/arqn.yaml")))
    }

    @Test
    fun `live model excludes snapshots and hidden folders`() {
        val names = ArqnFolderDataSource(smartLock, snapshot = false).files().map { smartLock.relativize(it).toString() }
        assertTrue("goals/G.Unlock.Auth.yaml" in names)
        assertTrue(names.none { it.startsWith("iterations/") || it.startsWith(".") })
    }

    @Test
    fun `header names methodology and imports`() {
        val header = ModelHeader.read(smartLock.resolve("arqn.yaml"))
        assertEquals(listOf("Methods.ISO-SAE-21434", "SmartHome", "Catalogs.STRIDE", "Catalogs.ControlClasses", "VendorCloud.Security"), header.importedModels)
        assertEquals("SmartHome", header.architecture)
        assertTrue(header.importedModels.all { examples.resolve(it).resolve("arqn.yaml").toFile().exists() })
    }

    @Test
    fun `imports are transitive, so an item sees every template level`() {
        // The template's own imports come after the item's; each model once.
        assertEquals(listOf("Methods.ISO-SAE-21434", "SmartHome", "Catalogs.STRIDE", "Catalogs.ControlClasses", "VendorCloud.Security", "Catalogs.CommonRiskScale", "Catalogs.TreatmentOptions", "Catalogs.ComponentTypes", "VendorCloud"),
            ModelHeader.closure(smartLock))
        assertEquals(listOf("Methods.ISO-SAE-21434", "VendorCloud", "Catalogs.STRIDE", "Catalogs.CommonRiskScale", "Catalogs.TreatmentOptions", "Catalogs.ComponentTypes"), ModelHeader.closure(examples.resolve("VendorCloud.Security")))
    }

    @Test
    fun `header is read without implicit typing`() {
        val header = ModelHeader.read(examples.resolve("SmartHome/arqn.yaml"))
        assertEquals("SmartHome", header.name)
        assertEquals("8d013277-171e-4704-9fd0-eb3b7749766d", header.id.toString())
    }

    @Test
    fun `model root finds live model and closed iteration once each`() {
        val found = ArqnModelRoot.findDataSources(examples).map { examples.relativize(it.folder).toString() to it.snapshot }
        assertEquals(
            listOf("Catalogs.CommonRiskScale" to false, "Catalogs.ComponentTypes" to false, "Catalogs.ControlClasses" to false, "Catalogs.ProjectStructure" to false, "Catalogs.STRIDE" to false, "Catalogs.TreatmentOptions" to false,
                "Methods.ISO-26262" to false, "Methods.ISO-SAE-21434" to false, "Methods.RiskManagement" to false,
                "SmartHome" to false, "SmartHome.Delivery" to false, "SmartHome.Operations" to false, "SmartHome.Project" to false, "SmartHome.Safety" to false,
                "SmartHome.Security" to false, "SmartHome.Security/iterations/I1" to true, "VendorCloud" to false, "VendorCloud.Security" to false),
            found,
        )
    }

    @Test
    fun `model names are valid folder names`() {
        assertTrue(ArqnModelRoot.isValidModelName("SmartLock"))
        assertFalse(ArqnModelRoot.isValidModelName("Smart Lock"))
    }
}
