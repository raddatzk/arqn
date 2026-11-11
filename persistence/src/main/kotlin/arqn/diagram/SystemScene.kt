package arqn.diagram

import kotlin.math.abs
import kotlin.math.roundToInt
import kotlin.math.sqrt

/** The two views of a system diagram (language design §3). */
enum class ArchitectureView {
    /** Hardware and platforms: what runs on what, connections between them by channel; software only in tooltips. */
    Infrastructure,
    /** The application: the software and its data flows as modelled. */
    Application;

    companion object {
        /** The value as written in a file; omitted = the default, infrastructure. */
        fun of(value: String?): ArchitectureView = if (value == "Application") Application else Infrastructure
    }
}

/**
 * What a system diagram of [root] shows in a [view] (language design §3): the boxes nested inside the
 * root, the boxes outside it that exchange data with it, and the flows between boxes.
 *
 * - **Infrastructure view:** the root's hardware and platform parts, and the platforms that run on
 *   them (an operating system on a board). Software is drawn as what it runs on (`runsOn`, followed
 *   until hardware or a platform), so a flow between two apps becomes a connection between the
 *   devices or platforms they run on, labelled with its channel; the software is named in tooltips.
 * - **Application view:** the software that runs anywhere inside the root (or, for a software root, its
 *   parts), nested by parts; data flows as modelled.
 *
 * A component that is not where its view expects it (software that runs nowhere) is drawn as itself,
 * dashed, so the gap stays visible.
 */
class SystemStructure(val item: ItemModel, val root: String, val view: ArchitectureView) {
    private val components: Map<String, ItemModel.Named> = item.components.associateBy { it.name }
    private val partsOf = item.components.groupBy { it.partOf }

    companion object {
        const val APPLICATION = "/Application"
    }

    /** A drawn flow: between two boxes, the data it carries and the channel. */
    data class Flow(val from: String, val to: String, val label: List<String>)

    /** Where software runs: its own `runsOn`, else where the software it is part of runs. */
    private fun next(c: ItemModel.Named): String? = c.runsOn ?: c.partOf?.takeIf { components[it]?.software == true }

    /** The hardware or platform software [name] finally runs on; the component itself if it is none or runs nowhere. */
    private fun hostOf(name: String): String {
        var c = components[name] ?: return name
        val seen = HashSet<String>()
        while (c.software) {
            val host = next(c) ?: return c.name
            if (!seen.add(c.name)) return c.name
            c = components[host] ?: return host
        }
        return c.name
    }

    /**
     * Infrastructure view: one *Application* box inside every hardware or platform component that
     * software runs on, standing for all of it (its title lists the software); flows of that software
     * start and end there, merged per channel.
     */
    val applications: Map<String, ItemModel.Named> = if (view != ArchitectureView.Infrastructure) emptyMap() else
        item.components.filter { it.software && components[it.partOf]?.software != true }.groupBy { hostOf(it.name) }
            .filterKeys { host -> components[host]?.software == false }
            .mapValues { (host, software) ->
                ItemModel.Named("$host$APPLICATION", software.joinToString(", ") { it.name }, partOf = host)
            }.values.associateBy { it.name }

    val byName: Map<String, ItemModel.Named> = components + applications

    /** Whether [name] is an *Application* box; [display] is what its box is titled. */
    fun isApplication(name: String) = name in applications
    fun display(name: String) = if (isApplication(name)) "Application" else name
    /** The software an *Application* box stands for. */
    fun software(application: String): List<String> = applications[application]?.title?.split(", ").orEmpty()

    /** The box that stands for component [name] in this view. */
    fun boxOf(name: String): String {
        val c = components[name] ?: return name
        if (view == ArchitectureView.Application || !c.software) return c.name
        val host = hostOf(name)
        return applications["$host$APPLICATION"]?.name ?: host
    }

    /** The hardware or platform [c] finally runs on, null if it runs nowhere (or is not software). */
    private fun physicalHost(c: ItemModel.Named): String? = hostOf(c.name).takeIf { components[it]?.software == false }

    /** Platforms that run directly on [name] and are not part of anything: drawn inside it. */
    private fun platformsOn(name: String) = item.components.filter { it.platform && it.runsOn == name && it.partOf == null }

    private fun physicalSubtree(name: String): Set<String> {
        val out = LinkedHashSet<String>()
        fun walk(n: String) { if (out.add(n)) (partsOf[n].orEmpty().filter { !it.software } + platformsOn(n)).forEach { walk(it.name) } }
        walk(name)
        return out
    }

    /** The boxes drawn directly inside [name]. */
    fun parts(name: String): List<ItemModel.Named> {
        val c = byName[name]
        return when {
            view == ArchitectureView.Infrastructure -> partsOf[name].orEmpty().filter { !it.software } + platformsOn(name) +
                listOfNotNull(applications["$name$APPLICATION"])
            c != null && c.software -> partsOf[name].orEmpty().filter { it.software }
            name != root -> emptyList()
            else -> {
                // The software that runs somewhere inside the root's infrastructure, outermost only.
                val area = physicalSubtree(name)
                item.components.filter { l ->
                    l.software && byName[l.partOf]?.software != true && physicalHost(l)?.let { it in area } == true
                }
            }
        }
    }

    /** All names drawn inside [name]'s box, [name] included (a moved box takes these along). */
    fun inside(name: String): Set<String> {
        val out = LinkedHashSet<String>()
        fun walk(n: String) { if (out.add(n)) parts(n).forEach { walk(it.name) } }
        walk(name)
        return out
    }

    /** Lines below the title: stored data; in the application view also where it runs. */
    fun details(c: ItemModel.Named?): List<Line> {
        if (c == null) return emptyList()
        val stored = c.stores.map { Line("▪ $it", Tone.NORMAL) }
        return when (view) {
            ArchitectureView.Infrastructure -> stored
            ArchitectureView.Application -> when {
                // An infrastructure root in the application view is only the boundary: what runs inside it.
                c.name == root && !c.software -> listOf(Line("software that runs in it", Tone.DIM)) + stored
                else -> stored + listOfNotNull(c.runsOn?.takeIf { c.software }?.let { Line("on $it", Tone.DIM) })
            }
        }
    }

    /**
     * [name]'s parent in this view: software in the application view; in the infrastructure view the
     * hardware or platform it is part of, or for a platform what it runs on.
     */
    private fun parentOf(name: String): String? {
        val c = byName[name] ?: return null
        val parent = byName[c.partOf ?: c.runsOn?.takeIf { c.platform && view == ArchitectureView.Infrastructure } ?: return null] ?: return null
        return parent.name.takeIf { parent.software == (view == ArchitectureView.Application) }
    }

    /** [name] and its ancestors that do not contain the root, outermost first. */
    private fun context(name: String): List<String> {
        val aroundRoot = HashSet<String>()
        var r: String? = root
        while (r != null && aroundRoot.add(r)) r = parentOf(r)
        val path = arrayListOf(name)
        var p = parentOf(name)
        while (p != null && p !in aroundRoot && p !in path) { path += p; p = parentOf(p) }
        return path.reversed()
    }

    val drawnInside: Set<String> = inside(root)

    /** The flows that touch the root's inside, between boxes, with flows between the same boxes over the same channel merged. */
    val flows: List<Flow> = run {
        val merged = LinkedHashMap<Triple<String, String, String>, LinkedHashSet<String>>()
        for (ch in item.channels) for (f in ch.flows) {
            val from = boxOf(f.source ?: continue)
            val to = boxOf(f.target ?: continue)
            if (from == to || (from !in drawnInside && to !in drawnInside)) continue
            merged.getOrPut(Triple(from, to, ch.name)) { LinkedHashSet() } += f.transfers.ifEmpty { listOfNotNull(f.name) }
        }
        // Infrastructure is connected by channels; which data a channel carries is the software's business.
        merged.map { (k, data) -> Flow(k.first, k.second, if (view == ArchitectureView.Infrastructure) listOf(k.third) else data.toList() + "via ${k.third}") }
    }

    /** Boxes outside the root that send to it / receive from it. */
    val senders: Set<String> = flows.filter { it.from !in drawnInside && it.to in drawnInside }.map { it.from }.toCollection(LinkedHashSet())
    val receivers: Set<String> = flows.filter { it.to !in drawnInside && it.from in drawnInside }.map { it.to }.filter { it !in senders }.toCollection(LinkedHashSet())

    /**
     * The outside boxes in their context: per outermost ancestor (that does not contain the root), the
     * names drawn in it — the cluster inside its cloud tenant, not on its own.
     */
    val outsideGroups: List<Pair<String, Set<String>>> = run {
        val groups = LinkedHashMap<String, LinkedHashSet<String>>()
        for (n in senders + receivers) {
            val path = context(n)
            groups.getOrPut(path.first()) { LinkedHashSet() } += path
        }
        groups.map { it.key to it.value }
    }
}

/**
 * Lays out a system diagram (language design §3): the [SystemStructure] of the root as a frame with
 * its parts nested inside (frames in frames), the boxes outside it that exchange data with it to the
 * left (senders) and right (receivers), and the data flows as labelled arrows.
 *
 * [positions] are moved boxes (top-left corner, from `.layout/`): a moved box takes its parts with it,
 * and frames grow to enclose what they contain.
 */
object SystemScene {
    private const val LEAF_W = 190
    private const val LEAF_H = 46
    private const val LINE = 16
    private const val PAD = 18
    private const val HEADER = 26
    private const val GAP = 46
    private const val PER_ROW = 3
    private const val OUTSIDE_GAP = 150
    private const val MARGIN = 20

    private class Node(val name: String, val c: ItemModel.Named?, val details: List<Line>, val kids: List<Node>) {
        var x = 0
        var y = 0
        var w = 0
        var h = 0
    }

    fun build(item: ItemModel, root: String, positions: Map<String, Point> = emptyMap(), view: ArchitectureView = ArchitectureView.Infrastructure): Scene {
        val s = SystemStructure(item, root, view)
        val rootComponent = s.byName[root] ?: return Scene(
            listOf(Box(root, MARGIN, MARGIN, LEAF_W, LEAF_H, BoxKind.ERROR, listOf(Line(root, Tone.TITLE), Line("not in the model", Tone.ERROR)))),
            emptyList(), LEAF_W + 2 * MARGIN, LEAF_H + 2 * MARGIN,
        )

        // Parts that talk to a sender go left, parts that talk to a receiver right, so arrows from
        // outside do not cross their siblings.
        fun side(name: String): Int {
            val own = s.inside(name)
            val touches = { outside: Set<String> -> s.flows.any { (it.from in outside && it.to in own) || (it.to in outside && it.from in own) } }
            return (if (touches(s.senders)) -1 else 0) + (if (touches(s.receivers)) 1 else 0)
        }
        fun tree(c: ItemModel.Named, seen: Set<String>): Node =
            Node(c.name, c, s.details(c), s.parts(c.name).filter { it.name !in seen }.sortedBy { side(it.name) }.map { tree(it, seen + c.name) })
        val top = tree(rootComponent, emptySet())

        // Sizes bottom-up, positions top-down.
        fun size(n: Node) {
            n.kids.forEach(::size)
            if (n.kids.isEmpty()) {
                n.w = LEAF_W
                n.h = LEAF_H + n.details.size * LINE
                return
            }
            val rows = n.kids.chunked(PER_ROW)
            val width = rows.maxOf { row -> row.sumOf { it.w } + GAP * (row.size - 1) }
            val height = rows.sumOf { row -> row.maxOf { it.h } } + GAP * (rows.size - 1)
            n.w = maxOf(width + 2 * PAD, LEAF_W)
            n.h = height + HEADER + n.details.size * LINE + 2 * PAD
        }
        fun place(n: Node, x: Int, y: Int) {
            n.x = x
            n.y = y
            var cy = y + HEADER + n.details.size * LINE + PAD
            for (row in n.kids.chunked(PER_ROW)) {
                var cx = x + PAD
                for (k in row) {
                    place(k, cx, cy)
                    cx += k.w + GAP
                }
                cy += row.maxOf { it.h } + GAP
            }
        }
        size(top)
        // Outside boxes inside the frames of their ancestors; a group with a sender goes left.
        fun outsideTree(name: String, included: Set<String>, seen: Set<String>): Node {
            val c = s.byName[name]
            return Node(name, c, s.details(c), s.parts(name).filter { it.name in included && it.name !in seen }.map { outsideTree(it.name, included, seen + name) })
        }
        val (leftGroups, rightGroups) = s.outsideGroups
            .map { (top, included) -> (included.any { it in s.senders }) to outsideTree(top, included, emptySet()) }
            .partition { it.first }.let { (l, r) -> l.map { it.second } to r.map { it.second } }
        (leftGroups + rightGroups).forEach(::size)
        val leftWidth = if (leftGroups.isEmpty()) 0 else leftGroups.maxOf { it.w } + OUTSIDE_GAP
        place(top, MARGIN + leftWidth, MARGIN + 30)

        // Moved boxes: shift them with their parts, then let frames enclose their contents again.
        fun shift(n: Node, dx: Int, dy: Int) { n.x += dx; n.y += dy; n.kids.forEach { shift(it, dx, dy) } }
        fun applyMoves(n: Node) {
            positions[n.name]?.let { p -> shift(n, p.x - n.x, p.y - n.y) }
            n.kids.forEach(::applyMoves)
        }
        fun enclose(n: Node) {
            n.kids.forEach(::enclose)
            if (n.kids.isEmpty()) return
            val minX = n.kids.minOf { it.x } - PAD
            val minY = n.kids.minOf { it.y } - PAD - HEADER - n.details.size * LINE
            val maxX = n.kids.maxOf { it.x + it.w } + PAD
            val maxY = n.kids.maxOf { it.y + it.h } + PAD
            if (n.name !in positions) { n.x = minOf(n.x, minX); n.y = minOf(n.y, minY) }
            n.w = maxOf(n.w, maxX - n.x)
            n.h = maxOf(n.h, maxY - n.y)
        }
        applyMoves(top)
        enclose(top)
        fun stack(groups: List<Node>, x: Int) {
            var y = top.y
            for (g in groups) {
                place(g, x, y)
                y += g.h + GAP
                applyMoves(g)
                enclose(g)
            }
        }
        stack(leftGroups, MARGIN)
        stack(rightGroups, top.x + top.w + OUTSIDE_GAP)

        val boxes = ArrayList<Box>()
        fun box(name: String, c: ItemModel.Named?, details: List<Line>, x: Int, y: Int, w: Int, h: Int, frame: Boolean) {
            if (s.isApplication(name)) {
                val software = s.software(name)
                boxes += Box(
                    id = name, x = x, y = y, w = w, h = h, kind = BoxKind.COMPONENT,
                    lines = listOf(Line("Application", Tone.TITLE), Line(software.joinToString(", "), Tone.DIM)),
                    tooltip = "software running here: ${software.joinToString()}", element = software.first(),
                )
                return
            }
            val misplaced = c != null && c.software != (view == ArchitectureView.Application) && name != root
            boxes += Box(
                id = name, x = x, y = y, w = w, h = h, kind = BoxKind.COMPONENT,
                lines = listOfNotNull(Line(name, Tone.TITLE), c?.title?.takeIf { !frame }?.let { Line(it, Tone.DIM) }) + details,
                tooltip = listOfNotNull(
                    c?.title,
                    c?.stores?.takeIf { it.isNotEmpty() }?.let { "stores: ${it.joinToString()}" },
                    c?.runsOn?.let { "runs on: $it" },
                    c?.takeIf { view == ArchitectureView.Infrastructure }?.let { h ->
                        s.item.components.filter { it.software && it.runsOn == h.name }.takeIf { it.isNotEmpty() }?.joinToString(prefix = "runs: ") { it.name }
                    },
                    if (misplaced) "${if (c!!.software) "software" else "infrastructure"} shown in the ${view.name.lowercase()} view" else null,
                ).joinToString("\n").ifEmpty { null },
                element = name, frame = frame, dashed = misplaced,
            )
        }
        fun emit(n: Node) {
            box(n.name, n.c, n.details, n.x, n.y, n.w, n.h, n.kids.isNotEmpty())
            n.kids.forEach(::emit)
        }
        emit(top)

        // Outside: senders left, receivers right, each in its context.
        (leftGroups + rightGroups).forEach(::emit)

        val placed = boxes.associateBy { it.id }
        val edges = ArrayList<Edge>()
        val perPair = HashMap<Pair<String, String>, Int>()
        for (f in s.flows) {
            val from = placed[f.from] ?: continue
            val to = placed[f.to] ?: continue
            val pair = listOf(from.id, to.id).sorted().let { it[0] to it[1] }
            val index = perPair.merge(pair, 1, Int::plus)!! - 1
            val offset = index * 24.0 * (if (index % 2 == 0) 1 else -1)
            edges += arrow(from, to, offset, f.label)
        }
        placeLabels(boxes, edges)
        val width = maxOf(boxes.maxOf { it.x + it.w }, edges.maxOfOrNull { it.labelAt?.x?.plus(110) ?: 0 } ?: 0) + MARGIN
        val height = boxes.maxOf { it.y + it.h } + MARGIN
        return Scene(boxes, edges, width, height)
    }

    /** All names a diagram of [root] draws inside the box [box] (for moving boxes). */
    fun inside(item: ItemModel, root: String, box: String = root, view: ArchitectureView = ArchitectureView.Infrastructure): Set<String> =
        SystemStructure(item, root, view).inside(box)

    /**
     * Moves each label along its arrow to where it covers the least of leaf boxes, frame titles and
     * labels placed before it (size as [Svg] draws it), nearest the middle among equals.
     */
    private fun placeLabels(boxes: List<Box>, edges: MutableList<Edge>) {
        class R(val x0: Double, val y0: Double, val x1: Double, val y1: Double) {
            fun overlap(o: R) = maxOf(0.0, minOf(x1, o.x1) - maxOf(x0, o.x0)) * maxOf(0.0, minOf(y1, o.y1) - maxOf(y0, o.y0))
        }
        val obstacles = boxes.map { b ->
            if (b.frame) R(b.x.toDouble(), b.y.toDouble(), (b.x + b.w).toDouble(), (b.y + 10 + b.lines.size * LINE).toDouble())
            else R(b.x.toDouble(), b.y.toDouble(), (b.x + b.w).toDouble(), (b.y + b.h).toDouble())
        }
        val placed = ArrayList<R>()
        for ((i, e) in edges.withIndex()) {
            if (e.label.isEmpty() || e.points.size < 2) continue
            val w = e.label.maxOf { it.length } * 6.6 + 10
            val h = e.label.size * 14 + 6.0
            val (a, z) = e.points.first() to e.points.last()
            fun at(t: Double) = Point((a.x + (z.x - a.x) * t).roundToInt(), (a.y + (z.y - a.y) * t).roundToInt())
            fun rect(p: Point) = R(p.x - w / 2, p.y - h / 2, p.x + w / 2, p.y + h / 2)
            // The free place nearest the middle; with none free, the one that covers least.
            val best = (2..8).flatMap { listOf(0.5 - it * 0.05 + 0.1, 0.5 + it * 0.05 - 0.1) }.distinct().map { at(it) }
                .minBy { p -> rect(p).let { r -> obstacles.sumOf { it.overlap(r) } + placed.sumOf { it.overlap(r) } } }
            placed += rect(best)
            edges[i] = e.copy(labelAt = best)
        }
    }

    private fun arrow(from: Box, to: Box, offset: Double, label: List<String>): Edge {
        val fx = from.x + from.w / 2.0
        val fy = from.y + from.h / 2.0
        val tx = to.x + to.w / 2.0
        val ty = to.y + to.h / 2.0
        val dx = tx - fx
        val dy = ty - fy
        val len = sqrt(dx * dx + dy * dy).takeIf { it > 0 } ?: 1.0
        val nx = -dy / len * offset
        val ny = dx / len * offset
        val start = border(from, fx + nx, fy + ny, dx, dy)
        val end = border(to, tx + nx, ty + ny, -dx, -dy)
        return Edge(listOf(start, end), arrow = true, label = label, labelAt = Point((start.x + end.x) / 2, (start.y + end.y) / 2))
    }

    private fun border(box: Box, cx: Double, cy: Double, dx: Double, dy: Double): Point {
        val sx = if (dx == 0.0) Double.MAX_VALUE else box.w / 2.0 / abs(dx)
        val sy = if (dy == 0.0) Double.MAX_VALUE else box.h / 2.0 / abs(dy)
        val s = minOf(sx, sy)
        return Point((cx + dx * s).roundToInt(), (cy + dy * s).roundToInt())
    }
}
