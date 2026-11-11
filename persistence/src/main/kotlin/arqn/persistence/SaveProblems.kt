package arqn.persistence

import com.intellij.notification.Notification
import com.intellij.notification.NotificationType
import com.intellij.notification.Notifications
import java.util.concurrent.ConcurrentHashMap

/**
 * Shows why a model could not be saved (e.g. two elements that would be written to the same file).
 * The same problem is shown once, not on every autosave.
 */
object SaveProblems {
    private val shown = ConcurrentHashMap<String, String>()

    fun report(modelName: String, problems: List<String>) {
        val text = problems.joinToString("<br>")
        if (shown.put(modelName, text) == text) return
        Notifications.Bus.notify(
            Notification("arqn", "arqn: $modelName not saved",
                "$text<br>No file was changed; the model stays unsaved until this is fixed.", NotificationType.ERROR)
        )
    }

    fun clear(modelName: String) {
        shown.remove(modelName)
    }
}
