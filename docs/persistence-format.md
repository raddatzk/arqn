# arqn persistence format (draft v0)

arqn models are stored as a folder of small YAML files — as a rule one file per element (asset,
consequence, threat scenario, attack step, control, risk, goal, requirement, claim, iteration, …);
elements that belong together may share a file as separate YAML documents (§2).
The format is MPS's *actual* storage (custom `ModelFactory` + folder `DataSource`), not an export.

Design goal: **a reviewer reads a `git diff` and understands what changed in the analysis** —
without node IDs, concept indices, import aliases or tool state.

Worked examples (a fictitious smart door lock) live in [`examples/`](examples/).

---

## 1. Design principles

| Principle | In arqn files |
|---|---|
| Names, not internal identifiers | concept and role names as keys; references by element name; no node IDs (§4, §6) |
| One element, one file | every asset, scenario, attack step, control, risk, … is its own file (§2) |
| Only analysis content | diagram layout and assistant state live in separate folders (§9) |
| Text as text | descriptions and rationales are Markdown strings (§5.6) |
| Nothing derivable is stored | ratings and risk levels are computed (§8), except frozen iteration results (§10) |
| Stable output | canonical YAML subset: load + save without changes is byte-identical (§7) |

---

## 2. Folder layout

```
<model>/
  arqn.yaml                         model header (§3)
  item/
    components/<Name>.yaml
    channels/<Name>.yaml
    data/<Name>.yaml
    functions/<Name>.yaml
  consequences/<Name>.yaml
  threat-scenarios/<group>/<Name>.yaml
  attack-steps/<group>/<Name>.yaml
  controls/<group>/<Name>.yaml
  risks/<group>/<Name>.yaml
  risk-events/<group>/<Name>.yaml    project and enterprise risks, rated directly
  goals/<Name>.yaml
  requirements/<Name>.yaml
  claims/<Name>.yaml
  diagrams/<Name>.yaml              system diagrams (root component and view to draw)
  reports/<Name>.yaml               free reports: text, tables, diagrams, details (PDF)
  iterations/<Iteration>/            frozen snapshot of a closed iteration (§10)
  .layout/<Diagram>.yaml             not content (§9)
  .assistant/…                       not content (§9)
```

Rules:

- **The file is authoritative, not the folder.** Every file states its `kind`. The loader reads all
  `*.yaml` below the model folder recursively, except `arqn.yaml`, `iterations/` (closed
  iterations, §10), `.layout/` and `.assistant/`.
- **Default folder per kind** is declared by the language (each root concept names its folder);
  new elements are created there. Sub-folders below it are free and carry no semantics — they
  replace document chunks (e.g. all Bluetooth attack steps in `attack-steps/ble/`). Moving a file
  between sub-folders is a pure regrouping.
- **File name = element name** + `.yaml`. Renaming an element renames its file (git shows a rename).
  Names must therefore be valid file names; the language constrains them to `[A-Za-z0-9._-]+`.
- **Several elements in one file.** Elements that belong together (e.g. the steps of one attack
  tree, or a methodology's impact classes in `impact-classes.yaml`) may share a file, one YAML document per element, separated by `---` lines. Such a file keeps
  its name and its document order: renaming one of its elements does not rename the file, and the
  tool writes the elements back into it in the same order. A file is loaded completely or not at all.
  When only one element is left in it, the file follows that element's name again.
- **In the tool, a file is a root.** Every file is loaded as one root holding its elements (an
  `ElementFile`); the elements themselves are not roots. The file root never appears in the file, its
  editor shows only the elements, and the project view groups the files by their folders. The
  project view and editor tab name a file by its element (one element) or by its file name with
  `.yaml` (several). A file with several elements is renamed by renaming the file in the tool. A new
  element is created in a new file (*New → arqn file*) or added to an existing one.
- **Singletons** are the exception: a root concept that exists at most once per model declares a
  fixed file name instead of a folder (`roles.yaml`, `treatment-options.yaml`, `iteration.yaml`,
  `results.yaml`). A singleton file has no `name:`; nothing references it by name. An iteration is
  named by its folder (`iterations/I1/`).

---

## 3. Model header — `arqn.yaml`

```yaml
model: SmartHome.Security
id: 3f6c2d1e-8a4b-4c7d-9e2f-1a0b5c6d7e8f
methodology: Methods.ISO-SAE-21434  # model that defines categories, scales, matrices
architecture: SmartHome             # the architecture model this analysis analyses
languages:
  - arqn.core
  - arqn.iso21434
imports:
  - Catalogs.STRIDE                 # further models whose elements are referenced by name
iteration:                          # the open iteration the live model is working on (§10)
  name: I2
  title: Authenticated unlock commands
```

`id` is the stable MPS model ID. It is the only UUID in the whole model folder.

`readOnly: true` marks a model that is not edited: it opens read-only, like a closed iteration.
arqn ships the ISO 26262 methodology this way (language design §5f).

Model names may have dot-separated parts; the part before the last dot groups models in MPS
(`Methods.ISO-SAE-21434`, `Catalogs.STRIDE`, `SmartHome.Security` next to the architecture
`SmartHome`). The folder is named like the model.

`architecture` names the model that holds the items, components, channels and data this analysis
analyses (language design §3a). The architecture model has no methodology, so several analyses
with different methodologies can share it. Like the methodology, it is imported; unlike other
imports, its elements count as the analysis's own in tables, item diagrams and the assistant.

Imports are **transitive**: a model sees the models its imports import, so an item that imports a
template can also name the elements of the templates that one builds on. Each model lists only what it imports directly; an imported model is a sibling
folder.

---

## 4. Element file

```yaml
kind: Consequence
name: DS.Unlock.Unauthorized
title: Unauthorized person opens the door
…features in language declaration order…
```

- `kind` — short concept name. Concept names are unique across all arqn languages (enforced by a
  test in the language build); third-party extensions use a prefix. The file therefore never
  depends on which other languages happen to be loaded.
- `name` — the element's identity (§6).
- All further keys are **role names** of properties, references and children, in the order the
  concept declares them: inherited features first; then the concept's own **references, properties,
  children**, each group in declaration order. (MPS keeps properties and links in separate lists, so
  the groups cannot interleave.) Never alphabetical, never insertion order.
- Properties that `jetbrains.mps.lang.core` adds to every node (`shortDescription`, `alias`,
  `virtualPackage`) are never written; `name` comes from `INamedConcept`.

---

## 5. Mapping rules (generic, concept-independent)

The serializer knows nothing about TARA. It derives everything from the language structure, plus
two marker interfaces the language uses to opt into short forms. A new methodology extension is
therefore persisted correctly without touching the persistence code.

### 5.1 Properties

`role: value`. Values are always read as strings and converted by the property's MPS datatype —
YAML's implicit typing is never used (§7). Properties equal to their default are omitted.

### 5.2 References

`role: <name>` — the target's name, resolved by name (§6). Unset references are omitted.

### 5.3 Children

- 0..1 / 1 child → nested mapping under the role.
- 0..n children → sequence under the role, in model order (order is meaningful and preserved).
- Empty child lists and absent optional children are omitted.
- An entry still being edited keeps its place: a reference without a target is `""`, an entry
  without any content a bare `-` line. Such entries load back as they were; computations skip them.
- `kind:` is written on a child **only if** its concept differs from the link's declared target
  concept *and* the short forms below cannot identify it unambiguously.

### 5.4 Short form: smart references → scalar

A concept that consists of exactly one reference and nothing else (MPS "smart reference", e.g.
`RiskRef`, `RequirementRef`) is written as the target name only:

```yaml
risks:
  - R.BLE.Replay
  - R.BLE.Relay
```

instead of `- target: R.BLE.Replay`.

### 5.5 Short form: keyed concepts → mapping entry

A concept implementing `IKeyed` designates one reference as its key. It is written as
`<key name>: <rest>`; if the rest is a single feature, that feature is inlined. A list of keyed
children becomes a YAML mapping (falls back to a list of single-entry mappings if two children
share a key).

| Concept | Key | Written as |
|---|---|---|
| impact rating (class → level) | `S` | `S: S.Moderate` |
| likelihood factor assignment (factor → level) | `ET` | `ET: Day` |
| propagation operation (operation → arguments) | `and` | `and: [AS.A, AS.B]` (block style) |

Combined with 5.4 this gives readable attack trees:

```yaml
refinedBy:
  or:
    - AS.BLE.Replay
    - and:
        - AS.BLE.Sniff
        - AS.BLE.Proximity
```

A child is identified by shape: a scalar is the link's smart-reference concept, a mapping whose
single key resolves to an operation is the keyed operation concept. If the language does not make
the shape unambiguous for a link, the serializer writes `kind:` there — decided per link by the
language, never per value.

**Plain mapping under an abstract role.** Where all concepts that fit a role but one are smart
references or keyed, a mapping without `kind:` is that one concept. A component's `parts` are
components written in place (mappings) or names of components with their own file (scalars):

```yaml
parts:
  - LockController
  - name: BoltMotor
    title: Motor that moves the bolt
```

### 5.6 Text

- Short strings (names, titles) → plain or quoted scalar (§7).
- Properties of the language's `text` datatype (descriptions, rationales) → **always** a literal
  block scalar `|` (or `|-` without trailing newline), even when single-line. A text that gains a
  colon or a second line therefore never switches representation. No folding, no re-wrapping: a
  one-word edit is a one-line diff.
- Texts (descriptions, rationales, comments, reasons) are **Markdown strings**, not structured text
  nodes. References inside text use
  `[[Name]]` for an element; `[[Name.yaml]]` links the element file of that name (useful for a file
  of several elements; a file of one element is named like it, so the suffix tells the two apart).
  Both look in the model and its imports, the model's own files first. The editor renders them as
  links, the checker reports unresolved ones. Prefer element links: a file is storage, and
  regrouping elements renames or removes it (§2).

### 5.7 Language guideline

The format is only as readable as the language structure behind it. arqn languages therefore
prefer enumeration properties or references over feature-less marker children (a marker child such
as "required for closing" becomes `requiredForClosing: true`), keep wrapper concepts to smart references,
and use `IKeyed` wherever a list is really a map.

---

## 6. Identity and references

- Every referenceable concept implements `INamedConcept`. Names are **globally unique across the
  model and its imports** (methodology, catalogs, templates, also those imported indirectly): a name means exactly one thing. The checker
  reports a clash as an error; the fix is a rename. Prefixes such as `DS.`, `TS.`, `AS.` keep clashes
  rare.
- A reference is therefore just the name — `Spoofing` from the threat catalog or `S.Moderate` from
  the methodology need no model prefix — and `[[Name]]` links in Markdown text (§5.6) resolve the
  same way, although they have no target concept.
- Scope is per model: a snapshot (§10) is its own model, so the same names exist again there without
  clashing.
- Unnamed nodes cannot be reference targets.
- **Node IDs never appear in files.** On load, each node gets a deterministic ID derived from
  model ID + root name + role/index path. IDs are stable across loads as long as nothing is renamed.
- Rename = MPS rename refactoring: references are updated in memory, all referencing files are
  re-written with the new name. The diff shows every place that mentions the element — which is
  exactly what a reviewer needs to see.
- Consequence: models in MPS's default XML persistence should not reference into arqn models (their
  stored node IDs would break on rename). Everything belonging to an analysis lives in arqn format.

---

## 7. Canonical YAML subset

Reader: YAML 1.2 (`snakeyaml-engine`), accepts any valid YAML (hand edits are fine). Writer always
emits exactly this subset, so load + save without changes is byte-identical:

- UTF-8, LF line endings, final newline, 2-space indentation, sequences indented under their key.
- Block style only. No flow collections, anchors, aliases, tags or comments. (Comments are not
  preserved — use `rationale`/`description` features.)
- A file with several elements (§2) writes one document per element, separated by a line `---`;
  there is no `---` before the first document and no `...` end marker.
- Keys in declaration order (§4).
- Values of boolean, integer and date properties are written plain (`true`, `17`, `2026-09-15`).
- String values are written **plain** only if they are unambiguous strings for *both* YAML 1.2 and
  1.1 readers: no leading/trailing space, no leading indicator character (`-?:,[]{}#&*!|>'"%@` and
  backtick), no `: ` or ` #` inside, and not one of `true/false/yes/no/on/off/y/n/null/~` (any case)
  or anything number-like. Otherwise **double-quoted** with minimal escaping.
- No line length limit; long lines are never wrapped.

---

## 8. What is never persisted

Everything derivable is computed in MPS and shown in the editor, never written:

- attack feasibility ratings, impact ratings, risk levels, colors
- derived lists (e.g. "compromised assets" of a threat scenario)
- timestamps, "last updated", editor/UI state

Git already records who changed what when. The only exception is the frozen results of a closed
iteration (§10): what was assessed and signed off must stay visible even if calculation or
methodology change later.

---

## 9. Non-content state

- **Diagram layout** → `.layout/<Diagram>.yaml`, same canonical YAML, element positions keyed by
  element name (`positions: {LockController: {x: 40, y: 60}}`); a box not listed is placed
  automatically. Versioned, but marked in `.gitattributes` (`-diff linguist-generated`) so reviews
  skip it.
- **Assistant state** → `.assistant/decisions.yaml`, same treatment: the proposals rejected with
  their reasons, keyed by the proposal (`threat:<template threat>@<element>`, `risk:<threat>`).
  An accepted proposal is an ordinary element and needs no state.

  ```yaml
  rejected:
    - proposal: threat:TS.Tenant.Takeover@LockService
      reason: Assessed once for all services of the vendor in R.Tenant.Takeover of the cloud account.
  ```
- Neither may contain analysis content; deleting them loses layout/suggestions, never analysis.

---

## 10. Risk iterations

Iterations are about the **risk assessment over time**, visible in the tool itself — independent of
git history. In the editor the user switches between iterations and sees, for each one, every risk
with its treatment, damage and threat scenarios, attack trees, controls and ratings exactly as they
were when the iteration was closed.

### 10.1 Live model = the open iteration

The element files described so far are the **open** iteration, named in `arqn.yaml` (§3). A risk
carries only its current treatment:

```yaml
kind: Risk
name: R.BLE.Replay
scenario: TS.BLE.Replay
treatment:
  decision: Retain
  rationale: |-
    Residual risk after [[C.BLE.ChallengeResponse]] is acceptable.
```

There is no per-iteration bookkeeping in element files: no `since:` on controls, no treatment
history on risks. The history lives in the snapshots.

### 10.2 Closing an iteration creates a snapshot

Closing copies the complete state into `iterations/<Iteration>/` and opens the next iteration in the
live model:

```
iterations/I1/
  iteration.yaml          title, closing date, tool version, approvals (§10.4), corrections
  results.yaml            all computed values, frozen
  model/…                 complete copy of all element files (same layout as §2)
  methodology/…           copy of the methodology model used
  imports/<Model>/…       copy of every further imported model (catalogs, templates of every level)
```

- **Self-contained.** A snapshot needs nothing outside its folder — neither git history nor the
  current methodology. Changing the risk matrix later does not alter a closed iteration.
- **Frozen results.** `results.yaml` holds every computed value keyed by element name: attack
  potential and feasibility per attack step and threat scenario, impact per consequence,
  feasibility, impact and risk level per risk — the current values, without planned controls. The
  editor shows these frozen values for a closed iteration; the checker only warns if recomputing them with the current tool would differ.
- **Same format.** Snapshot files are ordinary arqn files; the same persistence loads them.
- **In the background.** A snapshot is not a model of the project: the risk overview reads it from
  its files. While a closed iteration is selected there, it is loaded as a read-only model
  (`<Model>@<Iteration>`), so its elements open in the editor and its attack trees and system
  diagrams draw as they were; selecting another iteration unloads it again. References inside a
  snapshot resolve within the snapshot.
- **Comparable.** Elements are matched across iterations by name, so the tool can show e.g. the risk
  level history of `R.BLE.Replay` over I1 → I2 → I3, or which controls were added between two
  iterations. A rename appears as "removed + added" across iterations.

**In the tool: the risk overview.** The tool window *arqn Risks* lists every risk of an analysis
with its scenario, likelihood × impact, level now and with planned controls, decision, rationale,
the goals and claims that cover it, and its warnings. An iteration selector switches between the
open iteration — where decision and rationale are edited right in the table — and the closed ones,
shown as frozen; *Close Iteration…* closes the open one. *Compare with* another iteration marks
each risk's change (new, removed, level 4 → 3, Retain → Reduce) and lists under *Changes* what
changed in the item (components, channels, data, functions) and in the analysis (threats,
controls, consequences, goals, …), each with the fields that differ and the risks it affects (their
scenario acts on the element or has a consequence that concerns it). The item is part of every
snapshot, as an import (`imports/<architecture>/`), so a closed iteration also shows the item it
analysed. A double click opens the element, in a closed iteration in its snapshot.

*Take Over from I1* on a change brings the element back into the open iteration as it was in the
older one: a changed element gets its old content (it stays the same node, so references to it
stay), a removed one is created again in the model it came from — the analysis or the architecture.
It is an ordinary, undoable change of the open iteration; a part written in place is taken over
with the element it belongs to. Resetting a whole iteration is left to version control: the
architecture is shared by several analyses, so it would change them too.

### 10.3 Correcting a closed iteration

Any closed iteration — not only the latest — can be corrected. Read-only is a guard against
accidental edits, not a security boundary: the files are plain YAML and can always be edited
directly.

- **In the tool:** the snapshot's files are corrected (an element opens as its file from the risk
  overview); the overview then says that the files no longer give the frozen results, and *Record
  Correction…* asks for the reason, recomputes `results.yaml` with the snapshot's *own* methodology
  copy and appends an entry to `iteration.yaml`:

  ```yaml
  corrections:
    - date: 2026-10-02
      reason: |-
        Impact of DS.Unlock.Unauthorized was rated with the wrong financial level.
  ```

- **Compared:** only the risks' feasibility, impact and level count as frozen results; a risk whose
  scenario is not in the snapshot (a partial snapshot) cannot be recomputed and is not compared.
- A correction stays in its snapshot. Later iterations and the live model are separate copies; the
  tool points out where the corrected element also exists, so the fix can be carried over
  deliberately.

### 10.4 Approval

`iteration.yaml` records who closed the iteration and who approved it in which role:

```yaml
kind: Iteration
title: Initial risk without controls
model: SmartHome.Security
closed: 2026-09-15
closedBy: Alex Example
tool: arqn 0.1.0
approvals:
  - role: CybersecurityManager
    by: Alex Example
    date: 2026-09-15
  - role: ProjectManager
    by: Sam Sample
    date: 2026-09-17
    comment: |-
      Residual risks discussed in the project board.
```

- **Roles are methodology data** (`kind: Roles` in the methodology model), each with
  `requiredForClosing: true|false`. Organizations configure their own roles; nothing is hard-coded.
  A snapshot checks its approvals against its *own* methodology copy.
- **Approvals may follow the closing.** Adding an approval to a closed iteration is not a
  correction — sign-off often happens days later.
- **Approval status is computed, never stored:** *approved* when every required role has a valid
  approval, otherwise *pending*. The editor shows it next to each iteration.
- **Corrections invalidate approvals.** An approval is valid only if it is dated on or after the
  latest entry in `corrections` (§10.3). After a correction the tool shows *re-approval needed*;
  the old approvals stay in the file as history.
- An approval is a record, not a cryptographic signature (decision 7, §12).
- **In the tool:** the risk overview shows a closed iteration's status (approved, approval pending:
  roles, re-approval needed) and records an approval with *Approve…* (role, by, comment, today's date).

### 10.5 In git

Closing an iteration adds a whole folder of copies, identical to the live files at that moment. It
is marked as generated so code-review tools collapse it by default:

```
iterations/** linguist-generated
```

Deliberately **not** `-diff`: corrections to a snapshot (§10.3) must remain visible as normal text
diffs. The review-relevant change of a closing commit is the new `iteration` entry in `arqn.yaml`.

---

## 11. Methodology independence

The core language contains no ISO 21434 vocabulary. What 21434 defines comes from two places:

- **Data** (the methodology model): impact classes and levels (S/F/O/P), likelihood factors and levels
  (ET, SE, KoIC, WoO, Eq), risk matrix, treatment options, propagation operations (`and`, `or`),
  approval roles.
  In files these are just names (`S: S.Moderate`, `ET: Day`, `decision: Reduce`). Another
  methodology = another methodology model, no code change.
- **Language extension** (e.g. `arqn.iso21434`): structurally different elements such as
  `ThreatScenario` and `AttackStep`. They implement core interfaces (`IThreat`, `IFeasibilityRated`,
  …), so risks, goals, claims, iterations and the persistence work unchanged.

---

## 12. Decisions

| # | Question | Decision |
|---|---|---|
| 1 | Name uniqueness | Globally unique across model + imports (§6). Needed for `[[Name]]` text links. |
| 2 | Snapshots in the repo | Yes: complete, self-contained snapshot per closed iteration (§10). |
| 3 | Methodology model format | arqn format as well — methodology changes affect every rating and must be reviewable. |
| 4 | MPS-aware merge | Not in v1. Git line merge on readable YAML; the model checker catches dangling references and name clashes after a merge (later also headless in CI). |
| 5 | Correcting closed iterations | Allowed for every closed iteration, in the tool or by hand; corrections are recorded in `iteration.yaml` (§10.3). |
| 6 | Approval of iterations | Recorded in `iteration.yaml` with person, role and date; roles and required roles are methodology data; corrections invalidate earlier approvals (§10.4). |
| 7 | Signed approvals | Not in v1. Approvals are records without cryptographic signature; can be added later without changing the format of existing entries. |

## 13. Open questions

None at the moment.
