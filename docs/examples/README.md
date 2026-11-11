# Examples

Hand-written files following [`../persistence-format.md`](../persistence-format.md). The analysed
system is **fictitious**: a smart home of a fictitious vendor — a door lock opened by a mobile app,
a hub with door and window sensors, and the vendor's cloud. All names, ratings and texts are
invented for illustration.

Models are grouped by the first part of their name, which is how MPS shows them: `Methods.` for
methodologies, `Catalogs.` for catalogs, and a product or platform with its analyses
(`SmartHome`, `SmartHome.Security`, …).

**The smart home**

| Model | What it is |
|---|---|
| [`SmartHome/`](SmartHome/) | the **architecture** of the smart home: components (each with a type: hardware, platform or software), channels, data, functions and system diagrams, without a methodology |
| [`SmartHome.Security/`](SmartHome.Security/) | the **security analysis** of `SmartHome` under ISO/SAE 21434 — a slice, not a complete analysis; some references point to elements outside the slice, e.g. `TS.Lock.KeyExtraction` |
| [`SmartHome.Safety/`](SmartHome.Safety/) | the **safety analysis** of `SmartHome` (`Methods.ISO-26262`): operational situations, hazardous events, ASILs and safety goals |
| [`SmartHome.Operations/`](SmartHome.Operations/) | the **operations analysis** of `SmartHome` (`Methods.RiskManagement`): operational events without an attacker — load peak, cloud outage, expiring certificate — and the controls against them |
| [`SmartHome.Delivery/`](SmartHome.Delivery/) | the **architecture of the project**: work packages and deliverables (`Launch` → `WP.Firmware` → `D.OneTimePin`), the release milestone, the development teams (instances of the template `DevelopmentTeam`) and the chip supplier, typed from `Catalogs.ProjectStructure` |
| [`SmartHome.Project/`](SmartHome.Project/) | the **project risks** of `SmartHome.Delivery` (`Methods.RiskManagement`): staffing, supply, delivery, and an enterprise risk that bundles the security analysis's high risks |

**The vendor's cloud** — a platform of its own, because every product of the vendor runs on it

| Model | What it is |
|---|---|
| [`VendorCloud/`](VendorCloud/) | the architecture of the vendor's cloud: one tree under the tenant, with the registry and the cluster, and in the cluster the device gateway and the update server, which run on it because they sit in it |
| [`VendorCloud.Security/`](VendorCloud.Security/) | a **template**: the analysis of the vendor's cloud with its own threats, controls and risks, imported by `SmartHome.Security` |

**Methodologies and catalogs**

| Model | What it is |
|---|---|
| [`Methods.ISO-SAE-21434/`](Methods.ISO-SAE-21434/) | cybersecurity: impact classes S/F/O/P, impact scale, likelihood factors ET/SE/KoIC/WoO/Eq with their attack-potential values, security properties, propagation operations, feasibility scale, the risk levels 1–5 (`RV.1` … `RV.5`) and an example risk matrix, roles; it decides with the common treatment options. Values follow ISO/SAE 21434 and ISO/IEC 18045; titles are paraphrased |
| [`Methods.ISO-26262/`](Methods.ISO-26262/) | functional safety: severity S0–S3, exposure E0–E4 and controllability C0–C3; the ASIL is a risk formula, the sum S + E + C, with the risk levels QM and ASIL A–D. ISO 26262 is written for road vehicles; the example uses it only to show the mechanics Shipped with arqn and read-only (`readOnly: true`): classes and table are fixed by the standard |
| [`Methods.RiskManagement/`](Methods.RiskManagement/) | general risk management for risks without an attacker — operational events and project risks: likelihood `L.Rare` … `L.AlmostCertain` (values 1–5, as probability or frequency), impact classes cost, schedule, quality, availability, performance, data loss (values 1–4), a risk formula impact × likelihood with three risk levels `RL.Low`, `RL.Medium`, `RL.High`, and roles; it decides with the common treatment options |
| [`Catalogs.CommonRiskScale/`](Catalogs.CommonRiskScale/) | the common risk scale `CR.VeryLow` … `CR.Critical`, imported by every methodology: each methodology places its own risk levels on it |
| [`Catalogs.TreatmentOptions/`](Catalogs.TreatmentOptions/) | the common treatment options Avoid, Reduce, Share, Retain, imported by every methodology; ISO/SAE 21434 and general risk management decide with them, ISO 26262 decides with safety goals instead |
| [`Catalogs.ComponentTypes/`](Catalogs.ComponentTypes/) | component types — Hardware, Platform, Software — imported by both architectures |
| [`Catalogs.ProjectStructure/`](Catalogs.ProjectStructure/) | the types of a project's parts — WorkPackage, Deliverable, Milestone, Team, Supplier — imported by `SmartHome.Delivery` |
| [`Catalogs.STRIDE/`](Catalogs.STRIDE/) | threat classes |
| [`Catalogs.ControlClasses/`](Catalogs.ControlClasses/) | control classes with recommended break ratings; `C.BLE.ChallengeResponse` takes its class's rating and overrides `Eq` |

## The smart home

**Architecture and analyses.** What is built and how its risks are assessed are separate models:
`SmartHome` describes the home and has no methodology; `SmartHome.Security` names it as its
`architecture` and analyses it under ISO/SAE 21434. A safety or operations analysis would name the
same architecture next to it. The security analysis treats the architecture's elements as its own:
its reports list the components, and the assistant proposes threats for them.

**Components** (`SmartHome/item/components/`, one folder per type and `types/` for the child
templates) form one tree under `Home`, the devices installed in the household's home. Each component
of its own file has a type; a part written in place has its template's or its parent's (the bolt
motor is hardware because the lock is), unless it says otherwise:

- **Hardware.** `Home` has the `SmartLock`, the `HomeHub`, the `DoorSensor` and the `WindowSensor`
  as parts (each in its own file, embedded by name). The lock has the `LockController` (which stores
  the `DeviceKey` and has the `LockBluetooth` chip) and the `BoltMotor` with its `BoltSensor`,
  written in place. The hub has the `MainBoard` with SoC, flash memory, Zigbee radio and Wi-Fi, and
  a `PowerSupply`. The household's `Phone` is outside the home.
- **Platform.** `HubLinux`, the hub's embedded Linux, runs on the SoC. The vendor's cloud tenant
  and cluster are platforms of the template.
- **Software.** The `MobileApp` runs on the phone; the `LockFirmware` directly on the lock
  controller; the `HubFirmware`, with the `RuleEngine` and the `UpdateAgent` as parts, on the hub's
  Linux; each sensor's firmware on its sensor; the `LockService` and the `HubService` on the
  template's `Cluster`.
- **Child templates.** `RadioChip` is the type of the three Zigbee radios, `BluetoothChip` of the
  lock's chip, `SensorFirmware` of both sensors' firmware (`item/components/types/`). The threat
  `TS.Radio.Jam` is written once for `RadioChip`.

**Data flows** are modelled between the software: unlock commands over BLE and over the internet
through the lock service, sensor events over Zigbee into the rule engine, messages and updates
between the hub and the template's `DeviceGateway`, rules from the app through the hub service.

**Diagrams** (`SmartHome/diagrams/`, part of the architecture):

- `SD.Home` — infrastructure view of the whole home: devices in frames, the phone and the cloud
  tenant outside, an Application box wherever software runs, connections labelled `BLE`, `Zigbee`,
  `Internet`.
- `SD.Home.Software` — the software in the home and its counterparts.
- `SD.Lock` — the lock alone (used by the pairing report).
- `SD.Backend` — the hub service with the app and the device gateway.

**Templates applied** (`SmartHome.Security/threat-scenarios/applied/`, `…/cloud/`). The services run on
the template's cluster; the item's data are instances of the template's generic data
(`RemoteUnlockRequest` and `AutomationRule` of `HTTPRequest`, `FirmwareUpdate` of `UpdatePackage`,
`HubMessage` of `DeviceMessage`). The assistant's proposals are partly decided:

- accepted, with the item's consequence and a risk: the manipulated image for both services,
  the forged rule request, the manipulated update, the jammed radio of the door sensor and of the
  hub (from the `RadioChip` type);
- rejected with a reason (`.assistant/decisions.yaml`): the tenant takeover for both services —
  assessed once in the template;
- still open: the forged remote unlock request, the forged message to the hub, the jammed window
  radio, and their risks.

**Reports** (`SmartHome.Security/reports/`): `RP.Pairing` covers pairing a foreign phone with the lock in detail;
`RP.Overview` puts the home's two diagrams, the component, threat and risk tables and the risk chart
together.

## Functional safety

`SmartHome.Safety` analyses the same architecture under `Methods.ISO-26262`. Operational situations
(`operational-situations/`) carry the exposure — a fire is rare (`E1`), the residents sleep every
night (`E4`); hazardous events (`hazardous-events/`) put a hazard into a situation and add the
controllability:

| Hazardous event | S + E + C | ASIL |
|---|---|---|
| `HE.Lock.StaysShut.Fire` — the lock does not open while the residents flee a fire | S3 + E1 + C3 = 7 | A |
| `HE.Lock.OpensUnintended.Night` — the lock opens by itself while the residents sleep | S2 + E4 + C3 = 9 | C |
| `HE.Bolt.Pinch` — the bolt pinches a finger | S1 + E3 + C2 = 6 | QM |

The safety goals (`goals/`) cover the two ASIL risks and show their ASIL; the QM risk is left to
quality management. The risks carry no treatment decision: ISO 26262 has none, the safety goal is
the treatment (the register shows it as `Goal SG.…`). The report `RP.Safety` shows the lock's diagram from the shared architecture,
the hazardous events, the risks with their ASIL and the goals.

## Operational events

`SmartHome.Operations` analyses the same architecture as the security analysis, under the
`Methods.RiskManagement` methodology, like the project risks. Its risk events (`risk-events/`, prefix `OE.`) have no attacker and act on
components and channels:

- `OE.LockService.EveningPeak` — the lock service is overloaded when residents come home
  (`L.Likely`). The planned autoscaling (`C.LockService.Autoscaling`) makes it unlikely:
  `limitsLikelihood: {OE.LockService.EveningPeak: L.Unlikely}`. The risk is `RL.High` now and
  `RL.Medium` with the planned control.
- `OE.Cloud.Unreachable` — the hub cannot reach the cloud. The circuit breaker in the hub
  (`C.Hub.CircuitBreaker`) keeps local rules running and limits stopped automation to a minor
  impact; the planned event queue (`C.Hub.EventQueue`) will limit lost events.
- `OE.LockService.CertificateExpired` — automatic renewal makes an expiry remote.

The report `RP.Operations` shows the software diagram of the shared architecture, the events, the
controls with what they limit, and the risks.

## The project risks

`SmartHome.Project` uses another methodology than the security analysis and imports it. Its item is
the project's structure, `SmartHome.Delivery`; its risk events are rated directly and name what they
hit: the only firmware security engineer leaves (`Team.Firmware`), too few developers to fix
findings (`WP.Firmware`), the radio chips arrive late (`Supplier.ChipVendor`, and the product's
`RadioChip`), the planned one-time PIN (`C.BLE.OneTimePin` of the analysis) is not ready for
certification (`D.OneTimePin`). `RE.KeyPersonLeaves` is a template on `DevelopmentTeam`: the
assistant proposes it for every team; `RE.Team.Cloud.KeyPersonLeaves` is the accepted proposal for
the cloud team. `RE.Cyber.Major`, a severe cyber attack on the products, **bundles** every
risk of `SmartHome.Security` at the common level Medium or above (`atLeast: CR.Medium`) — computed, so it follows the analysis. *arqn: Risk
Register…* on the project shows its own risks, those of the security, operations and safety
analyses and those of the cloud template on the common scale (an ASIL next to its level), each computed with its own methodology; the report `RP.ProjectRisks`
contains the same register.

## Iterations

Iterations belong to an analysis. The security analysis is in the open iteration **I2** (see
`SmartHome.Security/arqn.yaml`): the challenge-response
control exists, and `R.BLE.Replay` is retained as residual risk. I2 also adds pairing a foreign
phone (`TS.BLE.Pairing`): the attacker guesses the PIN or watches the owner enter it (`or`);
guessing has to get past a rate limit and the pairing button (`and`), watching only past the button,
so watching is the easier way and decides the risk (`R.BLE.Pairing`, level 3). The risk is to be
reduced by a planned one-time PIN (`C.BLE.OneTimePin`, `status: Planned`): the editor shows level 3
now and level 1 once the planned control is in place. I2 also adds the hub, its sensors and the
cloud services; I1 only knew the lock.

[`SmartHome.Security/iterations/I1/`](SmartHome.Security/iterations/I1/) is the closed iteration **I1** — a complete,
self-contained snapshot as the tool writes it on closing:

- `model/` — all element files as they were in I1: no control, no requirement, the replay attack
  step not mitigated, `R.BLE.Replay` decided as *Reduce*
- `methodology/` — copy of the methodology used
- `results.yaml` — frozen computed values (impact, feasibility, risk level)
- `iteration.yaml` — title, closing date, tool version and the approvals by both roles the
  methodology requires (see `Methods.ISO-SAE-21434/roles.yaml`)

- `imports/STRIDE/` — copy of the imported threat class catalog (I1 was closed before the
  architecture was a model of its own; a closing today would also copy the `SmartHome`
  architecture, `Catalogs.ControlClasses/`, the `VendorCloud.Security` template and what they import)

Switching to I1 in the editor shows this state, independent of git history.

## What a review diff looks like

Raising the operational impact of a consequence:

```diff
--- a/consequences/DS.Unlock.Unauthorized.yaml
+++ b/consequences/DS.Unlock.Unauthorized.yaml
@@ -6,6 +6,6 @@ concerns:
 impact:
   S: S.Moderate
   F: F.Major
-  O: O.Negligible
+  O: O.Moderate
   P: P.Moderate
```

Adding a control is a new file plus the attack step it protects, which names the control
(`mitigatedBy`, a tree when several controls combine). The control takes the effort to break it from
its class and states only the factors where it differs. Here the rate limit joins the pairing button
that already protected PIN guessing:

```diff
--- /dev/null
+++ b/controls/ble/C.BLE.RateLimit.yaml
@@ -0,0 +1,8 @@
+kind: Control
+name: C.BLE.RateLimit
+title: Lock blocks BLE pairing for 5 minutes after 3 failed attempts
+description: |
+  The block survives a restart of the lock. Trying all 10⁶ PINs at 3 per 5 minutes takes about three years, half of them on average still more than half a year, so `ET` is rated above the class's recommendation.
+controlClass: CC.RateLimit
+feasibility:
+  ET: MoreThanHalfYear
--- a/attack-steps/ble/AS.BLE.PinGuess.yaml
+++ b/attack-steps/ble/AS.BLE.PinGuess.yaml
@@ -11,3 +11,6 @@ feasibility:
   WoO: Easy
   Eq: Standard
-mitigatedBy: C.Lock.PairingButton
+mitigatedBy:
+  and:
+    - C.BLE.RateLimit
+    - C.Lock.PairingButton
```
