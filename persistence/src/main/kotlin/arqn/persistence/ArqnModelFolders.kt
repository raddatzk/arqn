package arqn.persistence

import java.nio.file.Path
import kotlin.io.path.exists
import kotlin.io.path.name

/**
 * Which files start an arqn model (format spec §2, §10): `arqn.yaml` marks a live model folder,
 * `iterations/<I>/iteration.yaml` a closed iteration. Every other file starts nothing.
 */
object ArqnModelFolders {
    const val MODEL_HEADER = "arqn.yaml"
    const val ITERATION_HEADER = "iteration.yaml"
    const val ITERATIONS_FOLDER = "iterations"

    /** The arqn data source a file starts, or `null` if the file does not start a model. */
    fun classify(file: Path): ArqnFolderDataSource? {
        val folder = file.parent ?: return null
        return when (file.name) {
            // A copied header inside a snapshot (model/, methodology/, imports/<M>/) is part of that snapshot.
            MODEL_HEADER -> if (isInsideSnapshot(folder)) null else ArqnFolderDataSource(folder, snapshot = false)
            ITERATION_HEADER -> if (isSnapshotFolder(folder)) ArqnFolderDataSource(folder, snapshot = true) else null
            else -> null
        }
    }

    /** `<model>/iterations/<I>/` */
    private fun isSnapshotFolder(folder: Path): Boolean {
        val iterations = folder.parent ?: return false
        val model = iterations.parent ?: return false
        return iterations.name == ITERATIONS_FOLDER && model.resolve(MODEL_HEADER).exists()
    }

    private fun isInsideSnapshot(folder: Path): Boolean =
        generateSequence(folder) { it.parent }.any { isSnapshotFolder(it) }
}
