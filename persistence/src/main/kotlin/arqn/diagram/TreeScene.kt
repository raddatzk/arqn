package arqn.diagram

import arqn.analysis.Combination
import arqn.analysis.TreeView

/**
 * Lays out an attack tree ([TreeView]) top-down: parents centred over their children, operations
 * as small pills, the path that decides the result highlighted (every child of an `and`, the easiest
 * child of an `or`). [target] is the same tree with planned controls in place; its values are shown
 * where they differ. Subtrees whose path is in [folded] are drawn folded.
 */
object TreeScene {
    const val BOX_W = 230
    const val BOX_H = 60
    private const val OP_W = 48
    private const val OP_H = 24
    private const val GAP = 16
    private const val LEVEL = 30
    private const val MARGIN = 16

    fun build(view: TreeView, target: TreeView?, folded: Set<String> = emptySet()): Scene {
        val boxes = ArrayList<Box>()
        val edges = ArrayList<Edge>()

        fun place(node: TreeView, target: TreeView?, path: String, left: Int, y: Int, decisive: Boolean): Pair<Int, Box> {
            val pill = node.kind == TreeView.Kind.OPERATION
            val w = if (pill) OP_W else BOX_W
            val h = if (pill) OP_H else BOX_H
            val isFolded = path in folded
            val kids = if (isFolded) emptyList() else node.children
            val easiest = if (node.combination == Combination.AnyOf)
                kids.withIndex().filter { it.value.attackPotential != null }.minByOrNull { it.value.attackPotential!! }?.index else null
            val childY = y + h + LEVEL
            var x = left
            val placed = ArrayList<Pair<Box, Boolean>>()
            kids.forEachIndexed { i, child ->
                val hot = decisive && (easiest == null || easiest == i)
                val (cw, box) = place(child, target?.children?.getOrNull(i), "$path/$i", x, childY, hot)
                placed += box to hot
                x += cw + GAP
            }
            val subtree = maxOf(w, x - left - (if (kids.isEmpty()) 0 else GAP))
            val cx = if (placed.isEmpty()) left + subtree / 2 else (placed.first().first.let { it.x + it.w / 2 } + placed.last().first.let { it.x + it.w / 2 }) / 2
            val box = Box(
                id = path, x = cx - w / 2, y = y, w = w, h = h,
                kind = kind(node), lines = lines(node, target), pill = pill,
                dashed = node.planned, highlighted = decisive,
                tooltip = tooltip(node, target), element = node.name.takeIf { !pill },
                foldable = node.children.isNotEmpty() && !pill, folded = isFolded,
            )
            boxes += box
            for ((child, hot) in placed) {
                val px = box.x + box.w / 2
                val py = box.y + box.h
                val chx = child.x + child.w / 2
                val mid = (py + child.y) / 2
                edges += Edge(listOf(Point(px, py), Point(px, mid), Point(chx, mid), Point(chx, child.y)), highlighted = hot)
            }
            return subtree to box
        }

        val (width, _) = place(view, target, "", MARGIN, MARGIN, true)
        val height = (boxes.maxOfOrNull { it.y + it.h } ?: 0) + MARGIN
        // Highlighted edges last, so they are drawn on top of the others.
        return Scene(boxes, edges.sortedBy { it.highlighted }, width + 2 * MARGIN, height)
    }

    private fun kind(node: TreeView) = when (node.kind) {
        TreeView.Kind.THREAT -> BoxKind.THREAT
        TreeView.Kind.STEP -> BoxKind.STEP
        TreeView.Kind.CONTROL -> BoxKind.CONTROL
        TreeView.Kind.OPERATION -> BoxKind.OPERATION
        TreeView.Kind.MISSING, TreeView.Kind.CYCLE -> BoxKind.ERROR
    }

    /** `Medium (17)`: feasibility and attack potential; `–` for a planned control not yet in place. */
    fun value(node: TreeView): String = when {
        node.planned && node.detail?.startsWith("planned") == true -> "–"
        node.attackPotential == null -> "–"
        else -> "${node.feasibility ?: "?"} (${node.attackPotential})"
    }

    private fun lines(node: TreeView, target: TreeView?): List<Line> {
        if (node.kind == TreeView.Kind.OPERATION) return listOf(Line(node.name, Tone.TITLE))
        val second = when (node.kind) {
            TreeView.Kind.MISSING -> Line("not in the model", Tone.ERROR)
            TreeView.Kind.CYCLE -> Line("cycle", Tone.ERROR)
            else -> Line(value(node) + (target?.takeIf { it.attackPotential != node.attackPotential }?.let { "  →  ${value(it)}" } ?: ""))
        }
        return listOfNotNull(Line(node.name, Tone.TITLE), second, node.detail?.let { Line(it, Tone.DIM) })
    }

    private fun tooltip(node: TreeView, target: TreeView?): String? {
        val now = node.rating?.entries?.joinToString(" · ") { (f, l) -> "$f $l" } ?: return null
        val then = target?.rating?.takeIf { target.attackPotential != node.attackPotential }
            ?.entries?.joinToString(" · ") { (f, l) -> "$f $l" }
        return if (then == null) now else "now: $now\nwith planned controls: $then"
    }
}
