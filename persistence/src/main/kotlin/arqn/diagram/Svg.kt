package arqn.diagram

/** Writes a [Scene] as standalone SVG (light colours), e.g. for reports. */
object Svg {
    private const val FONT = "-apple-system, 'Segoe UI', Helvetica, Arial, sans-serif"

    fun write(scene: Scene): String = buildString {
        append("""<svg xmlns="http://www.w3.org/2000/svg" width="${scene.width}" height="${scene.height}" viewBox="0 0 ${scene.width} ${scene.height}" font-family="$FONT">""")
        append("""<defs><marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="8" markerHeight="8" orient="auto-start-reverse"><path d="M0,0 L10,5 L0,10 z" fill="#7A8088"/></marker></defs>""")
        // Frames below the arrows (an arrow may end inside one), other boxes above them.
        for (b in scene.boxes) if (b.frame) box(b)
        for (e in scene.edges) {
            val color = if (e.highlighted) ACCENT else EDGE
            val width = if (e.highlighted) 2.2 else 1.2
            append("""<polyline fill="none" stroke="$color" stroke-width="$width" points="${e.points.joinToString(" ") { "${it.x},${it.y}" }}"""")
            if (e.arrow) append(""" marker-end="url(#arrow)"""")
            append("/>")
            val at = e.labelAt
            if (at != null && e.label.isNotEmpty()) {
                val w = e.label.maxOf { it.length } * 6.6 + 10
                val h = e.label.size * 14 + 6
                append("""<rect x="${at.x - w / 2}" y="${at.y - h / 2}" width="$w" height="$h" rx="4" fill="#FFFFFF" fill-opacity="0.9"/>""")
                e.label.forEachIndexed { i, text ->
                    val y = at.y - h / 2 + 14 + i * 14
                    append("""<text x="${at.x}" y="$y" font-size="11" text-anchor="middle" fill="${if (i == e.label.lastIndex && e.label.size > 1) DIM else TEXT}">${esc(text)}</text>""")
                }
            }
        }
        for (b in scene.boxes) if (!b.frame) box(b)
        append("</svg>")
    }

    private fun StringBuilder.box(b: Box) {
        val stroke = when {
            b.kind == BoxKind.ERROR -> ERROR
            b.highlighted -> ACCENT
            else -> BORDER
        }
        val width = if (b.highlighted && !b.pill) 2.0 else 1.0
        val dash = if (b.dashed) """ stroke-dasharray="6 4"""" else ""
        append("<g>")
        b.tooltip?.let { append("<title>${esc(it)}</title>") }
        val fill = if (b.frame) FRAME else "#FFFFFF"
        append("""<rect x="${b.x}" y="${b.y}" width="${b.w}" height="${b.h}" rx="${if (b.pill) 11 else 8}" fill="$fill" stroke="$stroke" stroke-width="$width"$dash/>""")
        if (b.pill) {
            append("""<text x="${b.x + b.w / 2}" y="${b.y + b.h / 2 + 4}" font-size="12" font-weight="bold" text-anchor="middle" fill="$TEXT">${esc(b.lines.firstOrNull()?.text ?: "")}</text>""")
        } else {
            if (!b.frame) append("""<rect x="${b.x + 1}" y="${b.y + 6}" width="3" height="${b.h - 12}" fill="${stripe(b.kind)}"/>""")
            b.lines.forEachIndexed { i, line ->
                val y = b.y + 18 + i * 16
                val weight = if (line.tone == Tone.TITLE) """ font-weight="bold"""" else ""
                val size = if (line.tone == Tone.TITLE) 12 else 11
                val color = when (line.tone) {
                    Tone.ERROR -> ERROR
                    Tone.DIM -> DIM
                    else -> TEXT
                }
                append("""<text x="${b.x + 12}" y="$y" font-size="$size"$weight fill="$color">${esc(clip(line.text, b.w - 18, size))}</text>""")
            }
        }
        append("</g>")
    }

    /** Rough clipping: SVG has no text measurement, so an average character width is assumed. */
    private fun clip(text: String, width: Int, size: Int): String {
        val max = (width / (size * 0.58)).toInt()
        return if (text.length <= max) text else text.take(maxOf(1, max - 1)) + "…"
    }

    fun stripe(kind: BoxKind) = when (kind) {
        BoxKind.THREAT -> "#8E5BD1"
        BoxKind.STEP -> "#2F6FD6"
        BoxKind.CONTROL -> "#3C9A5F"
        BoxKind.COMPONENT -> "#C77D1A"
        BoxKind.DATA -> "#1A8FA3"
        BoxKind.FUNCTION -> "#7A6A3A"
        BoxKind.OPERATION -> "#7A8088"
        BoxKind.ERROR -> ERROR
    }

    fun esc(s: String) = s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;")

    private const val FRAME = "#F3F4F6"
    private const val ACCENT = "#2F6FD6"
    private const val EDGE = "#B0B4BA"
    private const val BORDER = "#9AA0A6"
    private const val ERROR = "#D9534F"
    private const val TEXT = "#1F2328"
    private const val DIM = "#6E7378"
}
