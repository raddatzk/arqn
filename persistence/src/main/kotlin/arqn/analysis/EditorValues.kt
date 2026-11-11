package arqn.analysis

import org.jetbrains.mps.openapi.event.SNodeAddEvent
import org.jetbrains.mps.openapi.event.SNodeRemoveEvent
import org.jetbrains.mps.openapi.event.SPropertyChangeEvent
import org.jetbrains.mps.openapi.event.SReferenceChangeEvent
import org.jetbrains.mps.openapi.model.SModel
import org.jetbrains.mps.openapi.model.SModelListener
import org.jetbrains.mps.openapi.model.SNode
import org.jetbrains.mps.openapi.model.SNodeChangeListener
import org.jetbrains.mps.openapi.model.SNodeUtil
import java.util.Collections
import java.util.WeakHashMap
import java.util.function.BiFunction

/**
 * Computed values for the language's editors (language design §8a).
 *
 * The editors live in MPS language modules, whose class loaders cannot see this plugin, and the
 * computation lives here, in one implementation. The plugin therefore publishes this function under
 * [KEY] in the system properties, a map both sides share; an editor cell looks it up and calls it with
 * the node. Only JDK types cross the boundary.
 *
 * Results are computed per model (with its methodology and imports) and cached until any of those
 * models changes. Must be called in a read action, as editor cells are.
 */
object EditorValues : BiFunction<Any?, String, String?> {
    const val KEY = "arqn.editor.values"
    private const val CYCLE_IF = "cycleIf:"
    const val ELEMENT_FILE = "ElementFile"
    /** A link ending in this names an element file rather than an element (format spec §5.6). */
    const val FILE_SUFFIX = ".yaml"

    fun install() {
        System.getProperties()[KEY] = this
    }

    /**
     * Whether a component's `runs on` row is shown: for software and platforms, which run on
     * something, unless they are written in place in another component (then they run on it or
     * where it runs); for hardware only when it is set anyway (so a wrong value stays visible).
     */
    fun runsOnShown(node: SNode): String? {
        val concept = node.concept
        val runsOn = concept.referenceLinks.firstOrNull { it.name == "runsOn" }?.let { node.getReference(it) }
        if (runsOn != null) return "shown"
        // A part written in place runs on its parent, or where its parent runs (language design §3).
        if (node.parent?.concept?.name == "Component") return null
        // The component type (methodology data) says whether its components run on something.
        val type = concept.referenceLinks.firstOrNull { it.name == "type" }?.let { node.getReferenceTarget(it) } ?: return null
        fun prop(name: String) = type.concept.properties.firstOrNull { it.name == name }?.let { type.getProperty(it) }
        val layer = type.concept.properties.firstOrNull { it.name == "layer" }?.let { p ->
            type.getProperty(p)?.let { raw -> ((p.type as? org.jetbrains.mps.openapi.language.SEnumeration)?.fromString(raw) as? org.jetbrains.mps.openapi.language.SEnumerationLiteral)?.name }
        }
        return if (prop("hosted") == "true" || layer == "Application") "shown" else null
    }

    /** Features of a control that belong to attack trees: shown where the methodology rates attacks. */
    private val ATTACK_ROWS = setOf("controlClass", "feasibility", "threatenedBy", "breakRating", "mitigates")

    /**
     * Whether an element's editor shows the row of [feature] (language design §8a). A row with a
     * value is always shown. An empty attack row of a control (class, rating, threatened by, and the
     * computed break rating and mitigated steps) only where the methodology has likelihood factors, i.e.
     * rates attacks; an empty `limits likelihood` only where the analysis has risk events; an empty
     * `part of` of a component only where it is not written in place in another one.
     */
    fun rowShown(node: SNode, feature: String): String? {
        fun set(name: String): Boolean {
            val concept = node.concept
            concept.containmentLinks.firstOrNull { it.name == name }?.let { return node.getChildren(it).iterator().hasNext() }
            concept.referenceLinks.firstOrNull { it.name == name }?.let { return node.getReference(it) != null }
            concept.properties.firstOrNull { it.name == name }?.let { return !node.getProperty(it).isNullOrEmpty() }
            return false
        }
        val model = node.model ?: return "shown"
        val shown = when (feature) {
            in ATTACK_ROWS -> ATTACK_ROWS.any { set(it) } || seen(model, "LikelihoodFactor")
            "limitsLikelihood" -> set(feature) || seen(model, "RiskEvent")
            // A part written in place is part of the component it sits in; the row would only repeat that.
            "partOf" -> set(feature) || node.parent?.concept?.name != "Component"
            // Values of impact and likelihood levels count only in a risk formula.
            "value" -> set(feature) || seen(model, "RiskFormula")
            else -> true
        }
        return if (shown) "shown" else null
    }

    /**
     * Errors of an element beyond unresolved links (language design §6): a methodology has one set of
     * risk levels and computes its risk levels either with a risk matrix or with a risk formula.
     */
    fun problems(node: SNode): String? {
        val kind = node.concept.name
        if (kind !in setOf("RiskLevels", "RiskMatrix", "RiskFormula")) return null
        val model = node.model ?: return null
        val kinds = arqn.persistence.ArqnFiles.elements(model).map { it.concept.name }
        val levels = kinds.count { it == "RiskLevels" }
        val out = ArrayList<String>()
        if (kind == "RiskLevels" && levels > 1) out += "A methodology has one set of risk levels; this one has $levels"
        if (kind != "RiskLevels" && "RiskMatrix" in kinds && "RiskFormula" in kinds)
            out += "A methodology computes its risk levels with a risk matrix or a risk formula, not both"
        if (kind != "RiskLevels" && levels == 0) out += "The methodology has no risk levels (Alt+Enter: Create Risk Levels…)"
        return out.takeIf { it.isNotEmpty() }?.joinToString("; ")
    }

    /** Whether [model] or a model it imports has an element of the concept [kind]. */
    private fun seen(model: SModel, kind: String): Boolean =
        (listOf(model) + SNodeDomain.importedModels(model)).any { m -> arqn.persistence.ArqnFiles.elements(m).any { it.concept.name == kind } }

    override fun apply(node: Any?, what: String): String? = (node as? SNode)?.let {
        when (what) {
            "value" -> text(it)
            "rating" -> rating(it)
            "mitigates" -> mitigates(it)
            "breakRating" -> breakRating(it)
            "brokenLinks" -> brokenLinks(it)
            "problems" -> problems(it)
            "warnings" -> warnings(it)
            "cycle" -> cycle(it)
            "runsOnShown" -> runsOnShown(it)
            else -> if (what.startsWith("show:")) rowShown(it, what.removePrefix("show:")) else if (what.startsWith(CYCLE_IF)) cycleIf(it, what.removePrefix(CYCLE_IF)) else null
        }
    }

    /** The resulting factor levels of an attack step or threat scenario: `ET HalfYear · SE Expert · …`. */
    fun rating(node: SNode): String? {
        val results = node.model?.let { results(it) } ?: return null
        val name = node.name ?: return null
        val rating = results.stepRatings[name] ?: results.threatRatings[name] ?: return "–"
        return rating.entries.joinToString(" · ") { (f, l) -> "$f $l" }
    }

    /**
     * The effort to break a control: `ET HalfYear · … · Eq Bespoke  (from CC.X: ET, SE, KoIC, WoO)`,
     * naming the factors whose level comes from the control's class.
     */
    fun breakRating(node: SNode): String? {
        val results = node.model?.let { results(it) } ?: return null
        val name = node.name ?: return null
        val b = results.breakRatings[name] ?: return "–"
        val text = b.rating.entries.joinToString(" · ") { (f, l) -> "$f $l" }
        val from = when {
            b.controlClass == null || b.inherited.isEmpty() -> ""
            b.inherited.size == b.rating.size -> "  (from ${b.controlClass})"
            else -> "  (from ${b.controlClass}: ${b.rating.keys.filter { it in b.inherited }.joinToString()})"
        }
        return text + from
    }

    /** The attack steps whose mitigation tree names this control (stored in the steps, shown here). */
    fun mitigates(node: SNode): String? {
        val results = node.model?.let { results(it) } ?: return null
        val name = node.name ?: return null
        return results.mitigatedBy.filterValues { name in it }.keys.sorted().joinToString(", ").ifEmpty { "–" }
    }

    /**
     * If a reference of this node closes a cycle of attack steps, threat scenarios and controls (a
     * step refined by itself, directly or through other elements): the cycle, `AS.A → AS.B → AS.A`.
     */
    fun cycle(node: SNode): String? {
        val owner = element(node)?.name ?: return null
        // An unresolved reference (e.g. one completion would no longer offer) still names its target.
        // By name, without resolving: resolving goes through the cycle-free scope, which calls back here.
        val targets = node.references.mapNotNull { (it as? jetbrains.mps.smodel.DynamicReference)?.resolveInfo ?: it.targetNode?.name }
        if (targets.isEmpty()) return null
        val results = node.model?.let { results(it) } ?: return null
        return targets.firstNotNullOfOrNull { results.cycle(owner, it) }?.joinToString(" → ")
    }

    /**
     * The cycle a reference from the element containing [node] to the element named [target] would
     * close; used to leave such targets out of completion. Called as `cycleIf:<target>`.
     */
    fun cycleIf(node: SNode, target: String): String? {
        val owner = element(node)?.name ?: return null
        val results = node.model?.let { results(it) } ?: return null
        return results.cycleIfAdded(owner, target)?.joinToString(" → ")
    }

    /**
     * The `[[Name]]` links in the Markdown texts of the node and everything inside it (description,
     * a risk's rationale, …) that name nothing in its model or the models it imports (format spec
     * §5.6), comma-separated; null if all resolve.
     */
    fun brokenLinks(node: SNode): String? {
        val texts = SNodeUtil.getDescendants(node).flatMap { n -> Links.textProperties(n).mapNotNull { n.getProperty(it) } }
        val links = texts.flatMap { Links.names(it) }.distinct()
        if (links.isEmpty()) return null
        val known = node.model?.let { names(it) } ?: return null
        return links.filter { it !in known }.joinToString().ifEmpty { null }
    }

    /**
     * Every name a `[[...]]` link can point to in the model and the models it imports: the elements and
     * their named parts by name, the element files as `<file name>.yaml`.
     */
    fun names(model: SModel): Set<String> {
        nameCache[model]?.let { return it }
        val names = HashSet<String>()
        (listOf(model) + SNodeDomain.importedModels(model)).forEach { m ->
            watch(m)
            m.rootNodes.forEach { root ->
                SNodeUtil.getDescendants(root).forEach { n ->
                    val name = n.name ?: return@forEach
                    names += if (n.concept.name == ELEMENT_FILE) "$name$FILE_SUFFIX" else name
                }
            }
        }
        nameCache[model] = names
        return names
    }

    /** The element (a document of an element file) that contains this node. */
    private fun element(node: SNode): SNode? {
        var current: SNode? = node
        while (current != null) {
            val parent = current.parent
            if (parent == null || parent.concept.name == "ElementFile") return current
            current = parent
        }
        return null
    }

    /** Warnings about the element (e.g. a `Reduce` without a planned control), joined; null if none. */
    fun warnings(node: SNode): String? {
        val name = node.name ?: return null
        val model = node.model ?: return null
        val untyped = if (node.concept.name == "Component" && untyped(model, name)) "Component has no type: give it one, or one of its parents" else null
        val results = results(model)?.warnings?.get(name).orEmpty()
        return (results + listOfNotNull(untyped)).takeIf { it.isNotEmpty() }?.joinToString("; ")
    }

    /**
     * Whether the component [name] of [model] has no type, not even through the component it is an
     * instance of or part of, while the model sees a component type catalog (language design §3).
     */
    private fun untyped(model: SModel, name: String): Boolean {
        val types = typeCache.getOrPut(model) {
            val elements = SNodeDomain.elements(model, withImports = true)
            if (elements.none { (it["kind"] as? arqn.persistence.yaml.YScalar)?.value == "ComponentTypes" }) emptyMap()
            else arqn.diagram.Parts.types(elements)
        }
        return name in types && types[name] == null
    }

    fun text(node: SNode): String? {
        val model = node.model ?: return null
        val name = node.name ?: return null
        val results = results(model) ?: return null
        val missing = results.incomplete[name]?.let { "  (incomplete: ${it.joinToString()} missing)" } ?: ""
        val kind = node.concept.name
        // A goal: the highest level of the risks it covers (ISO 26262: the safety goal's ASIL).
        val goalRisks = if (kind == "Goal") node.concept.containmentLinks.firstOrNull { it.name == "risks" }
            ?.let { l -> node.getChildren(l).mapNotNull { r -> r.references.firstOrNull()?.targetNode?.name } }.orEmpty() else emptyList()
        fun valueOf(r: Results) = if (kind == "Goal") goalLevel(r, goalRisks) else value(r, kind, name)
        val value = valueOf(results) ?: if (kind in COMPUTED) null else return null
        // With planned controls in place, where that changes the value.
        val target = results.target?.let { valueOf(it) }?.takeIf { it != value }?.let { "  → $it with planned controls" } ?: ""
        // A risk event that bundles risks of other models: which ones, right now.
        val bundled = if (kind != "RiskEvent") "" else {
            val models = registerOf(model)
            models.firstOrNull()?.let { Register.bundled(it, models)[name] }?.let { entries ->
                "  · bundles ${entries.size}: " + entries.joinToString { "${it.risk} (${it.levelText})" }
            } ?: ""
        }
        return (value ?: "–") + target + missing + bundled
    }

    private val COMPUTED = setOf("AttackStep", "ThreatScenario", "Consequence", "Risk", "RiskEvent", "HazardousEvent", "Goal")

    private fun goalLevel(results: Results, risks: List<String>): String? =
        risks.mapNotNull { results.risks[it] }.filter { it.level != null }.maxByOrNull { it.level!! }
            ?.let { "level ${results.levelText(it)}  (highest of its risks)" }

    private fun value(results: Results, kind: String, name: String): String? = when (kind) {
        "AttackStep" -> results.attackSteps[name]?.let { "${it.feasibility ?: "?"} · attack potential ${it.attackPotential}" }
        "ThreatScenario", "RiskEvent", "HazardousEvent" -> results.threatScenarios[name]
        "Consequence" -> results.consequences[name]
        "Risk" -> results.risks[name]?.let { r -> "level ${results.levelText(r)} · ${r.feasibility ?: "?"} × ${r.impact ?: "?"}" }
        else -> null
    }

    // ------------------------------------------------------------------ cache

    private val cache = Collections.synchronizedMap(WeakHashMap<SModel, Results>())
    private val nameCache = Collections.synchronizedMap(WeakHashMap<SModel, Set<String>>())
    private val typeCache = Collections.synchronizedMap(WeakHashMap<SModel, Map<String, String?>>())

    /** Counts changes to watched models; views that cache computed values compare it. */
    @Volatile
    var version = 0L
        private set
    private val watched = Collections.synchronizedSet(Collections.newSetFromMap(WeakHashMap<SModel, Boolean>()))

    /** The cached results of [model] (computed if needed); null if the computation fails. */
    fun resultsOf(model: SModel): Results? = results(model)

    /**
     * The register of [model] (language design §5d): its own risks first, then those of every
     * imported model that has risks, each computed with its own methodology. Call in a read action.
     */
    fun registerOf(model: SModel): List<ModelRisks> {
        val mapper = arqn.persistence.NodeMapper()
        fun risks(m: SModel): ModelRisks? {
            val elements = arqn.persistence.ArqnFiles.elements(m).map { mapper.toYaml(it) }
            if (m != model && elements.none { (it["kind"] as? arqn.persistence.yaml.YScalar)?.value == "Risk" }) return null
            val folder = (m.source as? arqn.persistence.ArqnFolderDataSource)?.folder
            val methodology = folder?.resolve(arqn.persistence.ArqnModelFolders.MODEL_HEADER)?.takeIf { java.nio.file.Files.exists(it) }
                ?.let { arqn.persistence.ModelHeader.read(it).methodology }
            return ModelRisks(m.name.longName, methodology, elements, results(m) ?: return null)
        }
        return listOfNotNull(risks(model)) + SNodeDomain.importedModels(model).mapNotNull { risks(it) }
    }

    private fun results(model: SModel): Results? {
        cache[model]?.let { return it }
        val results = try {
            Calculator(SNodeDomain.load(model)).compute()
        } catch (e: Exception) {
            return null
        }
        watch(model)
        SNodeDomain.importedModels(model).forEach { watch(it) }
        cache[model] = results
        return results
    }

    /** Any change in a model, or in a model it imports, can change any result. */
    internal fun watch(model: SModel) {
        if (!watched.add(model)) return
        model.addChangeListener(Invalidate)
        model.addModelListener(Invalidate)
    }

    private object Invalidate : SNodeChangeListener, SModelListener {
        private fun clear() {
            cache.clear()
            nameCache.clear()
            typeCache.clear()
            version++
        }
        override fun propertyChanged(event: SPropertyChangeEvent) = clear()
        override fun referenceChanged(event: SReferenceChangeEvent) = clear()
        override fun nodeAdded(event: SNodeAddEvent) = clear()
        override fun nodeRemoved(event: SNodeRemoveEvent) = clear()
        override fun modelReplaced(model: SModel) = clear()
        override fun modelUnloaded(model: SModel) = clear()
    }
}
