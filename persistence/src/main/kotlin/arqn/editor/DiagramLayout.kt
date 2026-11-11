package arqn.editor

import arqn.diagram.Point
import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.ScalarKind
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import java.nio.file.Files
import java.nio.file.Path

/**
 * Where boxes of a system diagram were moved to, kept in `.layout/<diagram>.yaml` next to the model
 * (format spec §9: not content; moving a box never changes the analysis):
 *
 * ```yaml
 * positions:
 *   CommandService: {x: 240, y: 96}
 * ```
 */
object DiagramLayout {
    fun read(file: Path?): Map<String, Point> {
        if (file == null || !Files.isRegularFile(file)) return emptyMap()
        val root = try { YamlReader.read(Files.readString(file)) as? YMap } catch (_: Exception) { null } ?: return emptyMap()
        val positions = root["positions"] as? YMap ?: return emptyMap()
        return positions.entries.mapNotNull { (name, v) ->
            val m = v as? YMap ?: return@mapNotNull null
            val x = (m["x"] as? YScalar)?.value?.toIntOrNull() ?: return@mapNotNull null
            val y = (m["y"] as? YScalar)?.value?.toIntOrNull() ?: return@mapNotNull null
            name to Point(x, y)
        }.toMap()
    }

    fun write(file: Path?, positions: Map<String, Point>) {
        if (file == null) return
        val map = YMap()
        for ((name, p) in positions.toSortedMap()) {
            map.entries[name] = YMap("x" to YScalar(p.x.toString(), ScalarKind.PLAIN), "y" to YScalar(p.y.toString(), ScalarKind.PLAIN))
        }
        Files.createDirectories(file.parent)
        Files.writeString(file, CanonicalYamlWriter.write(YMap("positions" to map)))
    }
}
