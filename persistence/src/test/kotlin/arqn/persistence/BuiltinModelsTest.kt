package arqn.persistence

import arqn.analysis.Calculator
import arqn.analysis.YamlDomain
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertFalse
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import org.junit.jupiter.api.io.TempDir
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.exists
import kotlin.io.path.readText

/** ISO 26262 is fixed by the standard: arqn ships it read-only, with the common risk scale it uses. */
class BuiltinModelsTest {
    private val examples = Paths.get("../docs/examples").toAbsolutePath().normalize()

    @TempDir
    lateinit var models: Path

    @Test
    fun `the plugin ships the examples' ISO 26262 methodology and common risk scale, unchanged`() {
        assertEquals(listOf("Catalogs.CommonRiskScale", "Methods.ISO-26262"), BuiltinModels.names)
        assertEquals(listOf("Methods.ISO-26262"), BuiltinModels.methodologies)
        for (model in BuiltinModels.names) {
            val folder = examples.resolve(model)
            Files.walk(folder).use { s -> s.filter { Files.isRegularFile(it) }.toList() }.forEach { f ->
                assertEquals(f.readText(), BuiltinModels.text(model, folder.relativize(f).toString()), "$model/${folder.relativize(f)}")
            }
        }
    }

    @Test
    fun `a new safety analysis gets the methodology and the scale it builds on, the methodology read-only`() {
        val created = BuiltinModels.install(models, "Methods.ISO-26262")
        assertEquals(listOf("Methods.ISO-26262", "Catalogs.CommonRiskScale"), created.map { it.fileName.toString() })
        assertTrue(ArqnFolderDataSource(models.resolve("Methods.ISO-26262"), snapshot = false).isReadOnly)
        assertFalse(ArqnFolderDataSource(models.resolve("Catalogs.CommonRiskScale"), snapshot = false).isReadOnly, "the common scale is the organisation's")
        // Complete: the ASIL table works on the installed copy.
        assertEquals("ASIL.D", YamlDomain.load(models.resolve("Methods.ISO-26262")).methodology.riskLevel("S3", "EC7"))
        // Installing again leaves what is there.
        Files.writeString(models.resolve("Catalogs.CommonRiskScale/arqn.yaml"), models.resolve("Catalogs.CommonRiskScale/arqn.yaml").readText())
        assertEquals(emptyList<Path>(), BuiltinModels.install(models, "Methods.ISO-26262"))
        assertTrue(models.resolve("Methods.ISO-26262/likelihood-scale.yaml").exists())
        assertTrue(ModelChoices.of(models).methodologies.contains("Methods.ISO-26262"))
        assertTrue(ModelChoices.of(models.resolve("nothing")).methodologies.contains("Methods.ISO-26262"), "offered where it is not there yet")
    }
}
