# Roadmap

What arqn is to support beyond the current state, decided 2026-11-08. Each entry says what it is
for and how it fits the existing design; details go into [`language-design.md`](language-design.md)
and [`persistence-format.md`](persistence-format.md) when an entry is built.

## Done

### Own risk levels, common risk scale, risk formulas (2026-11-09)

Every methodology has its own risk levels, each placed on the common risk scale by reference; the
common scale is a catalog. A methodology computes risk levels with a risk matrix or with a risk
formula (impact × likelihood, a sum, a maximum, then bands). *Create Risk Levels…* proposes levels;
a methodology with two sets of levels, or with both a matrix and a formula, is an error. Design:
language design §5d.

### Goals and claims where the standards ask for them (2026-11-09)

Risks of threat scenarios need a goal when reduced and a claim when shared or retained; risks of
hazardous events with an ASIL need a safety goal; risk events need neither. Missing ones are
warnings. Design: language design §5g.

### Risk overview with iterations (2026-11-09)

The tool window *arqn Risks* lists the risks of an analysis with their treatment, edited in place
in the open iteration; it switches between iterations, closes the open one, and compares two
iterations: changed risks and what changed in the item and the analysis, with the risks affected.
Design: format spec §10.

### Command line for reports, diagrams and attack trees (2026-11-09)

`arqn report|diagram|tree|all <model folder>` builds the HTML report (PDF through a headless
Chrome), the system diagrams and the attack trees from the YAML files, without MPS, for CI.
Design: persistence implementation §7.

### Project structure as the item of project risks (2026-11-09)

A project analysis names an architecture of the project's parts — work packages, deliverables,
milestones, teams, suppliers — typed from a catalog; risk events act on them, and the assistant
proposes template risk events for every instance. Design: language design §3a, §5c.

### Common treatment options (2026-11-09)

The general treatment options Avoid, Reduce, Share, Retain are a catalog; a methodology decides with
them (or maps words of its own onto them), and the register filters by them. ISO 26262 decides with
safety goals instead of a treatment. Design: language design §5d.

### ISO 26262 shipped read-only (2026-11-09)

The ISO 26262 methodology is fixed by the standard, so the plugin ships it read-only and offers it
for new models; its editor shows the ASIL table in the standard's form. Design: language design §5f.

### One methodology for operational and project risks (2026-11-09)

Operational events and project risks differ in their data only: `Methods.RiskManagement` has the
impact classes of both, one likelihood scale and a risk formula; `Methods.Operations` and
`Methods.ProjectRisk` are gone. Design: language design §5e.

### Example layout (2026-11-09)

Models are grouped by name: `Methods.` for methodologies, `Catalogs.` for catalogs, a product or a
platform with its analyses (`SmartHome`, `SmartHome.Security`, `.Safety`, `.Operations`,
`.Project`). Component types are inherited down the component tree; a component without one is a
warning.

### Functional safety: ISO 26262 hazard analysis (2026-11-09)

A safety analysis of the same architecture: operational situations rated with exposure, hazardous
events with controllability and consequences rated with severity; the ASIL table is the risk matrix,
and the methodology names its levels (QM, ASIL A–D) next to the common scale. Safety goals show the
highest ASIL of their risks. *New arqn Model* asks for the methodology and the architecture.
Design: language design §5f.

### Operational events (2026-11-09)

Scenarios without an attacker — load peaks, unreachable third-party services, expiring certificates
— are risk events that act on the architecture, rated with an operations methodology. Controls make
them less likely (`limitsLikelihood`) or limit their consequences (`limitsImpact`); planned controls
show as the target. Design: language design §5e.

### Architecture separate from its analyses (2026-11-09)

Items, components, channels, data, functions and system diagrams live in an architecture model
without a methodology; each analysis of it (security, and later safety, operations or project
risks) is a model of its own that names the architecture in its header and treats its elements as
its own. Component types come from a catalog the architecture imports. Design: language design §3a.

### Free-form reports (2026-11-08)

A report is a document of blocks in any order: Markdown text, a table of contents, tables of
elements, a risk distribution chart, system diagrams, attack trees and element details. Several
reports per model. Exported as PDF and HTML. Design: language design §5b.

### System diagrams, component trees, hardware, platform and software (2026-11-09)

A system diagram names a root component and a view. Components list their parts directly (written in
place or embedded from their own file); a component type can be the template of several parts
(`instanceOf`). Every component is hardware, platform (infrastructure such as a cloud cluster or an
embedded OS) or software; software and platforms run on (`runsOn`) something. The infrastructure
view shows hardware and platforms, an Application box wherever software runs, and connections by
channel; the software view shows the software and its data flows. Boxes can be moved; positions
live in `.layout/`. Design: language design §3.

### Several methodologies, risk events, risk register (2026-11-09)

One methodology per model and several models per project: a TARA next to project risks. Risk events are rated directly with a likelihood level. A risk register
lists the risks of a model and the analyses it imports on a common level scale 1–5, with filters;
a risk event can bundle the risks of another model dynamically by level. Design: language design
§5d.

### Templates and the template assistant (2026-11-09)

A template is a model of a shared platform with its own analysis, imported by every item that runs
on it; templates can build on templates. Item elements are tied to it by `runsOn`, `partOf` and
`instanceOf`; the assistant proposes the template threats that follow (as threat scenarios
`basedOn` them) and missing risks, and the analyst accepts or rejects each with a reason. Closing an
iteration freezes every template level. Design: language design §5c.

## Next

- **Threat catalogue with ratings.** A threat class recommends a rating per factor; an attack step of
  that class takes it and overrides single factors with a reason (as controls do with control
  classes).
- **Assumptions.** Statements about the environment that cap feasibility or impact or rule out an
  attack path, with a reason; they are listed and reported like other elements.
- **Assistants.**
  - assets × security properties → proposed consequences,
  - threat classes (e.g. STRIDE) per asset → proposed threat scenarios,
  - ~~one risk per threat scenario~~ (done),
  - goals for reduced risks, claims for retained or shared risks,
  - ~~template threats for elements linked to a template~~ (done, language design §5c).
  Each proposal is accepted (it becomes an element) or rejected with a reason.
- **Control sets.** Named sets of controls, to compare risks with different sets of measures; the
  current planned / implemented split is the special case of two sets.
- **Security concept checks.** A goal covers only reduced risks, a claim only retained or shared
  ones; a requirement is technical (refers to controls) or operational (refers to assumptions).
- **Function assignment.** A matrix of functions × system elements.
- **Technologies.** Tags on system elements, threat classes and control classes, used by the
  assistants to propose fitting threats and controls.
- **Exchange.** Export of tables to spreadsheets; import and export in the open openXSAM format, so
  existing analyses can be brought in.

## Later

- Trust zones and computed trust boundaries on data flows.
- Impact per stakeholder.
- Interaction sequences that create channels, data flows and data.
