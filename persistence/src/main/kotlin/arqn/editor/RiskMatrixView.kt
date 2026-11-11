package arqn.editor

import arqn.analysis.Methodology
import arqn.analysis.SNodeDomain
import com.intellij.util.ui.JBUI
import com.intellij.util.ui.UIUtil
import org.jetbrains.mps.openapi.model.SNode
import java.awt.Dimension
import javax.swing.JComponent
import javax.swing.JEditorPane
import javax.swing.JPanel

/**
 * The risk levels of a methodology as a table (language design §8a): one row per overall impact
 * level, the highest on top, one column per likelihood level (most likely first, both named without
 * their prefix), each cell the name of the methodology's risk level, coloured by where it lies on the common
 * risk scale. The same table for a risk matrix and for a risk formula, whose cells it computes.
 * Read-only; a matrix's cells are edited in the Inspector.
 */
object RiskMatrixView {
    private val COLORS = listOf("#cfe8cf", "#e4efc0", "#f8e3a0", "#f5c08c", "#ec9a9a")

    /** Background for a rank on a common scale of [size] levels, from green (lowest) to red (highest). */
    private fun color(rank: Int?, size: Int): String {
        rank ?: return "#eeeeee"
        val n = size.coerceAtLeast(2)
        val i = Math.round((rank - 1).toDouble() * (COLORS.size - 1) / (n - 1)).toInt().coerceIn(0, COLORS.size - 1)
        return COLORS[i]
    }

    /** The table as HTML; null if the methodology has no impact or likelihood levels. */
    fun html(m: Methodology): String? = factorTable(m) ?: levelTable(m)

    /**
     * For a likelihood from exactly two factors (ISO 26262: exposure and controllability), the table in
     * its usual form: one row per impact level, one column per pair of factor levels (E1 C1, E1 C2, …),
     * each cell the risk level their likelihood gives. Levels with a negative value (S0, E0, C0) stand
     * for "no rating" and are left out; the note says what they give.
     */
    fun factorTable(m: Methodology): String? {
        if (m.factors.size != 2 || m.feasibility.isEmpty()) return null
        val (f1, f2) = m.factors.entries.toList()
        val l1 = f1.value.filterValues { it >= 0 }
        val l2 = f2.value.filterValues { it >= 0 }
        val rows = m.impactScale.reversed().filter { (m.impactValues[it] ?: 0) >= 0 }
        if (l1.isEmpty() || l2.isEmpty() || rows.isEmpty()) return null
        fun level(impact: String, v1: Int, v2: Int): String? = m.feasibilityOf(v1 + v2)?.let { m.riskLevel(impact, it) }
        val scaleSize = m.commonScale.size.takeIf { it > 0 } ?: 5
        val out = StringBuilder("<table cellspacing='2' cellpadding='3'>")
        out.append("<tr><td></td>")
        l1.keys.forEach { out.append("<td align='center' colspan='${l2.size}'><b>${short(it)}</b></td>") }
        out.append("</tr><tr><td><i>impact \\ ${esc(f1.key)}, ${esc(f2.key)}</i></td>")
        repeat(l1.size) { l2.keys.forEach { out.append("<td align='center'>${short(it)}</td>") } }
        out.append("</tr>")
        for (impact in rows) {
            out.append("<tr><td><b>${short(impact)}</b></td>")
            for (v1 in l1.values) for (v2 in l2.values) out.append(cell(m, level(impact, v1, v2), scaleSize))
            out.append("</tr>")
        }
        out.append("</table>")
        // What the left-out levels give: with any of them, the lowest level (ISO 26262: QM).
        val negativeImpact = m.impactScale.filter { (m.impactValues[it] ?: 0) < 0 }
        val excluded = negativeImpact + f1.value.filterValues { it < 0 }.keys + f2.value.filterValues { it < 0 }.keys
        if (excluded.isNotEmpty()) {
            val given = m.impactScale.flatMap { impact ->
                f1.value.flatMap { (n1, v1) -> f2.value.mapNotNull { (n2, v2) ->
                    if (impact in negativeImpact || v1 < 0 || v2 < 0) level(impact, v1, v2) ?: "?" else null
                } }
            }.distinct()
            val what = given.singleOrNull()?.let { " always give ${esc(it)}" } ?: " are left out"
            out.append("<p>${excluded.joinToString(", ") { short(it) }}$what.</p>")
        }
        legend(m, out)
        return out.toString()
    }

    private fun esc(s: String) = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
    // Level names carry a prefix to stay unique (`Impact.Severe`, `OL.Frequent`); the table's
    // axes say what they are, so both show the name without it.
    private fun short(name: String) = esc(name.substringAfterLast('.'))

    private fun cell(m: Methodology, level: String?, scaleSize: Int): String {
        // The level's name, as a risk refers to it: a title such as `4` alone reads like a number.
        val text = level?.let { esc(it) } ?: "?"
        return "<td align='center' bgcolor='${color(m.commonRank(level), scaleSize)}'><font color='#000000'>$text</font></td>"
    }

    private fun legend(m: Methodology, out: StringBuilder) {
        if (m.riskLevels.isEmpty()) return
        val titles = m.commonScale.toMap()
        val legend = m.riskLevels.joinToString(" · ") { l -> "${esc(l.name)} → ${esc(l.common?.let { c -> titles[c] ?: c } ?: "?")}" }
        out.append("<p>On the common risk scale: $legend</p>")
    }

    /** One row per overall impact level, one column per likelihood level. */
    private fun levelTable(m: Methodology): String? {
        val columns = m.feasibility.map { it.first }
        val rows = m.impactScale.reversed()
        if (columns.isEmpty() || rows.isEmpty()) return null
        val scaleSize = m.commonScale.size.takeIf { it > 0 } ?: 5
        val out = StringBuilder()
        out.append("<table cellspacing='2' cellpadding='3'>")
        out.append("<tr><td><i>impact \\ likelihood</i></td>")
        columns.forEach { out.append("<td align='center'><b>${short(it)}</b></td>") }
        out.append("</tr>")
        for (impact in rows) {
            out.append("<tr><td><b>${short(impact)}</b></td>")
            for (c in columns) out.append(cell(m, m.riskLevel(impact, c), scaleSize))
            out.append("</tr>")
        }
        out.append("</table>")
        legend(m, out)
        return out.toString()
    }

    /** The table for the methodology [node] belongs to. Call in a read action. */
    fun component(node: SNode): JComponent {
        val model = node.model
        val html = model?.let { runCatching { html(SNodeDomain.load(it).methodology) }.getOrNull() }
            ?: return JPanel().apply { isOpaque = false; preferredSize = Dimension(1, 1) }
        return JEditorPane("text/html", "").apply {
            isEditable = false
            isOpaque = false
            border = null
            putClientProperty(JEditorPane.HONOR_DISPLAY_PROPERTIES, true)
            font = UIUtil.getLabelFont()
            foreground = UIUtil.getLabelForeground()
            text = "<html><head><style>body { margin: 0 } p { margin-top: 4px; margin-bottom: 0 }</style></head><body>$html</body></html>"
            val width = JBUI.scale(720)
            setSize(width, Short.MAX_VALUE.toInt())
            preferredSize = Dimension(width, preferredSize.height)
        }
    }
}
