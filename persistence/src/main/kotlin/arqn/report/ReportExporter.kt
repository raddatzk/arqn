package arqn.report

import arqn.analysis.EditorValues
import arqn.analysis.SNodeDomain
import arqn.editor.DescriptionEditor
import arqn.persistence.NodeMapper
import com.intellij.ide.BrowserUtil
import com.intellij.notification.NotificationAction
import com.intellij.notification.NotificationGroupManager
import com.intellij.notification.NotificationType
import com.intellij.openapi.application.ApplicationManager
import com.intellij.openapi.diagnostic.Logger
import com.intellij.openapi.project.Project
import com.intellij.openapi.util.Disposer
import com.intellij.ui.jcef.JBCefApp
import com.intellij.ui.jcef.JBCefBrowser
import org.cef.browser.CefBrowser
import org.cef.browser.CefFrame
import org.cef.handler.CefLoadHandlerAdapter
import org.cef.misc.CefPdfPrintSettings
import org.jetbrains.mps.openapi.model.SNode
import java.io.File
import java.time.LocalDate

/**
 * *Export to PDF* on a report: writes `build/reports/<report>.html` in the project folder and prints
 * it to `<report>.pdf` with the IDE's built-in browser (JCEF). Without JCEF the HTML is opened in the
 * system browser to print from there. Generated output, not part of the model.
 */
object ReportExporter {
    private val LOG = Logger.getInstance(ReportExporter::class.java)

    /** Call in a read action. */
    fun export(report: SNode) {
        val model = report.model ?: return
        val mps = DescriptionEditor.projectFor(model) ?: return
        val name = report.name ?: "report"
        val results = EditorValues.resultsOf(model) ?: return
        val html = ReportHtml.build(
            NodeMapper().toYaml(report),
            SNodeDomain.elements(model, withImports = true),
            SNodeDomain.load(model),
            results,
            model.name.longName,
            LocalDate.now().toString(),
            arqn.diagram.Parts.names(SNodeDomain.analysedElements(model)),
            { EditorValues.registerOf(model) },
        ) { diagram -> arqn.editor.DiagramLayout.read(layoutFile(model, diagram)) }
        val dir = File(mps.project.basePath ?: return, "build/reports").apply { mkdirs() }
        val htmlFile = File(dir, "$name.html").apply { writeText(html) }
        val pdfFile = File(dir, "$name.pdf")
        ApplicationManager.getApplication().invokeLater { print(mps.project, htmlFile, pdfFile) }
    }

    /** A diagram's layout lives next to the diagram: in the model or in one it imports (an architecture). */
    private fun layoutFile(model: org.jetbrains.mps.openapi.model.SModel, diagram: String): java.nio.file.Path? =
        (listOf(model) + SNodeDomain.importedModels(model)).firstOrNull { m -> arqn.persistence.ArqnFiles.elements(m).any { it.name == diagram } }
            ?.let { (it.source as? arqn.persistence.ArqnFolderDataSource)?.folder }
            ?.resolve(".layout")?.resolve("$diagram.yaml")

    private fun print(project: Project, htmlFile: File, pdfFile: File) {
        if (!JBCefApp.isSupported()) {
            notify(project, "No built-in browser to print with; opened ${htmlFile.name} — print it to PDF from there.", htmlFile)
            BrowserUtil.browse(htmlFile)
            return
        }
        val browser = JBCefBrowser.createBuilder().setOffScreenRendering(true).setCreateImmediately(true).build()
        var printed = false
        browser.jbCefClient.addLoadHandler(object : CefLoadHandlerAdapter() {
            override fun onLoadEnd(cefBrowser: CefBrowser, frame: CefFrame, httpStatusCode: Int) {
                if (!frame.isMain || printed) return
                printed = true
                val settings = CefPdfPrintSettings().apply { print_background = true }
                cefBrowser.printToPDF(pdfFile.path, settings) { path, ok ->
                    ApplicationManager.getApplication().invokeLater {
                        Disposer.dispose(browser)
                        if (ok) notify(project, "Report exported: ${File(path).name}", File(path))
                        else {
                            LOG.warn("arqn: printing $htmlFile to PDF failed")
                            notify(project, "Printing to PDF failed; opened ${htmlFile.name} instead.", htmlFile)
                            BrowserUtil.browse(htmlFile)
                        }
                    }
                }
            }
        }, browser.cefBrowser)
        browser.loadURL(htmlFile.toURI().toString())
    }

    private fun notify(project: Project, text: String, file: File) {
        NotificationGroupManager.getInstance().getNotificationGroup("arqn")
            .createNotification(text, NotificationType.INFORMATION)
            .addAction(NotificationAction.createSimpleExpiring("Open") { BrowserUtil.browse(file) })
            .notify(project)
    }
}
