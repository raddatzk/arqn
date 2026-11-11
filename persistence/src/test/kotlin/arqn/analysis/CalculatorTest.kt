package arqn.analysis

import arqn.persistence.yaml.CanonicalYamlWriter
import arqn.persistence.yaml.YMap
import arqn.persistence.yaml.YScalar
import arqn.persistence.yaml.YamlReader
import org.junit.jupiter.api.Assertions.assertEquals
import org.junit.jupiter.api.Assertions.assertTrue
import org.junit.jupiter.api.Test
import java.nio.file.Path
import java.nio.file.Paths
import kotlin.io.path.readText

class CalculatorTest {
    private val examples: Path = Paths.get("../docs/examples").toAbsolutePath().normalize()
    private val smartLock = examples.resolve("SmartHome.Security")

    private val methodology = YamlDomain.load(examples.resolve("Methods.ISO-SAE-21434")).methodology

    @Test
    fun `attack potential and feasibility follow the methodology`() {
        val c = Calculator(YamlDomain.load(smartLock))
        // Sniff: Day 0 + Proficient 3 + Public 0 + Easy 1 + Standard 0
        assertEquals(4, c.attackPotential(mapOf("ET" to "Day", "SE" to "Proficient", "KoIC" to "Public", "WoO" to "Easy", "Eq" to "Standard")))
        assertEquals("High", methodology.feasibilityOf(4))
        assertEquals("Medium", methodology.feasibilityOf(14))
        assertEquals("VeryLow", methodology.feasibilityOf(47))
    }

    @Test
    fun `and takes the hardest level per factor, or the easiest child`() {
        val analysis = Analysis(
            methodology,
            steps = mapOf(
                "A" to Step("A", mapOf("SE" to "Proficient", "Eq" to "Standard"), null),
                "B" to Step("B", mapOf("SE" to "Layman", "Eq" to "Specialized"), null),
                "AND" to Step("AND", emptyMap(), TreeNode.Operation("and", listOf(TreeNode.StepRef("A"), TreeNode.StepRef("B")))),
                "OR" to Step("OR", emptyMap(), TreeNode.Operation("or", listOf(TreeNode.StepRef("A"), TreeNode.StepRef("B")))),
                "XOR" to Step("XOR", emptyMap(), TreeNode.Operation("xor", listOf(TreeNode.StepRef("A"), TreeNode.StepRef("B")))),
            ),
            threats = emptyMap(), controls = emptyMap(), damages = emptyMap(), risks = emptyMap(),
        )
        val results = Calculator(analysis).compute()
        val r = results.attackSteps
        assertEquals(3 + 4, r.getValue("AND")!!.attackPotential) // Proficient + Specialized
        assertEquals(3, r.getValue("OR")!!.attackPotential)      // A (3) is easier than B (4)
        // The methodology has no `xor` (it would compute like `or`): an operation it does not define is reported.
        assertEquals(null, r.getValue("XOR"))
        assertEquals(listOf("xor"), results.incomplete["XOR"])
    }

    @Test
    fun `closed iteration I1 reproduces its frozen results`() {
        val snapshot = smartLock.resolve("iterations/I1")
        val computed = YamlDomain.resultsYaml(Calculator(YamlDomain.load(snapshot, snapshot = true)).compute())
        val frozen = YamlReader.read(snapshot.resolve("results.yaml").readText()) as YMap
        // Every frozen value must be reproduced; elements outside the example slice cannot be.
        for (section in listOf("consequences", "attackSteps", "threatScenarios", "risks")) {
            val expected = frozen[section] as YMap
            val actual = computed[section] as YMap
            for ((element, value) in expected.entries) {
                if (element == "R.Lock.Force") continue // TS.Lock.Force is outside the slice
                val got = actual[element] ?: error("$section/$element not computed")
                if (value is YScalar) assertEquals(value.value, (got as YScalar).value, "$section/$element")
                else for ((k, v) in (value as YMap).entries) {
                    assertEquals((v as YScalar).value, ((got as YMap)[k] as YScalar).value, "$section/$element/$k")
                }
            }
        }
    }

    @Test
    fun `factors follow the order the feasibility scale lists them`() {
        val iso = listOf("ET", "SE", "KoIC", "WoO", "Eq")
        assertEquals(iso, methodology.factors.keys.toList())
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        assertEquals(iso, results.stepRatings["AS.BLE.Replay"]!!.keys.toList())
    }

    @Test
    fun `factors the feasibility scale does not list follow in file order`() {
        fun factor(name: String) = "kind: LikelihoodFactor\nname: $name\nlevels:\n  - name: $name.Low\n    value: 0\n"
        val elements = listOf(
            factor("B"), factor("A"), factor("C"),
            "kind: LikelihoodScale\nfactors:\n  - C\nlevels:\n  - name: High\n    minScore: 0\n",
        ).map { YamlReader.read(it) as YMap }
        assertEquals(listOf("C", "B", "A"), YamlDomain.build(elements).methodology.factors.keys.toList())
    }

    @Test
    fun `dependencies cover tree steps, mitigating controls and their threats`() {
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        val replay = results.dependsOn.getValue("AS.BLE.Replay")
        assertTrue("AS.BLE.Sniff" in replay && "C.BLE.ChallengeResponse" in replay)
        assertEquals(listOf("TS.Lock.KeyExtraction"), results.dependsOn["C.BLE.ChallengeResponse"])
        assertEquals(null, results.cycle("AS.BLE.Replay", "AS.BLE.Sniff"))
    }

    @Test
    fun `empty tree entries being edited are left out instead of breaking the computation`() {
        val step = "kind: AttackStep\nname: AS.A\nrefinedBy:\n  and:\n    - AS.B\n    -\n    - {}\nmitigatedBy:\n  or:\n    -\n"
        val analysis = YamlDomain.build(listOf(YamlReader.read(step) as YMap))
        val tree = analysis.steps.getValue("AS.A").refinedBy as TreeNode.Operation
        assertEquals(listOf(TreeNode.StepRef("AS.B")), tree.nodes)
        assertEquals(MitigationTree.Operation("or", emptyList()), analysis.steps.getValue("AS.A").mitigatedBy)
        Calculator(analysis).compute()
    }

    @Test
    fun `a dependency that leads back to its owner closes a cycle`() {
        val results = Results(
            emptyMap(), emptyMap(), emptyMap(), emptyMap(), emptyMap(),
            dependsOn = mapOf(
                "AS.A" to listOf("AS.A", "AS.B", "C.X"),
                "AS.B" to listOf("C.X"),
                "C.X" to listOf("TS.T"),
                "TS.T" to listOf("AS.A"),
            ),
        )
        assertEquals(listOf("AS.A", "AS.A"), results.cycle("AS.A", "AS.A"))
        assertEquals(listOf("AS.A", "C.X", "TS.T", "AS.A"), results.cycle("AS.A", "C.X"))
        assertEquals(listOf("AS.A", "AS.B", "C.X", "TS.T", "AS.A"), results.cycle("AS.A", "AS.B"))
        // Not a dependency of the owner: no cycle is reported for it.
        assertEquals(null, results.cycle("AS.B", "TS.T"))
        // Completion: which new targets would close a cycle.
        assertEquals(listOf("AS.B", "AS.B"), results.cycleIfAdded("AS.B", "AS.B"))
        assertEquals(listOf("AS.B", "TS.T", "AS.A", "AS.B"), results.cycleIfAdded("AS.B", "TS.T"))
        assertEquals(null, results.cycleIfAdded("TS.T", "AS.C"))
    }

    @Test
    fun `live model I2 - the challenge-response control lowers the replay risk`() {
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        // Replay needs the sniffed traffic and breaking the control: per factor the harder level
        // HalfYear 17 + Expert 6 + Confidential 7 + Difficult 10 + Bespoke 7 = 47
        assertEquals(RatingResult(47, "VeryLow"), results.attackSteps["AS.BLE.Replay"])
        assertEquals(
            mapOf("ET" to "HalfYear", "SE" to "Expert", "KoIC" to "Confidential", "WoO" to "Difficult", "Eq" to "Bespoke"),
            results.stepRatings["AS.BLE.Replay"],
        )
        assertEquals(listOf("C.BLE.ChallengeResponse"), results.mitigatedBy["AS.BLE.Replay"])
        assertEquals("VeryLow", results.threatScenarios["TS.BLE.Replay"])
        assertEquals("Impact.Major", results.consequences["DS.Unlock.Unauthorized"])
        assertEquals(RiskResult("VeryLow", "Impact.Major", 1, "RV.1"), results.risks["R.BLE.Replay"])
        // Elements outside the slice are reported, not guessed.
        assertTrue("AS.BLE.Proximity" in results.incomplete.getValue("AS.BLE.Replay"))
        assertTrue("TS.Lock.KeyExtraction" in results.incomplete.getValue("C.BLE.ChallengeResponse"))
        // The control rates Eq itself and takes the other factors from its class.
        val breakIt = results.breakRatings.getValue("C.BLE.ChallengeResponse")
        assertEquals("CC.ChallengeResponse", breakIt.controlClass)
        assertEquals(setOf("ET", "SE", "KoIC", "WoO"), breakIt.inherited)
        assertEquals("Bespoke", breakIt.rating["Eq"])
        println(CanonicalYamlWriter.write(YamlDomain.resultsYaml(results)))
        println(results.incomplete)
    }

    @Test
    fun `live model I2 - pairing is reached the easier way, past two controls`() {
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        // The rate limit takes everything but ET from its class.
        val rateLimit = results.breakRatings.getValue("C.BLE.RateLimit")
        assertEquals(setOf("SE", "KoIC", "WoO", "Eq"), rateLimit.inherited)
        assertEquals("MoreThanHalfYear", rateLimit.rating["ET"])
        // Guessing must defeat both controls (and): MoreThanHalfYear 19 + Proficient 3 + Restricted 3 + Difficult 10 + Standard 0
        assertEquals(RatingResult(35, "VeryLow"), results.attackSteps["AS.BLE.PinGuess"])
        // Watching the owner only needs the pairing button: Week 1 + Proficient 3 + Restricted 3 + Difficult 10 + Standard 0
        assertEquals(RatingResult(17, "Medium"), results.attackSteps["AS.BLE.PinObserve"])
        // or: the easier way counts
        assertEquals("Medium", results.threatScenarios["TS.BLE.Pairing"])
        assertEquals(RiskResult("Medium", "Impact.Major", 3, "RV.3"), results.risks["R.BLE.Pairing"])
        assertEquals(listOf("C.BLE.RateLimit", "C.Lock.PairingButton"), results.mitigatedBy["AS.BLE.PinGuess"])
        listOf("AS.BLE.PinGuess", "AS.BLE.PinObserve", "TS.BLE.Pairing", "R.BLE.Pairing", "C.BLE.RateLimit", "C.Lock.PairingButton")
            .forEach { assertTrue(it !in results.incomplete, "$it incomplete: ${results.incomplete[it]}") }
    }

    @Test
    fun `a planned control counts only in the target results`() {
        val results = Calculator(YamlDomain.load(smartLock)).compute()
        // Current: the one-time PIN is not there yet, watching only meets the pairing button.
        assertEquals(RatingResult(17, "Medium"), results.attackSteps["AS.BLE.PinObserve"])
        assertEquals(RiskResult("Medium", "Impact.Major", 3, "RV.3"), results.risks["R.BLE.Pairing"])
        // Target: Month 4 + Expert 6 + Restricted 3 + Difficult 10 + Specialized 4 = 27; guessing stays at 35.
        val target = results.target!!
        assertEquals(RatingResult(27, "VeryLow"), target.attackSteps["AS.BLE.PinObserve"])
        assertEquals("VeryLow", target.threatScenarios["TS.BLE.Pairing"])
        assertEquals(RiskResult("VeryLow", "Impact.Major", 1, "RV.1"), target.risks["R.BLE.Pairing"])
        // Reduce with a planned control on the path: no warning.
        assertTrue("R.BLE.Pairing" !in results.warnings, results.warnings.toString())
    }

    @Test
    fun `reduce without a planned control on the path is warned about`() {
        val base = YamlDomain.load(smartLock)
        val risks = base.risks + ("R.X" to Risk("R.X", "TS.BLE.Replay", "Reduce")) + ("R.Y" to Risk("R.Y", "TS.BLE.Replay", "Retain"))
        // A goal and a claim cover them, so only the planned control is missing.
        val results = Calculator(Analysis(base.methodology, base.steps, base.threats, base.controls, base.damages, risks, base.controlClasses,
            goals = mapOf("G.X" to listOf("R.X")), claims = mapOf("Cl.Y" to listOf("R.Y")))).compute()
        assertEquals(listOf("Reduce expects a planned control on the attack path of TS.BLE.Replay"), results.warnings["R.X"])
        assertTrue("R.Y" !in results.warnings)
    }

    @Test
    fun `a risk of a threat scenario needs a goal when reduced and a claim when retained or shared`() {
        val base = YamlDomain.load(smartLock)
        val risks = base.risks + ("R.X" to Risk("R.X", "TS.BLE.Replay", "Reduce")) + ("R.Y" to Risk("R.Y", "TS.BLE.Replay", "Share")) +
            ("R.Z" to Risk("R.Z", "TS.BLE.Replay", "Avoid"))
        val warnings = Calculator(Analysis(base.methodology, base.steps, base.threats, base.controls, base.damages, risks, base.controlClasses)).compute().warnings
        assertEquals("Reduce needs a goal that covers R.X", warnings["R.X"]?.first())
        assertEquals(listOf("Share needs a claim that argues for R.Y"), warnings["R.Y"])
        assertTrue("R.Z" !in warnings, "avoiding a risk needs neither")
        // The examples cover every risk.
        assertEquals(emptyMap<String, List<String>>(), Calculator(base).compute().warnings.filterValues { w -> w.any { "needs a" in it } })
    }

    @Test
    fun `the tree view shows every node with its values, controls with their threats`() {
        val analysis = YamlDomain.load(smartLock)
        val view = Calculator(analysis).view("TS.BLE.Pairing")!!
        assertEquals(TreeView.Kind.THREAT, view.kind)
        assertEquals(17, view.attackPotential)
        val or = view.children.single()
        assertEquals(TreeView.Kind.OPERATION, or.kind)
        assertEquals(Combination.AnyOf, or.combination)
        assertEquals(listOf("AS.BLE.PinGuess", "AS.BLE.PinObserve"), or.children.map { it.name })
        val observe = or.children[1]
        assertEquals(17, observe.attackPotential)
        val mitigation = observe.children.single()
        assertEquals(listOf("C.Lock.PairingButton", "C.BLE.OneTimePin"), mitigation.children.map { it.name })
        val oneTimePin = mitigation.children[1]
        assertTrue(oneTimePin.planned)
        assertEquals("planned, not in place yet", oneTimePin.detail)
        // With planned controls in place the same structure carries the target values.
        assertEquals(27, Calculator(analysis, withPlanned = true).view("TS.BLE.Pairing")!!.children.single().children[1].attackPotential)
        // A control lists the threats that defeat it, expanded; one outside the slice is missing.
        val challenge = Calculator(analysis).view("AS.BLE.Replay")!!.children.last()
        assertEquals("C.BLE.ChallengeResponse", challenge.name)
        assertEquals(listOf(TreeView.Kind.MISSING), challenge.children.map { it.kind })
    }

    @Test
    fun `controls in a mitigation tree combine with and and or`() {
        val base = YamlDomain.load(smartLock)
        val sniff = mapOf("ET" to "Day", "SE" to "Proficient", "KoIC" to "Public", "WoO" to "Easy", "Eq" to "Standard")
        fun withTree(tree: MitigationTree): RatingResult? {
            val steps = base.steps + ("AS.X" to Step("AS.X", sniff, null, tree))
            val controls = base.controls +
                ("C.A" to Control("C.A", emptyList(), emptyMap(), rating = mapOf("SE" to "Expert"))) +
                ("C.B" to Control("C.B", emptyList(), emptyMap(), rating = mapOf("Eq" to "Bespoke")))
            return Calculator(Analysis(base.methodology, steps, base.threats, controls, base.damages, base.risks)).compute().attackSteps["AS.X"]
        }
        val a = MitigationTree.Defeat("C.A")
        val b = MitigationTree.Defeat("C.B")
        // and: both controls must be defeated, per factor the harder level: Day 0 + Expert 6 + Public 0 + Easy 1 + Bespoke 7
        assertEquals(14, withTree(MitigationTree.Operation("and", listOf(a, b)))!!.attackPotential)
        // or: the easier control is enough: C.A (0 + 6 + 0 + 1 + 0 = 7) beats C.B (0 + 3 + 0 + 1 + 7 = 11)
        assertEquals(7, withTree(MitigationTree.Operation("or", listOf(a, b)))!!.attackPotential)
    }

    @Test
    fun `a control's own levels override its class's recommendation per factor`() {
        val base = YamlDomain.load(smartLock)
        val cls = ControlClass("CC.X", mapOf("ET" to "Month", "SE" to "Expert", "Eq" to "Specialized"))
        val controls = mapOf(
            "C.Own" to Control("C.Own", emptyList(), emptyMap(), "CC.X", mapOf("SE" to "Layman", "WoO" to "Easy")),
            "C.Unknown" to Control("C.Unknown", emptyList(), emptyMap(), "CC.Missing", mapOf("ET" to "Day")),
        )
        val analysis = Analysis(base.methodology, base.steps, base.threats, controls, base.damages, base.risks, mapOf("CC.X" to cls))
        val results = Calculator(analysis).compute()
        val own = results.breakRatings.getValue("C.Own")
        assertEquals(mapOf("ET" to "Month", "SE" to "Layman", "WoO" to "Easy", "Eq" to "Specialized"), own.rating)
        assertEquals(listOf("ET", "SE", "WoO", "Eq"), own.rating.keys.toList())
        assertEquals(setOf("ET", "Eq"), own.inherited)
        // A class that does not resolve is reported; the control's own levels still count.
        assertEquals(mapOf("ET" to "Day"), results.breakRatings.getValue("C.Unknown").rating)
        assertTrue("CC.Missing" in results.incomplete.getValue("C.Unknown"))
    }

    @Test
    fun `a limiting control lowers the impact of a damage scenario`() {
        val base = YamlDomain.load(smartLock)
        val limit = Control("C.Lock.AutoRelock", emptyList(), mapOf("DS.Unlock.Unauthorized" to mapOf("F" to "F.Moderate")))
        val analysis = Analysis(base.methodology, base.steps, base.threats, base.controls + ("C.Lock.AutoRelock" to limit), base.damages, base.risks)
        // S.Moderate, F.Major → F.Moderate, O.Negligible, P.Moderate: highest is now Moderate
        assertEquals("Impact.Moderate", Calculator(analysis).compute().consequences["DS.Unlock.Unauthorized"])
    }
}
