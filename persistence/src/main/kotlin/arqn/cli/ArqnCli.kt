package arqn.cli

import arqn.analysis.Calculator
import arqn.analysis.Register
import arqn.analysis.YamlDomain
import arqn.diagram.ArchitectureView
import arqn.diagram.ItemModel
import arqn.diagram.Parts
import arqn.diagram.Svg
import arqn.diagram.SystemScene
import arqn.diagram.TreeScene
import arqn.persistence.ArqnModelFolders
import arqn.persistence.ModelHeader
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.report.ReportHtml
import java.nio.file.Files
import java.nio.file.Path
import java.nio.file.Paths
import java.time.LocalDate
import java.util.concurrent.TimeUnit
import kotlin.io.path.exists
import kotlin.io.path.isDirectory
import kotlin.system.exitProcess

/**
 * Builds reports, system diagrams and attack trees of an arqn model from its YAML files, without
 * MPS — for scripts and CI. The output is what the tool shows: the same HTML report, the same SVG
 * diagrams and trees (persistence implementation §7, "Command line").
 */
object ArqnCli {
    private val USAGE = """usage: arqn <command> <model folder> [options]

commands:
  report    the model's reports as HTML (and PDF with --pdf)      --report <name>  (default: all)
  diagram   system diagrams as SVG                                  --diagram <name> (default: all)
  tree      attack trees as SVG                                     --of <name>      (default: every threat with a tree)
  all       report + diagram + tree

options:
  --out <dir>      where to write (default: build/arqn in the current folder)
  --pdf            also print each report to PDF with a headless Chrome or Chromium
  --chrome <path>  the browser to print with (default: ${'$'}ARQN_CHROME, then the usual install locations)
  --date <date>    the date the reports show (default: today)

The model folder is a folder with an arqn.yaml; the models it imports are its sibling folders.
Exit code: 0 done, 1 something named was not found or could not be built, 2 wrong usage."""

    class Failure(message: String, val code: Int = 1) : RuntimeException(message)

    class Options(val command: String, val model: Path, val names: List<String>, val out: Path?, val pdf: Boolean, val chrome: String?, val date: String)

    fun parse(args: List<String>): Options {
        if (args.size < 2 || args[0] in setOf("-h", "--help", "help")) throw Failure(USAGE, 2)
        val command = args[0]
        if (command !in setOf("report", "diagram", "tree", "all")) throw Failure("unknown command '$command'\n\n$USAGE", 2)
        val model = Paths.get(args[1]).toAbsolutePath().normalize()
        if (!model.resolve(ArqnModelFolders.MODEL_HEADER).exists()) throw Failure("$model is not an arqn model: it has no ${ArqnModelFolders.MODEL_HEADER}", 2)
        val names = ArrayList<String>()
        var out: Path? = null
        var pdf = false
        var chrome: String? = null
        var date = LocalDate.now().toString()
        var i = 2
        fun value(option: String): String = args.getOrNull(++i) ?: throw Failure("$option needs a value", 2)
        while (i < args.size) {
            when (val a = args[i]) {
                "--report", "--diagram", "--of" -> names += value(a)
                "--out" -> out = Paths.get(value(a)).toAbsolutePath().normalize()
                "--pdf" -> pdf = true
                "--chrome" -> chrome = value(a)
                "--date" -> date = value(a)
                else -> throw Failure("unknown option '$a'\n\n$USAGE", 2)
            }
            i++
        }
        return Options(command, model, names, out, pdf, chrome, date)
    }

    /** Runs [options]; returns the files written. */
    fun run(options: Options, log: (String) -> Unit = ::println): List<Path> {
        val out = options.out ?: Paths.get("build", "arqn").toAbsolutePath()
        val model = Model(options.model)
        val written = ArrayList<Path>()
        val all = options.command == "all"
        if (all || options.command == "report") written += reports(model, options, out.resolve("reports"), log)
        if (all || options.command == "diagram") written += diagrams(model, if (all) emptyList() else options.names, out.resolve("diagrams"), log)
        if (all || options.command == "tree") written += trees(model, if (all) emptyList() else options.names, out.resolve("trees"), log)
        return written
    }

    /** A model folder with everything the tool computes for it. */
    class Model(val folder: Path) {
        val header = ModelHeader.read(folder.resolve(ArqnModelFolders.MODEL_HEADER))
        /** every element of the model and the models it imports */
        val elements: List<YMap> = YamlDomain.elements(folder)
        /** the model's own elements and those of the architecture it analyses */
        val analysed: List<YMap> = Register.analysedElements(folder)
        val analysis = YamlDomain.load(folder)
        val results by lazy { Calculator(analysis).compute() }
        private val byName: Map<String, YMap> = Parts.flatten(elements).mapNotNull { e -> e.str("name")?.let { it to e } }.toMap()

        fun element(name: String): YMap? = byName[name]
        fun ofKind(kind: String, among: List<YMap> = analysed): List<YMap> = Parts.flatten(among).filter { it.str("kind") == kind }

        /** The moved boxes of a system diagram: `.layout/` of the model that holds it. */
        fun layout(diagram: String): Map<String, arqn.diagram.Point> {
            val folders = listOf(folder) + ModelHeader.closure(folder).map { folder.resolveSibling(it) }
            val file = folders.map { it.resolve(".layout").resolve("$diagram.yaml") }.firstOrNull { it.exists() }
            return arqn.editor.DiagramLayout.read(file)
        }
    }

    private fun reports(model: Model, options: Options, dir: Path, log: (String) -> Unit): List<Path> {
        val reports = select(model, "Report", options.names.takeIf { options.command == "report" }.orEmpty(), Register.ownElements(model.folder))
        if (reports.isEmpty()) log("${model.header.name}: no reports")
        val chrome = if (options.pdf) Chrome.find(options.chrome) else null
        return reports.flatMap { report ->
            val name = report.str("name")!!
            val html = ReportHtml.build(
                report, model.elements, model.analysis, model.results, model.header.name, options.date,
                Parts.names(model.analysed), { Register.load(model.folder) }, model::layout,
            )
            val htmlFile = write(dir.resolve("$name.html"), html, log)
            listOfNotNull(htmlFile, chrome?.let { Chrome.print(it, htmlFile, dir.resolve("$name.pdf"), log) })
        }
    }

    private fun diagrams(model: Model, names: List<String>, dir: Path, log: (String) -> Unit): List<Path> {
        val item = ItemModel.build(Parts.flatten(model.elements))
        val diagrams = select(model, "SystemDiagram", names, model.analysed)
        if (diagrams.isEmpty()) log("${model.header.name}: no system diagrams")
        return diagrams.map { d ->
            val name = d.str("name")!!
            val root = d.str("root") ?: throw Failure("$name names no root component")
            val scene = SystemScene.build(item, root, model.layout(name), ArchitectureView.of(d.str("view")))
            write(dir.resolve("$name.svg"), Svg.write(scene), log)
        }
    }

    private fun trees(model: Model, names: List<String>, dir: Path, log: (String) -> Unit): List<Path> {
        val current = Calculator(model.analysis)
        val planned = model.results.target?.let { Calculator(model.analysis, withPlanned = true) }
        val chosen = names.ifEmpty {
            Parts.flatten(Register.ownElements(model.folder))
                .filter { it.str("kind") == "ThreatScenario" && it["threatenedBy"] != null }
                .mapNotNull { it.str("name") }
                .filter { current.view(it) != null }
        }
        if (chosen.isEmpty()) log("${model.header.name}: no attack trees")
        return chosen.map { name ->
            // A risk stands for its scenario's tree.
            val of = model.element(name)?.takeIf { it.str("kind") == "Risk" }?.str("scenario") ?: name
            val view = current.view(of) ?: throw Failure("$name has no attack tree")
            write(dir.resolve("$name.svg"), Svg.write(TreeScene.build(view, planned?.view(of))), log)
        }
    }

    /** The elements of [kind] named in [names] (any the model sees), or all of [kind] among [among]. */
    private fun select(model: Model, kind: String, names: List<String>, among: List<YMap>): List<YMap> =
        if (names.isEmpty()) model.ofKind(kind, among)
        else names.map { n -> model.element(n)?.takeIf { it.str("kind") == kind } ?: throw Failure("no ${kind.replace(Regex("([a-z])([A-Z])"), "$1 $2").lowercase()} named '$n' in ${model.header.name}") }

    private fun write(file: Path, text: String, log: (String) -> Unit): Path {
        Files.createDirectories(file.parent)
        Files.writeString(file, text)
        log("wrote $file")
        return file
    }

    private fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }

    /** Printing HTML to PDF with a headless Chrome or Chromium. */
    object Chrome {
        private val CANDIDATES = listOf(
            "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome",
            "/Applications/Chromium.app/Contents/MacOS/Chromium",
            "google-chrome", "google-chrome-stable", "chromium", "chromium-browser", "chrome",
        )

        fun find(explicit: String?): String {
            val wanted = explicit ?: System.getenv("ARQN_CHROME")
            if (wanted != null) return wanted
            for (c in CANDIDATES) {
                if (c.startsWith("/")) { if (Paths.get(c).exists()) return c; continue }
                val onPath = System.getenv("PATH").orEmpty().split(java.io.File.pathSeparator)
                    .map { Paths.get(it, c) }.firstOrNull { Files.isExecutable(it) && !it.isDirectory() }
                if (onPath != null) return onPath.toString()
            }
            throw Failure("--pdf needs Chrome or Chromium; none found. Name it with --chrome or ARQN_CHROME.")
        }

        fun print(chrome: String, html: Path, pdf: Path, log: (String) -> Unit): Path {
            Files.deleteIfExists(pdf)
            val process = ProcessBuilder(
                chrome, "--headless=new", "--disable-gpu", "--no-sandbox", "--no-pdf-header-footer",
                "--print-to-pdf=$pdf", html.toUri().toString(),
            ).redirectErrorStream(true).start()
            val output = process.inputStream.bufferedReader().readText()
            if (!process.waitFor(120, TimeUnit.SECONDS)) { process.destroyForcibly(); throw Failure("printing $html to PDF timed out") }
            if (!pdf.exists()) throw Failure("printing $html to PDF failed:\n$output")
            log("wrote $pdf")
            return pdf
        }
    }
}

fun main(args: Array<String>) {
    try {
        ArqnCli.run(ArqnCli.parse(args.toList()))
    } catch (e: ArqnCli.Failure) {
        System.err.println(e.message)
        exitProcess(e.code)
    }
}
