package arqn.report

import arqn.analysis.Analysis
import arqn.analysis.Calculator
import arqn.analysis.Results
import arqn.diagram.ItemModel
import arqn.diagram.Point
import arqn.diagram.Svg
import arqn.diagram.SystemScene
import arqn.diagram.TreeScene
import arqn.editor.DescriptionView
import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YNode
import arqn.persistence.yaml.YScalar
import kotlin.math.sqrt

/**
 * A report (language design §5b) as one printable HTML page: the report's title and text, then its
 * content blocks in order — Markdown text, a table of contents, tables of elements, system
 * diagrams, attack trees, the risk chart and element details. Names of elements that have a section
 * in the report link to it.
 */
object ReportHtml {

    /**
     * [report] is the report element, [elements] every element of its model and the models it imports
     * (as the persistence writes them); [results] are the current results ([Results.target] those with
     * planned controls). [layouts] gives the moved boxes of a system diagram (`.layout/`). [own] are the
     * names of the model's own elements: tables and the risk chart list only those, so the elements of
     * imported templates appear where the model refers to them, not as its own (null = all).
     */
    fun build(
        report: YMap, elements: List<YMap>, analysis: Analysis, results: Results, modelName: String, date: String,
        own: Set<String>? = null,
        register: () -> List<arqn.analysis.ModelRisks> = { emptyList() },
        layouts: (String) -> Map<String, Point> = { emptyMap() },
    ): String = Builder(report, elements, analysis, results, own, register, layouts).html(modelName, date)

    private class Builder(
        val report: YMap, rawElements: List<YMap>, val analysis: Analysis, val results: Results,
        own: Set<String>?, val register: () -> List<arqn.analysis.ModelRisks>, val layouts: (String) -> Map<String, Point>,
    ) {
        val elements = arqn.diagram.Parts.flatten(rawElements)
        val byName = elements.mapNotNull { e -> e.str("name")?.let { it to e } }.toMap()
        /** The type of every component, also of a part that has its parent's (language design §3). */
        val componentTypes: Map<String, String?> = arqn.diagram.Parts.types(elements)
        /** Software that runs on the component it is part of (language design §3). */
        val componentHosts: Map<String, String> = arqn.diagram.Parts.hosts(elements)
        val ownNames: Set<String> = own ?: byName.keys
        val blocks = (report["content"] as? YList)?.items.orEmpty().mapNotNull { it as? YMap }
        /** Elements with their own section (details blocks): their names link there. */
        val sections: Set<String> = blocks.filter { it.str("kind") == "DetailsBlock" }.flatMap { it.names("elements") }.toSet()
        val known = byName.keys
        val headings = ArrayList<Pair<String, String>>() // id → text, for the table of contents
        var counter = 0
        val current = Calculator(analysis)
        val withPlanned = results.target?.let { Calculator(analysis, withPlanned = true) }
        val item by lazy { ItemModel.build(elements) }

        fun html(modelName: String, date: String): String {
            val body = StringBuilder()
            for (b in blocks) body.append(block(b))
            val toc = StringBuilder("<nav><h2>Contents</h2><ol>")
            for ((id, text) in headings) toc.append("<li><a href=\"#").append(id).append("\">").append(text).append("</a></li>")
            toc.append("</ol></nav>")
            val title = report.str("title") ?: report.str("name") ?: "Report"
            return buildString {
                append("<!DOCTYPE html><html><head><meta charset=\"utf-8\"><title>").append(esc(title)).append("</title><style>").append(CSS).append("</style></head><body>")
                append("<header><div class=\"meta\">").append(esc(modelName)).append(" · ").append(esc(date)).append("</div><h1>").append(esc(title)).append("</h1>")
                report.str("description")?.let { append(markdown(it)) }
                append("</header>")
                append(body.toString().replace(TOC, toc.toString()))
                append("</body></html>")
            }
        }

        fun heading(text: String, id: String? = null): String {
            val anchor = id ?: "s${counter++}"
            headings += anchor to esc(text)
            return "<h2 id=\"${attr(anchor)}\">${esc(text)}</h2>"
        }

        fun block(b: YMap): String = when (b.str("kind")) {
            "TextBlock" -> b.str("text")?.let { text ->
                // Markdown headings join the table of contents.
                markdown(text).replace(Regex("<h([12])>(.*?)</h\\1>")) { m ->
                    val id = "s${counter++}"
                    headings += id to m.groupValues[2]
                    "<h2 id=\"$id\">${m.groupValues[2]}</h2>"
                }
            }.orEmpty()
            "ContentsBlock" -> TOC
            "TableBlock" -> table(b.str("of") ?: "")
            "DiagramBlock" -> diagram(b.str("diagram") ?: "")
            "AttackTreeBlock" -> b.str("of")?.let { "<section>" + heading("Attack tree of $it") + tree(it) + "</section>" }.orEmpty()
            "RiskChartBlock" -> "<section>" + heading("Risk distribution") + riskChart() + "</section>"
            "DetailsBlock" -> b.names("elements").joinToString("") { details(it) }
            else -> ""
        }

        /** A risk's decision as the reader sees it (`Tolerate (Retain)`), or the goal that covers a risk decided by none (ISO 26262). */
        fun decision(risk: String?, decision: String?): String? =
            results.decisionText(decision) ?: risk?.let { r -> analysis.goals.entries.firstOrNull { r in it.value }?.let { "Goal ${it.key}" } }

        // ------------------------------------------------------------ diagrams

        fun diagram(name: String): String {
            val d = byName[name] ?: return "<p class=\"error\">Diagram ${esc(name)} is not in the model.</p>"
            val root = d.str("root") ?: return ""
            val view = arqn.diagram.ArchitectureView.of(d.str("view"))
            val svg = Svg.write(SystemScene.build(item, root, layouts(name), view))
            val arrows = if (view == arqn.diagram.ArchitectureView.Infrastructure) "arrows connections with their channel" else "arrows data flows with their data and channel, “on” where the software runs"
            return "<section>" + heading(d.str("title") ?: "System diagram $name") + "<figure>$svg<figcaption>System diagram ${esc(name)} of ${esc(root)}, " +
                "${view.name.lowercase()} view: frames are components with their parts, $arrows, ▪ stored data.</figcaption></figure></section>"
        }

        /** The attack tree of a threat scenario or attack step, or of a risk's scenario. */
        fun tree(name: String): String {
            val of = byName[name]?.takeIf { it.str("kind") == "Risk" }?.str("scenario") ?: name
            val view = current.view(of) ?: return "<p class=\"error\">${esc(name)} has no attack tree.</p>"
            val target = withPlanned?.view(of)
            return "<figure>" + Svg.write(TreeScene.build(view, target)) + "<figcaption>Feasibility (attack potential)" +
                (if (target != null) ", → with planned controls" else "") +
                "; blue: the path that decides the result; dashed: planned control.</figcaption></figure>"
        }

        /** Risks by feasibility (x, easiest right) and impact (y, worst on top), bubble size = number of risks. */
        fun riskChart(): String {
            val feasibility = analysis.methodology.feasibility.sortedByDescending { it.second }.map { it.first } // VeryLow … High
            val impact = analysis.methodology.impactScale // lowest first
            if (feasibility.isEmpty() || impact.isEmpty()) return "<p>No feasibility or impact scale in the methodology.</p>"
            val cell = 90
            val left = 120
            val top = 20
            val w = left + feasibility.size * cell + 20
            val h = top + impact.size * cell + 50
            val groups = results.risks.entries.filter { it.key in ownNames }.mapNotNull { (n, r) ->
                if (r?.feasibility == null || r.impact == null) null else Triple(n, r.feasibility, r.impact) to r.level
            }.groupBy({ it.first.second to it.first.third }, { it.first.first to it.second })
            return buildString {
                append("""<figure><svg xmlns="http://www.w3.org/2000/svg" width="$w" height="$h" viewBox="0 0 $w $h" font-family="-apple-system, Helvetica, Arial, sans-serif">""")
                impact.forEachIndexed { row, level ->
                    val y = top + (impact.size - 1 - row) * cell
                    append("""<text x="${left - 8}" y="${y + cell / 2 + 4}" font-size="11" text-anchor="end" fill="#6E7378">${esc(level)}</text>""")
                    feasibility.forEachIndexed { col, _ ->
                        append("""<rect x="${left + col * cell}" y="$y" width="$cell" height="$cell" fill="none" stroke="#E1E4E8"/>""")
                    }
                }
                feasibility.forEachIndexed { col, level ->
                    append("""<text x="${left + col * cell + cell / 2}" y="${top + impact.size * cell + 16}" font-size="11" text-anchor="middle" fill="#6E7378">${esc(level)}</text>""")
                }
                append("""<text x="${left + feasibility.size * cell / 2}" y="${top + impact.size * cell + 36}" font-size="11" text-anchor="middle" fill="#6E7378">Feasibility →</text>""")
                for ((key, risks) in groups) {
                    val col = feasibility.indexOf(key.first)
                    val row = impact.indexOf(key.second)
                    if (col < 0 || row < 0) continue
                    val cx = left + col * cell + cell / 2
                    val cy = top + (impact.size - 1 - row) * cell + cell / 2
                    val r = 12 + 8 * sqrt(risks.size.toDouble())
                    val level = risks.mapNotNull { it.second }.maxOrNull() ?: 0
                    append("<g><title>${esc(risks.joinToString { it.first })}</title>")
                    append("""<circle cx="$cx" cy="$cy" r="$r" fill="${levelColor(level)}" fill-opacity="0.75"/>""")
                    append("""<text x="$cx" y="${cy + 4}" font-size="12" font-weight="bold" text-anchor="middle" fill="#1F2328">${risks.size}</text></g>""")
                }
                append("</svg><figcaption>Number of risks per feasibility and impact; colour by risk level; hover for names.</figcaption></figure>")
            }
        }

        fun levelColor(level: Int) = when {
            level >= 5 -> "#D9534F"
            level == 4 -> "#EE8F3B"
            level == 3 -> "#F2C94C"
            level == 2 -> "#9CCB6B"
            else -> "#6FB98F"
        }

        // ------------------------------------------------------------ tables

        fun ofKind(kind: String) = elements.filter { it.str("kind") == kind && it.str("name") in ownNames }.sortedBy { it.str("name") }

        fun table(of: String): String {
            val title = TABLE_TITLES[of] ?: of
            val (head, rows) = when (of) {
                "Components" -> listOf("Component", "Title", "Type", "Part of", "Runs on", "Instance of", "Stores") to ofKind("Component").map {
                    // A part without a type of its own has its parent's (or its template's), shown dimmed.
                    val own = it.str("type")
                    val type = own?.let { t -> link(t) } ?: componentTypes[it.str("name")]?.let { t -> "<span class=\"dim\">${esc(t)}</span>" } ?: ""
                    listOf(link(it.str("name")), esc(it.str("title")), type, link(it.str("partOf")),
                        it.str("runsOn")?.let { r -> link(r) } ?: componentHosts[it.str("name")]?.let { h -> "<span class=\"dim\">${esc(h)}</span>" } ?: "", link(it.str("instanceOf")), names(it, "stores"))
                }
                "Channels" -> listOf("Channel", "Title", "Data flows") to ofKind("Channel").map { ch ->
                    listOf(link(ch.str("name")), esc(ch.str("title")), flows(ch).joinToString("<br>") { (f, s, t, d) -> "${f?.let { esc(it) + ": " } ?: ""}${link(s)} → ${link(t)} (${d.joinToString { link(it) }})" })
                }
                "DataFlows" -> listOf("Flow", "Channel", "Source", "Target", "Data") to ofKind("Channel").flatMap { ch ->
                    flows(ch).map { (f, s, t, d) -> listOf(esc(f), link(ch.str("name")), link(s), link(t), d.joinToString { link(it) }) }
                }
                "Data" -> listOf("Data", "Title", "Instance of", "Functions") to ofKind("Data").map {
                    listOf(link(it.str("name")), esc(it.str("title")), link(it.str("instanceOf")), names(it, "functions"))
                }
                "Functions" -> listOf("Function", "Title") to ofKind("Function").map { listOf(link(it.str("name")), esc(it.str("title"))) }
                "Consequences" -> listOf("Consequence", "Title", "Concerns", "Impact ratings", "Impact") to ofKind("Consequence").map {
                    val concerns = (it["concerns"] as? YList)?.items.orEmpty().mapNotNull { c -> c as? YMap }
                        .joinToString("<br>") { c -> "${esc(c.str("property"))} of ${link(c.str("asset"))}" }
                    listOf(link(it.str("name")), esc(it.str("title")), concerns, pairs(it["impact"]), esc(results.consequences[it.str("name")]))
                }
                "ThreatScenarios" -> listOf("Threat scenario", "Title", "Threat class", "Damages", "Feasibility") to ofKind("ThreatScenario").map {
                    val n = it.str("name")
                    listOf(link(n), esc(it.str("title")), esc(it.str("threatClass")), names(it, "consequences"),
                        withTarget(results.threatScenarios[n], results.target?.threatScenarios?.get(n)))
                }
                "RiskEvents" -> listOf("Risk event", "Title", "Acts on", "Consequences", "Likelihood") to ofKind("RiskEvent").map {
                    val n = it.str("name")
                    listOf(link(n), esc(it.str("title")), names(it, "actsOn"), names(it, "consequences"),
                        withTarget(results.threatScenarios[n], results.target?.threatScenarios?.get(n)))
                }
                "AttackSteps" -> listOf("Attack step", "Title", "Own rating", "Result", "Mitigated by") to ofKind("AttackStep").map {
                    val n = it.str("name")
                    fun v(r: Results) = r.attackSteps[n]?.let { s -> "${s.feasibility ?: "?"} (${s.attackPotential})" }
                    listOf(link(n), esc(it.str("title")), pairs(it["feasibility"]), withTarget(v(results), results.target?.let { t -> v(t) }),
                        results.mitigatedBy[n].orEmpty().joinToString { c -> link(c) })
                }
                "Controls" -> listOf("Control", "Title", "Status", "Break rating", "Mitigates") to ofKind("Control").map {
                    val n = it.str("name")
                    val b = results.breakRatings[n]
                    listOf(link(n), esc(it.str("title")), esc(it.str("status") ?: "Implemented"),
                        b?.let { r -> esc(r.rating.entries.joinToString(" · ") { (f, l) -> "$f $l" }) + (r.controlClass?.let { c -> "<br><span class=\"dim\">class ${esc(c)}</span>" } ?: "") }.orEmpty(),
                        // Attack steps it mitigates, risk events it makes less likely, consequences it limits.
                        (results.mitigatedBy.filterValues { n in it }.keys.sorted() +
                            listOf("limitsLikelihood", "limitsImpact").flatMap { k -> (it[k] as? YMap)?.entries?.keys.orEmpty() })
                            .joinToString { s -> link(s) })
                }
                "Risks" -> listOf("Risk", "Scenario", "Likelihood × impact", "Level", "Decision") to ofKind("Risk").map {
                    val n = it.str("name")
                    val r = results.risks[n]
                    val t = results.target?.risks?.get(n)
                    listOf(link(n), link(it.str("scenario")), esc("${r?.feasibility ?: "?"} × ${r?.impact ?: "?"}"),
                        withTarget(r?.let { x -> results.levelText(x) }, t?.let { x -> results.target!!.levelText(x) }),
                        esc(decision(n, (it["treatment"] as? YMap)?.str("decision"))))
                }
                "Register" -> {
                    // Every risk of this model and of the analyses it imports, each with its own methodology, on the common scale.
                    val models = register()
                    val bundledBy = models.firstOrNull()?.let { own -> arqn.analysis.Register.bundled(own, models) }.orEmpty()
                        .flatMap { (event, entries) -> entries.map { it.risk to event } }.groupBy({ it.first }, { it.second })
                    listOf("Level", "Risk", "Model", "Methodology", "Scenario", "Likelihood × impact", "Decision", "Bundled in") to
                        arqn.analysis.Register.entries(models).map { e ->
                            listOf(esc(arqn.analysis.Register.levelText(e)), link(e.risk), esc(e.model), esc(e.methodology),
                                link(e.scenario) + (e.scenarioTitle?.let { " <span class=\"dim\">${esc(it)}</span>" } ?: ""),
                                esc("${e.result?.feasibility ?: "?"} × ${e.result?.impact ?: "?"}"), esc(e.decisionText),
                                bundledBy[e.risk].orEmpty().joinToString { link(it) })
                        }
                }
                "Treatment" -> listOf("Risk", "Decision", "Rationale") to ofKind("Risk").mapNotNull {
                    val t = it["treatment"] as? YMap ?: return@mapNotNull null
                    listOf(link(it.str("name")), esc(results.decisionText(t.str("decision"))), t.str("rationale")?.let { r -> markdown(r) }.orEmpty())
                }
                "Goals" -> listOf("Goal", "Title", "Risks", "Level", "Requirements") to ofKind("Goal").map {
                    // The highest level of the risks it covers (ISO 26262: the safety goal's ASIL).
                    fun level(r: Results) = it.names("risks").mapNotNull { n -> r.risks[n] }.filter { x -> x.level != null }
                        .maxByOrNull { x -> x.level!! }?.let { x -> r.levelText(x) }
                    listOf(link(it.str("name")), esc(it.str("title")), names(it, "risks"),
                        withTarget(level(results), results.target?.let { t -> level(t) }), names(it, "requirements"))
                }
                "HazardousEvents" -> listOf("Hazardous event", "Title", "Situation", "Acts on", "Rating", "Consequences", "Result") to ofKind("HazardousEvent").map {
                    val n = it.str("name")
                    listOf(link(n), esc(it.str("title")), link(it.str("situation")), names(it, "actsOn"),
                        esc(results.threatRatings[n]?.entries?.joinToString(" · ") { (f, l) -> "$f $l" }), names(it, "consequences"),
                        withTarget(results.threatScenarios[n], results.target?.threatScenarios?.get(n)))
                }
                "Requirements" -> listOf("Requirement", "Title", "Controls") to ofKind("Requirement").map {
                    listOf(link(it.str("name")), esc(it.str("title")), names(it, "controls"))
                }
                "Claims" -> listOf("Claim", "Title", "Risks") to ofKind("Claim").map {
                    listOf(link(it.str("name")), esc(it.str("title")), names(it, "risks"))
                }
                "RiskMatrix" -> return "<section>" + heading(title) + riskMatrix() + "</section>"
                else -> return "<p class=\"error\">Unknown table ${esc(of)}.</p>"
            }
            return buildString {
                append("<section>").append(heading(title))
                if (rows.isEmpty()) append("<p class=\"dim\">None.</p>") else {
                    append("<table class=\"list\"><thead><tr>")
                    head.forEach { append("<th>").append(esc(it)).append("</th>") }
                    append("</tr></thead><tbody>")
                    rows.forEach { r -> append("<tr>"); r.forEach { append("<td>").append(it).append("</td>") }; append("</tr>") }
                    append("</tbody></table>")
                }
                append("</section>")
            }
        }

        fun riskMatrix(): String {
            val m = analysis.methodology
            // Columns in the order the likelihood scale lists them (most likely first), highest impact on top.
            val feasibility = m.feasibility.map { it.first }
            val impact = m.impactScale.reversed()
            return buildString {
                append("<table class=\"matrix\"><tr><th>Impact \\ likelihood</th>")
                feasibility.forEach { append("<th>").append(esc(it)).append("</th>") }
                append("</tr>")
                for (i in impact) {
                    append("<tr><th>").append(esc(i)).append("</th>")
                    for (f in feasibility) {
                        val level = m.riskLevel(i, f)
                        val rank = m.commonRank(level)
                        append("<td style=\"background:${rank?.let { levelColor(it) } ?: "#FFFFFF"}\">").append(esc(level?.let { m.levelTitle(it) } ?: "")).append("</td>")
                    }
                    append("</tr>")
                }
                append("</table>")
            }
        }

        fun flows(ch: YMap): List<Quad> = (ch["dataFlows"] as? YList)?.items.orEmpty().mapNotNull { it as? YMap }
            .map { Quad(it.str("name"), it.str("source"), it.str("target"), it.names("transfers")) }

        // ------------------------------------------------------------ details

        fun details(name: String): String {
            val e = byName[name] ?: return "<section class=\"element\">" + heading(name, name) + "<p class=\"error\">Not in the model.</p></section>"
            val kind = e.str("kind") ?: ""
            val out = StringBuilder("<section class=\"element\">")
            headings += attr(name) to esc(name)
            out.append("<h2 id=\"").append(attr(name)).append("\"><span class=\"kind\">").append(esc(words(kind))).append("</span> ").append(esc(name)).append("</h2>")
            e.str("title")?.let { out.append("<p class=\"title\">").append(esc(it)).append("</p>") }
            e.str("description")?.let { out.append(markdown(it)) }
            computed(kind, name, out)
            features(e, out)
            val treeOf = if (kind == "Risk") e.str("scenario") else name
            val view = treeOf?.let { current.view(it) }
            if (view != null && view.children.isNotEmpty()) out.append(tree(name))
            out.append("</section>")
            return out.toString()
        }

        fun computed(kind: String, name: String, out: StringBuilder) {
            val target = results.target
            val rows = ArrayList<Pair<String, String>>()
            when (kind) {
                "AttackStep" -> {
                    fun v(r: Results) = r.attackSteps[name]?.let { "${it.feasibility ?: "?"} (attack potential ${it.attackPotential})" }
                    rows += "Result" to withTarget(v(results), target?.let { v(it) })
                    results.stepRatings[name]?.let { rows += "Resulting rating" to esc(it.entries.joinToString(" · ") { (f, l) -> "$f $l" }) }
                }
                "ThreatScenario" -> {
                    rows += "Feasibility" to withTarget(results.threatScenarios[name], target?.threatScenarios?.get(name))
                    results.threatRatings[name]?.let { rows += "Resulting rating" to esc(it.entries.joinToString(" · ") { (f, l) -> "$f $l" }) }
                }
                "Consequence" -> rows += "Impact" to esc(results.consequences[name] ?: "–")
                "Risk" -> {
                    fun v(r: Results) = r.risks[name]?.let { "level ${r.levelText(it)} · ${it.feasibility ?: "?"} × ${it.impact ?: "?"}" }
                    rows += "Risk" to withTarget(v(results), target?.let { v(it) })
                }
                "Control" -> {
                    results.breakRatings[name]?.let { b ->
                        rows += "Break rating" to esc(b.rating.entries.joinToString(" · ") { (f, l) -> "$f $l" } +
                            (b.controlClass?.takeIf { b.inherited.isNotEmpty() }?.let { "  (from $it: ${b.inherited.joinToString()})" } ?: ""))
                    }
                    results.mitigatedBy.filterValues { name in it }.keys.sorted().takeIf { it.isNotEmpty() }?.let { rows += "Mitigates" to it.joinToString { s -> link(s) } }
                }
            }
            results.incomplete[name]?.let { rows += "Incomplete" to esc("${it.joinToString()} missing") }
            results.warnings[name]?.let { rows += "Warning" to esc(it.joinToString("; ")) }
            if (rows.isEmpty()) return
            out.append("<table class=\"computed\">")
            for ((k, v) in rows) out.append("<tr><th>").append(esc(k)).append("</th><td>").append(v).append("</td></tr>")
            out.append("</table>")
        }

        fun features(e: YMap, out: StringBuilder) {
            val rows = e.entries.filterKeys { it !in setOf("kind", "name", "title", "description") }
            if (rows.isEmpty()) return
            out.append("<table class=\"features\">")
            for ((k, v) in rows) out.append("<tr><th>").append(esc(words(k))).append("</th><td>").append(value(v)).append("</td></tr>")
            out.append("</table>")
        }

        /** A feature value, compact: names link, ratings read `ET Day · SE Layman`, trees `or(A, B)`. */
        fun value(v: YNode): String = when {
            v is YScalar && v.value.contains('\n') -> markdown(v.value)
            v is YScalar -> link(v.value)
            v is YList -> v.items.joinToString(if (v.items.all { it is YScalar }) ", " else "<br>") { value(it) }
            v is YMap && v.entries.size == 1 && v.entries.values.single() is YList ->
                v.entries.entries.single().let { (op, kids) -> "${esc(op)}(" + (kids as YList).items.joinToString(", ") { value(it) } + ")" }
            v is YMap && v.entries.values.all { it is YScalar } -> v.entries.entries.joinToString(" · ") { (a, b) -> "${link(a)} ${link((b as YScalar).value)}" }
            v is YMap -> v.entries.entries.joinToString("<br>") { (a, b) -> "${esc(words(a))}: ${value(b)}" }
            else -> ""
        }

        // ------------------------------------------------------------ text

        fun withTarget(now: String?, then: String?) = esc(now ?: "–") + (then?.takeIf { it != now }?.let { " → ${esc(it)} <span class=\"dim\">with planned controls</span>" } ?: "")

        fun names(e: YMap, key: String) = e.names(key).joinToString { link(it) }

        fun pairs(v: YNode?): String = (v as? YMap)?.entries?.entries?.joinToString(" · ") { (a, b) -> "${esc(a)} ${link((b as? YScalar)?.value)}" }.orEmpty()

        /** A name that has a section in the report links to it. */
        fun link(text: String?): String = when {
            text == null -> ""
            text in sections -> "<a href=\"#${attr(text)}\">${esc(text)}</a>"
            else -> esc(text)
        }

        fun markdown(text: String): String =
            "<div class=\"text\">" + DescriptionView.html(text) { it in known }
                .replace(Regex("""href="arqn:([^"]+)"""")) { m -> if (m.groupValues[1] in sections) "href=\"#${m.groupValues[1]}\"" else "class=\"ref\"" } + "</div>"
    }

    private data class Quad(val flow: String?, val source: String?, val target: String?, val data: List<String>)

    private const val TOC = "<!--arqn:contents-->"

    private val TABLE_TITLES = mapOf(
        "Register" to "Risk register",
        "Components" to "Components", "Channels" to "Channels", "DataFlows" to "Data flows", "Data" to "Data", "Functions" to "Functions",
        "Consequences" to "Consequences", "ThreatScenarios" to "Threat scenarios", "RiskEvents" to "Risk events", "HazardousEvents" to "Hazardous events", "AttackSteps" to "Attack steps",
        "Controls" to "Controls", "Risks" to "Risks", "Treatment" to "Risk treatment", "Goals" to "Goals",
        "Requirements" to "Requirements", "Claims" to "Claims", "RiskMatrix" to "Risk matrix",
    )

    /** `ThreatScenario` → `Threat scenario`, `mitigatedBy` → `Mitigated by`. */
    fun words(identifier: String): String =
        identifier.replace(Regex("([a-z0-9])([A-Z])"), "$1 $2").lowercase().replaceFirstChar { it.uppercase() }

    private fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
    private fun YMap.names(key: String) = (this[key] as? YList)?.items?.mapNotNull { (it as? YScalar)?.value?.takeIf { v -> v.isNotEmpty() } }.orEmpty()
    private fun esc(s: String?) = s?.let { Svg.esc(it) }.orEmpty()
    private fun attr(s: String) = Svg.esc(s)

    private val CSS = """
        @page { size: A4; margin: 18mm 16mm; }
        body { font-family: -apple-system, 'Segoe UI', Helvetica, Arial, sans-serif; font-size: 10pt; color: #1F2328; line-height: 1.45; }
        h1 { font-size: 20pt; margin: 4px 0 8px; }
        h2 { font-size: 13.5pt; margin: 0 0 6px; border-bottom: 1px solid #D0D4D9; padding-bottom: 3px; break-after: avoid-page; }
        .meta, .dim { color: #6E7378; }
        .meta { font-size: 9pt; }
        .kind { color: #6E7378; font-weight: normal; }
        .title { font-style: italic; margin: 2px 0 8px; }
        section { margin-top: 18px; }
        section.element { break-inside: avoid-page; }
        nav ol { margin: 4px 0; padding-left: 20px; }
        table { border-collapse: collapse; margin: 6px 0; width: 100%; }
        th { text-align: left; vertical-align: top; color: #6E7378; font-weight: normal; padding: 3px 8px 3px 0; }
        td { padding: 3px 8px 3px 0; vertical-align: top; }
        table.features th, table.computed th { width: 22%; }
        table.computed td { font-weight: 600; }
        table.list { font-size: 9pt; }
        table.list thead th { border-bottom: 1px solid #D0D4D9; font-weight: 600; color: #1F2328; }
        table.list tbody tr { border-bottom: 1px solid #EEF0F2; break-inside: avoid; }
        table.matrix { width: auto; }
        table.matrix td { width: 70px; text-align: center; font-weight: 600; border: 1px solid #FFFFFF; }
        figure { margin: 10px 0; break-inside: avoid; }
        figure svg { max-width: 100%; height: auto; }
        figcaption { color: #6E7378; font-size: 8.5pt; }
        a { color: #2F6FD6; text-decoration: none; }
        .ref { color: #2F6FD6; }
        .error { color: #D9534F; }
        .text p { margin: 0 0 6px; }
        .text h1, .text h2 { font-size: 13.5pt; }
    """.trimIndent()
}
