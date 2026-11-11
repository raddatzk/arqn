# arqn languages — concept design (draft v0)

Structure of `arqn.core` and `arqn.iso21434`, derived from the persistence format
([`persistence-format.md`](persistence-format.md)) and the examples in [`examples/`](examples/).
The language structure *is* the file format: role names become YAML keys, declaration order becomes
key order, smart references and `IKeyed` concepts become the short forms (format §5).

Open points are collected in §9. The structure of both languages exists in MPS (2026-11-06): all
concepts below, built and checked without problems. No editors, constraints, behavior or
typesystem yet.

---

## 1. Language split

| Language | Contains |
|---|---|
| `arqn.core` | Base interfaces, item model, consequences, controls, risks, goals, requirements, claims, methodology data, catalogs, iterations. No ISO 21434 vocabulary. |
| `arqn.iso21434` | Elements that are structurally specific to ISO/SAE 21434: `ThreatScenario`, `AttackStep`. They implement core interfaces, so risks, goals, iterations and the persistence work unchanged (format §11). |
| `arqn.iso26262` | Elements that are structurally specific to the ISO 26262 hazard analysis: `OperationalSituation`, `HazardousEvent` (§5f). |

Concept names are unique across all languages (format §4). Neither language has a generator:
arqn models are analysis content, not generator input.

**Key order in files** (format §4): inherited features first, then the concept's own references,
properties and children, each group in declaration order. The feature lists below follow that
order.

---

## 2. Base

| Concept | Kind | Features | Notes |
|---|---|---|---|
| `text` | constrained datatype (string) | — | Descriptions, rationales, comments. Always written as a block scalar (format §5.6). |
| `date` | constrained datatype (string) | `[0-9]{4}-[0-9]{2}-[0-9]{2}` | Written plain (format §7). |
| `IArqnElement` | interface, extends `INamedConcept` | `title: string`, `description: text` | Every named analysis element. Name constraint `[A-Za-z0-9._-]+`, globally unique across model and imports (format §6). `description` is written right after `title`, like any inherited feature (§9 Q2). |
| `IArqnRoot` | interface, extends `IArqnElement` | — | Named root concepts. Behavior declares the **default folder**; the file is `<name>.yaml`. |
| `ISingletonRoot` | interface | — | Roots that exist at most once per model. Behavior declares a **fixed file name**; the file has no `name:` (format §2, §9 Q3). |
| `IKeyed` | interface | — | Short form `key: value` (format §5.5). **Convention: the concept's first declared reference is the key.** If exactly one further feature exists, it is inlined as the value. |
| `IAsset` | interface, extends `IArqnElement` | — | Anything a consequence or threat can concern: components, data, functions, data flows. |
| `IThreat` | interface, extends `IArqnElement` | — | What a risk is about. Computed: feasibility. Implemented by `ThreatScenario`. |
| `IFeasibilityRated` | marker interface | — | Elements rated with likelihood factors (attack steps, control classes, controls). Each declares its own `feasibility: FactorRating[0..n]` child list, so that the concept decides where `feasibility` goes in the file (an inherited feature would be written first). Computed: attack potential, feasibility rating. |

Smart references (format §5.4), one per referenced kind: `AssetRef`, `DataRef`, `FunctionRef`,
`ConsequenceRef`, `ThreatRef`, `RiskRef`, `RequirementRef`, `ControlRef`, `LikelihoodFactorRef`. Each holds exactly one reference named `target`.

---

## 3. Item (`arqn.core`, folder `item/…`)

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `Component` | `item/components` | `IArqnRoot`, `IAsset`, `IComponentPart` | `partOf → Component` (optional), `runsOn → Component` (optional), `instanceOf → Component` (optional), `type → ComponentType` (optional, from a component type catalog), `stores: DataRef[0..n]`, `parts: IComponentPart[0..n]` |
| `ComponentRef` | (child) | `IComponentPart` | smart reference `target → Component` — a part that has its own file, written as its name |
| `Data` | `item/data` | `IArqnRoot`, `IAsset` | `functions: FunctionRef[0..n]`, `instanceOf → Data` (optional) |
| `Function` | `item/functions` | `IArqnRoot`, `IAsset` | — |
| `Channel` | `item/channels` | `IArqnRoot`, `IAsset` | `dataFlows: DataFlow[0..n]` — an asset, because attack steps act on channels (`actsOn: [BLE]`) |
| `DataFlow` | (child) | `IAsset` | `source → Component`, `target → Component`, `transfers: DataRef[0..n]`, `functions: FunctionRef[0..n]` |
| `SystemDiagram` | `diagrams` | `IArqnRoot` | `root → Component`, `view: DiagramView` (enum `Infrastructure` / `Application`, omitted = infrastructure) |

**Component trees.** A component lists its `parts` directly. A part is either written in place —
a component without `kind:`, which may have parts again, to any depth — or the name of a component
that has its own file, which is thereby embedded (format §5.5: a mapping is a component, a plain
name a `ComponentRef`). So a hierarchy can be split over several files that embed each other:

```yaml
kind: Component
name: SmartLock
title: Smart door lock as installed in the door
parts:
  - LockController              # own file, with its own parts
  - name: BoltMotor
    title: Motor that moves the bolt
    parts:
      - name: BoltSensor
        title: Sensor that reports whether the bolt is out
```

A component has one parent. `partOf` remains only for a parent in another model, which this model
cannot write into: a template's cluster is part of the cloud tenant of the template below it.
`stores` names the data a component keeps (the device key in the lock controller).

**Child templates.** When several components have the same kind of part, the part is described once
as a component type — a component of its own, e.g. `BluetoothChip` — and each occurrence is a part
with its own name that is an `instanceOf` it (`LockBluetooth` in the lock controller). Each instance
is an asset of its own, because threats and damage concern one particular chip; what the model says
about the type is offered for every instance by the assistant (§5c).

**Component types are catalog data.** Which kinds of components there are is not fixed by the
language: a catalog the architecture imports lists them (`component-types.yaml`, §6), each with a **layer** —
*Infrastructure* (what something runs on; the default) or *Application* (the item's own software) —
and whether its components are **hosted**, i.e. run on something. They belong to the architecture,
not to a methodology, because one architecture is analysed under several methodologies (§3a). The
`Catalogs.ComponentTypes` catalog of the examples defines, by role in the architecture rather than by technology:

- **Hardware** (infrastructure, not hosted): devices, boards, chips — the phone, the lock
  controller, the hub's SoC.
- **Platform** (infrastructure, hosted): what something else runs on, even where it is technically
  software — a cloud tenant, a container cluster, an embedded Linux on a board.
- **Software** (application, hosted): the item's own application — apps, firmware, services.

Another catalog can define other types (teams, suppliers, deliverables for project risks), or a
model uses none; a component without a type counts as infrastructure that runs on nothing.

**Types are inherited down the tree.** A component's type is its own, otherwise that of the
component it is an instance of, otherwise that of its parent: only the top of a tree needs a type,
and a part written in place is what its parent is unless it says otherwise (the bolt motor of the
lock is hardware; the rule engine of the hub firmware is software). Where the model sees a component
type catalog, a component that gets no type this way is a warning, so a forgotten type does not pass
as hardware.

`runsOn` says where software or a platform is deployed: the app runs on the phone, the lock's
firmware directly on the lock controller, the hub's firmware on embedded Linux that runs on the SoC,
the lock service on the vendor's cluster. Components of a type that is not hosted run on
nothing, so the editor shows the `runs on` row only for hosted types (and wherever it is set anyway,
so a wrong value stays visible). Software that is part of other software runs where that one runs.
Software that is part of a component that is not software runs on it: a service written in place
under its cluster, firmware under its device. That is deployment, not composition, so diagrams treat
it exactly like `runsOn`; an explicit `runsOn` wins (an app that belongs to the product but runs on
the household's phone). A part written in place therefore has no `runs on` row. Data flows
are modelled where they belong, between the software (app → firmware over BLE); what they mean for
the infrastructure is computed, never stored.
`instanceOf` on data ties item data to a generic data element of an imported model, such as a
platform model's `HTTPRequest`, so what is said about the generic data can be offered for the
instance.

A system diagram is its own document: it names a root component and a view and draws the root as a
frame with its parts nested inside (frames in frames), the components outside it that it is
connected with, and arrows between them.

- **Infrastructure view** (default): the root's hardware and platform parts, and the platforms
  that run on them (the embedded Linux inside the SoC). Inside every box that software runs on
  there is one **Application** box standing for all of it (titled with the software's names; a
  click opens the software); a flow between two pieces of software becomes a connection between
  their Application boxes, labelled with its channel (`BLE`), one per channel and direction.
- **Application view**: the software that runs anywhere inside the root (for a software root: its
  parts), each with where it runs (`on LockController`), and the data flows as modelled, labelled
  with their data and channel. An infrastructure root is then only the boundary, labelled
  *software that runs in it*.

Boxes outside the root are drawn in their context: inside the frames of their ancestors in the same
view, up to the one that would contain the root (the cluster inside its cloud tenant), without the
ancestors' other parts.

A component that does not fit the view (software that runs nowhere) is drawn as itself,
dashed, so the gap is visible. Boxes can be dragged;
their positions are layout, not content, and live in `.layout/<diagram>.yaml` next to the model
(spec §9), so moving a box never changes an element file.

## 3a. Architecture and analyses (decided 2026-11-09)

**The architecture is a model of its own.** Items, components, channels, data, functions and system
diagrams describe what is built; they do not depend on how its risks are assessed. They live in an
**architecture model** without a methodology (`SmartHome`), and every analysis of it is a model of
its own with its own methodology that names the architecture in its header (`architecture:
SmartHome`, format §3):

```
Methods.ISO-SAE-21434/   Methods.ISO-26262/   Methods.RiskManagement/
Catalogs.ComponentTypes/ Catalogs.STRIDE/     Catalogs.ControlClasses/   Catalogs.ProjectStructure/
VendorCloud/             architecture of the vendor's cloud
VendorCloud.Security/    ISO/SAE 21434 template analysis of the cloud
SmartHome/               architecture: the home, lock, hub, sensors, channels, data
SmartHome.Security/      ISO/SAE 21434 analysis of SmartHome
SmartHome.Safety/        ISO 26262 hazard analysis of SmartHome
SmartHome.Operations/    operational events of SmartHome
SmartHome.Delivery/      architecture of the project: work packages, deliverables, teams, suppliers
SmartHome.Project/       project risks of SmartHome.Delivery, building on the analyses
```

**The item of project risks is the project's structure.** A project analysis names an architecture
like any other analysis, but one whose components are the project's parts: work packages broken
down into deliverables, milestones, teams and suppliers, typed from a catalog of their own
(`Catalogs.ProjectStructure`). Nothing new is needed: `partOf` is the breakdown, `instanceOf` a team
template, `actsOn` names what a risk event hits (a deliverable, a team, a supplier — and, where a
project risk reaches the product, a component of the product's architecture), the system diagram
draws the breakdown, and the assistant proposes a template risk event for every team (§5c).

A safety analysis (ISO 26262), an analysis of operational events or a project analysis can name the
same architecture next to the security analysis, each with its own methodology, iterations and
sign-off; the risk register brings them together (§5d).

The architecture is part of what an analysis covers: the analysis treats the architecture's elements
like its own. Its reports list the architecture's components and data in their tables, its item
diagram shows them, and the assistant (§5c) proposes threats for them. Other imports — templates,
catalogs, the methodology — stay imported. Element names are unique across an analysis and
everything it sees, so the architecture and its analyses never name two elements alike.

---

## 4. Damage, threats and attacks

### 4.1 `arqn.core`

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `Consequence` | `consequences` | `IArqnRoot` | `concerns: Concern[0..n]`, `impact: ImpactRating[0..n]` — what may happen to stakeholders, rated in the methodology's impact classes; ISO/SAE 21434 calls it a *damage scenario* (prefix `DS.`) |
| `Concern` | (child) | — | `property → SecurityProperty`, `asset → IAsset` |
| `ImpactRating` | (child) | `IKeyed` | `impactClass → ImpactClass` (key), `level → ImpactLevel` — written `S: S.Moderate` |
| `FactorRating` | (child) | `IKeyed` | `factor → LikelihoodFactor` (key), `level → LikelihoodFactorLevel` — written `ET: Day` |

### 4.2 Attack trees (`arqn.core`)

Generic AND/OR structure; the operations themselves are methodology data (`and`, `or`, §6). There is no NOT: a feasibility of "not X" cannot be computed, and defences are modelled as controls.

| Concept | Kind | Features |
|---|---|---|
| `AttackTreeNode` | abstract | — |
| `AttackStepRef` | smart reference, extends `AttackTreeNode` | `target → IAttackLeaf` — written as the step's name |
| `Propagation` | extends `AttackTreeNode`, `IKeyed` | `operation → PropagationOperation` (key), `nodes: AttackTreeNode[1..n]` — written `and: [AS.A, AS.B]` |
| `IAttackLeaf` | interface, extends `IFeasibilityRated` | What a tree can reference; implemented by `AttackStep`. |

### 4.3 `arqn.iso21434`

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `ThreatScenario` | `threat-scenarios` | `IArqnRoot`, `IThreat` | `threatClass → ThreatClass` (optional with `basedOn`), `basedOn → ThreatScenario` (optional), `actsOn: AssetRef[0..n]`, `consequences: ConsequenceRef[1..n]`, `threatenedBy: AttackTreeNode[0..1]` |
| `AttackStep` | `attack-steps` | `IArqnRoot`, `IAttackLeaf` | `threatClass → ThreatClass`, `actsOn: AssetRef[0..n]`, `refinedBy: AttackTreeNode[0..1]`, `feasibility: FactorRating[0..n]`, `mitigatedBy: MitigationNode[0..1]` |

`basedOn` applies a threat scenario of an imported template (§5c) to an element of the model: the
item names what it acts on and what damage it causes; without a tree of its own it is attacked the
template's way (the template threat's `threatenedBy`, with the template's attack steps and
controls), so the template's analysis is written once and its ratings stay in one place.

Shape rule for `threatenedBy` / `refinedBy` / `nodes` (format §5.5): a scalar is an `AttackStepRef`, a
single-key mapping whose key resolves to a `PropagationOperation` is a `Propagation`. No `kind:` needed.

---

## 5. Controls, risks, goals (`arqn.core`)

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `Control` | `controls` | `IArqnRoot`, `IFeasibilityRated` | `status: ControlStatus` (enum `Implemented` / `Planned`, omitted = implemented), `controlClass → ControlClass` (optional), `feasibility: FactorRating[0..n]` (the effort to break it; per factor it overrides the class's recommendation), `threatenedBy: ThreatRef[0..n]`, `limitsImpact: ImpactLimit[0..n]`, `limitsLikelihood: LikelihoodLimit[0..n]` (§5e) |
| `MitigationNode` | (abstract) | — | node of an attack step's `mitigatedBy` tree |
| `MitigationPropagation` | (child) | `MitigationNode`, `IKeyed` | `operation → PropagationOperation` (key), `nodes: MitigationNode[1..n]` — written `and: [...]` |
| `ControlRef` | (child) | `MitigationNode` | `target → Control` — a control in a mitigation tree or a requirement, written as its name |
| `ImpactLimit` | (child) | `IKeyed` | `consequence → Consequence` (key), `impact: ImpactRating[1..n]` — written `DS.Unlock.Unauthorized: {F: F.Moderate}` |
| `LikelihoodLimit` | (child) | `IKeyed` | `event → RiskEvent` (key), `likelihood → LikelihoodLevel` — written `OE.LockService.EveningPeak: L.Unlikely` (§5e) |
| `Risk` | `risks` | `IArqnRoot` | `scenario → IThreat`, `treatment: Treatment[0..1]` |
| `Treatment` | (child) | — | `decision → ITreatmentOption` (a methodology's own option or a common one, §5d), `rationale: text` |
| `Goal` | `goals` | `IArqnRoot` | `risks: RiskRef[0..n]`, `requirements: RequirementRef[0..n]` |
| `Requirement` | `requirements` | `IArqnRoot` | `controls: ControlRef[0..n]` |
| `Claim` | `claims` | `IArqnRoot` | `risks: RiskRef[0..n]` |

Which risks need a goal or a claim depends on the kind of their scenario (§5g).

`Risk` has no title in the examples; it inherits `title` from `IArqnElement` and simply leaves it
empty (omitted in the file).

**Controls (decided 2026-11-06, attack side revised the same day).** The attack side is stored in the
attack step, the damage side in the control. Reverse directions ("mitigates", "limited by") are
computed, never stored.

- `mitigatedBy` (in the attack step) — **attack side.** A tree of what an attacker must defeat at
  this step: leaves are controls, written as their names (`ControlRef`), and `and`/`or` nodes combine
  them like attack trees (from the attacker's view: `and` = all must be defeated, `or` = one
  suffices). A control is defeated by breaking it (its break rating) or by realizing one of its
  `threatenedBy` threats; the easier way counts.
  The step then only succeeds if its own rating and refinement and the tree are achieved (`and`).
  A control that only makes a step more expensive (e.g. requires special equipment) is the same
  case: breaking it means doing the step with that equipment.
  Editing: the intention *Wrap in and / or* (Alt+Enter on a tree node, also in attack trees)
  puts the node into a new `and` node, whose operation can then be changed; *Remove and / or,
  keep its children* (Alt+Enter inside the operation) undoes it and puts the children in its place
  (offered where they fit: in a list, or when there is one child); *Remove this entry* deletes a
  tree node with everything below it; in an empty slot,
  completion offers *and / or* and control names.
  Trees must not form a cycle: a step whose tree leads back to itself — directly, through other
  steps, or through a mitigating control and a threat that defeats it — is an error at the
  reference that closes the cycle (`Cycle: AS.A → AS.B → AS.A`), and completion does not offer
  targets that would close one: steps in an attack tree, controls in a mitigation tree, threats in
  a control's `threatenedBy`. Such a reference, if it is in the file anyway, stays unresolved and
  shows the cycle. The check uses the same dependencies as the
  computation, which marks such an element incomplete instead of looping.
- `feasibility` (in the control) — **break rating** (decided 2026-11-08): the effort to break the
  control, in likelihood factors. Per factor the control's own level counts, otherwise the recommendation
  of its `controlClass` (catalog, §7); a control writes only the factors where it differs, with the
  reason in its description. The rating is the same at every step the control mitigates: a control
  that is weaker at one step is a separate control, and an attack on the control is a threat in its
  `threatenedBy`. A control with neither a rating nor a threat cannot be defeated, so the step is
  marked incomplete. Changing a class's recommendation changes every control that does not override
  that factor; closed iterations keep their copy of the catalog (format §10.2).
- `status: Planned` (decided 2026-11-08) — a control decided but not yet in place, entered like any
  other (its file, its rating, its place in `mitigatedBy`). Results are computed twice: the
  **current** results leave planned controls out (defeating one costs nothing), the **target**
  results include them. The editor shows the target next to the current value where they differ
  (`level 3 → 1 with planned controls`); closing an iteration freezes the current results only.
  Putting a planned control in place is removing that one line. A risk whose treatment option
  `expectsPlannedControl` (methodology data, `Reduce` in ISO/SAE 21434) but whose threat has no
  planned control on its attack tree's mitigation trees gets a warning.
- `limitsImpact` — **damage side.** Each entry names a consequence and the impact levels that
  remain per class. The remaining impact of a consequence is, per class, the lowest of its own
  rating and all limiting controls; it applies to every threat that leads to that consequence.
  A risk's impact is the highest remaining impact among its threat's `consequences`.
- `threatenedBy` — threats that make the control ineffective, on **both** sides. Often a threat the
  control itself introduces (a challenge-response key creates `TS.Lock.KeyExtraction`).

**Threat, damage and risk (decided 2026-11-06).** The damage link belongs to the threat scenario
(`ThreatScenario.damages`), as part of identifying the threat. A risk only references its threat
(`scenario`) and gets its impact through it: the highest impact of the threat's consequences.
`Risk` has no damage link of its own. It stays a separate element because it carries the treatment
decision and is what goals and claims reference: a diff in `risks/` is a treatment decision, not a
change to the threat model. An intention *Create Risk* on a threat scenario creates
`R.<rest of the threat's name>` with `scenario` set (`TS.BLE.Replay` → `R.BLE.Replay`), and a checker
warns about threat scenarios without a risk.

---

## 5a. Computation (decided 2026-11-06)

Implemented in `persistence/src/main/kotlin/arqn/analysis/` (`Calculator`), shown in MPS with
*arqn: Show Results* on a model. All values are computed, never stored (format §8), except the
frozen results of a closed iteration.

| What | Rule |
|---|---|
| Rating | One level per likelihood factor (`ET: Day`, …). Attack potential = sum of the level values. |
| Feasibility level | The `LikelihoodScale` level with the highest `minScore` not above the attack potential (ISO/SAE 21434 calls the likelihood levels attack feasibility). |
| `and` (`AllOf`) | Per factor the hardest level of the children: the attacker needs all abilities at once. |
| `or` (`AnyOf`) | The rating of the easiest child (lowest attack potential). There is no `xor`: "exactly one" would compute the same as `or`, since only the easiest alternative counts. |
| No `not` | A feasibility of "not X" cannot be computed; defences are controls. |
| Attack step | `and` of its own rating and its `refinedBy` tree. |
| Mitigated step | `and` of the step and its `mitigatedBy` tree; in the tree a control counts as the `or` of its break rating and its `threatenedBy` threats, and/or nodes combine as in attack trees. |
| Break rating of a control | Per factor the control's own level, otherwise the level its `controlClass` recommends. |
| Planned control | Current results: as if absent (defeating it costs nothing, so `and` ignores it and an `or` with it is free). Target results: like any control. |
| Threat scenario | Rating of its `threatenedBy` tree. |
| Consequence impact | Per class the overall level of its rating, lowered to the lowest level any control's `limitsImpact` gives that class; the impact is the highest of these. A planned control's limit counts only in the target results. |
| Risk event likelihood | Its own level, lowered to the least likely level any control's `limitsLikelihood` gives it (the level with the highest minimum score); a planned control's limit counts only in the target results (§5e). |
| Risk | Feasibility of its threat; impact = highest impact of the threat's `consequences`; level from the `RiskMatrix`. |
| Missing elements | Never guessed: a result is computed from what exists and the missing names are reported as incomplete. |

Check: the closed iteration `I1` of the example reproduces its frozen `results.yaml`; in the live
model `I2` the challenge-response control lowers `AS.BLE.Replay` from attack potential 4 (High) to
47 (VeryLow) and `R.BLE.Replay` from risk level 4 to 1.

## 5b. Reports (`arqn.core`)

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `Report` | `reports` | `IArqnRoot` | `content: ReportBlock[0..n]` |
| `ReportBlock` | (child, abstract) | — | one block of the report, written with its `kind:` |
| `TextBlock` | (child) | — | `text` — Markdown with `[[Name]]` links; its headings join the contents |
| `ContentsBlock` | (child) | — | the table of contents of all headings of the report |
| `TableBlock` | (child) | — | `of: ReportTable` — one table over all elements of a kind |
| `DiagramBlock` | (child) | — | `diagram → SystemDiagram` |
| `AttackTreeBlock` | (child) | — | `of → IArqnElement` — a threat scenario, attack step or risk |
| `RiskChartBlock` | (child) | — | the risks by feasibility and impact |
| `DetailsBlock` | (child) | — | `elements: ElementRef[0..n]` — one section per element |
| `ElementRef` | (child) | — | `target → IArqnElement` — any element, written as its name |

`ReportTable` is one of `Components`, `Channels`, `DataFlows`, `Data`, `Functions`,
`Consequences`, `ThreatScenarios`, `RiskEvents`, `AttackSteps`, `Controls`, `Risks`, `Treatment`, `Goals`,
`Requirements`, `Claims`, `RiskMatrix`, `Register` and `HazardousEvents`. The `Goals` table shows
each goal's level: the highest level of the risks it covers. The `Controls` table lists what each control
mitigates: attack steps, risk events it makes less likely, consequences whose impact it limits.

A report is a free document: the analyst writes text and places tables, diagrams, attack trees and
element details where they belong, in any order. *Export to PDF* (Alt+Enter on the report) writes
`build/reports/<report>.html` and `.pdf` in the project folder (generated output, not part of the
model): the report's title and description, then its blocks in order. A details block gives per
element its title and text, its computed values (as in the editor, with the target where planned
controls change them, plus incomplete inputs and warnings), its features as written in its file, and
— for threat scenarios, attack steps and risks — its attack tree. Tables show computed values in the
same way. Names of elements that have a details section link to it, in tables and texts alike. The
PDF is printed with the IDE's built-in browser (JCEF); without it the HTML opens in the system
browser.

```yaml
kind: Report
name: RP.Pairing
title: Pairing a foreign phone
content:
  - kind: ContentsBlock
  - kind: TextBlock
    text: |
      # Scope
      Pairing agrees on the [[DeviceKey]] …
  - kind: DiagramBlock
    diagram: SD.Lock
  - kind: TableBlock
    of: Risks
  - kind: DetailsBlock
    elements:
      - R.BLE.Pairing
```

## 5c. Templates and the assistant (decided 2026-11-09)

**Templates.** A template is an ordinary arqn analysis of something many items share — the vendor's
cloud, a container platform, a vehicle network — with its own architecture (`VendorCloud`: tenant,
cluster, registry, device gateway, update server) and its own analysis of it
(`VendorCloud.Security`: consequences, threat scenarios, attack steps, controls and risks, §3a).
An item's architecture imports the template's architecture to run on it; the item's analysis
imports the template's analysis like a catalog (format §3).
Templates can build on templates: imports are transitive, so an item that imports a template also
sees the templates that one imports. An item ties its own elements to a template loosely:

- a component runs on (`runsOn`), is part of (`partOf`) or is an instance of (`instanceOf`) a
  template component (the lock service runs on the platform's `Cluster`, which is part of the
  `CloudTenant`);
- a data element is an instance of (`instanceOf`) a generic template data element (the remote unlock
  request is an `HTTPRequest`).

The template's own risks stay the template's: they are assessed once, in the template, and the
item's tables and risk chart list only the item's own elements. What applies to the item is made
explicit in the item by the assistant.

**Assistant.** *Show Assistant Proposals* (Alt+Enter on any element, or *arqn: Assistant
Proposals…* on the model) lists what follows from the model and its imports:

- **Template threats.** A threat scenario of an imported model acts on an asset an element of the
  item is tied to, also through other components and template levels (`LockService runs on Cluster,
  Cluster is part of CloudTenant; TS.Tenant.Takeover acts on CloudTenant`). Proposed: a threat
  scenario `TS.<element>.<template threat>` based on it (`basedOn`), acting on the element, with the
  item's consequences that concern the element or the data it stores or exchanges.
- **Component types.** A threat scenario of the model itself that acts on a component type: the
  same proposal for every instance of the type (child templates, §3).
- **Risk events** the same way: a risk event acting on a template (`RE.KeyPersonLeaves` on
  `DevelopmentTeam`) is proposed for each instance (`RE.Team.Cloud.KeyPersonLeaves`, `basedOn` the
  template), starting with the template's likelihood and consequences. The template gets no risk.
- **Risks.** A threat scenario without a risk: a risk `R.<threat>` for it.

*Accept* creates the element in the model and opens it; from then on it is ordinary content. *Reject…*
asks for a reason and keeps it in `.assistant/decisions.yaml` (format §9), so the proposal does not
come back. A proposal that an element already covers is not shown. Nothing the analysis computes
depends on assistant state.

## 5d. Several methodologies, risk events and the risk register (decided 2026-11-09)

**One methodology per model, several per project.** A model is computed with exactly one
methodology, named in its header: scales, matrix, treatment options and approval roles differ
between methodologies, and so do iterations and sign-off. A project holds as many models as it
needs — a TARA under ISO/SAE 21434 next to the project's risks under a project methodology — and a
model imports another to refer to its elements. Each model takes the methodology elements
(`LikelihoodFactor`, `LikelihoodScale`, `ImpactScale`, `ImpactClass`, `RiskMatrix`, `TreatmentOptions`,
`PropagationOperations`, `Roles`, `SecurityProperties`) from its own methodology
only; an imported analysis keeps its own results. Names stay unique across everything a model sees,
so methodologies that are used together name their levels apart (`L.Possible`, `I.Major`).

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `RiskEvent` | `risk-events` | `IArqnRoot`, `IThreat` | `likelihood → LikelihoodLevel`, `basedOn → RiskEvent` (optional, a template, §5c), `actsOn: AssetRef[0..n]` (§5e), `consequences: ConsequenceRef[1..n]`, `bundles: RiskSelection[0..n]` |
| `RiskSelection` | (child) | — | `from: string` (a model name; empty = every imported model), `atLeast → CommonRiskLevel` |

**Risk events.** Project and enterprise risks have no attack trees: a risk event (key person leaves,
supplier delivers late) is rated directly with a level of the methodology's likelihood scale and
leads to consequences rated in the methodology's impact classes (cost, schedule, quality). A
risk on it gets its level from the risk matrix as usual; treatment, goals, claims, reports and
iterations work unchanged.

**Risk levels and the common risk scale (decided 2026-11-09).** Each methodology has its own risk
levels (`RiskLevels`): as many as it needs, named and titled its way (ISO/SAE 21434 `RV.1` … `RV.5`,
ISO 26262 `ASIL.QM` … `ASIL.D`, general risk management `RL.Low`, `RL.Medium`, `RL.High`). Every level must say
where it lies on the **common risk scale** (`common`, a reference). The common scale is data in a
catalog every methodology imports (`Catalogs.CommonRiskScale`: `CR.VeryLow` … `CR.Critical`); its
order ranks the levels, so risks of different methodologies can be compared, sorted, filtered and
bundled together. Removing or renaming a common level leaves every methodology that refers to it
with an unresolved reference, an error until it is corrected. Risks show their own level and its
place on the common scale (`ASIL C (High)`), the register the reverse (`4 High (ASIL C)`).

| Concept | Root | Features |
|---|---|---|
| `CommonRiskScale` | singleton `common-risk-scale.yaml` | `levels: CommonRiskLevel[1..n]` — lowest first |
| `RiskLevels` | singleton `risk-levels.yaml` | `levels: RiskLevel[1..n]` — lowest first; each `RiskLevel` has `common → CommonRiskLevel` (mandatory) |
| `RiskFormula` | singleton `risk-formula.yaml` | `combine: RiskCombination` (`product`, `sum`, `max`), `bands: RiskBand[1..n]` (`minScore: integer`, `level → RiskLevel`) |

**Matrix or formula.** A methodology computes a risk's level from overall impact and likelihood
either with a **risk matrix** (a lookup table whose cells name risk levels) or with a **risk
formula**: the impact and likelihood levels carry a `value`, the formula combines them (product for
impact × likelihood, sum for ISO 26262's S + E + C, max) into a score, and bands from a minimum score
on give the level, the same mechanism that turns attack potential into feasibility. A methodology
has exactly one set of risk levels and either a matrix or a formula; the editor reports anything
else as an error. *Create Risk Levels…* (Alt+Enter in a methodology without risk levels) asks how
many levels there are and creates them with names, titles and common levels spread evenly over the
common scale, as a proposal to edit. Both a matrix and a formula are shown as the same coloured
table (§8a); for a formula it is computed.

**Risk register.** *arqn: Risk Register…* on a model, and the report table `Register`, list the
model's risks and those of every imported model that has risks, each computed with its own
methodology: level on the common scale, model, methodology, scenario, likelihood × impact,
decision, and the risk events that bundle it. The view filters by model, methodology, minimum
level and common treatment option; a double click opens the risk.

**Common treatment options (decided 2026-11-09).** The ways to treat a risk are general: avoid it,
reduce it, share it with another party, retain it. They are data in a catalog every methodology
imports (`Catalogs.TreatmentOptions`: `Avoid`, `Reduce`, `Share`, `Retain`), the same pattern as the
common risk scale. Every methodology of the examples decides with these directly. A methodology
whose standard prescribes other words may still define options of its own (`TreatmentOptions`),
each naming the common option it stands for (`common`, a reference; optional for an option that is
not a treatment); decisions then read `Tolerate (Retain)`. The register filters risks of all
methodologies by the common option: every retained risk, whatever its analysis calls it.

ISO 26262 has no treatment decision: a hazardous event's ASIL decides what has to be done, a safety
goal from ASIL A on (§5g). Its risks carry no `treatment`; the register and the report show the
goal that covers one instead (`Goal SG.Lock.NoUnintendedOpening`, filtered as `Reduce`), and a QM
risk shows none.

| Concept | Root | Features |
|---|---|---|
| `CommonTreatmentOptions` | singleton `common-treatment-options.yaml` | `options: CommonTreatmentOption[1..n]`, each `expectsPlannedControl: boolean` |
| `ITreatmentOption` | interface (`IArqnElement`) | what a decision names; implemented by `TreatmentOption` and `CommonTreatmentOption` |

**Bundling.** A risk event can stand for risks of other models, chosen by a rule instead of a list:
`bundles: [{from: SmartHome.Security, atLeast: CR.Medium}]` selects every risk of the smart home's security analysis at the common level Medium
or above. The selection is computed, so a new high risk in the analysis is bundled at once; the
editor shows it next to the event's likelihood (`bundles 4: R.BLE.Pairing (3), …`). The event's own
likelihood and damage stay the analyst's rating, with the bundled risks as its grounds.

## 5e. Operational events (decided 2026-11-09)

Not every scenario has an attacker: a load peak, a third-party service that does not answer, a
certificate that expires. Such **operational events** are risk events (§5d) of an analysis with its
methodology for risks without an attacker — `Methods.RiskManagement` in the examples, the same one
the project risks use: a likelihood scale that reads as probability or frequency (`L.Rare` …
`L.AlmostCertain`), impact classes for cost, schedule, quality, availability, performance and data
loss (a consequence rates the ones it touches), and a risk formula impact × likelihood — next to the
security analysis of the same architecture (§3a). Operational events and project risks differ in
their data only, not in their structure, so one methodology serves both. The `OE.` prefix keeps them
apart from project risk events (`RE.`); the concept is the same.

- `actsOn` names the components, channels or data the event hits (`OE.LockService.EveningPeak`
  acts on `LockService`), like a threat scenario's assets.
- A control makes an event less likely with `limitsLikelihood`, the counterpart of `limitsImpact`:
  each entry names an event and the level that remains with the control in place
  (`C.LockService.Autoscaling` leaves the evening peak `L.Unlikely`). Several controls on one event:
  the least likely level counts. The damage side works as for threats: a circuit breaker that keeps
  local rules running limits the impact of `DS.Automation.Stopped` with `limitsImpact`.
- Planned controls count only in the target results, on both sides, so the editor shows
  `L.Likely → L.Unlikely with planned controls` on the event and the risk's level now and later. A
  treatment option that `expectsPlannedControl` is satisfied by a planned control that limits the
  event or one of its consequences.
- The assistant proposes a risk for an event without one; the report table `RiskEvents` lists the
  events with what they act on, their consequences and their likelihood.

## 5f. Functional safety: ISO 26262 hazard analysis (decided 2026-11-09)

A safety analysis names the same architecture as the security analysis (§3a) and uses the
`Methods.ISO-26262` methodology. Almost all of the hazard analysis and risk assessment is methodology data:

- **Severity** S0–S3 is an impact class (`Severity`) on an impact scale `S0` … `S3`; consequences are
  rated with it like any other consequence.
- **Exposure** E0–E4 and **controllability** C0–C3 are likelihood factors. Their sum is mapped to a
  likelihood level (`EC2` … `EC7`) by the likelihood scale's minimum scores, exactly as attack
  potential is mapped to feasibility; E0 and C0 have a large negative value, so they always end in
  `EC0`.
- **The ASIL table** is a risk formula: the sum of the severity's value and the likelihood level's
  (E + C) with the bands ASIL D from 10, C from 9, B from 8, A from 7, otherwise QM. The risk levels
  are `ASIL.QM` … `ASIL.D` on the common levels Very low … Critical, so risks show `ASIL C (High)` and
  the register `4 High (ASIL C)`.

**Shipped and read-only (decided 2026-11-09).** Classes and ASIL table are fixed by the standard
(ISO 26262-3, hazard analysis and risk assessment); an organisation does not adapt them. So arqn
ships `Methods.ISO-26262` with the plugin: the header says `readOnly: true`, the model opens
read-only, and *New arqn Model* offers it also in a project that does not have it yet, copying it
in together with the common risk scale it uses (which stays the organisation's, editable). The
negative values and the `EC` levels are how the general mechanism expresses the table; nobody
maintains them. The editor shows the ASIL table in its usual form — severity by exposure and
controllability, S1–S3 × E1–E4 × C1–C3, with "S0, E0, C0 always give ASIL.QM" — for any methodology
whose likelihood comes from exactly two factors. ISO/SAE 21434 stays an editable template: its
risk value determination is the organisation's own, the standard only gives an example.

| Concept | Root folder | Implements | Features |
|---|---|---|---|
| `OperationalSituation` | `operational-situations` | `IArqnRoot` | `rating: FactorRating[0..n]` — the exposure of the situation |
| `HazardousEvent` | `hazardous-events` | `IArqnRoot`, `IThreat` | `situation → OperationalSituation`, `actsOn: AssetRef[0..n]`, `rating: FactorRating[0..n]` (controllability), `consequences: ConsequenceRef[1..n]` |

A hazardous event is a hazard in an operational situation. It is rated with its situation's factors
(exposure, rated once per situation and shared by every event in it) and its own (controllability);
an own level overrides the situation's. Its likelihood level and the highest severity of its
consequences give the risk's level, the ASIL. A **safety goal** is a core `Goal` that covers the
risks of hazardous events; the editor and the report show its level, the highest of its risks
(`SG.Lock.NoUnintendedOpening`: ASIL C). The assistant proposes a risk for every hazardous event
without one.

Two structurally specific concepts justify a language of their own (`arqn.iso26262`); everything
else is core and data, so another safety standard with a factor-based classification (a risk graph,
SIL tables) needs only a methodology model.

## 5g. Goals, claims and requirements (decided 2026-11-09)

Goals, claims and requirements stay generic core elements: a **goal** is the state a risk is
reduced to, refined by **requirements** that **controls** implement; a **claim** argues why a risk
may be shared or retained. One goal or claim may cover several risks. Which risks need one is not a
matter of the methodology's data but of the standard behind the language extension that defines the
risk's scenario, so the core stays free of it:

| Scenario | Standard | A risk needs |
|---|---|---|
| `ThreatScenario` (`arqn.iso21434`) | ISO/SAE 21434 | a **goal** when its decision stands for `Reduce`, a **claim** when it stands for `Share` or `Retain` (the common treatment option, §5d); nothing for `Avoid` |
| `HazardousEvent` (`arqn.iso26262`) | ISO 26262 | a **safety goal** when its level is above the methodology's lowest (an ASIL, not QM) |
| `RiskEvent` (`arqn.core`) | — | nothing: operational and project risks are treated through controls and decisions alone |

A missing goal or claim is a warning on the risk (`Retain needs a claim that argues for
R.Lock.Force`), shown in the editor, the results and the report, like a reduced risk without a
planned control. Requirements stay optional; a level for them (an ASIL inherited from the safety
goal, a cybersecurity assurance level) is left for later.

## 6. Methodology (`arqn.core`, lives in the methodology model)

From the examples:

| Concept | Root | Features |
|---|---|---|
| `ImpactClass` | `<name>` at the model's top; a methodology keeps all of them as documents of one file, `impact-classes.yaml` | `levels: ImpactLevel[1..n]` |
| `ImpactLevel` | (child, `IArqnElement`) | `rating → ImpactScaleLevel` |
| `ImpactScale` | singleton `impact-scale.yaml` | `levels: ImpactScaleLevel[1..n]` — overall impact (`Impact.Negligible` … `Impact.Severe`), ordered from lowest to highest. The `Impact.` prefix keeps the names apart from factor levels such as WoO `Moderate` (names are global, format §6). |
| `ImpactScaleLevel` | (child, `IArqnElement`) | — |
| `LikelihoodFactor` | `<name>` at the model's top; several share `likelihood-factors.yaml` | `levels: LikelihoodFactorLevel[1..n]` — a rated dimension whose level values the likelihood scale combines (ISO/SAE 21434: the attack potential factors; ISO 26262: exposure and controllability) |
| `LikelihoodFactorLevel` | (child, `IArqnElement`) | `value: integer` |
| `Roles` | singleton `roles.yaml` | `roles: Role[0..n]` |
| `Role` | (child, `IArqnElement`) | `requiredForClosing: boolean` |
| `TreatmentOptions` | singleton `treatment-options.yaml` | `options: TreatmentOption[1..n]` |
| `ComponentTypes` | singleton `component-types.yaml` | `types: ComponentType[1..n]` — the kinds of components (§3); lives in a catalog the architecture imports, not in the methodology (§3a) |
| `ComponentType` | (child, `IArqnElement`) | `layer: ComponentLayer` (enum `Infrastructure` / `Application`, omitted = infrastructure), `hosted: boolean` |
| `TreatmentOption` | (child, `ITreatmentOption`) | `common → CommonTreatmentOption` (optional), `expectsPlannedControl: boolean` — a risk decided this way needs a planned control on its path; only for a methodology with words of its own |

Further methodology data used by the computations:

| Concept | Root | Features | Purpose |
|---|---|---|---|
| `SecurityProperties` | singleton `security-properties.yaml` | `properties: SecurityProperty[1..n]` | `C`, `I`, `A` … referenced by `Concern.property` |
| `PropagationOperations` | singleton `propagation-operations.yaml` | `operations: PropagationOperation[1..n]` | `and`, `or` |
| `PropagationOperation` | (child) | `combine: Combination` (enum `AllOf` / `AnyOf`, **no default**, so the value is always written) | How feasibility propagates through the tree |
| `LikelihoodScale` | singleton `likelihood-scale.yaml` | `factors: LikelihoodFactorRef[0..n]`; `levels: LikelihoodLevel[1..n]`, each `minScore: integer` and `value: integer` (for a risk formula) | Attack potential → `High` / `Medium` / `Low` / `VeryLow`. `factors` is the order in which ratings show the factors (ISO/SAE 21434: `ET`, `SE`, `KoIC`, `WoO`, `Eq`); factors it does not list follow in file order. Every likelihood factor counts towards the attack potential, listed or not. |
| `RiskMatrix` | singleton `risk-matrix.yaml` | `rows: RiskMatrixRow[0..n]` (`IKeyed`: `impact → ImpactScaleLevel`, `levels: RiskMatrixCell[0..n]`); `RiskMatrixCell` (`IKeyed`: `likelihood → LikelihoodLevel`, `level → RiskLevel`) | Risk level, e.g. `R.BLE.Replay: RV.4`. One row per overall impact level, written `Impact.Major:` followed by `High: RV.4`, `Medium: RV.3`, …; the editor shows the table (§8a). Alternative: `RiskFormula` (§5d). |

## 7. Catalogs (`arqn.core`, imported models such as `Catalogs.STRIDE` or `Catalogs.ControlClasses`)

| Concept | Root folder | Features |
|---|---|---|
| `ThreatClass` | `threat-classes` | — (`Spoofing`, `InformationDisclosure`, …) |
| `ControlClass` | `control-classes` | `IFeasibilityRated`: `feasibility: FactorRating[0..n]` — the recommended effort to break a control of this class (`CC.ChallengeResponse`, `CC.RateLimit`, …) |

A catalog whose elements are rated with likelihood factors names the methodology in its header, like an
analysis model; a catalog of names only (`Catalogs.STRIDE`) needs none.

---

## 8. Iterations (`arqn.core`, inside `iterations/<I>/`)

| Concept | Root | Features |
|---|---|---|
| `Iteration` | singleton `iteration.yaml`, named by its folder | `title: string`, `model: string`, `closed: date`, `closedBy: string`, `tool: string`, `approvals: Approval[0..n]`, `corrections: Correction[0..n]` |
| `Approval` | (child) | `role → Role`, `by: string`, `date: date`, `comment: text` |
| `Correction` | (child) | `date: date`, `reason: text` |
| `IterationResults` | singleton `results.yaml` | one keyed list per element kind: `damageScenarios`, `attackSteps`, `threatScenarios`, `risks` |
| `…Result` | (child, `IKeyed`) | key `element → …`, frozen values (`impact`, `attackPotential`, `feasibility`, `level`) |

The model header (`arqn.yaml`: methodology, imports, languages, open iteration) is **not** a
concept. The persistence maps it to MPS model imports, used languages and model attributes.

---

## 8a. Files and editors

- **`ElementFile`** (root, alias *arqn file*, `INamedConcept`): one YAML file; its `elements`
  (`IFileElement`, which `IArqnRoot` and `ISingletonRoot` extend) are the file's documents. Element
  concepts are not rootable. The file root is never written; the persistence sets its name (file name)
  and virtual folder on load. Presentation: the element's name for a single named element, the file name without
  extension, with spaces for dashes, for a single element without a name (`likelihood scale`), otherwise `<file name>.yaml`
  (a file of several elements stays apart from the element it is named after).
- **Editors** are compact forms: a bold keyword (the concept alias), the shared `ElementHeader`
  component (name, title, description), then one labelled row per feature. Smart references show the
  target's name; keyed entries read inline (`ET Day`, `S S.Moderate`, `I of UnlockCommand`,
  `AS.BLE.Replay : ET HalfYear · …`); propagation reads `and( AS.BLE.Sniff, AS.BLE.Proximity )`;
  lists of structured entries (levels, approvals, results) put one entry per
  line. The risk matrix is a grid: one row per overall impact level, `High 4  Medium 3 …` across, with
  the rows aligned (`CellLayout_VerticalGrid`); since 2026-11-09 the editor shows the matrix as a
  table instead (`RiskMatrixView`): the likelihood levels as column heads, the highest impact on top,
  each cell the methodology's risk level, coloured by its place on the common scale from green to
  red, and a legend of where each level lies on the common scale. A risk formula shows the same
  table, computed. The cells themselves are
  edited in the Inspector, row by row as before. The likelihood scale lists its `factors` in one row. The `ElementFile` editor shows its elements one below the other, separated by a blank line.
- **Computed values** (§5a) appear in a `result` row (component `ComputedResult`) of attack steps
  (feasibility and attack potential), threat scenarios (feasibility), consequences (impact) and risks
  (level, feasibility × impact), with missing inputs listed. Attack steps and threat scenarios also show
  the `resulting rating` (factor levels after `and`/`or` and controls, in the order of the feasibility
  scale's `factors`, `ComputedRating`). Controls show their `break rating` (own levels and those
  from the class, naming the factors that come from the class, `ComputedBreakRating`) and the attack steps whose `mitigatedBy` names them (`mitigates`, `ComputedMitigates`): that link
  is stored in the step only, so the control shows it read-only. The editor cell asks the persistence
  plugin's calculator through a function the plugin publishes in the system properties
  (`arqn.editor.values`, `EditorValues`): language modules cannot see the plugin's classes, and the
  computation stays in one implementation. Results are cached per model and dropped on any change in the
  model or its imports. Without the plugin the row stays empty.
- **Rows that do not apply are hidden.** A row with a value is always shown; an empty row only where
  it can mean something. A control's attack rows (control class, feasibility, threatened by, break
  rating, mitigates) appear only where the methodology rates attacks (it has likelihood factors), so a
  control against an operational event shows its status, `limits impact` and `limits likelihood`;
  `limits likelihood` appears only where the analysis has risk events. A component's `runs on` row
  follows its type (§3). A component written in place in another one has neither a `part of` nor a
  `runs on` row: where it sits says both. The plugin decides through the same function (`show:<feature>`,
  `runsOnShown`); without it every row is shown.
- **Texts** — every property of the `text` datatype (Markdown, format §5.6): an element's
  description, a treatment's rationale, an approval's comment, a correction's reason — appear
  rendered in the form (`DescriptionView`, a read-only component in `ElementHeader` and the editors
  of `Treatment`, `Approval`, `Correction`): headings, lists, code and tables as Markdown, `[[Name]]`
  (or `[[Name.yaml]]`, format §5.6) as a link that opens the element (or file), an unresolved one in
  red; Cmd-click on a link in the description tab does the same. *Edit description* (Alt+Enter on an element) or *Edit rationale*
  / *comment* / *reason* (Alt+Enter on the treatment, approval or correction) opens the text in a
  Markdown editor tab with preview (`DescriptionEditor`, the platform's Markdown
  plugin); typing `[[` completes the element and file names of the model and its imports, and every change is written
  back to the element as an ordinary command shortly after typing stops. A `[[Name]]` in any text of an
  element that names nothing in the model or its imports is an error on the element
  (`Unresolved link: …`). Like the
  computed values, all three go through the plugin (`arqn.editor.actions`, `arqn.editor.values`), which publishes them before any arqn model loads.
- **Diagrams** (tool window *arqn Diagram*, `DiagramPanel`), read-only, drawn on request; a diagram
  stays until another one is drawn and is redrawn when the model changes. Diagrams are laid out once
  (`arqn.diagram.Scene`) and drawn in the window, as SVG (*Save SVG…*, reports) and as Mermaid text
  (*Copy Mermaid*).
  - *Draw attack tree* (Alt+Enter on a threat scenario, attack step or risk — a risk draws its
    scenario's tree): top-down, `and` / `or` nodes, steps with their refinement and mitigation trees,
    controls with the threats in their `threatenedBy`, fully expanded (cycles are errors, so the tree
    is finite; a node met again on its own path ends in a red *cycle* leaf). Each box shows
    feasibility and attack potential, `Medium (17)`, the value with planned controls where it differs
    (`→ VeryLow (27)`; a planned control itself shows `–` now), and a note — `step alone: High (5)`
    for a step's own rating, `breaking it: Low (23)` for a control; the tooltip lists the level per
    factor. Planned controls are dashed, missing elements red, and the path that decides the result
    (every child of an `and`, the easiest of an `or`) is highlighted. The values come from the same
    calculator (`Calculator.view`).
  - *Draw diagram* (Alt+Enter on a component, channel, data or function): the components, each data
    flow an arrow from source to target labelled with the data it transfers and its channel (senders
    left of receivers), data and functions listed below. On a system diagram it draws that diagram
    in its view (§3); there boxes can be dragged, a frame moves with its parts, and the positions are
    saved in `.layout/`.
  The triangle folds a subtree, a click opens the element; pinch on the trackpad, Cmd/Ctrl + mouse
  wheel and the buttons (−, +, *Fit*, *1:1*) zoom around the pointer.

## 9. Open design questions

**Q1 — Threat scenario → consequence.** *Decided:* `ThreatScenario.damages`, no damage link on
`Risk` (§5). The examples are updated.

**Q2 — Position of `description`.** *Decided:* directly after `title`, by the generic rule
"inherited features first". No extra serializer rule. `C.BLE.ChallengeResponse.yaml` is updated.

**Q3 — File name ≠ element name.** *Decided:* singleton roots (`ISingletonRoot`) declare a fixed file
name and have no `name:` in the file; an iteration is named by its folder. Format §2 and the
examples are updated (`roles.yaml`, `treatment-options.yaml`, `iteration.yaml`, `results.yaml`).

**Q4 — Overall impact.** *Decided:* the methodology defines an `ImpactScale`; each class level
references one scale level (`rating`), and a consequence's impact is the highest scale level of
its ratings. The examples now contain `impact-scale.yaml` and `rating:` on the `S` levels.

**Q5 — Control semantics.** *Decided:* a control acts on the attack side (an attack step's
`mitigatedBy` tree; first stored in the control as `mitigates`, moved to the step so that several
controls at one step can be combined with and/or) and on the
damage side (`limitsImpact`), and the two are separate features that never imply each other (§5).
`effect` and `ControlEffect` are removed; `dependsOn` is renamed `threatenedBy`.
*Revised 2026-11-08:* the effort to break a control moved from the step's tree entry into the
control (`feasibility`), with recommendations from a catalog of control classes; the keyed
`Mitigation` entry is removed, tree leaves are plain control names.
