package arqn.diagram

import arqn.analysis.TreeView

/** Mermaid text for attack trees and items, e.g. to paste into Markdown documents. */
object Mermaid {

    /** The whole tree (folding is ignored), top-down, with the deciding path and planned controls marked. */
    fun tree(view: TreeView, target: TreeView?): String {
        val out = StringBuilder("flowchart TD\n")
        val links = ArrayList<Boolean>()
        val planned = ArrayList<String>()
        val errors = ArrayList<String>()
        val scene = TreeScene.build(view, target)
        val hot = scene.boxes.filter { it.highlighted }.map { it.id }.toSet()
        var counter = 0
        val ids = HashMap<String, String>()

        fun walk(node: TreeView, target: TreeView?, path: String) {
            val id = "n${counter++}"
            ids[path] = id
            val label = when (node.kind) {
                TreeView.Kind.OPERATION -> node.name
                TreeView.Kind.MISSING -> "<b>${node.name}</b><br/>not in the model"
                TreeView.Kind.CYCLE -> "<b>${node.name}</b><br/>cycle"
                else -> {
                    val value = TreeScene.value(node) +
                        (target?.takeIf { it.attackPotential != node.attackPotential }?.let { " → ${TreeScene.value(it)}" } ?: "")
                    "<b>${node.name}</b><br/>$value" + (node.detail?.let { "<br/><small>$it</small>" } ?: "")
                }
            }
            out.append("  ").append(id).append(if (node.kind == TreeView.Kind.OPERATION) "([\"${q(label)}\"])" else "[\"${q(label)}\"]").append('\n')
            if (node.planned) planned += id
            if (node.kind == TreeView.Kind.MISSING || node.kind == TreeView.Kind.CYCLE) errors += id
            node.children.forEachIndexed { i, child ->
                val childPath = "$path/$i"
                walk(child, target?.children?.getOrNull(i), childPath)
                out.append("  ").append(id).append(" --> ").append(ids.getValue(childPath)).append('\n')
                links += childPath in hot
            }
        }
        walk(view, target, "")
        links.withIndex().filter { it.value }.map { it.index }.takeIf { it.isNotEmpty() }?.let {
            out.append("  linkStyle ${it.joinToString(",")} stroke:#2F6FD6,stroke-width:3px\n")
        }
        if (planned.isNotEmpty()) out.append("  classDef planned stroke-dasharray: 5 5\n  class ${planned.joinToString(",")} planned\n")
        if (errors.isNotEmpty()) out.append("  classDef missing stroke:#D9534F,color:#D9534F\n  class ${errors.joinToString(",")} missing\n")
        return out.toString()
    }

    /** Components and the data flows between them, left to right. */
    fun item(item: ItemModel): String {
        val out = StringBuilder("flowchart LR\n")
        for (c in item.components) {
            out.append("  ").append(id(c.name)).append("[\"").append(q("<b>${c.name}</b>" + (c.title?.let { "<br/>$it" } ?: ""))).append("\"]\n")
        }
        for (ch in item.channels) for (f in ch.flows) {
            val s = f.source ?: continue
            val t = f.target ?: continue
            val label = (f.transfers.ifEmpty { listOfNotNull(f.name) } + "via ${ch.name}").joinToString("<br/>")
            out.append("  ").append(id(s)).append(" -->|\"").append(q(label)).append("\"| ").append(id(t)).append('\n')
        }
        return out.toString()
    }

    /** A system diagram in a view: the root and its parts as nested subgraphs, the data flows between the boxes. */
    fun system(item: ItemModel, root: String, view: ArchitectureView = ArchitectureView.Infrastructure): String {
        val out = StringBuilder("flowchart LR\n")
        val s = SystemStructure(item, root, view)
        fun label(name: String): String {
            val c = s.byName[name]
            return q("<b>${s.display(name)}</b>" + (c?.title?.let { "<br/>$it" } ?: "") + s.details(c).joinToString("") { "<br/>${it.text}" })
        }
        fun node(name: String, indent: String, seen: Set<String>, only: Set<String>? = null) {
            val kids = s.parts(name).filter { it.name !in seen && (only == null || it.name in only) }
            if (kids.isEmpty()) out.append(indent).append(id(name)).append("[\"").append(label(name)).append("\"]\n")
            else {
                out.append(indent).append("subgraph ").append(id(name)).append(" [\"").append(label(name)).append("\"]\n")
                kids.forEach { node(it.name, "$indent  ", seen + name, only) }
                out.append(indent).append("end\n")
            }
        }
        if (s.byName[root] != null) node(root, "  ", emptySet())
        for ((top, included) in s.outsideGroups) node(top, "  ", emptySet(), included)
        for (f in s.flows) {
            out.append("  ").append(id(f.from)).append(" -->|\"").append(q(f.label.joinToString("<br/>"))).append("\"| ").append(id(f.to)).append('\n')
        }
        return out.toString()
    }

    private fun id(name: String) = "e_" + name.replace(Regex("[^A-Za-z0-9_]"), "_")

    private fun q(s: String) = s.replace("\"", "#quot;")
}
