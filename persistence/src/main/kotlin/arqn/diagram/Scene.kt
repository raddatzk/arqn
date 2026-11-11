package arqn.diagram

/**
 * A laid-out diagram (attack tree, item) independent of where it is drawn: the tool window paints
 * it with Swing, reports embed it as SVG ([Svg]). Coordinates are unscaled pixels.
 */
data class Scene(val boxes: List<Box>, val edges: List<Edge>, val width: Int, val height: Int)

/** What a box stands for; decides its colour stripe. */
enum class BoxKind { THREAT, STEP, CONTROL, OPERATION, COMPONENT, DATA, FUNCTION, ERROR }

/** How a line of text is drawn. */
enum class Tone { TITLE, NORMAL, DIM, ERROR }

data class Line(val text: String, val tone: Tone = Tone.NORMAL)

data class Box(
    val id: String,
    val x: Int,
    val y: Int,
    val w: Int,
    val h: Int,
    val kind: BoxKind,
    val lines: List<Line>,
    /** small rounded node with centred text (`and`, `or`) */
    val pill: Boolean = false,
    /** dashed outline (a planned control) */
    val dashed: Boolean = false,
    /** on the path that decides the result */
    val highlighted: Boolean = false,
    /** shown on hover */
    val tooltip: String? = null,
    /** the element a click opens */
    val element: String? = null,
    /** a container drawn as a frame around its parts, its title at the top */
    val frame: Boolean = false,
    /** has a subtree that can be folded; [folded] says whether it is */
    val foldable: Boolean = false,
    val folded: Boolean = false,
) {
    fun contains(px: Int, py: Int) = px in x..(x + w) && py in y..(y + h)

    /** The fold triangle in the top left corner. */
    fun inToggle(px: Int, py: Int) = foldable && px in x..(x + 16) && py in y..(y + 16)
}

data class Point(val x: Int, val y: Int)

data class Edge(
    val points: List<Point>,
    val highlighted: Boolean = false,
    val arrow: Boolean = false,
    /** text drawn at [labelAt], one entry per line */
    val label: List<String> = emptyList(),
    val labelAt: Point? = null,
)
