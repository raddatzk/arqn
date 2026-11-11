package arqn.persistence

import jetbrains.mps.extapi.persistence.DataSourceBase
import jetbrains.mps.vfs.IFile
import jetbrains.mps.vfs.refresh.CachingFileSystem
import jetbrains.mps.vfs.refresh.FileListeningPreferences
import jetbrains.mps.vfs.refresh.FileSystemEvent
import jetbrains.mps.vfs.refresh.FileSystemListener
import org.jetbrains.mps.openapi.persistence.DataSourceListener
import org.jetbrains.mps.openapi.persistence.MultiStreamDataSource
import org.jetbrains.mps.openapi.util.ProgressMonitor
import org.jetbrains.mps.openapi.persistence.StreamDataSource
import org.jetbrains.mps.openapi.persistence.datasource.DataSourceType
import java.io.InputStream
import java.io.OutputStream
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import java.util.concurrent.CopyOnWriteArrayList
import java.util.stream.Stream
import kotlin.io.path.exists
import kotlin.io.path.extension
import kotlin.io.path.getLastModifiedTime
import kotlin.io.path.isRegularFile
import kotlin.io.path.relativeTo

/** Own data source type, so that no built-in factory (e.g. file-per-root XML) claims arqn folders. */
object ArqnDataSourceType : DataSourceType {
    override fun getName(): String = "arqn"
    override fun toString(): String = name
}

/**
 * The folder of one arqn model: the live model (folder with `arqn.yaml`) or a closed iteration
 * (`iterations/<I>/` with `iteration.yaml`). Streams are all `*.yaml` files below the folder, named
 * by their path relative to it (`item/components/MobileApp.yaml`).
 */
class ArqnFolderDataSource(
    val folder: Path,
    val snapshot: Boolean,
    /** The same folder in MPS's file system, to listen for changes on disk; `null` outside MPS (tests). */
    private val vfsFolder: IFile? = null,
) : DataSourceBase(), MultiStreamDataSource, FileSystemListener {

    fun withVfs(vfsFolder: IFile?): ArqnFolderDataSource = ArqnFolderDataSource(folder, snapshot, vfsFolder)

    // ------------------------------------------------------------ change notification
    //
    // An MPS model listens to its data source and reloads (or reports a conflict, if it has unsaved
    // changes) when the source's timestamp moved. Following MPS's FolderDataSource, the source listens
    // to MPS's file system while anybody listens to it.

    private val listeners = CopyOnWriteArrayList<DataSourceListener>()

    /** Creation or removal of a file does not move the newest modification time, so it is tracked apart. */
    @Volatile
    private var lastAddRemove = -1L

    /**
     * The streams on disk as of the last load, save or file-system event. Only an event that changes
     * this set moves [lastAddRemove]; files arqn itself created or deleted are already in it after the
     * save ([streamsWritten]), so a later event about them does not look like a change on disk, which
     * would reload the model or, with unsaved changes, report a false conflict.
     */
    private var knownStreams: Set<String>? = null

    private fun streamsOnDisk(): Set<String> = files().mapTo(HashSet()) { streamName(it) }

    /** Called after arqn wrote and deleted files of this model. */
    fun streamsWritten() {
        synchronized(listeners) { knownStreams = streamsOnDisk() }
    }

    override fun addListener(listener: DataSourceListener) {
        synchronized(listeners) {
            if (listeners.isEmpty()) (vfsFolder?.fileSystem as? CachingFileSystem)?.addListener(this)
            listeners += listener
        }
    }

    override fun removeListener(listener: DataSourceListener) {
        synchronized(listeners) {
            listeners -= listener
            if (listeners.isEmpty()) (vfsFolder?.fileSystem as? CachingFileSystem)?.removeListener(this)
        }
    }

    override fun getFileToListen(): IFile = vfsFolder ?: error("no file system folder for $folder")

    override fun listeningPreferences(): FileListeningPreferences =
        FileListeningPreferences.construct()
            .notifyOnDescendantCreation()
            .notifyOnDescendantChange()
            .notifyOnDescendantRemoval()
            .build()

    override fun update(monitor: ProgressMonitor, event: FileSystemEvent) {
        // Created or removed entries may be whole folders of elements (e.g. after `git checkout`).
        val addedOrRemoved = (event.created + event.removed).any { isInModel(it) }
        val changed = event.changed.any { isInModel(it) && it.name.endsWith(".yaml") }
        if (!addedOrRemoved && !changed) return
        if (addedOrRemoved) {
            synchronized(listeners) {
                val onDisk = streamsOnDisk()
                if (onDisk != knownStreams) {
                    knownStreams = onDisk
                    lastAddRemove = System.currentTimeMillis()
                }
            }
        }
        listeners.forEach { it.changed(this) }
    }

    /** Below this model's folder and, for a live model, not in `iterations/` or a hidden folder. */
    private fun isInModel(file: IFile): Boolean {
        val path = Paths.get(file.path)
        if (!path.startsWith(folder) || path == folder) return false
        return snapshot || !isExcludedFromLiveModel(path)
    }

    /** The model's header still exists; otherwise MPS drops the model on reload. */
    override fun isAlive(): Boolean =
        folder.resolve(if (snapshot) ArqnModelFolders.ITERATION_HEADER else ArqnModelFolders.MODEL_HEADER).exists()

    /** Streams that hold an element since the last load or save. */
    val loadedStreams: MutableSet<String> = HashSet()

    /** Streams that could not be loaded; they are never overwritten or deleted. */
    val failedStreams: MutableSet<String> = HashSet()

    /**
     * Text of every stream as it was on disk at the last load or save: the common base when the model
     * has unsaved changes and the files changed on disk as well ([ArqnMerge]).
     */
    val baseTexts: MutableMap<String, String> = HashMap()

    override fun getType(): DataSourceType = ArqnDataSourceType

    override fun getLocation(): String = folder.toString()

    /** A closed iteration, or a model whose header says `readOnly: true` (a shipped methodology). */
    override fun isReadOnly(): Boolean = snapshot || headerReadOnly

    private val headerReadOnly: Boolean by lazy {
        runCatching { ModelHeader.read(folder.resolve(ArqnModelFolders.MODEL_HEADER)).readOnly }.getOrDefault(false)
    }

    override fun getTimestamp(): Long {
        val files = files()
        synchronized(listeners) {
            if (knownStreams == null) knownStreams = files.mapTo(HashSet()) { streamName(it) }
        }
        return maxOf(files.maxOfOrNull { it.getLastModifiedTime().toMillis() } ?: 0L, lastAddRemove)
    }

    /** All element and header files of this model, in a stable order. */
    fun files(): List<Path> {
        if (!folder.exists()) return emptyList()
        Files.walk(folder).use { paths ->
            return paths
                .filter { it.isRegularFile() && it.extension == "yaml" }
                .filter { snapshot || !isExcludedFromLiveModel(it) }
                .sorted()
                .toList()
        }
    }

    private fun isExcludedFromLiveModel(file: Path): Boolean {
        val first = file.relativeTo(folder).getName(0).toString()
        return first == "iterations" || first.startsWith(".")
    }

    fun streamName(file: Path): String = file.relativeTo(folder).joinToString("/")

    override fun getSubStreams(): Stream<StreamDataSource> =
        files().map<Path, StreamDataSource> { YamlFileStream(this, streamName(it)) }.stream()

    override fun getStreamByNameOrCreate(name: String): StreamDataSource = YamlFileStream(this, name)

    override fun equals(other: Any?): Boolean =
        other is ArqnFolderDataSource && other.folder == folder && other.snapshot == snapshot

    override fun hashCode(): Int = folder.hashCode() * 31 + snapshot.hashCode()

    override fun toString(): String = "arqn ${if (snapshot) "snapshot" else "model"} $folder"
}

/** One YAML file of an arqn model folder. */
class YamlFileStream(private val owner: ArqnFolderDataSource, private val name: String) : DataSourceBase(), StreamDataSource {

    val file: Path = owner.folder.resolve(name)

    override fun getStreamName(): String = name

    override fun getLocation(): String = file.toString()

    override fun isReadOnly(): Boolean = owner.isReadOnly

    override fun getTimestamp(): Long = if (file.exists()) file.getLastModifiedTime().toMillis() else 0L

    override fun exists(): Boolean = file.exists()

    override fun openInputStream(): InputStream = Files.newInputStream(file)

    override fun openOutputStream(): OutputStream {
        Files.createDirectories(file.parent)
        return Files.newOutputStream(file)
    }
}
