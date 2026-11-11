package arqn.diagram

import arqn.persistence.yaml.YList
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import kotlin.math.abs
import kotlin.math.roundToInt
import kotlin.math.sqrt

/** The item of an analysis (language design §3): components, the data flows of its channels, data, functions. */
data class ItemModel(
    val components: List<Named>,
    val channels: List<Channel>,
    val data: List<Named>,
    val functions: List<Named>,
) {
    data class Named(
        val name: String,
        val title: String?,
        /** components: the component it is part of */
        val partOf: String? = null,
        /** components: the data it stores */
        val stores: List<String> = emptyList(),
        /** data, components: the generic (template, type) element it is an instance of */
        val instanceOf: String? = null,
        /** components: the component it is deployed on (software on hardware, a workload on a platform) */
        val runsOn: String? = null,
        /** components: the name of its component type (methodology data), null if it has none */
        val type: String? = null,
        /** components: the layer of its type, `Infrastructure` (also without a type) or `Application` */
        val layer: String? = null,
        /** components: whether components of its type run on something (platforms, software) */
        val hosted: Boolean = false,
    ) {
        /** Application layer: the software of the item. */
        val software: Boolean get() = layer == "Application"
        /** Infrastructure that runs on something, e.g. a cluster or an operating system. */
        val platform: Boolean get() = !software && hosted
    }
    data class Channel(val name: String, val title: String?, val flows: List<Flow>)
    data class Flow(val name: String?, val source: String?, val target: String?, val transfers: List<String>, val functions: List<String>)

    companion object {
        /** Reads the item elements from element YAML (as files or as the persistence writes nodes). */
        fun build(elements: List<YMap>): ItemModel {
            fun YMap.str(key: String) = (this[key] as? YScalar)?.value?.takeIf { it.isNotEmpty() }
            fun YMap.names(key: String) = (this[key] as? YList)?.items?.mapNotNull { (it as? YScalar)?.value?.takeIf { v -> v.isNotEmpty() } }.orEmpty()
            val components = ArrayList<Named>()
            val channels = ArrayList<Channel>()
            val data = ArrayList<Named>()
            val functions = ArrayList<Named>()
            // Component types are methodology data: name → layer and whether it runs on something.
            val types = elements.filter { it.str("kind") == "ComponentTypes" }
                .flatMap { (it["types"] as? YList)?.items.orEmpty().mapNotNull { t -> t as? YMap } }
                .mapNotNull { t -> t.str("name")?.let { it to (t.str("layer") to (t.str("hosted") == "true")) } }.toMap()
            val componentTypes = Parts.types(elements)
            val hosts = Parts.hosts(elements)
            for (e in Parts.flatten(elements)) {
                val name = e.str("name") ?: continue
                when (e.str("kind")) {
                    "Component" -> {
                        val type = componentTypes[name]
                        // Software that sits in a device or a cluster runs on it; that is deployment, not composition.
                        val host = hosts[name]
                        components += Named(
                            name, e.str("title"), partOf = if (host != null) null else e.str("partOf"), stores = e.names("stores"),
                            runsOn = e.str("runsOn") ?: host, type = type,
                            instanceOf = e.str("instanceOf"), layer = types[type]?.first, hosted = types[type]?.second ?: false,
                        )
                    }
                    "Data" -> data += Named(name, e.str("title"), instanceOf = e.str("instanceOf"))
                    "Function" -> functions += Named(name, e.str("title"))
                    "Channel" -> channels += Channel(name, e.str("title"), (e["dataFlows"] as? YList)?.items.orEmpty().mapNotNull { f ->
                        (f as? YMap)?.let { Flow(it.str("name"), it.str("source"), it.str("target"), it.names("transfers"), it.names("functions")) }
                    })
                }
            }
            return ItemModel(components, channels, data, functions)
        }
    }
}

/**
 * Lays out an item: components in a grid, each data flow an arrow from source to target labelled
 * with the data it transfers and its channel; data and functions listed in a row below.
 */
object ItemScene {
    private const val BOX_W = 200
    private const val BOX_H = 52
    private const val COL_GAP = 190
    private const val ROW_GAP = 120
    private const val MARGIN = 24
    private const val SMALL_W = 170
    private const val SMALL_H = 46
    private const val SMALL_GAP = 14
    private const val COLUMNS = 3

    fun build(item: ItemModel): Scene {
        val boxes = ArrayList<Box>()
        val byName = HashMap<String, Box>()
        // Senders before receivers, so most arrows point to the right.
        val flowsInOrder = item.channels.flatMap { it.flows }
        val rank = HashMap<String, Int>()
        flowsInOrder.forEach { f -> f.source?.let { rank.putIfAbsent(it, rank.size) } }
        flowsInOrder.forEach { f -> f.target?.let { rank.putIfAbsent(it, rank.size) } }
        val components = item.components.sortedBy { rank[it.name] ?: Int.MAX_VALUE }
        components.forEachIndexed { i, c ->
            val col = i % COLUMNS
            val row = i / COLUMNS
            val box = Box(
                id = c.name, x = MARGIN + col * (BOX_W + COL_GAP), y = MARGIN + row * (BOX_H + ROW_GAP), w = BOX_W, h = BOX_H,
                kind = BoxKind.COMPONENT, lines = listOfNotNull(Line(c.name, Tone.TITLE), c.title?.let { Line(it, Tone.DIM) }),
                tooltip = c.title, element = c.name,
            )
            boxes += box
            byName[c.name] = box
        }
        val edges = ArrayList<Edge>()
        // Flows between the same two components are spread apart.
        val flows = item.channels.flatMap { ch -> ch.flows.map { ch to it } }
        val perPair = HashMap<Pair<String, String>, Int>()
        for ((channel, flow) in flows) {
            val from = byName[flow.source ?: continue] ?: continue
            val to = byName[flow.target ?: continue] ?: continue
            if (from === to) continue
            val pair = listOf(from.id, to.id).sorted().let { it[0] to it[1] }
            val index = perPair.merge(pair, 1, Int::plus)!! - 1
            val offset = (index - 0.0) * 26.0 * (if (index % 2 == 0) 1 else -1)
            edges += arrow(from, to, offset, flow.transfers.ifEmpty { listOfNotNull(flow.name) } + "via ${channel.name}")
        }
        val gridBottom = (boxes.maxOfOrNull { it.y + it.h } ?: MARGIN) + ROW_GAP / 2
        var x = MARGIN
        fun small(n: ItemModel.Named, kind: BoxKind, extra: String?) {
            boxes += Box(
                id = n.name, x = x, y = gridBottom, w = SMALL_W, h = SMALL_H, kind = kind,
                lines = listOfNotNull(Line(n.name, Tone.TITLE), (extra ?: n.title)?.let { Line(it, Tone.DIM) }),
                tooltip = n.title, element = n.name,
            )
            x += SMALL_W + SMALL_GAP
        }
        item.data.forEach { small(it, BoxKind.DATA, it.title) }
        item.functions.forEach { small(it, BoxKind.FUNCTION, it.title) }
        val width = maxOf(boxes.maxOfOrNull { it.x + it.w } ?: 0, edges.maxOfOrNull { e -> e.labelAt?.x?.plus(120) ?: 0 } ?: 0) + MARGIN
        val height = (boxes.maxOfOrNull { it.y + it.h } ?: 0) + MARGIN
        return Scene(boxes, edges, width, height)
    }

    /** A straight arrow between the borders of two boxes, moved sideways by [offset]. */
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
        val mid = Point((start.x + end.x) / 2, (start.y + end.y) / 2)
        return Edge(listOf(start, end), arrow = true, label = label, labelAt = mid)
    }

    /** Where a ray from (cx, cy) in direction (dx, dy) leaves the box. */
    private fun border(box: Box, cx: Double, cy: Double, dx: Double, dy: Double): Point {
        val hw = box.w / 2.0
        val hh = box.h / 2.0
        val sx = if (dx == 0.0) Double.MAX_VALUE else hw / abs(dx)
        val sy = if (dy == 0.0) Double.MAX_VALUE else hh / abs(dy)
        val s = minOf(sx, sy)
        return Point((cx + dx * s).roundToInt(), (cy + dy * s).roundToInt())
    }
}
