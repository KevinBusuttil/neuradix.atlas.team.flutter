# Atlas Team acceptance baseline and M3/M4 task register

Updated **2 January 2027**. **M3 Team RC is in progress. M4 Team 1.0 is incomplete.**
There are exactly **two active delivery milestones**. Tasks and evidence reviews
inside them are not additional milestones. Dedicated Solo delivery remains deferred.

This is the canonical task/status/evidence record required by the
[Team delivery plan](../../team/TEAM_FIRST_DELIVERY_PLAN.md). It supersedes any
impression that historical M3 authority checkmarks completed the revised ERP scope.
The original multi-user foundation, the Core/Hub consolidation, the first modern
dashboard and acceptance of the full commercial application are distinct results.

## Start here

- [Migration handoffs and evidence](#migration-evidence) · Start #34 across all five streams. Submit 25 February for the 26 February assessment.

- [Mandatory support, field service and maintenance](#service-evidence) · [60 checks](../../specification/service/SERVICE_ACCEPTANCE.csv) · [24 effects](../../specification/service/SERVICE_EFFECTS.csv) · [Five streams](../../specification/service/SERVICE_WORKSTREAMS.csv)

- [Mandatory CRM](#crm-evidence) · [60 checks](../../specification/crm/CRM_ACCEPTANCE.csv) · [20 effects](../../specification/crm/CRM_EFFECTS.csv) · [Five streams](../../specification/crm/CRM_WORKSTREAMS.csv)

- [Mandatory HR and payroll](#hr-evidence) · [60 checks](../../specification/hr/HR_ACCEPTANCE.csv) · [32 posting decisions](../../specification/hr/HR_POSTING.csv) · [Five streams](../../specification/hr/HR_WORKSTREAMS.csv)

- [Required REST API and MCP server](#rest-mcp-evidence) · [24 checks](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Existing tasks](../../specification/integrations/REST_MCP_WORKSTREAMS.csv)

- [Required POS and retail management](#retail-evidence) · [60 checks](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Five workstreams](../../specification/retail/RETAIL_WORKSTREAMS.csv)

- [Required project management and costing](#project-evidence) · [60 checks](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Five workstreams](../../specification/projects/PROJECT_WORKSTREAMS.csv)

- [Required fixed asset management](#asset-evidence) · [60 checks](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Five workstreams](../../specification/assets/ASSET_WORKSTREAMS.csv)

- [Required manufacturing and production planning](#production-evidence) · [60 checks](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Five workstreams](../../specification/production/PRODUCTION_WORKSTREAMS.csv)

- [Independent engineering, Inventory Profiles and historical import](#independent-evidence) · Mandatory M3 and M4 decisions.

- [Five parallel workstreams and integration calendar](../../team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams) · M3 RC by 31 March and M4 Team 1.0 readiness targeted for **17 May 2027**.

- [M3 Team RC coordination and checklist](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)
- [M4 Team 1.0 coordination and checklist](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)
- [M3 task register](#m3-task-register) · [M4 task register](#m4-task-register)
- [Mandatory M3 sales and purchasing completeness](#trading-evidence) · [60 procedures](../../specification/trading/TRADING_ACCEPTANCE.csv) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv)

- [Mandatory M3 Atlas Studio](#studio-evidence) · [Prototype and mockups](../../specification/ATLAS_STUDIO.md#design) · [STU01–STU15](../../specification/ATLAS_STUDIO.md#acceptance)

- [Mandatory M3 stock and warehouse completeness](#stock-evidence) · [52 procedures](../../specification/stock/STOCK_ACCEPTANCE.csv) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv)

- [Mandatory M3 Rust and Flutter framework](#extension-evidence) · [Contract and worked cases](../../specification/EXTENSION_FRAMEWORK.md#acceptance)

- [Mandatory M3 financial completeness](#finance-evidence) · [40 checks](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)
- [Actual evidence ledger](#evidence-ledger) · [Screen ownership](#screen-ownership)

The 47 execution issues are centralised in the Team app repository, including
backend-owned work. Solo mirrors this document; the backend links here. Do not
duplicate the backlog across repositories. The two coordination issues represent
the existing M3/M4 delivery milestones; GitHub's native Milestone field is separate
administrative metadata. At publication, native milestone records are not created:
the available connector cannot manage them and browser creation needs sign-in.
All tasks are already grouped by M3/M4 in IDs, titles and the two checklists.

<a id="service-evidence"></a>

## Specification 1.22 · Complete support, field service and maintenance in M3

**Status · Partial implementation, pending application qualification.** F22 extends BP10 with J19, G21, A31 and REP36–38. Standard service and SCR-O10 are mandatory in the paired product. Retain authorised company activation, working support without dispatch, native Flutter and Rust/PostgreSQL. All earlier requirements and migration-first handoffs remain.

[Core service](../../specification/CORE_SERVICE.md) · [Flutter](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#service-workflows) · [Technical authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#service-authority) · [Worked examples](../../specification/WORKED_ACCEPTANCE_CASES.md#service-run) · [Findings and procedures](../../specification/service/README.md) · [Delivery](../../team/TEAM_FIRST_DELIVERY_PLAN.md#service-delivery) · [Pilot](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#service-pilot)

| Gate | Required observations | Result |
| --- | --- | --- |
| #6–9, #11–28, #30–36 | Commit profiles, calendars, assignments, entitlements, performance budgets and expectations. Rehearse imported open work without duplicating goods or charges. Submit evidence or named gaps on 25 February for 26 February assessment. | Pending |
| M3 #37 · 24 March | SV01–56 and SE01–24. Resolve SF01–28 including all 12 conflicts. Prove two independent profiles, a support-only company, fresh and imported books and the three-company group. Include PostgreSQL races, native screens, actual integrations, recovery and independent reconciliation. | Pending |
| M3 #38 · 26 March | SV57 on the identical pair. Two actual users and two physical devices race a slot and final part, interrupt a signed visit, revoke and retry. Require authorised proof, issue and charge once. No missing core scope at the 31 March RC. | Pending |
| M4 #39, #41–44 | SV58 before entry. Operate live channels, monitor failures and reconcile restore and suppression. | Pending |
| M4 #45 with #41 and #44 | SV59 through the four-week three-company pilot and actual April close. Reconcile service to permissions, stock, labour and books. | Pending |
| M4 #46–49 with #43–44 | SV60 on the signed pair. Requalify fixes, both timed isolated cutovers, upgrade, rollback, privacy, HI08, IE04 and support readiness. | Pending |

The 42 mapped tasks cover 32 M3 and ten M4 assignments. #3–5 remain closed. #29 and #40 retain existing scope. Keep two coordination issues and 47 tasks, five streams and the manual CI budget. Capture exact paired revisions, configured pin, policy, permissions, effective and known-at cutoffs, independent expectations, actual results, differences, reviewer and sanitised evidence in the owning issue. A missing proof, duplicate effect, unsafe disclosure or unexplained difference blocks the decision.

<a id="crm-evidence"></a>

## Specification 1.21 · Complete CRM is mandatory in M3

**Status · Partial implementation, pending application qualification.** F04 extends BP01 and J02 to include the full operating day and REP33–35. Existing trading evidence remains mandatory. This decision adds work within the existing tasks, retains migration priority, native Flutter and the Rust/PostgreSQL authority, and keeps five streams and manual CI.

[Core CRM](../../specification/CORE_CRM.md#gates) · [Flutter](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows) · [Technical authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#crm-authority) · [Worked examples](../../specification/WORKED_ACCEPTANCE_CASES.md#crm-run) · [28 findings](../../specification/crm/CRM_FINDINGS.csv) · [59 outcomes](../../specification/crm/CRM_COVERAGE.csv) · [Delivery](../../team/TEAM_FIRST_DELIVERY_PLAN.md#crm-delivery) · [Operating pilot](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#crm-pilot)

| Gate | Required observations | Result |
| --- | --- | --- |
| #6–9, #11, #19, #26, #31, #33–35 | Agree the synthetic profiles, exact decision and evidence policies, reviewer and performance budgets. Deliver one safe qualified handover, scoped visibility, accepted-only order and history replay. Submit results or named gaps 25 February for assessment 26 February. | Pending |
| M3 #37 · 24 March | CR01–56, CE01–20, CF01–28 and each of the 24 CRM and 35 connected selling observations. Require all core workflows, the selected integrations, controls with connectors disabled, two independent profiles, a three-company group, clean and imported books and independent expected results. | Pending |
| M3 #38 · 26 March | CR57. Two users on two physical devices race operations on the identical paired build. Require native screenshots, transaction and delivery evidence and independent approvals. No gaps in core scope. | Pending |
| M4 #39 and #41–44 | CR58 before pilot. Prove live handoff, safe suppression and restored authority with approved recipients and monitoring. | Pending |
| M4 #45 | CR59 in the four-week three-company pilot through actual month-end. Reconcile sales, outcomes, contacts, recovery and customer follow-up. | Pending |
| M4 #46–49 | CR60 after corrections. Signed upgrade, rollback, private consent and support review, both timed isolated rehearsals, IE04 and HI08. Requalify affected M3 evidence. | Pending |

All 36 mapped tasks carry their specific delivery checks. #10, #16, #20–24 and #40 retain their existing scope. #3–5 stay closed. Use the existing two coordination issues and 47 execution tasks. Record actual client revision, backend pin and service revision, schema, profile, grant, business and knowledge cutoffs, reviewer, expected and actual effects, differences, run IDs and sanitised evidence in the owning task. A missing capability, unexplained difference, disclosure, duplicate or unverified control blocks the applicable decision.

<a id="hr-evidence"></a>

## Specification 1.20 · Mandatory HR and payroll

**Implementation and acceptance pending.** F27, G19, J18 and REP30–32 include core HR, native Malta payroll, EU mobility and privacy controls and a protected provider route. The older country deferral no longer applies to this scope. Employer activation is separate. All prior product gates remain binding.

[Contract](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Flutter H01–H08](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows) · [Technical authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#hr-authority) · [Worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#hr-run) · [Checks and sources](../../specification/hr/README.md) · [Workstream map](../../specification/hr/HR_WORKSTREAMS.csv) · [Plan](../../team/TEAM_FIRST_DELIVERY_PLAN.md#hr-delivery)

| Decision | Mandatory evidence | Result |
| --- | --- | --- |
| #6, #9, #10, #15, #32–34 | Preserve migration priority. Freeze the minimum population, time and pay rules, reviewers, data boundaries, employee control and delivery routes. Submit evidence or gaps on 25 February for the 26 February assessment. | Pending |
| M3 #37 · 24 March | HP01–56, HV01–32 and M3 scope of FND01–28 on the actual paired client, pin, server and PostgreSQL. Two independent profiles, a linked three-company group, fresh, inactive and external cases. Both adoption paths, privacy and independent controls. | Pending |
| M3 #38 · 26 March | HP57 on the same build with two operators and two physical devices. No missing capability, unauthorised disclosure or unexplained amount permits RC. | Pending |
| M4 #39–44 | HP58 before pilot entry. Operated bank, filing and delivery routes, authority and restore. | Pending |
| M4 #45–46 | HP59 in the existing three-company pilot. Two consecutive complete pay cycles, month-end and a separate historical year-end. Extend duration if needed. | Pending |
| M4 #46–49 | HP60 after fixes. Both timed isolated migration rehearsals, signed upgrade, support, independent payroll, HR, accounting and release approvals. | Pending |

All 39 mapped execution issues carry their assigned steps. #18, #20–22 and #28 have no additional direct assignment. #3–5 keep their original closed scope. The 47 execution tasks, two coordination issues and five leads remain unchanged in number. Record exact revisions, rule version, environment, independent expectations, observed results, differences, reviewer, retest and opaque evidence reference. Keep raw records private. Use local checks first and one coordinated manual hosted round per milestone under [the existing policy](../../CI_POLICY.md).

<a id="rest-mcp-evidence"></a>

## Specification 1.19 · Mandatory M3 REST API and MCP server

**Pending implementation and verification.** F24 now requires both interfaces. Keep the existing 36 M3 and 11 M4 tasks, including the three closed foundations. The new requirements below apply to the 44 open tasks. Earlier test and status entries retain their original scope. No current runtime, user, pilot or release approval follows from this specification.

[Contract](../../specification/REST_AND_MCP.md#gates) · [Native workflows](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#integration-workflows) · [Worked run](../../specification/WORKED_ACCEPTANCE_CASES.md#rest-mcp-run) · [24 checks](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Task assignments](../../specification/integrations/REST_MCP_WORKSTREAMS.csv) · [Schedule](../../team/TEAM_FIRST_DELIVERY_PLAN.md#rest-mcp-delivery)

A owns financial and security controls. B owns stock and valuation. C owns commercial and operating records. D owns native settings, Studio, packaging and user checks. E delivers the Rust services in [M3-T31](#task-m3-t31), separate from bulk import. Each owner supplies the assigned part of shared procedures. #37 gathers results or gaps for 25–26 February and reviews the complete pair on 24 March.

| Gate | Additional binding condition | Result |
| --- | --- | --- |
| M3-T35 · #37 | RM01–20. Require actual REST v1 and read-only MCP clients on both transports, approved record and draft coverage, independent controls, current Flutter pin, Rust and PostgreSQL evidence, recovery and budget results. | Pending |
| M3-T36 · #38 | RM21 on 26 March. Two users demonstrate permitted and rejected actions on the same pair. Withhold RC for any missing mandatory result. | Pending |
| M4-T01–06 · #39–44 | RM22 after accepted M3. Demonstrate service operation, safe external effects, access controls, monitoring, recovery and isolation before pilot entry. | Pending |
| M4-T07 · #45 | RM23 in the three-company, four-week pilot through actual April close. Require both client paths and review of permission changes. | Pending |
| M4-T08–11 · #46–49 | RM24. Recheck changes, signed distribution, compatibility and support. Require two timed isolated rehearsals and final approval on 14 May before conditional 17 May 2027 availability. | Pending |

Record scoped fixture, exact revisions, interface versions, command, expected and actual effects, result, reviewer and retest in the issue and here. Preserve prior evidence and keep real data private. Use local checks first. Keep one coordinated manual hosted round per milestone with the existing exception rules.

<a id="retail-evidence"></a>

## Specification 1.18 · Mandatory M3 POS and retail management

Require F21, BP09, J17, G17, A28, A31, FC32, SP55, O11, O12, REP26 and Q18 in addition to earlier gates. Company activation is configurable. The standard retail product cannot be excluded from acceptance.

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [Flutter workflows](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#retail-workflows) · [Technical authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#retail-authority) · [Worked shift](../../specification/WORKED_ACCEPTANCE_CASES.md#retail-run) · [60 checks](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [28 findings](../../specification/retail/RETAIL_FINDINGS.csv) · [32 posting decisions](../../specification/retail/RETAIL_POSTING.csv) · [Existing tasks](../../specification/retail/RETAIL_WORKSTREAMS.csv)

A owns issuer, financial controls and settlement. B owns store stock, movements and return cost. C leads commercial operations and J17. D delivers native Flutter tills, devices and navigation. E owns assisted migration, service authority, replay and recovery. Each procedure names its lead first. Co-owners supply their part without opening duplicate tasks.

Freeze the profile by 15 January. Prove opening and restart on 29 January and the corrected receipt by 31 January. Include a retail day in the 12 February week, a refund by 15 February and late cost by 24 February. Submit results or gaps on 25 February for assessment on 26 February and review on 28 February. Integrate by 15 March and measure by 19 March.

**M3-T35 · 24 March 2027.** Require RT01–56, the M3 controls for every finding R01–28 and all RV01–32 posting or no-effect decisions on the exact candidate. Reconcile from receipt through stock, cost, settlement, bank, tax, liabilities and group reporting in both directions. Compare fresh, opening-only and full-history runs and ordinary trading with retail inactive. Retain independent expected results and signed actuals.

**M3-T36 · 26 March.** Pass RT57 on the identical pair with two actual users and two physical tills. Work disconnected for at least 60 minutes. Recover a lost reply and failed print, race a return and a coupon, reconnect and reconcile series, sync, rights, stock, custody, payout and books. Obtain cashier, store management, inventory and independent Finance decisions. A missing result or unresolved core defect blocks the conditional 31 March RC.

**M4-T01–T06 · RT58.** Start from accepted M3. Before pilot entry prove signed delivery, enabled payments and peripherals, monitoring, revocation, terminal uncertainty, backup, restore and delayed replies. No repeat capture, refund, print or sale.

**M4-T07 · RT59.** Include a trading outlet alongside the factory, asset owner and active project in the same three actual companies. Roles may overlap. Require four full weeks through actual 30 April month-end, P1–P10, signed store, stock, local and group finance reconciliation. Keep P3 for at least one hour offline on the same pair. Use a separate POS-enabled setup if a target deployment lacks tills and also test its disconnected draft. That setup cannot replace live trading evidence.

**M4-T08–T11 · RT60.** Correct findings, rerun affected checks and prove upgrade, restore, support and both timed isolated migration rehearsals including the signed pair. Require HI08 and IE04. Review readiness on 14 May. Keep 17 May 2027 conditional on evidence. Qualify deployment, providers, hardware and local fiscal approval separately.

All retail decisions are pending. Record exact application, backend pin and database revisions, policy, company, book, store, cutoff, operator, device, operation, receipts, independent expectations, actuals, exceptions, reviewer and date. Keep restricted evidence private. Retain failed attempts and link subsequent decisions.

Retain all prior gates, migration priority, native Flutter, the Rust/PostgreSQL Team service, two milestones and five workstreams. Use local checks first and one planned coordinated manual CI round per milestone. Reforecast any missed dependency.

<a id="project-evidence"></a>

## Specification 1.17 · Mandatory M3 project management and costing

**Decision pending.** Require [the four project profiles](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates) within the same two milestones. F12, F20, F23, J16, G12, G15, A25, A30, A31, REP23, REP24, O01, O09, BP10 and FC32 require product acceptance even when a company leaves projects inactive. Require project budgets. Keep wider budgets selectable. Use [the existing assignments](../../specification/projects/PROJECT_WORKSTREAMS.csv), [the technical contract](../../specification/projects/PROJECT_COMMANDS.md) and [the worked case](../../specification/WORKED_ACCEPTANCE_CASES.md#project-run).

| Existing decision | Evidence on the identified candidate · 2027 | Status |
| --- | --- | --- |
| [M3-T04](#task-m3-t04) and [M3-T30](#task-m3-t30) | Freeze profiles and responsibilities by 15 January, show a costed job by 31 January, release and retry of a partial proposal by 15 February, a populated month and successor by 28 February and full integration by 15 March. | Pending |
| [M3-T32](#task-m3-t32) and [M3-T35](#task-m3-t35) | Preserve the first linked sale. Show opening and restart on 29 January and a partially billed job in the linked week on 12 February. Exercise late cost by 24 February. Submit reconciled figures or gaps on 25 February for the 26 February assessment. Keep HI07 measurement and existing dependencies. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | PJ01–56, resolution of the M3 aspects of all 28 findings and PV01–32. Prove two unrelated profiles, a linked group, fresh book and inactive trading. Reconcile award, schedule, budget, cost, rights, cash, WIP, asset handover, revenue, margin, close, both import modes, restart and next live work. | Blocked pending execution |
| [M3-T36](#task-m3-t36) · 26 March | PJ57 on the identical pair. Two actual users and two physical devices contend for work and recover a lost response. Verify one effect and exact remaining rights. Record Project Management, contributor, Billing, Purchasing, Warehouse and independent Finance decisions alongside all earlier decisions. | Blocked pending execution |
| M4-T01–06 · PJ58 | Before entry verify release services, scoped communications, enabled payments, integrations, access changes, monitoring, recovery and restoration. | Pending |
| [M4-T07](#task-m4-t07) · PJ59 | Four genuine weeks with the same three companies through actual month-end. Include an active project operator, asset owner and working factory. Roles can overlap. Require signed operational, member and group reconciliations. | Pending |
| M4-T08–11 · PJ60 | Resolve findings, repeat affected decisions, prove signed upgrades with open work, support and both timed isolated rehearsals including the signed pair. Review 14 May for conditional 17 May readiness. Keep rollout approval separate. | Pending |

Use controlled copies of the [procedures](../../specification/projects/PROJECT_ACCEPTANCE.csv), [findings](../../specification/projects/PROJECT_FINDINGS.csv) and [posting decisions](../../specification/projects/PROJECT_POSTING.csv). Record origin, independent reviewer and expectations, client and host revisions, schema, policy, environment, dates, company, book, site, role, device, operation identity, source shares, receipt, journal links, actual effects, exceptions, decision and date. Hold private material separately. Reject a local billed flag, draft consumption, duplicated or missing cost, unsupported recognition, unexplained difference, unauthorised disclosure or missing result. A customer exclusion cannot close mandatory work.

Keep the [migration priority](#migration-evidence) and all prior finance, warehouse, trading, manufacturing, asset, Studio, extension, engineering, Inventory Profile, continuity, commercial and physical decisions. Reuse the same native Flutter and Rust candidate with separate clean fixtures. Reforecast delays to the conditional 31 March RC without transferring core implementation to M4. Keep five workstreams, focused local checks and the existing manual CI budget.

<a id="asset-evidence"></a>

## Specification 1.16 · Mandatory M3 fixed asset management

**Decision pending.** Qualify [the standard asset profile](../../specification/CORE_FIXED_ASSETS.md#gates) within the same two milestones. F19, J15, G13, A24, REP22, O02, BP10 and FC32 require product acceptance even when a company leaves fixed assets inactive. Use the [existing assignments](../../specification/assets/ASSET_WORKSTREAMS.csv), [technical contract](../../specification/assets/ASSET_COMMANDS.md) and [independent worked journey](../../specification/WORKED_ACCEPTANCE_CASES.md#asset-run).

| Existing decision | Evidence on the identified candidate | Current status |
| --- | --- | --- |
| [M3-T04](#task-m3-t04) and [M3-T30](#task-m3-t30) | Freeze 15 January, show source purchase, official charge and retry by 31 January, replacement and sale by 15 February, upgraded register through close by 28 February and integration by 15 March. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | FA01–56, resolution of all 28 findings for M3 and exact AV01–28 decisions. Require two distinct company profiles, a new book, inactive operation, custody, server authority, upgrade, both import modes, restart and close. Compare REP22, factory allocation and GL. | Blocked pending execution |
| [M3-T36](#task-m3-t36) · 26 March | FA57 on the identical pair with two actual users and two physical devices. Demonstrate contention and a lost reply. Obtain separate Finance, Purchasing, Custody, Warehouse and Operations decisions. | Blocked pending execution |
| M4-T01–06 · FA58 | Qualify signed services, scoped delivery, enabled payments, integrations, scheduled charges, alerting, denied access, restore and recovery before entry. | Pending |
| [M4-T07](#task-m4-t07) · FA59 | Four genuine weeks across the same three companies through actual month-end. Include an asset owner and an operating factory. Obtain signed local and group reconciliations. Keep rehearsals separate. | Pending |
| M4-T08–11 · FA60 | Resolve findings, repeat affected decisions, verify signed packages, pending work after upgrade and support. Review 14 May for conditional 17 May 2027 readiness. Keep rollout approval separate. | Pending |

Use controlled copies of [the procedures](../../specification/assets/ASSET_ACCEPTANCE.csv), [findings](../../specification/assets/ASSET_FINDINGS.csv) and [posting decisions](../../specification/assets/ASSET_POSTING.csv). Record origin, independent reviewer and expectations, client and host revisions, schema, policy, environment, dates, company, book, site, role, device, operation identity, receipt, journal links, actual effects, exceptions, decision and date. Hold private material separately. Keep an unresolved mandatory route, unsupported migration, unexplained difference, duplicate, permission failure or missing result open. No manual mark, local calculation or optional exclusion can close it.

Preserve all earlier finance, stock, trading, manufacturing, Studio, extension, independent engineering, Inventory Profile, continuity, commercial and physical decisions. Reuse the same native Flutter and Rust candidate with separate clean fixtures. Keep the 31 March RC target conditional. Reforecast delays without moving M3 scope to M4. Keep five streams, local checks and the existing manual CI budget.

<a id="production-evidence"></a>

## Specification 1.15 · Mandatory M3 manufacturing and production planning

**Decision pending.** Qualify the standard factory and an independent distribution-only operation on the same native Flutter and pinned backend pair. Preserve all earlier obligations including independent engineering, Inventory Profiles, history, sales and purchasing, finance, warehouse, multi-company, the Rust and Flutter framework and Atlas Studio. Keep source-specific migration separate.

[Operator workflows](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#production-workflows) · [Server authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#production-authority) · [Factory requirements](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#gates) · [Connected order](../../specification/WORKED_ACCEPTANCE_CASES.md#production-run) · [Procedures and decisions](../../specification/production/README.md)

| Existing review | Required evidence | Decision |
| --- | --- | --- |
| [Five workstreams](../../team/TEAM_FIRST_DELIVERY_PLAN.md#production-delivery) | A owns books, access and close. B owns stock, lots and cost. C leads planning and production under [T30](#task-m3-t30). D owns native operation. E owns continuity and reconciliation. Freeze 15 January, prove first posting and net plan 31 January, scheduling and outside work 15 February, WIP and recovery 28 February, integration 15 March. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | Pass MP01–56 and resolve all 28 findings for M3. Trace all 80 outcomes and 27 posting decisions, separating pending M4 operating evidence. Run independent planning, two-period actual and standard, custody and failure examples. Preserve IE01–03, IP01–12, HI01–07, FC31, SW52, SP56, XF01–11 and STU01–11. | Pending |
| [M3-T36](#task-m3-t36) · 26 March | Require MP57 alongside SW46, SP57, XF12 and STU12. Two real users on two physical devices contend for the last allocation and recover a lost output response. Require independent Planning, Production, Quality, Warehouse and Finance decisions alongside Sales and Purchasing. Target 31 March. | Pending |
| M4-T01–06 and [M4-T07](#task-m4-t07) | MP58 before entry. Require [MP59](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#production-pilot) with a real factory site, three actual companies, four full weeks and genuine month-end. Reconcile custody, quality, open WIP, finished goods, cost of sales and local and group results. Preserve P1–P10, FC34, SW47, SP59, STU14, HI08 and IE04. | Pending |
| M4-T08–10 and [M4-T11](#task-m4-t11) | MP60 with signed packages, upgrade, support, changed-path retests and renewed approvals. Review 14 May. Keep the 17 May 2027 target conditional. Reforecast without shortening the pilot. Deployment remains separately authorised. | Pending |

Record origin, independent reviewer, versions, site, company, book, roles, devices, dates, source identities, expected and actual effects, exceptions and controlled evidence references against the owning task. A missing core path, unsafe recovery, duplicate, unresolved hold, unexplained difference or missing decision blocks approval. [E15](#production-review) is limited to design and local checks.

<a id="independent-evidence"></a>

## Specification 1.14 · Independent engineering, Inventory Profiles and continuity

**2 January 2027 · Required, pending.** [Independent engineering](../../specification/INDEPENDENT_ENGINEERING.md) · [Inventory Profiles](../../specification/INVENTORY_PROFILES.md) · [Historical import](../../specification/HISTORICAL_IMPORT.md). This is an amendment to the same 47 tasks. Keep the three completed foundation tasks and all existing open statuses, ownership, dates, test records and requirements. The [five-stream handoffs](../../team/TEAM_FIRST_DELIVERY_PLAN.md#independent-delivery) supersede earlier use of source code, numeric registers or vendor extracts as implementation instructions.

| Decision | Owners and existing issues | Required result |
| --- | --- | --- |
| IE01–IE02 · M3 scope and design | A leads #6 and #10 with all streams | Review prior exposure, rights, architecture, synthetic fixtures, contractor and AI contributions. Resolve or isolate findings. Verify new postings under independently derived policies and a clean installation. |
| IP01–IP12 · M3 stock | B leads #18–24 with A, C, D and E | Demonstrate five profile decisions, version changes, stable positions, claims, expiry rotation, handling units, costing and grouped drill-down. Use the same candidate as the SW checks. |
| HI01–HI07 · M3 import | E leads #33–35 with D on #36 and domain reviewers | Prove both modes, subsequent live work, replay, independent control totals, growth, restart and late changes. Document tested budgets, measured times and remaining capacity. |
| IE03 · M3 acceptance | #37 and #38 | Require complete approved IE01–IE03, IP01–IP12 and HI01–HI07 evidence on the pinned build alongside every existing gate. Product tests use independent synthetic examples. An adapter or deployment requires its own separate proof. |
| IE04 and HI08 · M4 | #39–44 operational controls, #45 pilot, #46–49 release | Verify actual profiles and three companies through month-end. Rehearse twice on isolated copies, including the final pair, review releases and sign off existing gates. Product release does not authorise a customer switch. |

**Evidence per check.** Record case and owning issue, profile and fixture versions, server revision and app pin, independent expectation, command or user steps, observed result, reviewer and date, disposition, exception and rerun. Keep private details outside GitHub. Include sanitised timing and the basis for throughput. No result or permission is inferred from this update. Keep local verification first and one coordinated manual hosted round per milestone candidate within the existing policy.

<a id="trading-evidence"></a>

## Specification 1.13 · Mandatory M3 sales and purchasing completeness

**Decision pending.** Qualify the entire sales and purchasing cycle on the same native Flutter and pinned backend pair as [Studio](#studio-evidence), [extensions](#extension-evidence), [Finance](#finance-evidence) and [Warehouse](#stock-evidence). Keep the [five workstreams](../../team/TEAM_FIRST_DELIVERY_PLAN.md#trading-delivery) and two milestones.

[Functional journeys](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows) · [Operating rules](../../specification/CORE_SALES_AND_PURCHASING.md#gates) · [Server contract](../../specification/trading/TRADING_COMMANDS.md) · [Checks and assignments](../../specification/trading/README.md) · [Worked transaction](../../specification/WORKED_ACCEPTANCE_CASES.md#trading-run)

| Review and owners | Required evidence | Decision |
| --- | --- | --- |
| M3 scope and integration | A sets company and finance rules. B proves receipts, issues and cost. C owns sales, procurement, credit and rebates. D proves linked desktop operation, routes, Studio and issued output. E proves import, recovery and independent reconciliation. Record the 145 scope decisions, policy, selected modes, explicit exclusions and owners. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | Resolve all 28 findings. Require SP01–56 for all core and selected scope on the actual candidate, with negative and replay cases. Compare SP56, FC31 and SW52 on independent books. Require finance and warehouse results, XF01–11 and STU01–11. Prepare SP57. | Pending |
| [M3-T36](#task-m3-t36) · 26 March | SP57, SW46, XF12 and STU12. Two real users on two actual devices, conflicting actions and lost replies. Sales and Purchasing attest separately. Warehouse and Finance reconcile independently. Target 31 March. | Pending |
| M4-T01–T06 and [M4-T07](#task-m4-t07) | SP58 and STU13 before entry. Require [SP59](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#trading-pilot), P1–P10, FC34, SW47, applicable live SW49 and STU14 through four full weeks across three actual companies including month-end. Obtain local and group decisions. | Pending |
| M4-T08–T10 and [M4-T11](#task-m4-t11) | SP60, SW48 and STU15. Retest affected decisions, verify signed packages, support, upgrade and independent approval. Target 14 May review and conditional readiness on 17 May 2027. | Pending |

Record candidate, schema, policy, extensions, roles, devices, company and book, source line and allocation, expected and actual output, date, reviewer, exceptions and controlled evidence references against the owning issue. A missing core flow, failed control, unapproved exclusion, duplicate effect, unsafe recovery or unexplained balance blocks acceptance. A delayed entry moves the pilot window. Preserve full duration and real month-end. [E14](#trading-review) records documentation verification only.

<a id="studio-evidence"></a>

## Specification 1.12 · Mandatory M3 Atlas Studio

**Decision pending.** M3 requires the native SCR-A02 workspace and the Rust and Flutter extension framework alongside all financial, stock, warehouse and multi-company requirements. Existing implementation statuses and historical results retain their original scope. All Studio checks are open. Mockups, the offline demo and the presence of code cannot establish native acceptance.

[Studio contract](../../specification/ATLAS_STUDIO.md) · [Prototype](../../specification/studio/Atlas_Studio.html) · [Designer](../../specification/studio/Atlas_Studio_Designer.png) · [Sales user](../../specification/studio/Atlas_Sales_User.png) · [Checks and decisions](../../specification/ATLAS_STUDIO.md#acceptance) · [Five workstreams](../../team/TEAM_FIRST_DELIVERY_PLAN.md#studio-delivery)

| Existing tasks and lead | Delivery and decision | Evidence |
| --- | --- | --- |
| A · [M3-T04](#task-m3-t04) and T05–T08 | Freeze the shared contract by 15 January. Scope configuration, permissions, source and test references, draft conflicts, publication, authorisation and trace access. | Pending |
| B · T16–T22 and T26 | Supply the signed stock expectations and inspection package. Prove refusal, issue, reversal, stock and GL under STU09, XF06 and SW08. | Pending |
| C · T09–T12, T27 and T30 | Exercise the credit review package and vanilla comparison. Reconcile STU08 and XF05 without weakening common workflows. | Pending |
| D · [M3-T28](#task-m3-t28) and [T29](#task-m3-t29) with T23, T25 and T34 | Deliver Studio by 15 March and native workflows by 17 March. Demonstrate the designer, trusted editor handoff, local test feedback, previews, release review and pinned candidate packaging by 19 March. | Pending |
| E · T31–T33 | Registry and migration lifecycle, sandbox separation, controlled test runs, stable field IDs, interrupted upgrade and safe recovery. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | STU01–STU11 and all existing technical results on the actual native Flutter and matching Rust/PostgreSQL pair. Require controlled failures and signed asset versions. | **Blocked pending execution** |
| [M3-T36](#task-m3-t36) · 26 March | Accepted T35 plus STU12, XF12 and SW46. Two actual users and devices, with separate Warehouse and Finance approvals. No exclusion or deferral. | **Blocked pending human evidence** |
| M4-T01–T06 and [M4-T07](#task-m4-t07) | STU13 before pilot entry. STU14 in the same four-week three-company pilot through actual month-end. Preserve P1–P10, FC34 and SW47. | Pending |
| M4-T08–T10 and [M4-T11](#task-m4-t11) | STU15 with SW48, signed upgrade, support, renewed affected approvals and final decision by 14 May for the conditional 17 May 2027 target. | Pending |

Record actual commands, revisions, pin, application and schema versions, scopes, fixtures, devices, expected and observed results, evidence link, reviewer and date under each owning task. Keep controlled tests separate from live observations and private deployment records. Reuse shared evidence where expectations overlap. Follow the [decision rule](../../specification/ATLAS_STUDIO.md#decision) and the existing manual CI policy.

<a id="stock-evidence"></a>

## Specification 1.11 · Mandatory M3 stock and warehouse completeness

**Decision pending.** M3 cannot close unless Warehouse accounts for units, location, ownership and custody and Finance independently reconciles value, charges and the GL on the same pair. This is a core decision alongside [finance](#finance-evidence) and [the extension framework](#extension-evidence). Keep two milestones, native Flutter and the existing [five streams and dates](../../team/TEAM_FIRST_DELIVERY_PLAN.md#stock-delivery).

[Binding stock rules](../../specification/CORE_STOCK_AND_WAREHOUSE.md#gates) · [Technical contract](../../specification/stock/STOCK_COMMANDS.md) · [Native workflows](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#stock-workflows) · [Checks and assignments](../../specification/stock/README.md) · [Worked stock run](../../specification/WORKED_ACCEPTANCE_CASES.md#stock-run)

| Existing owners | Required result | Decision |
| --- | --- | --- |
| A · Finance and multi-company | Freeze scope, candidate versions, posting profiles and independent expected results. Verify member and group stock, GL, title, interim balances and cutoffs. | Pending |
| B · Inventory and costing | T16–T22 and T26 preserve traceability, controlled claims, stock movements, counts, transfer and conversion cost, returnables, charges, close and reversal. Supply W01–W13 and the stock-to-GL evidence. | Pending |
| C · Trading and rebates | Preserve exact sales, procurement, credit and return rights, plus Customer Rebate and free-text treatment. Reconcile commercial amounts separately from quantities, cost and custody. | Pending |
| D · Flutter and distribution | Prove operational and finance screens, Insight routes, real scanners and native devices, secure drill-through and the additional XF06 rule over mandatory core controls. | Pending |
| E · Migration and reconciliation | Prove openings and history, interruption, recovery, pending work, performance and independent recalculation of positions and value. Compare actual records by site and owner. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | Require SW01–SW45, SW50–SW52 and the selected M3 paths of SW49. Record a disposition for each of the 97 stock and 18 related outcomes. Require observed evidence for every core and selected outcome, including the warehouse run and financial month, with all applicable FC and XF01–XF11 checks. | Pending |
| [M3-T36](#task-m3-t36) · 26 March | Complete SW46 and XF12 after T35. Attach independent Warehouse and Finance approvals and real two-user, two-device results. Match client, pin, schema, profiles, book, protocol and application set. | Pending |
| M4-T01–T06 and [M4-T07](#task-m4-t07) | Verify operations and recovery before pilot entry. Complete [SW47](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#stock-pilot), selected live SW49, P1–P10, FC34 and the signed application checks during four full weeks across three companies through actual month-end. | Pending |
| M4-T08–T10 and [M4-T11](#task-m4-t11) | SW48 requires corrected and retested workflows, signed upgrades, security, guidance, support and renewed affected approvals. Target 17 May 2027 subject to M4 approval. | Pending |

Record actor, source portion, unit, position, layer, command, cutoffs, expected and actual output, reviewer, exact revisions, defects and controlled evidence references against the owning issue. Keep unexecuted, failed and unsupported cases distinct. Unexplained balances, unreviewed ownership, missing mandatory capability or evidence, duplicate effects and unsafe recovery block approval. A dated pending transfer must have one owner, quantity, value and resolution path.

A separate private application, specialist production, advanced quality and carrier services cannot substitute for core inventory controls. Keep the existing eligibility decisions for optional modes. [E13](#stock-review) covers specification and offline examples only.

<a id="extension-evidence"></a>

## Specification 1.10 · Mandatory M3 Rust and Flutter framework

**Decision pending.** M3 requires both executable Rust behaviour and native Flutter customisation alongside full finance and existing controls. The presence of metadata, a local installer, Dart hooks or historical test references cannot establish this result. All new checks are open. Earlier statuses and evidence retain their original scope.

[Application contract and XF01–XF12](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [User journeys](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#extension-workflows) · [Technical authority](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#extension-authority) · [Workstream ownership](../../team/TEAM_FIRST_DELIVERY_PLAN.md#extension-delivery)

| Existing work | Evidence required | Result |
| --- | --- | --- |
| A · [M3-T04](#task-m3-t04) and T05–T08 | One agreed contract by 15 January, shared Rust host, activated scope, permissions, deterministic decisions, rollback and replay safety. | Pending |
| B · T16–T22 and T26 | Lot inspection, server refusal, accepted issue and reversal reconciled to source, cost and GL. | Pending |
| C · T09–T12, T27 and T30 | Credit review, approval threshold and invoice, absence of optional dependencies and unchanged vanilla flows. | Pending |
| D · [M3-T28](#task-m3-t28), T23, T25, T29 and T34 | Integrate the framework by 15 March. Prove metadata and real native extension points, scoped UI and signed candidate packaging. | Pending |
| E · T31–T33 | Registry, delivery, migration, interrupted recovery, compatible upgrade and restore across both sample applications and vanilla. | Pending |
| [M3-T35](#task-m3-t35) · 24 March | Record XF01–XF11 against the exact Flutter build, matching Rust pin, database, schema, protocol, application digests, scopes and independent expectations. Include all existing finance, stock and group checks. | **Blocked pending candidate evidence** |
| [M3-T36](#task-m3-t36) · 26 March | Require accepted T35, XF12 and independent review. Two real users and devices must demonstrate both workflows, denial, recovery and vanilla on the same pair. | **Blocked pending human evidence** |
| M4-T01–T06 and [M4-T07](#task-m4-t07) | Verify the signed package inventory, integrations, deployment, rollback, restore and security. Record actual use in the existing four-week three-company pilot through month-end with P1–P10 and FC34. | Pending |
| M4-T08–T10 and [M4-T11](#task-m4-t11) | Requalify all affected changes. Require supported builds, upgrade, guidance and the final signed decision before the 17 May 2027 target. | Pending |

Record commands, revisions, expected and actual effects, timing, reviewer, date, evidence link and blockers per [decision rule](../../specification/EXTENSION_FRAMEWORK.md#decision). Keep private data outside the product. Controlled tests and live observations remain separate. Use the existing manual CI rounds. No new milestone, stream or test pass.

<a id="finance-evidence"></a>

## Specification 1.9 · Mandatory M3 financial completeness

**Decision pending. M3 cannot close without a complete, reconciled financial period and the separate fiscal, recovery and group checks.** Use [the binding rule](../../specification/CORE_FINANCE.md#gates), [native Flutter workflows](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#finance-workflows), [technical controls](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#finance-authority) and [test procedure](../../specification/finance/README.md). Every open task below carries its own additional checks. This register and the linked issues remain the status record.

| Existing tasks | Decision and evidence required | Finance result |
| --- | --- | --- |
| M3-T04–T08 | Declare the two profiles, fresh book, unrelated tenant, group and all applicable outcomes. Implement exact amounts, grants, authoritative replay and concurrent consumption controls. | Pending |
| M3-T09–T15 | Reconcile pricing, receipts, partial billing, service and free-text documents, credits, cash, allocations, bank, tax and FX. Support journals, accruals, deferrals, opening, year-end and authorised correction. | Pending |
| M3-T16–T24 | Preserve inventory ownership and cost history, reconcile value to GL, inspect original and related vouchers and reproduce issued member and consolidated statements. | Pending |
| M3-T25–T31 | Trace driver and cashier custody, returnables, Customer Rebates, approval and statement output, native Flutter finance tasks, selected modules and generated events. | Pending |
| M3-T32–T34 | Qualify historical balances, pending work, exact-value upgrade, backup, restored checkpoints, projection repair and complete authorised results at scale. | Pending |
| [M3-T35](#task-m3-t35) | Record every M3 obligation in FC01–FC33 and FC35–FC40 on the actual client, matching pin and PostgreSQL. Reconcile [FC31](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) event by event. Scope and recovery decisions apply even where a module or live service is inactive. | **Blocked pending candidate evidence** |
| [M3-T36](#task-m3-t36) | Require T35 and an independent reviewer on the same pair. Two users on two devices demonstrate protected actions, balances, versioned close, reopen and reclose. Both approvals are prerequisites for RC. | **Blocked pending human evidence** |
| M4-T01–T06 | Reconfirm approved M3 evidence and prove provider, email, scheduler, access, monitoring, production recovery and restart on the release configuration. | Pending |
| M4-T07–T11 | FC34 requires the existing four-week three-company pilot through month-end, independent accountant sign-off, corrected discrepancies, requalification, signed packages, support and final acceptance. | Pending |

Keep the scope and evidence for each mandatory outcome, including negative cases. A missing, unsupported, failed, stale or unexplained result blocks its gate. An approved optional exclusion must identify the decision, reason and preserved data. It cannot remove core finance. M4 cannot absorb unimplemented M3 requirements. Requalify affected M3 controls if the candidate changes.

For each result record the FC identifier, mapped references, command, authorised user role, client and server commits, pin, schema, policy, fixture, environment, operation, effective and recorded cutoffs, independent expectation, actual result, difference and resolution, evidence link, reviewer and date. Distinguish application execution, controlled external inputs, live operation and arithmetic-only checks. Keep deployment evidence private. [E12](#finance-review) documents the review only.

<a id="company-evidence"></a>

## Specification 1.8 · Multi-company core

[Operating requirements](../../specification/MULTI_COMPANY.md) · [Screen edition 1.8](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace) · [Authority and data model](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#company-contract) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Reconciliation](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Pilot](../../team/TEAM_1_0_SCOPE_AND_PILOT.md#company-pilot)

One native Flutter build serves a single company and groups of varying sizes. Multi-company operation, automated intercompany trade, consolidation and eliminations are required for Team. Local deployment choices govern sharing and roles. A one-company deployment retains its simple setup. Keep membership, numbering, company codes, industry rules, mappings and integrations configurable. Use synthetic examples in the product.

| Existing owners | Required outcome |
| --- | --- |
| M3-T04–T08 | Declare the full target, separate tenant, company and book, support one sign-in and independent assignments, implement local stores, scoped sync, shared master policy and replay-safe coordination. |
| M3-T09–T15 | Resolve prices and group credit, generate linked seller and buyer documents, keep local financial authority and reconcile both sides. Translate, approve and issue group-only adjustments and eliminations. |
| M3-T16–T24 | Preserve product identity, independent stock, costs and title through transfers and corrections. Provide scoped inquiry, reconciliation, company and consolidated financial statements under J14 and REP29. |
| M3-T25–T31 | Carry ownership through routes, containers, pooled Customer Rebates, documents, simultaneous Flutter workspaces and integrations. Keep group functions in core even where an optional module is disabled. |
| M3-T32–T36 | Qualify import, upgrade, asymmetric recovery, performance, actual Flutter/backend pairing and real users. Include a fresh single book, independent profiles, a three-company fixture and an unrelated tenant. |
| M4-T01–T06 | Check issuer, jobs, payments, monitoring, restore and role separation on the signed release pair. |
| M4-T07–T11 | Observe the four-week three-company pilot through month-end. Obtain independent member and group reconciliations, resolve findings, requalify changes, support upgrades and sign the release. Preserve P1–P10. |

All new checks are pending. Keep the 47 execution tasks, prior status evidence and [manual CI policy](../../CI_POLICY.md). Use one planned coordinated hosted round per milestone candidate with existing exceptions only. Add no automatic jobs or company matrix.

<a id="insight-evidence"></a>

## Specification 1.7 · Customer Rebates and Insight business workflows

[Operating requirements](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md) · [Screen edition 1.8](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace) · [Authority and data model](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#commercial-contract) · [Free-text billing](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Customer Rebates](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

Customer Rebates is the primary workflow for the Team distribution profile. Keep one effective calculation owner per logical agreement across native and legacy terms. Earlier Trade Incentive Agreements retain their history and outstanding obligations. The second editor and specialist programmes depend on actual need. Price agreements, rebate benefits, free-text credits, physical returns and cash allocations are separate operations.

| Existing owners | Required outcome |
| --- | --- |
| M3-T04–T08 | Declare the reference profile, effective owners, additional options, grants, monetary policies, unique operation effects and qualification evidence. |
| M3-T09–T15 | Publish approved pricing, manage credit decisions, issue item-free invoices and credits and settle them through the normal controls. Cover selected worksheet, capture and VAT options. [T10](#task-m3-t10) remains partial. |
| M3-T16–T26 | Preserve inventory purpose, conversion, cost, issued route records, pickup and container identity. Trace and reconcile customer positions and rebates in REP15/20. |
| [M3-T27](#task-m3-t27) | R01–R03 from agreement through claim, Finance review, accrual, prior credit matching, payable or customer settlement and recovery. Outstanding implementation and acceptance. |
| M3-T28–T36 | Qualify original output, native Flutter workspaces, selected integrations, history, recovery, load, exact pairing and real users. Preserve legacy entitlements through upgrade. |
| M4-T01–T06 | Confirm provider and email delivery, access, recoverable operations and support across the signed native client and Rust backend. |
| M4-T07–T11 | Observe the four-week pilot through month-end. Reconcile the Finance pack, obtain independent acceptance, retest changes and sign the release. Preserve P1–P10 and separate live rollout authority. |

New checkboxes below are pending. Keep the 47 execution tasks, prior status evidence and [manual CI policy](../../CI_POLICY.md). Use one coordinated hosted validation round per milestone candidate with existing exceptions only. Add no automatic jobs.

<a id="transport-evidence"></a>

## Specification 1.6 · Transport Process and Routes

[Decision and workflow](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md) · [Screen edition 1.8](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace) · [Authority and data model](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#route-contract) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

The Insight operating model governs outbound distribution. One **Transport Route** controls each vehicle run. No parallel load or work hierarchy is part of this workflow. Preserve independent direct delivery, warehouse controls, approved accounting and cost history. Native Flutter and the Rust Team authority remain the targets. Keep 36 M3 tasks and 11 M4 tasks. This change adds pending requirements to existing work and closes no issue.

| Work | Existing ownership and required outcome |
| --- | --- |
| M3 scope and authority | T04–T08 establish the distribution profile, authenticated assignments, exact grants, replay and posting policies. Use generic examples. |
| M3 planning and warehouse | T25 with T09/T10/T16/T17 delivers D01 with S04/S06 and W03–W05. Prove order-row allocation, readiness, incremental picks, authorised shortages, truck and document checks and one economic issue. |
| M3 driver and reconciliation | T25 owns D02 and D03 with T12/T13 and T26 for D04. Keep last stop, declared return and authorised closure distinct. Verify Documents, Goods, Money and Technical before sealing Route Feedback. |
| M3 inquiry and qualification | T23/T24/T28/T29 link the two hubs and reports. T31–T36 cover optional integrations, history, upgrades, capacity, current pairing, real users and devices. |
| M4 signed acceptance | T02–T06 exercise providers, recovery and access. T07 runs the four-week pilot through month-end. T08–T11 require retested fixes, upgrade, support and sign-off on the same pair. |

Record run and revision, profile, source line IDs, expected and actual stock, custody, receivable, bank and GL totals, roles, devices, commands, findings and exact version pair. Keep private operational evidence outside product repositories. Use the existing P1–P10 and [minimal CI policy](../../CI_POLICY.md). No additional milestone, new issue, automatic workflow or per-route hosted run.

<a id="desktop-evidence"></a>

## Specification 1.5 · Team desktop acceptance

[Product contract 1.22](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#desktop-technical) · [User specification 1.20](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#team-desktop) · [DT01–DT14](../../specification/DESKTOP_WORKFLOWS.md) · [Five proposed views](../../specification/screens/desktop/README.md)

Keep native Flutter, the Rust authority and Team first. Keep **36 M3 tasks and 11 M4 tasks**. The three closed tasks retain their original scope. The 44 open tasks carry specific additional desktop checks below. E08 records design review only. All previous acceptance checks, dependency gates and historical test limits continue to apply.

| Sequence | Existing owners | What must be demonstrated |
| --- | --- | --- |
| M3 scope and authority | T04, T05–T08, T23 | Declare enabled screens and budgets. Begin with T07/T23 for permission-safe source inquiry. Preserve identity, role, checkpoint, posting and recovery across windows. |
| M3 shared controls | T28/T29 with T24, T06 and T07 | Implement the grid, keyboard, clipboard, tabs, view persistence, resizing and independent windows. Query complete authorised data. Reconcile all output. |
| M3 business work | T09–T27 and T30–T33 as applicable | Demonstrate actual keyboard, drill, print and recovery journeys in the enabled modules. Retain the touch and offline flows and exact stock and ledger controls. |
| M3 qualification | T34–T36 | Measure real workloads, mixed scaling and physical monitor loss. Record paired versions and independent expectations, failures and accessibility evidence on the declared desktops. |
| M4 release | T01–T06, T07–T11 | Exercise the signed pair, repeat permission and recovery checks, pilot for four weeks through month-end, retest defects, document support boundaries and obtain sign-off. |

Attach observed results at the relevant task with its DT IDs, worked case, screen, environment, role, fixture, expected result and client/backend pair. Record an explicit reason for an inapplicable check. Use local checks first and the existing [minimal CI policy](../../CI_POLICY.md) for the coordinated candidates. No separate desktop pipeline or milestone.

## Specification 1.4 · scope and acceptance

[Product contract](../../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md) · [Screen edition 1.8](../../specification/USER_FUNCTIONAL_SPECIFICATION.md) · [Worked checks](../../specification/WORKED_ACCEPTANCE_CASES.md)

The 1 January review changes acceptance requirements. **No new runtime pass or task closure.** The 47 tasks below retain their implementation status. Each open issue carries its specific new checks and direct links. Completed tasks keep their original boundary. Q01–Q18 refine Team acceptance. [Q19](../../specification/WORKED_ACCEPTANCE_CASES.md#q19) preserves later Solo A39.

| Review area | Work and evidence |
| --- | --- |
| Coverage and scope, pages 1–2 | M3-T04/T29/T30 own [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01). Verify the primary route for each enabled operation. The 475 references include 340 common rows, 116 optional common-module rows, seven adapters, three ancillary rows and nine country deferrals. |
| Source inquiry and stock, pages 3–4 | Start M3-T23/T07 now. Follow [Q02–Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) through the trading and cost tasks. Bind returns to exact movements. Reconcile price differences independently of receipt relief. |
| Posting, retries and permissions, pages 5–7 | M3-T06/T07/T08/T14/T15/T28 own [Q07–Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q07). Resolve changed input under a reused key, exact arithmetic, voucher output and administration rights before acceptance. |
| Commercial and reporting, pages 8–9 | M3-T09/T11/T19/T24–T27/T32 own [Q11–Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q11). Keep conversion independent of the factory profile and contribution separate from imported evidence. |
| Release and recovery, page 10 | M3-T30–T36 and M4 own [Q17–Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q17). Require real use, declared workloads, signed versions, recovery, P3 in a POS-enabled environment and month-end. |

**Candidate record for M3-T04.** Extend the owning task below for each selected outcome. List its versioned mode, source row, F/G/BP identifiers, screen or background process, fields and rules, command/report, assigned reviewer and deferrals. Record a named independent expectation, negative test, fixture reference, exact client/backend revisions and pin, profile and data version, device or database, command/date, observed result and remaining discrepancy. Keep private mappings and approvals outside product repositories.

| Decision | Current position | Evidence to record before claiming the mode |
| --- | --- | --- |
| Trading, finance and stock | Required common scope. Bounded W09 required even with production off. | Actual command pairs and postings under the declared tax, valuation, summarisation and physical GL settings. Q03–Q12. |
| Posting profile | 41 reviewed output classifications and seven aggregate-only. No approved Atlas comparison established by this review. | Approved inputs and exact sides, signed values, currencies and source shares for every applicable event. |
| Standard POS and retail | Mandatory in M3 regardless of company activation. | F21, BP09, G17, J17, A28, A31, RT01–57, RV01–32 and M4 RT58–60 with P3. |
| Standard projects and costing | Mandatory in M3 regardless of company activation. | F12, F20, F23, J16, A25, A30–31, PJ01–57, PV01–32 and M4 operating checks PJ58–60. |
| Standard fixed assets | Mandatory in M3 regardless of company activation. | F19, J15, A24, FA01–57, AV01–28 and M4 operating checks FA58–60. |
| Standard factory | Mandatory in M3 regardless of customer activation. | F16–18, A21–23, MP01–57 and M4 operating checks MP58–60. |
| Distribution and optional modules | Use Insight Transport Process and Routes in the distribution profile. Declare remaining modes and exclusions. | Q13–Q15 and relevant module cases. Declare POS deployment and P3 environment separately. |
| Take-on | Opening and history are distinct product requirements. Per-source offering and limits await selection. | Q16 for every advertised route including resumed operations, continuation and reconciliation. |
| Release | No new device, signed build, performance or pilot result. | Numeric workload and recovery budgets, exact pair, P1–P10, four-week pilot through month-end and acceptance. |

## Status definitions

| Status | Meaning | GitHub issue state |
| --- | --- | --- |
| **Completed** | The explicitly bounded deliverable is implemented and its stated evidence exists. It does not complete the entire screen family or milestone. | Closed as completed |
| **Partial** | Relevant working code or earlier implementation/evidence exists, but listed functionality, integration or current-candidate acceptance remains. | Open |
| **Outstanding** | The defined deliverable/acceptance has no completed implementation or executed result in the reviewed records. A design, fixture specification or nearby component is not completion. | Open |

Implementation status and test evidence are separate. A test file proves only
that a test is present; a passing historical run applies to its recorded revision
and scope. Unknown/unverified paths stay open. No task is closed merely because
its code compiles, a screen renders or a source voucher was reviewed.

Optional-module **selection** is mandatory; implementation/acceptance of an optional
mode is conditional on enabling it for the declared candidate. Record an explicit
defer decision and reason for unselected modes. Do not silently drop retained
requirements or mark them complete. Country and specialist implementations outside F27 and Solo
owner usability trials are deferred; A39 is not a Team release gate.

## Overall position

| Milestone | Completed tasks | Partial tasks | Outstanding tasks | Release status |
| --- | ---: | ---: | ---: | --- |
| M3 — Team RC | 3 | 28 | 5 | In progress; no current full RC acceptance |
| M4 — Team 1.0 | 0 | 7 | 4 | Incomplete; no accepted real-business pilot or GA |

Counts describe **47 work packages**, not an effort-weighted percentage. M3-T30
contains separately listed conditional module tasks. There is substantial existing
foundation code, but the revised ERP, accounting and stock requirements remain incomplete.

<a id="migration-evidence"></a>
## Migration handoffs and evidence

Follow the [five workstream handoffs](../../team/TEAM_FIRST_DELIVERY_PLAN.md#migration-priority) and [historical import contract](../../specification/HISTORICAL_IMPORT.md). Dates in the task notes are first inputs or preparation deadlines. Preserve every formal review, dependency, status and acceptance check. Record a gap when evidence is unavailable.

- [ ] **M3 · 15–31 January.** E stages one linked sale, openings and restart. A signs independent controls, B traces movements and layers, C verifies pending quantities and claims, D proves restricted enquiry and captures timings. Pin source package, command schema, fixture, application, backend and configuration revisions.
- [ ] **M3 · 12–25 February.** Extend the week into a populated month and its successor. Include peak activity, late changes, interrupted replay, close and continuation. Submit one record per stream by 25 February to #34 and #37. Give the run ID, synthetic profile, company, period, workload, expected and actual totals, exceptions, reviewer, evidence reference and pass, fail or unproved decision. Document the owner and retest date of each gap.
- [ ] **26 February assessment.** Review both import modes, complete coverage, duplicate prevention, independent reconciliation, restart, staffing and capacity. Count unique newly reconciled voucher headers per elapsed hour alongside lines, stock events, elapsed stages, waits, rework and recovery time. Separate prepared-package timings. Forecast remaining work against available hours and the outage allowance including fallback. Exclude future results, mocks and untested paths from demonstrated capacity.
- [ ] **28 February and March.** Keep #34 open until #6, #19, #24 and its own checks pass. Review the complete month, next period, cost history, asset register, WIP and restore on 28 February. Integrate #35 by 15 March. Recheck #36 on the pinned candidate by 19 March. The [HI07 objective](../../specification/HISTORICAL_IMPORT.md#hi07) of 10,000 headers per hour is a test target only. Require HI01–HI07 and all existing suites for #37 and #38 on 24 and 26 March, targeting M3 RC by 31 March.
- [ ] **M4 · preparation and acceptance.** Submit plans and outstanding risks by 25 February. Qualify #39–44 in dependency order after M3, targeting 29–31 March. Require approved entry, four real weeks through April month-end in #45 and two timed isolated rehearsals including the final signed pair. Validate remaining work, queue ownership, recovery before activation and preservation of later writes. Requalify affected results in #46–49. Review on 14 May for conditional availability on 17 May. If entry slips, retain the duration and month-end and reforecast.

Use synthetic evidence here. Keep individual deployments and private data separate. Apply the [manual CI budget](../../CI_POLICY.md) across the five streams. Neither the assessment nor a rehearsal adds a hosted run.

## Immediate execution order inside M3

Run the five [workstreams](../../team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams) concurrently. This order describes integration dependencies. The register gives the lead, contributors and targeted review for each issue. All dates are in 2027. A review records progress and blockers. Only the existing acceptance conditions can close a task. Baseline rows retain their original completion evidence.

In parallel with the work below, A owns M3-T04 shared extension contracts, D coordinates T28 Studio and extension integration and E owns the registry and migration sequence. B and C deliver independent synthetic workflows. Use the [handoffs](../../team/TEAM_FIRST_DELIVERY_PLAN.md#extension-delivery) to avoid competing edits.

1. **M3-T04 and T31–T33** start the common import and recovery case with #34.
   In parallel, **M3-T23** must correct the dashboard ledger entry point and deliver a secure,
   exact-source View transactions flow for existing posted documents. Coordinate
   M3-T07 permission fixes and M3-T05 company context, store and identity work.
   Scope source inquiry before expanding it across companies. Establish exact decimal conversion, preview binding and under-lock checks with T06/T08 alongside this work.
2. **M3-T08/T10/T11/T12/T13/T17**: complete one purchase/receipt/invoice/payment
   and sale/delivery/invoice/collection/return chain against the actual backend,
   then run both legs as a linked intercompany pair. Extend selected common profiles.
3. **M3-T20/T21/T22**: complete cost methods, original/adjusted cost history and
   closing/reversal with before/delta/after and exact GL links; finish T23/T24
   adjustment drill-through, T15 group journals and T24 consolidated reporting.
4. **M3-T25/T26/T27**: deliver the Insight route process, returnables and
   Customer Rebates alongside the remaining setup, screen, migration and quality gates.
5. **M3-T35/T36** require [REST API and MCP server acceptance](#rest-mcp-evidence), [POS and retail completeness](#retail-evidence), [project management and costing](#project-evidence), [fixed asset completeness](#asset-evidence), [manufacturing and production planning completeness](#production-evidence), [sales and purchasing completeness](#trading-evidence), [Atlas Studio](#studio-evidence), [stock and warehouse completeness](#stock-evidence), [extension acceptance](#extension-evidence), [financial completeness](#finance-evidence) and all existing
   RC conditions on the exact candidate. Keep M3 open until every mandatory decision passes.
   M4 handles live operation, pilot findings and commercial readiness.

This ordering does not waive other enabled M3 tasks or require a new broad source
extract before useful implementation. Collect missing source facts per case.

## Evidence ledger

The implementation inspected for the 31 December status snapshot was Team
`bb80a3160b68bdbe43681f83dc2cf607fd307e91`, Solo
`0f8a8cb83d94ff4ee871bb713843c217008962fb`, backend
`5367ea843ad9d7b49c2707238f8cefcf592a9880`. The client backend pin remains
`3cf978c79817a7bef9656e2a89565bcf322dc8fa`. The backend diff from that pin contains
workflow/instruction/documentation changes, not runtime source changes. This
inspection does not replace execution against the actual pin.

| Evidence | What actually ran or was checked | Revision / result / limit |
| --- | --- | --- |
| **E01 — consolidation validation** | Earlier locked dependency, analysis and combined Core/Hub/edition unit/widget suites. The two hosted run conclusions were re-read for this update. | Team `b71de344ebd6eddf80ab7dd605247ead74f13616`: [run](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/actions/runs/52948121844); Solo `eda8a77b760f92eaac7c7699044c71a7870227f3`: [run](https://github.com/KevinBusuttil/neuradix.atlas.solo.flutter/actions/runs/52948116542). Both succeeded 31 Dec 2026. Recorded **1,532 passed, 20 skipped per app**, analysis clean. This predates the latest UI increment and is not pinned-backend/native/human acceptance. See [consolidation evidence](../CONSOLIDATION_STATUS.md). |
| **E02 — current dashboard/nav increment** | Local analysis, focused Team UI/edition/navigation suites, Team posting guards and mirrored Solo edition tests; synthetic Flutter render captures. Result logs were rechecked during this publication. | Tested runtime published as Team `bb80a3160b68bdbe43681f83dc2cf607fd307e91`, Solo `0f8a8cb83d94ff4ee871bb713843c217008962fb`: **171 + 14 Team tests**, **13 Solo tests**, analysis clean, one render-capture test. Commands and boundaries are preserved in the [dashboard record](#dashboard-navigation-execution-record). No live backend or native-device run. |
| **E03 — historical multi-device/restore foundation** | 23 Oct 2026: three app stores in one Linux development container against PostgreSQL/HTTP; one multi-device E2E scenario passed. A development backup/restore drill is recorded separately. | [Multi-device record](../../team/evidence/team-e2e-2026-10-23.md), [backend restore record](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/evidence/restore-drill-2026-10-23-local.md). The E2E record names a historical branch, not an immutable SHA. It is not current-pairing, physical-device, production-backup or pilot evidence. |
| **E04 — historical authority/recovery corrections** | November correction record reports backend MemStore/PostgreSQL tests, shared accounting fixtures and Team E2E for migration/history, journals/expenses/deposits, period lock and protocol. | [Dated correction evidence](../../release/COMMERCIALISATION_STATUS.md). Recorded totals at C6: 155 backend tests, 936 Hub unit tests and 16 fixtures. The document contains historical merge-state notes; none is adopted as a current status claim. Exact current pairing and affected cases require T35 revalidation. |
| **E05 — inspection/specification only** | Current source/test files, feature/screen registers and source-output qualification findings inspected. | Paths linked in each task are anchored to inspected SHAs. This proves code/design/test presence, **not execution or AX numerical equivalence**. No new complete closing, rebate or returnable lifecycle was evidenced. |
| **E06 — 31 December task publication** | Unique task IDs/counts; all 28 requirement families, all 72 Team screen families and 42 Team acceptance cases assigned; referenced paths/links checked; 9 workflow files inspected for manual/reusable-only triggers; document diffs and companion copies checked. | Documentation/issue changes only. **No ERP test suite, native build, backend acceptance, hosted CI or production action was run for this publication.** Runtime files, dependency locks and backend pin remain unchanged. |

### 1 January 2027 review evidence

**E07 · Static review and specification checks only.** Reviewed Team d2e0f73, Solo 0f3dc99 and backend d169089 with the client pin 3cf978c unchanged. Inspected selected source paths for return selection, receipt clearance, administrative rights, numeric conversion, replay and dashboard routing. Compared the 475 pinned ERPNext object identities and AX enum references. Recalculated the example expectations independently. These findings do not establish live failure, AX equivalence or application acceptance.

For that earlier revision, local checks cover matching Team/Solo copies, CSV and screen relationships, 82 screen definitions and wireframes, 43 acceptance descriptions, 47 task/issue pairs and the two checklists, case links, numerical examples, manual workflow triggers and documentation diffs. The same checks apply to both editions. **No ERP execution, hosted CI, device trial or pilot was performed.** Keep E01–E06 as dated prior evidence.

**Service · 2 January 2027 · specification evidence only.** Reviewed Team `8172117a`, mirrored Solo `6209a97a`, Rust `87d0b991` and unchanged pin `3cf978c7`. See [pinned sources](../../specification/service/SOURCES.csv). Twelve conflicts, nine partial foundations and seven unproven areas require candidate proof. `python3 docs/specification/service/verify.py` checks the assignments, synthetic amounts and time, 16 negative examples and a SQLite race model. This gives no native, PostgreSQL, device, provider or release approval. All SV and SE results remain pending.

**CRM · 2 January 2027 · specification evidence only.** Reviewed Team `2053549d`, mirrored Solo `d4b41bf2`, Rust `931d9c24` and unchanged client pin `3cf978c7`. See the [pinned sources](../../specification/crm/SOURCES.csv). Fourteen partial foundations, seven conflicts and seven unproven areas were identified. The conflicts concern identity, shared contact removal, grants and sync, clipboard reminders, handover recovery, portal visibility and accepted quantities. `python3 docs/specification/crm/verify.py` checks the specification links and independent numbers, including €1,540 gross, €670 weighted, four booked, two free accepted and four undecided, and thirteen invalid examples. No application, device or live-provider acceptance follows from this check. All CR/CE results remain pending.

**HR and payroll · 2 January 2027 · specification evidence only.** Reviewed Team `d0ddec6`, mirrored Solo `5dc1b96` and Rust `979cf64`. The recorded client pin remains `3cf978c`. The static review identified an employee-versus-supplier settlement conflict and a private projection gap. No live misposting or disclosure was established. Local `python3 -B docs/specification/hr/verify.py` checked 28 findings, 60 procedures, 32 posting decisions, the five-stream map and the 90-family catalogue. The synthetic calculation reproduced €2,095.85 net, €999.90 statutory control and €3,095.75 cost and rejected 51 single-value changes. The serial model does not exercise Atlas, PostgreSQL, actual devices or external channels. All application decisions remain pending.

**E08 · Desktop specification and design review only.** Reviewed Team c76d6b7, Solo 3436ffc and backend c8703fc with the existing client pin 3cf978c. At that Team revision the metadata list searches an already limited result, the generic ERP table and some reports build rows eagerly, and the child table can choose cards below 720 logical pixels. These observations motivate DT01, DT02 and DT05. They are source observations, with no measured device result.

The desktop revision checks screen and task references, the paired issue text, five proposed views, example arithmetic and documentation scope. The illustrations use synthetic records. **No runtime, performance, native-window, printer, authorisation, hosted CI or pilot pass is added.** Preserve E01–E07 within their recorded limits.

**E09 · Transport process review and documentation only.** Reviewed Insight 46f0e5d, Team 4d029e2, Solo 6b9cdf2 and backend 8f35c64. The client pin remains unchanged. The current Team delivery module groups Delivery Notes into stops. Driver capture can mark Completed when all stops resolve. The technician dispatch board serves a different workflow. These components do not establish order-line planning, warehouse verification or supervisor closure.

[Reference scope and provenance](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#decision) and [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) define the pending checks. Local documentation checks cover links, screen and case references, task/issue agreement, quantity and money examples, mirrored documents and CI triggers. **No new runtime, source-parity, deployment, device, CI or pilot result.** Preserve E01–E08 under their recorded limits.

**E10 · Insight commercial scope and documentation only.** Reviewed Insight main 46f0e5d and integration 6f86c4c against Team 3eb99aa, Solo mirror 4df485f and backend 9c60859. The Team backend pin remains 3cf978c. Source evidence shows concurrent CRA and TIA representations and separate import and activation decisions. The reviewed Team item, posting and payment target checks leave native free-text settlement unverified. Keep M3-T10 partial and M3-T27 outstanding.

[Provenance and decisions](../../specification/SOURCE_BASELINE_AND_DECISIONS.md#insight-sources) and [worked expectations](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) define the pending work. Local documentation checks cover task alignment, screen mappings, worked arithmetic, links, paired document content and CI triggers. This record adds no application execution, migration, production use, hosted validation, device test or pilot result. E01–E09 retain their existing limits.

**E11 · Multi-company requirements and source review only.** Reviewed Team 7bf0e72, Solo mirror 6bb31a3 and backend 2f04b33. The client pin remains 3cf978c. Company-scoped server authority and existing single-book client behaviour establish a starting point. Proof of concurrent company access, automated pair recovery, pooled controls and group statements remains open.

[Source notes](../../specification/SOURCE_BASELINE_AND_DECISIONS.md#company-sources) and [worked expectations](../../specification/MULTI_COMPANY.md#examples) define the pending work. Local documentation checks cover task ownership, paired texts, screen mappings, worked arithmetic, links, shared documents and CI triggers. This record adds no application, device, migration, hosted validation or pilot pass. Preserve E01–E10 and their limits.

<a id="finance-review"></a>

**E12 · 1 January 2027 · Finance specification and fixture validation only.** Reviewed [Team 8d75a5d](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/8d75a5d842a42701323459d2a5d9ca4eab198b1d), [backend b9527ff](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/b9527ff1a9acbae18f702f17ed754b3dcdadbd80), client pin 3cf978c79817a7bef9656e2a89565bcf322dc8fa and shared documentation baseline Solo ccdff72. [Source findings](../../specification/CORE_FINANCE.md#review) include numeric conversion and ageing risks, client/server settlement eligibility and a required concurrency test. These revisions identify the review inputs.

Local Python 3 checks from the repository root used the [synthetic data](../../specification/finance/CORE_FINANCE_MONTH.json). `python3 -B docs/specification/finance/verify.py` reconciled the 22 expected events, including January AR 151, AP 72.40, bank 975, profit 96 and closing trial balance 1,642 each side. `python3 -B docs/specification/finance/negative.py` rejected 14 altered examples. These are checks on the expected results only. The new finance requirements, 40 procedures and 136 mapped reference outcomes have no candidate, PostgreSQL, device, migration or pilot pass from this publication. Preserve E01–E11 and all prior status counts.

<a id="stock-review"></a>

**E13 · 1 January 2027 · Stock and warehouse source review and local example verification only.** The [review](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-2) records Team 1a57c62 and server aeb3540. The documentation revision used Team 407f10c, Solo 4969e5a and backend bb4d6f9 with the unchanged 3cf978c client pin. Code, migrations, tests, manifests and protocol were unchanged by the intervening planning revision. The reviewed stock fold, return selection, matching, valuation and operational paths leave the new acceptance requirements open.

From the application root, `python3 -B docs/specification/stock/verify.py` checks the 47 task relationships, 115 outcomes, 52 procedures, 15 operational checkpoints, selected controls and five FC31 events. `python3 -B docs/specification/stock/negative.py` rejects 24 deliberately altered examples. Expected totals include 11 units worth €146, 12 units worth €136 at first close and 22 units worth €252 for the finance month, on separate examples. The same local checks apply to both document copies. No Atlas run, database test, native device, hosted CI, pilot or acceptance result is added.

<a id="trading-review"></a>

**E14 · 1 January 2027 · Sales and purchasing source review and local example verification only.** [The source review](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-2) covers Team 51f3816, its 3cf978c backend pin and backend main f03d7fe. The shared documentation baseline includes Solo 9eb32dd. Seven conflicts, thirteen partial areas and eight unproven areas require candidate results. The separate design findings are incorporated into specification 1.13.

From either Flutter repository run python3 -B docs/specification/trading/verify.py and python3 -B docs/specification/trading/negative.py. The checks cover the 60 procedures, 145 outcomes, 47 task links, 28 findings, example calculations and 30 deliberately corrupted cases. SP56 ends with five units worth 60 and contribution 21.22. No ERP, database, device, CI or pilot success is recorded here.

<a id="production-review"></a>

**E15 · 2 January 2027 · Manufacturing and planning design evidence.** The [source review](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-2) identified seven conflicts, eleven partial areas and ten unproven areas in the inspected paths. The current documentation builds on Team da4ebbe, Solo bf45888 and backend c4285d3. The backend pin remains 3cf978c. [Local checks](../../specification/production/README.md) cover the registers, assignments, example calculations and 36 deliberately changed inputs. They confer no product, database, device, CI or pilot acceptance.

<a id="asset-review"></a>

**E16 · 2 January 2027 · Fixed asset design and local reference evidence.** The [reviewed source](../../specification/CORE_FIXED_ASSETS.md#fa-section-2) identified six conflicts, twelve partial areas and ten unproven areas against the new standard. [Local examples](../../specification/assets/README.md) check the registers and selected synthetic calculations. They reject 36 deliberately altered inputs. No application, database, device, hosted CI or pilot pass follows from this work.

<a id="project-review"></a>

**E17 · 2 January 2027 · Project design and local reference evidence.** The [source review](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-2) identified seven conflicts, ten partial areas and eleven unproven areas. [Local examples](../../specification/projects/README.md) check the registers and selected synthetic calculations. They reject 52 deliberately altered inputs. No application, database, device, hosted CI or pilot pass follows from this work.

**E18 · 2 January 2027 · Retail design and local reference evidence.** The [review](../../specification/CORE_POS_AND_RETAIL.md#rt-section-2) identified nine conflicts, ten partially covered areas and nine unproven areas. The [local checks](../../specification/retail/README.md) validate register relationships, synthetic amounts and serial examples and reject 59 deliberately changed inputs. They do not execute Atlas, PostgreSQL concurrency, payments, hardware, a pilot or a release. Every candidate decision remains pending.

Historical passed/skipped counts are not added to current test counts. The 13
companion tests overlap edition coverage and are not 13 new independent features.
No percentage of the functional specification is inferred from test counts.

## M3 task register

| Task / GitHub issue | Deliverable | Lead | With | Review | Implementation | Actual evidence |
| --- | --- | --- | --- | --- | --- | --- |
| [M3-T01 #3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/3) | [Integrate Core/Hub into complete Team and Solo apps](#task-m3-t01) | **D** | A, B, C, E | Baseline | **Completed** | E01, E02 |
| [M3-T02 #4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/4) | [Implement the first Team dashboard and responsive navigation slice](#task-m3-t02) | **D** | A, E | Baseline | **Completed** | E02 |
| [M3-T03 #5](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/5) | [Keep two milestones and manual candidate CI](#task-m3-t03) | **E** | A, B, C, D | Baseline | **Completed** | E06 |
| [M3-T04 #6](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6) | [Freeze customer support, field service, maintenance, CRM, HR and Malta/EU payroll, POS and retail, projects and costing, fixed assets, factory, finance, stock, warehouse, trading, Studio and extension scope](#task-m3-t04) | **A** | B, C, D, E | 15 Jan | **Partial** | E05 |
| [M3-T05 #7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7) | [Complete multi-company setup, membership, switching and device onboarding](#task-m3-t05) | **A** | D, E | 22 Jan | **Partial** | E01, E03, E04 |
| [M3-T06 #8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8) | [Qualify sync, concurrency, numbering and replay-safe posting](#task-m3-t06) | **A** | C, D, E | 27 Jan | **Partial** | E02, E03, E04 |
| [M3-T07 #9](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9) | [Enforce permissions throughout UI, reports, exports and server commands](#task-m3-t07) | **A** | C, D, E | 22 Jan | **Partial** | E02, E03, E04, E05 |
| [M3-T08 #10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10) | [Implement and qualify selected posting profiles and voucher preview](#task-m3-t08) | **A** | B, C, E | 27 Jan | **Partial** | E01, E03, E04 |
| [M3-T09 #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11) | [Complete CRM, quotations, pricing, sales orders and credit control](#task-m3-t09) | **C** | A, D | 31 Jan | **Partial** | E01, E03, E04 |
| [M3-T10 #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12) | [Complete sales delivery, free-text invoices and credits, service and recurring billing](#task-m3-t10) | **C** | A, B, D | 15 Feb | **Partial** | E01, E03, E04 |
| [M3-T11 #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13) | [Complete procurement, intercompany orders, receipts and supplier-invoice matching](#task-m3-t11) | **C** | A, B, E | 15 Feb | **Partial** | E01, E03, E04 |
| [M3-T12 #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14) | [Complete independent goods returns, credits, refunds and exchanges](#task-m3-t12) | **C** | A, B, D | 19 Feb | **Partial** | E01, E03, E04 |
| [M3-T13 #15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15) | [Complete dated AR/AP, employee payments, payment allocation, advances, cash and bank reconciliation](#task-m3-t13) | **A** | C, E | 15 Feb | **Partial** | E01, E03, E04 |
| [M3-T14 #16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16) | [Qualify Malta payroll rules and filings, generic tax, charges and signed corrections](#task-m3-t14) | **A** | B, C | 15 Feb | **Partial** | E01, E03, E04 |
| [M3-T15 #17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17) | [Complete GL, accruals, FX, fiscal close, controlled reopening and group eliminations](#task-m3-t15) | **A** | B, C, E | 24 Feb | **Partial** | E01, E03, E04 |
| [M3-T16 #18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18) | [Complete item, warehouse, reservation and traceability operations](#task-m3-t16) | **B** | C, D | 27 Jan | **Partial** | E01, E03, E04 |
| [M3-T17 #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19) | [Complete detailed stock transactions and independent goods/billing progress](#task-m3-t17) | **B** | A, C, E | 31 Jan | **Partial** | E01, E05 |
| [M3-T18 #20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20) | [Qualify counts, transfers, transit and interunit stock accounting](#task-m3-t18) | **B** | A, D, E | 15 Feb | **Partial** | E01, E03 |
| [M3-T19 #21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21) | [Implement bounded BOM conversion, repacking and reversal](#task-m3-t19) | **B** | C, D | 15 Mar | **Partial** | E01, E05 |
| [M3-T20 #22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22) | [Qualify costing methods and physical/financial negative-stock policies](#task-m3-t20) | **B** | A, E | 10 Feb | **Partial** | E01, E03, E05 |
| [M3-T21 #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23) | [Complete landed costs, invoice price adjustments and cost allocation history](#task-m3-t21) | **B** | A, C, E | 17 Feb | **Partial** | E01, E05 |
| [M3-T22 #24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24) | [Implement cost close/recalculation, before/after values and reversal](#task-m3-t22) | **B** | A, E | 24 Feb | **Outstanding** | E05 |
| [M3-T23 #25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25) | [Add document View transactions and correct dashboard ledger navigation](#task-m3-t23) | **D** | A, B, E | 26 Feb | **Partial** | E01, E02, E05 |
| [M3-T24 #26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26) | [Reconcile historical and current finance reports, consolidation, contribution and exports](#task-m3-t24) | **A** | B, C, D, E | 15 Mar | **Partial** | E01, E02, E05 |
| [M3-T25 #27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27) | [Implement Transport Process and Routes from planning through reconciliation](#task-m3-t25) | **D** | A, B, C | 10 Mar | **Partial** | E01, E05 |
| [M3-T26 #28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28) | [Implement returnable containers and separate commercial deposits](#task-m3-t26) | **B** | A, C, D | 15 Mar | **Outstanding** | E05 |
| [M3-T27 #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29) | [Implement Customer Rebates from agreement through Finance review and settlement](#task-m3-t27) | **C** | A, B, E | 15 Mar | **Outstanding** | E05 |
| [M3-T28 #30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30) | [Deliver Atlas Studio, Rust and Flutter extensions, metadata, approvals, attachments, printing and work inbox](#task-m3-t28) | **D** | A, B, C, E | 15 Mar | **Partial** | E01, E05 |
| [M3-T29 #31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31) | [Finish native customer support, field service, maintenance, CRM, HR, payroll, Atlas Studio and multi-company Flutter workspaces for operators and accountants](#task-m3-t29) | **D** | A, B, C, E | 17 Mar | **Partial** | E01, E02, E05 |
| [M3-T30 #32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32) | [Deliver customer support, field service, maintenance, CRM, HR and native Malta payroll, POS and retail, project management and costing, fixed assets, manufacturing and planning and qualify selected modules](#task-m3-t30) | **C** | A, B, D, E | 15 Mar | **Partial** | E01, E05 |
| [M3-T31 #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33) | [Route service, dispatch, maintenance, CRM decisions, payroll, employee settlement, POS, shift close, project costing, billing, fixed assets, production and generated postings through Team authority](#task-m3-t31) | **E** | A, C, D | 15 Feb | **Partial** | E01, E02, E04, E05 |
| [M3-T32 #34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) | [Complete supported opening/history migration and continuity of pending work](#task-m3-t32) | **E** | A, B, C, D | 28 Feb | **Partial** | E01, E04 |
| [M3-T33 #35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35) | [Qualify data preservation, upgrade, backup and recovery on the current candidate](#task-m3-t33) | **E** | A, B, D | 15 Mar | **Partial** | E01, E03, E04 |
| [M3-T34 #36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36) | [Measure performance and produce installable native RC packages](#task-m3-t34) | **D** | A, B, E | 19 Mar | **Partial** | E01, E05 |
| [M3-T35 #37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) | [Qualify customer support, field service, maintenance, CRM, HR and Malta/EU payroll, POS and retail, projects and costing, fixed assets, factory, finance, warehouse, sales, purchasing, Studio and extensions on the full RC](#task-m3-t35) | **A** | B, C, D, E | 24 Mar | **Outstanding** | E01, E02, E03, E04; current full run NOT EXECUTED |
| [M3-T36 #38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) | [Require support, field service, maintenance, CRM, HR, Payroll, Retail, Project, Billing, Asset Custody, Planning, Production, Quality, Warehouse, Finance, Sales, Purchasing, Studio and extension decisions on two physical devices](#task-m3-t36) | **D** | A, B, C, E | 26 Mar | **Outstanding** | No real-device RC acceptance recorded |

## M4 task register

| Task / GitHub issue | Deliverable | Lead | With | Review | Implementation | Actual evidence |
| --- | --- | --- | --- | --- | --- | --- |
| [M4-T01 #39](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/39) | [Deliver backend transactional email and observable send status](#task-m4-t01) | **C** | D, E | 29 Mar | **Outstanding** | E05 |
| [M4-T02 #40](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40) | [Complete payment-provider clearing, fees, payouts and reconciliation](#task-m4-t02) | **A** | C, E | 29 Mar | **Partial** | E04, E05; provider end-to-end NOT VERIFIED |
| [M4-T03 #41](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41) | [Qualify support, field service, maintenance, CRM and payroll services, selected always-on integrations, portals and scheduled jobs](#task-m4-t03) | **C** | A, D, E | 29 Mar | **Partial** | E01, E04, E05 |
| [M4-T04 #42](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/42) | [Prove production deployment, monitoring, alerting and rollback](#task-m4-t04) | **E** | A, D | 29 Mar | **Partial** | E03, E04, E05 |
| [M4-T05 #43](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/43) | [Complete production-backup restore drills and recovery objectives](#task-m4-t05) | **E** | A, B, D | 30 Mar | **Partial** | E03, E04; production drill NOT RECORDED |
| [M4-T06 #44](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/44) | [Complete security and privacy acceptance for the commercial profile](#task-m4-t06) | **A** | C, D, E | 31 Mar | **Partial** | E01, E03, E04 |
| [M4-T07 #45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) | [Run the three-company pilot with live customer support, field service, maintenance, CRM, two payroll cycles, live retail, active projects, factory, fixed asset and WIP reconciliation and signed month-end evidence](#task-m4-t07) | **A** | B, C, D, E | 30 Apr | **Outstanding** | Pilot NOT STARTED in available records |
| [M4-T08 #46](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46) | [Resolve pilot findings and requalify changed candidates](#task-m4-t08) | **B** | A, C, D, E | 7 May | **Outstanding** | No pilot defect/retest evidence yet |
| [M4-T09 #47](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47) | [Prepare signed native releases, distribution and upgrade support](#task-m4-t09) | **D** | A, E | 11 May | **Partial** | E01, E02, E05 |
| [M4-T10 #48](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48) | [Complete commercial scope, user guidance and support readiness](#task-m4-t10) | **D** | A, C, E | 13 May | **Partial** | E05; commercial approval NOT RECORDED |
| [M4-T11 #49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) | [Verify customer support, field service, maintenance, CRM, HR, payroll, retail, project, factory, asset, trading, financial, warehouse, Studio and extension evidence for final Team 1.0 approval](#task-m4-t11) | **A** | B, C, D, E | 14 May | **Outstanding** | Final GA acceptance NOT RECORDED |

## Updating and closing tasks

For every implementation increment, update the task issue and this record with
exact client/backend SHAs and pin, scope/profile, command or report, fixture and
independent expected result, command/environment/date and actual result. Link
failures and the remaining acceptance conditions. Keep archived evidence dated.
Close only the bounded task whose exit conditions passed. Keep the two milestone
coordination issues open until their entire declared release gate is accepted.

Existing M3.1-M3.8/M4.1-M4.6 headings remain historical work-package references;
the new T identifiers are explicit execution tasks under the same two milestones.
The mapping is: M3.1→T05/T07; M3.2/M3.3→T06 (conflicts included); M3.4→T08-T22/T31;
M3.5→T08/T35; M3.6→T07; M3.7→T07/T28/T33; M3.8→T33/T34. M4.1→T01;
M4.2→T02; M4.3→T03; M4.4→T04/T05/T09/T10; M4.5→T06; M4.6→T07/T08/T11.
Here T numbers belong to the milestone on the left. The UI, consolidation and
expanded ERP tasks supplement those old work packages; they do not renumber them.

### CI stays minimal

Follow [CI policy](../../CI_POLICY.md): focused local checks during implementation,
complete affected local qualification before a candidate, one planned coordinated
manual hosted round for M3 and one for M4. A round may contain client/backend/native
jobs. Additional runs require changed candidates, failures or required evidence
unavailable locally. No automatic push/PR/schedule/per-task CI is added; no required
accounting, security, recovery, native or human gate is removed. Documentation-only
updates do not trigger a hosted round. Solo gets shared fixes/local regressions,
not an extra hosted round or an early dedicated release.

## Task details

<a id="task-m3-t01"></a>

<details>
<summary><strong>M3-T01 — Completed: Integrate Core/Hub into complete Team and Solo apps</strong></summary>

**Issue:** [M3-T01 #3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/3). **Owner area:** Flutter / both editions. **Dependencies:** None.

**Requirements:** F01, F02, F26. **Acceptance:** A01. **Screens:** Cross-cutting / candidate gate.

**What exists:** Core and Hub sources are integrated into two complete Flutter packages with distinct fixed editions and native identities. Existing identifiers and Solo offline authority are preserved.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Completed scope retained**

The two application packages remain the completed scope. Check future shared changes in both editions. Keep owner observations and offline accountant handover in deferred Solo A39.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q19](../../specification/WORKED_ACCEPTANCE_CASES.md#q19)

**Actual evidence:** E01, E02; use the ledger above for revision and execution limits.

**Verification to close:** Bounded consolidation is complete. Future shared changes still require source comparison and affected regressions; this does not complete the Rust evolution or M3.

**Source/test references inspected (presence is not a new test result):**

- [docs/evolution/CONSOLIDATION_STATUS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/CONSOLIDATION_STATUS.md)
- [tool/check_shared_sources.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_shared_sources.py)
- [tool/check_edition.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_edition.py)

</details>

<a id="task-m3-t02"></a>

<details>
<summary><strong>M3-T02 — Completed: Implement the first Team dashboard and responsive navigation slice</strong></summary>

**Issue:** [M3-T02 #4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/4). **Owner area:** Flutter / Team; shared mirror in Solo. **Dependencies:** M3-T01.

**Requirements:** F03, F23. **Acceptance:** A31, A35. **Screens:** SCR-C02.

**What exists:** Team theme, responsive shell, cache-backed overview, quick-action navigation, sync status and light/dark appearance are implemented. Solo keeps its prior interface.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Completed scope retained**

The completed scope is the first dashboard and responsive navigation. Financial drill-down, filtered totals and restricted access remain open under M3-T23 and M3-T07.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Actual evidence:** E02; use the ledger above for revision and execution limits.

**Verification to close:** Only the delivered dashboard/navigation slice is complete. Full SCR-C02, all report drill-through, remaining screen families and live-device acceptance stay in T23/T29/T36. The account-selection shortcut defect is explicitly tracked in T23.

**Source/test references inspected (presence is not a new test result):**

- [lib/experience/team](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team)
- [test/edition/team_dashboard_data_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_data_test.dart)
- [test/edition/team_dashboard_widget_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_widget_test.dart)

</details>

<a id="task-m3-t03"></a>

<details>
<summary><strong>M3-T03 — Completed: Keep two milestones and manual candidate CI</strong></summary>

**Issue:** [M3-T03 #5](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/5). **Owner area:** Flutter + backend / repository configuration. **Dependencies:** None.

**Requirements:** F26. **Acceptance:** A38. **Screens:** Cross-cutting / candidate gate.

**What exists:** Manual-only workflow triggers, coordinated candidate validation and selected-platform builds are configured. The existing suites and release gates are retained.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Completed scope retained**

The manual trigger configuration remains complete. M3-T35 and M4-T11 own actual candidate runs. The revised performance note no longer implies per-push measurement.

**Worked checks** · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Actual evidence:** E06; use the ledger above for revision and execution limits.

**Verification to close:** Configuration checks are complete; running and accepting the M3/M4 candidates are separate open tasks. No hosted run is required for this documentation/issue update.

**Source/test references inspected (presence is not a new test result):**

- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)
- [.github/workflows](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/CI_POLICY.md)
- [.github/workflows/ci.yml](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/.github/workflows/ci.yml)

</details>

<a id="task-m3-t04"></a>

<details>
<summary><strong>M3-T04 — Partial: Freeze customer support, field service, maintenance, CRM, HR and Malta/EU payroll, POS and retail, projects and costing, fixed assets, factory, finance, stock, warehouse, trading, Studio and extension scope</strong></summary>

**Issue:** [M3-T04 #6](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6). **Owner area:** Product scope + Flutter + backend. **Dependencies:** None.

**Requirements:** F01, F02, F03, F04, F05, F06, F07, F08, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F25, F27, F28. **Acceptance:** A01, A02, A03, A17, A20, A21, A22, A23, A24, A25, A28, A30, A31, A41, A43. **Screens:** SCR-A08, SCR-P05, SCR-S04, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-F04, SCR-F08, SCR-O02, SCR-S07, SCR-W11, SCR-C01, SCR-O09, SCR-A04, SCR-O11, SCR-O12, SCR-H01, SCR-S01, SCR-S02, SCR-S03, SCR-C05, SCR-O10, SCR-S05.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Freeze the synthetic package and independent expected results with #34. Agree who posts each opening, voucher, cost, tax and settlement, which profile owns it and which missing facts stop a batch. Chair the 26 February assessment.

**Mandatory M3 Service · 1.22 · pending**

- [ ] By 15 January freeze independent desk, field/depot, plant and support-only profiles. Agree calendars, SLA targets, pause caps, coverage precedence, estimate limits, assignment and release rules, restore and load budgets, evidence owners and exceptions. Prove the Friday case with overlapping waits.

**Lead** · [SV03](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV13](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#desk) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Freeze the complete CRM scope, contact and win policies, working calendars, authority and jurisdiction rules, attribution, reviewer roles, measured workloads and recovery budgets. Use two unrelated profiles, the linked group, a blank company and a restricted sales-only login. Confirm sales and case handling with external services disabled. Keep migration first.

**Lead** · [CR01](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR56](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Freeze the mandatory HR and native Malta scope, 2027 rule provenance, two sector orders plus fallback, eligible populations, calendars, exceptional cases and bank and filing validators. Name independent HR, payroll and accounting reviewers. Demonstrate inactive, provider and native employers with a blocked overlapping handover. Record feasibility evidence on 25–26 February.

**Lead** · [HP01](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Freeze the resource and command inventory, disclosure rules, two transports, client versions and numeric budgets with A–E. Assign a reviewer and synthetic reference result per domain by 15 January.

[RM01](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Prior specifications and functional inventories document earlier coverage. Apply independent requirements and synthetic expected results for acceptance.

**Specification 1.14 · pending verification**

- [ ] Freeze the independent event, account-policy, position and package contracts with A–E. Inventory prior access, code, assets, prompts, fixtures, SQL and catalogues. Record owner, permitted use, review and resolution or exclusion before integration. Keep private extraction outside the candidate.

[IE01](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks)

**Remaining work / completion conditions:**

- [ ] Record enabled common profiles, optional-module decisions and explicit deferred/history-only paths; exclude unselected source-specific and country branches.
- [ ] Map approved source fixtures, independent expected results, current commands/reports and exact client/backend revisions for each enabled path.
- [ ] Qualify two synthetic company profiles with different identities/accounts and a fresh book; keep real deployment mappings private.

**Specification 1.4 · awaiting verification**

- [ ] Freeze each enabled outcome with source row, flags, owner, primary screen or background process, fields, negative case, command, report, expected values and named reviewer. Confirm the original nine mappings and all subsequent additions and record explicit deferrals.
- [ ] Separate approved posting evidence from output review. Record the import modes, P3 environment and two distinct synthetic profiles plus a fresh book. No customer identifiers in product artefacts.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Declare Windows and each additional supported desktop, monitor/scaling and input matrix. Map DT01–DT14 to enabled screens, fixture, owner and measurable budgets before qualification.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Select the Insight Transport Process and Routes for the Team distribution reference profile. Record accounts, stock issue and receipt policy, handling of shortages, tender types, tolerances, periods, warehouse and crew scope. Qualify an unallocated direct sale too. Confirm all 20 primary screen mappings in Q01. Use Q13 for Driver, Vehicle, Pick List, Delivery Trip and Delivery Note. Any planning optimisation remains optional.

[Decision](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#decision) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Declare Customer Rebates as primary for distribution. Include customer deduction and payable, period review, previous credit matching and free-text billing. Record owner, rules, cutoff, disabled and comparison modes and source evidence for each profile.
- [ ] List active TIA exceptions, grants and loans separately. Record the decision on a second editor, worksheets, capture, AI, company POS activation, VAT approvals, conversion and history. Require compatible results or hold activation for affected obligations.

[Scope](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#decision) · [History and transfer](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#migration) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Multi-company 1.8 · awaiting verification**

- [ ] Declare single-company and multi-company operation in the same core build. Keep all 20 primary mappings, J14, G14, G16 and REP29 in scope. Record the rules and owners for sharing, trade, credit, rebates, group reporting and issue approval.
- [ ] Retain the two independent synthetic profiles and fresh book. Add a three-company group and an unrelated tenant. Vary company count, codes, roles, currencies and order direction. Record independent expectations for company results and eliminations. Keep deployment details private.

[Company model](../../specification/MULTI_COMPANY.md#scope) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**M3 financial completeness · 1.9 · pending**

- [ ] Publish the finance scope and evidence plan before testing. Assign all 136 reference outcomes to named workflows, policies and reviewers. Preserve mandatory single-company and group cases and both rebate routes. Record enabled options and the authority for exclusions. Missing implementation cannot justify an exclusion.
- [ ] Freeze client, pin, schema, books, rates and independent expected entries. Keep M3 blocked until [#37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) and [#38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) have accepted the same candidate. Reserve FC34 for M4.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC01, FC27, FC31, FC32](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Freeze the mandatory Rust and Flutter extension contract by 15 January. A owns the shared schema, protocol, lifecycle and error model. Record one Rust isolation mechanism, signing and delivery, grants, compatibility, the native registration interface, version policy, numeric budgets and contributor boundaries with B–E.
- [ ] Pin two independent sample packages and vanilla on the same pair. Agree independent results for the credit and lot cases with B and C. Implementation, isolation, recovery and real-device proof must all pass in M3.

[XF01, XF11](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Freeze owner, custody, location, stock unit, costing, issue owner, interim accounts, negative policies and independent checkpoints for two synthetic profiles and a fresh book. Assign all 115 outcomes including individual evidence, declared options and reviewer. No core outcome may be deferred to the pilot.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW01, SW46](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Freeze Studio as mandatory SCR-A02 on 15 January with B–E. A owns the shared object, revision, role, diagnostic, editor and test contracts. Pin independent profiles, a group, an unrelated tenant and vanilla. Agree numeric load budgets, real-device and VS Code coverage. Keep the prototype separate from execution evidence.

[STU01, STU02, STU11](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Freeze commercial ownership, approval limits, agreement consumption, credit, service, matching, clearing, and correction policies. Assign all 145 outcomes and 28 findings across A–E, including two synthetic profiles and a fresh book. Document selected variations and justified exclusions. Core gaps block M3.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-21) · [SP01, SP55–56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] By 15 January freeze the required factory, distributor, fresh book, actual and standard examples, operating volumes, independent expectations and responsible roles. Record design origins and decisions on each issue. Additional modules remain separate.
- [ ] Own the January and February feasibility checks and reforecast if proof slips. Do not waive factory acceptance by disabling it for a customer.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-23) · [MP01, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] By 15 January freeze the mandatory tangible asset profile, alternate and inactive company examples, roles, thresholds, policy variants, currencies, volumes, dates, source owners and independent expected results. Keep per-company activation separate from M3 product acceptance.
- [ ] Record provenance, prior access, permitted use, independent reviewer and evidence for the 28 findings. Keep private readers and source material separate. Reforecast a missed demonstration without waiving asset or factory proof.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-21) · [FA01, FA56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] By 15 January freeze the four mandatory project types, companies, roles, project budgets, pricing, calendars, thresholds, close policy, volumes, independent expectations and reviewers. Preserve inactive operation and all earlier gates.
- [ ] Assign each of the 28 findings. Record origin, decision, prior access, permitted use, independent reviewer and expected results under IE01–03. Keep private readers, source material and real records outside product inputs.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-21) · [PJ01](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT01](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Freeze the standard profile by 15 January, including qualified payment, equipment, price, inventory, offline, custody and close policies. Name an outlet for the live pilot. Record separate company activation and specialist exclusions.
- [ ] **RT01 · Standard scope.** Enable the retail profile for two unrelated companies and an empty book. Run an ordinary sale and credit without retail in another company. Try to deactivate with an open shift and pending refund. All paths retain their own controls. Unsafe retirement refuses. History remains readable. Record price, funding, fiscal, stock and risk settings.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** A01-A03/A43 coverage and independent fixture review; source-output review must remain distinct from Atlas execution and acceptance.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md)

</details>

<a id="task-m3-t05"></a>

<details>
<summary><strong>M3-T05 — Partial: Complete multi-company setup, membership, switching and device onboarding</strong></summary>

**Issue:** [M3-T05 #7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F01, F02, F03, F04, F05, F07, F08, F13, F14, F16, F19, F20, F21, F22, F27. **Acceptance:** A01, A19, A21, A24, A25, A28, A31, A35, A38, A43. **Screens:** SCR-C01, SCR-A01, SCR-A04, SCR-F02, SCR-P01, SCR-S01, SCR-O05, SCR-O06, SCR-C05, SCR-F08, SCR-O02, SCR-P05, SCR-S07, SCR-A08, SCR-F04, SCR-O09, SCR-O10, SCR-S03, SCR-A07, SCR-D03, SCR-O11, SCR-O12, SCR-S08, SCR-H01, SCR-H02, SCR-H04, SCR-H07, SCR-H08, SCR-A05, SCR-C02, SCR-C06, SCR-S02, SCR-S04, SCR-A06, SCR-C03, SCR-W10, SCR-W11.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Give #34 distinct company and book identities in two profiles, a linked three-company example and a fresh book. Demonstrate rejection of a foreign account or warehouse before any write.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Keep tenant, company, reporter, site, owner, technician and portal grants separate. Transfer one serial on a dated boundary, retain restricted history and reject prior authority after reassignment, import or switch.

**Lead** · [SV12, SV52](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV01, SV08, SV11, SV51, SV55](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#cover) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Keep a single authorised identity with separate prospect, customer and supplier roles per company. Review two equal names and a shared mailbox. Resolve payer, site, receiving contact and local terms separately. Recheck changes, transfer, holds and permission in simultaneous windows. No cross-company rights through aliases.

**Lead** · [CR03, CR05](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR04, CR06–07, CR09, CR11, CR13, CR29, CR53](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Separate person, login, employment, assignment, payer and book. Prove concurrent jobs, dated transfer, rehire and expired manager access. Check employment law, tax, contributions, work states, residence and A1 independently. Hold unsupported EU cases without Malta fallback.

**Lead** · [HP02, HP07, HP50](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP03, HP06, HP22, HP44](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Test identical IDs in different companies and books through discovery, reads and operation lookup. Enrol a service identity without borrowing a device. Reject mixed scopes and stale membership.

[RM02](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Company setup, invitations, membership and device registration/revocation exist, with historical API and container E2E evidence.

**Specification 1.14 · pending verification**

- [ ] Release the same variant under different company profiles. Switch company and verify permitted custody, barcode and stock rights. No claims, default rules or values cross the boundary.

[IP01](../../specification/INVENTORY_PROFILES.md#ip01) · [IP10](../../specification/INVENTORY_PROFILES.md#ip10)

**Remaining work / completion conditions:**

- [ ] Complete fresh-company defaults for charts, currencies, fiscal periods, warehouses, numbering and generic tax.
- [ ] Verify the current Team connection and company/cache boundary, member roles, lost-device replacement and invitation/revocation journeys.
- [ ] Prove setup works with both independent synthetic profiles without hard-coded business identity.

**Specification 1.4 · awaiting verification**

- [ ] Set up a fresh company and two differently mapped businesses. Invite, restrict, revoke and replace users and devices. Check a company switch cannot retain another business’s accessible records or implied finance grants.

**Worked checks** · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Desktop 1.5 · awaiting verification**

- [ ] Switch user or business with a dirty tab and detached inquiry. Resolve the draft safely, clear prior titles, queries and preferences, reauthorise restored context and prove layout isolation.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Bind crew and device to their authorised business and assignments. Test a new driver, a second company, device replacement and revoked access. Preserve review of queued evidence without exposing another driver's stops.

[Driver](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#driver) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Configure company-scoped rebate types, schemes, accounts, calendar, activation, import preference, payee links, cash-discount policies and role limits. Prove a missing or changed setting cannot silently enable earning or switch existing ownership.

[Agreements](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#rebates) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Model tenant, legal company, book and dated group membership. Preview adding or retiring a member. Preserve prior reports and outstanding pairs. Reject cycles, double inclusion and unrelated members. Set local calendars, chart, VAT identity, numbering and company labels. Keep setup simple for a single company.
- [ ] Use one sign-in with explicit assignments and company-bound device contexts. Switch by header or keyboard. Keep simultaneous companies open with separate stores, access, history and sync. Prove removal of one assignment leaves others usable.
- [ ] Upgrade an existing private book and its device safely. Bind the store by verified server, tenant and company. Preserve identifiers, roles, drafts and pending work. Quarantine ambiguous ownership and rehearse interruption and rollback.

[Company model](../../specification/MULTI_COMPANY.md#scope) · [Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Migration and recovery](../../specification/MULTI_COMPANY.md#migration) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Set up a fresh book and two independent profiles. Preserve account, category, control, period, number series, bank and dimension identities through switching and import. Reject cycles, overlapping dates and disabled leaves.
- [ ] Test identical local codes and a shared party in different companies. Deny cross-book netting, invalid control aliases and postings after revocation. Prove a one-company installation still works.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC01, FC05, FC27, FC36](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Activate an application for one tenant and a subset of its companies. Switch book, device and membership with repeated record IDs. Verify excluded companies, another tenant and a fresh book receive no foreign metadata, menus, cache, jobs or grants.

[XF02](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Keep shared variant and barcode identities distinct from company stock, owner, warehouse permissions, price and cost. Prove 8 and 7 free are a permitted comparison of 15, with a reservation of nine refused in the first company. Repeat after role revocation and on a fresh book.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) · [SW01, SW04, SW10, SW21, SW43–44](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Resolve the selected application and owning book from trusted membership. Switch companies and windows mid-edit and revoke one membership. Clear inaccessible objects, references, drafts, traces and cached previews while preserving permitted work.

[STU01, STU07](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Demonstrate shared party identity with independent commercial defaults, sites, supplier eligibility, verified beneficiaries and local and group credit. Switch books with drafts open. Revoke a grant and recover a one-sided paired order without disclosing or duplicating the other side.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-17) · [SP01–03, SP17, SP49](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Prove per-company activation, site membership and role changes. Block retirement with queued declarations or unresolved work. Preserve history and W09. Switch companies and refuse stale or foreign claims.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-1) · [MP01, MP48](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Prove separate owner, site, custodian, tag and book identities across company switches, a fresh book and inactive operation. Reject unsafe deactivation. Preserve history. Demonstrate an authorised intercompany sale and purchase without transferring title by editing a company field.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-5) · [FA01–02, FA04, FA31, FA39, FA48](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Prove separate owner, company, book, site and activity identities across two configurations, a fresh book and inactive operation. Reject unsafe deactivation, foreign awards and cross-company visibility. Keep internal jobs free of customer revenue. Reconcile linked company legs and recovery.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-6) · [PJ01–02, PJ24, PJ41, PJ48](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT01–04, RT45](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R02, R03, R22, R24, R26](../../specification/retail/RETAIL_FINDINGS.csv) · [RV30](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Separate legal issuer, store, drawer, till, terminal, active operator and series. Exercise denied reuse and a linked company case on a shared device.
- [ ] **RT02 · Store assignment.** Load two companies and two stores with reversed sort orders, duplicate register labels, different warehouses, currencies, price lists and account sets. Disable one profile. Only the authorised active assignment loads. Require explicit selection if ambiguous. Preserve the chosen entity through receipt, journal and reopen.
- [ ] **RT45 · Group and other channels.** A sells goods, B receives a permitted return as agent. Interrupt one company leg. Compare independent stores with overlapping receipt numbers, a hospitality settlement and a route collection. Local books balance separately. No forced cash transfer or shared tax document. Match reciprocal balances and elimination. Cross-channel receipts reconcile once.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current pinned-backend onboarding/revocation tests plus real-device setup; no production onboarding acceptance is recorded.

**Source/test references inspected (presence is not a new test result):**

- [lib/screens/team_screen.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/screens/team_screen.dart)
- [test/ux/onboarding_profile_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ux/onboarding_profile_test.dart)
- [test/team_e2e/team_multi_device_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_multi_device_e2e_test.dart)
- [tests/api.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/api.rs)
- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)

</details>

<a id="task-m3-t06"></a>

<details>
<summary><strong>M3-T06 — Partial: Qualify sync, concurrency, numbering and replay-safe posting</strong></summary>

**Issue:** [M3-T06 #8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F11, F12, F13, F14, F15, F16, F19, F20, F21, F22, F24, F26, F27. **Acceptance:** A05, A09, A20, A21, A22, A24, A25, A28, A31, A33, A34, A35, A37, A38. **Screens:** SCR-C06, SCR-A05, SCR-A07, SCR-P02, SCR-P05, SCR-S03, SCR-S04, SCR-O04, SCR-O05, SCR-O06, SCR-A04, SCR-A06, SCR-F04, SCR-F08, SCR-O02, SCR-C05, SCR-O01, SCR-O09, SCR-P03, SCR-S07, SCR-A01, SCR-C01, SCR-F07, SCR-O11, SCR-O12, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-C02, SCR-S01, SCR-S02, SCR-A02, SCR-A08, SCR-C04, SCR-M02, SCR-O10, SCR-S08, SCR-W11.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Agree the durable result key and conflict response with #33–35. Simulate a lost acknowledgement and a changed retry. Count one economic effect and a single checkpoint on restart.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Race conversion, last covered unit, crew and travel slots, charge allocations and plan cycles on PostgreSQL. Reconcile timeouts, reordered offline replay and cancelled work. Roll back failed moves atomically, including backlinks and outbox.

**Lead** · [SV10, SV14, SV21](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV04, SV06, SV09, SV22, SV25, SV28, SV33, SV37, SV42, SV53, SV56–57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Race two devices and distinct transport keys against one handover, appointment, issued decision and remaining quantity. Test an unknown reply, changed intent, timed-out claim, stale revision, grant withdrawal, restore and resumption. Return one permitted result or an actionable conflict. No last-writer override of committed facts.

**Lead** · [CR23, CR30](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR09–10, CR12, CR20, CR29, CR32, CR34, CR50–51, CR54–55, CR57](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Deduplicate raw clock events across offline reconnect and both Malta clock changes. Race leave, weekly SSC, freeze, approval and bank responses. Retry unchanged and conflicting payloads after interruption. Check one economic effect even with a new request ID.

**Lead** · [HP11](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP04, HP15, HP27, HP32, HP35, HP41, HP54](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Race Flutter and REST draft edits. Prove lost replies, duplicate commands and changed intent recover one durable outcome with no additional number or external delivery. Recheck access on replay.

[RM06, RM07](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Team sync, conflict handling, official numbering, idempotent submission and offline-till confirmation exist. Historical multi-device tests exercised conflicts, lost responses and stock convergence.

**Specification 1.14 · pending verification**

- [ ] Race two position creations and two competing claims. Lose the reply after commit. Reconnect and verify one identity, one accepted claim and one checkpoint without duplicate ledger or sync effects.

[IP02](../../specification/INVENTORY_PROFILES.md#ip02) · [IP05](../../specification/INVENTORY_PROFILES.md#ip05) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04)

**Remaining work / completion conditions:**

- [ ] Re-run current pairing for partial pulls, duplicate/different-key commands, concurrent last-stock consumption and lost responses.
- [ ] Verify master/draft conflicts, immutable server-derived rows, atomic GL/stock/party effects and visible pending/rejected work.
- [ ] Preserve the bounded offline POS exception; disconnection must never enable general local Team financial authority.

**Specification 1.4 · awaiting verification**

- [ ] Bind the operation and retry key to canonical intent, schema, policy, source revision and allocations. Commit an €80 invoice, lose the reply, recover it, then reject €81 under the same key. Verify one original number and unchanged entries.
- [ ] Race different keys, interrupt each commit boundary, query status after restore and test old and incompatible clients. Preserve drafts and reject invalid numeric inputs before coercion.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09)

**Desktop 1.5 · awaiting verification**

- [ ] Edit the same draft from two windows, lose one submit reply and reopen. Prove one editor owner, a visible version conflict, one authoritative outcome, retained pending status and no duplicate sync or financial effect. Cancel Close all with unsaved edits and an unknown outcome. Reopen without losing either.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Bind allocation, scan, document, mobile event, capture, handover and close IDs to exact intent and current grants. Race two writers, drop replies and restart mid-run. Require one confirmed effect per child and reject a reused ID with different content.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Race owner transfer, invoice rating, period changes, payment and credit adoption across devices. Prove stable effect identity, status lookup, version conflict and exact replay with a lost reply. Reuse of a key with changed intent must fail.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Bind each command, local database, sync cursor, number series, queued event and reply to its original company and book. Race identical document numbers across companies, switch focus mid-request and confirm independent recovery with no retargeted write.
- [ ] Implement durable coordination, unique receiving records and per-leg replay protection. Lose an acknowledgement after one company commits. Preserve the committed side, surface the outstanding side and retry only the missing effect. Reject changed intent and duplicate business shares.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**M3 financial completeness · 1.9 · pending**

- [ ] Replace permissive floating-point posting with checked decimal input, exact storage and deterministic rounding through recovery. Bind replay to approved intent. A retry of 80 returns the first result and a changed 81 conflicts.
- [ ] Synchronise two independent payments of 70 against the same 100 before commit on PostgreSQL. Re-read the live item under lock. One applies, 30 remains. Repeat on AP and against cancellation. Capture command, voucher, allocation, numbering and restart evidence.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC02–FC04, FC35](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Bind every new intent to the effective package set and schema. Revalidate stale drafts, reject changed payloads and recover an authorised committed retry across an upgrade without rerunning handlers. Inject concurrent submission and lost acknowledgement. Prove one result and one logical event.

[XF04, XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Bind the exact decimal input, command ID, actor, company, policy, line, position and revision. Lock claims, remaining rights and charge shares before committing events, GL, audit, projections and outbox together. Race different IDs for the same last units, retry after a lost reply and reject changed intent without mutation.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW03, SW05, SW11, SW17, SW23, SW31, SW34, SW39, SW44–45](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Exercise concurrent edits, publication and lost acknowledgements. Surface a stale draft conflict, preserve both revisions and recover the original authorised result without duplicate activation or posting. Link isolated test outcomes to their exact revision.

[STU04, STU06](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Persist scoped operation, intent, revision and source-line allocations. Race separate requests for the last accepted quote, award, agreement, credit, delivery and receipt balances. Reject changed intent and duplicate supplier identity. Recover an unknown result after commit without duplicate documents, jobs or vouchers.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP04, SP08, SP14, SP16, SP18, SP22, SP35–36, SP40, SP42, SP50, SP53](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Race two planners and two stations for one proposal, resource interval or remaining claim. Commit only the permitted share. After a lost response return the exact receipt, reject changed content and leave no partial effects after failure.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP17, MP20, MP22, MP25, MP29, MP31, MP49, MP54–55](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Race two requests for the last available acquisition share or charge interval and a disposal against a run. Relate each operation ID to its exact payload and durable receipt. Reject stale or changed submissions. Recover lost replies and interrupted imports without repeated effects.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-18) · [FA07–08, FA20–23, FA47, FA51, FA53](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Race two firm bookings, two €200 orders against €290 and two proposals for six of eight hours. Test duplicated time, changed intent, different keys, synchronisation conflicts, expiry, process failure and lost replies. No overbooking, partial posting or duplicate consumption. Return the authorised receipt on replay and preserve unresolved work.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ07, PJ10, PJ13, PJ28–29, PJ46, PJ51–53](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT04–05, RT17, RT21, RT23–25, RT38, RT53](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R03, R04, R09, R10, R13, R14, R18, R26, R27](../../specification/retail/RETAIL_FINDINGS.csv) · [RV01–02, RV05, RV11](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Prove exclusive series and durable issue across disconnected tills. Replay after lost acknowledgement, distinguish altered content, resolve revocation and preserve issued facts through recovery.
- [ ] **RT04 · Number ownership.** Provision non-overlapping device series before the first offline sale. Try an unleased device, expired assignment, voided draft and receipt from a restored older counter. Original issued number survives. No number reused. Account for gaps, unissued blocks and replacements. Unqualified devices cannot issue receipts.
- [ ] **RT21 · Offline acceptance.** Disconnect two devices for at least 60 minutes with authorised cash sales. Attempt out-of-budget, stale catalogue and unapproved offline card or value spending. Reconnect in reverse order. Only permitted work issues. Preserve original numbers, timestamps, stock and tender controls. Every valid issued receipt converges once. Other Team submissions remain protected.
- [ ] **RT24 · Lock and revocation.** Issue valid offline work, close its original financial period or revoke its device before reconnect. Distinguish an expired permission before issue. Preserve evidence without new access. Route late work to authorised custody and a permitted accounting decision. Keep original occurrence date. No silent backdating or unrecorded sale.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E02, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current real backend/PostgreSQL E2E and interruption/concurrency cases; local UI guard tests alone are insufficient.

**Source/test references inspected (presence is not a new test result):**

- [lib/team/team_sync_runner.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/team/team_sync_runner.dart)
- [test/team_sync_runner_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_sync_runner_test.dart)
- [test/team_posting_guard_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_posting_guard_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)
- [tests/authority_guard.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/authority_guard.rs)

</details>

<a id="task-m3-t07"></a>

<details>
<summary><strong>M3-T07 — Partial: Enforce permissions throughout UI, reports, exports and server commands</strong></summary>

**Issue:** [M3-T07 #9](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F24, F27. **Acceptance:** A10, A17, A21, A22, A23, A24, A25, A28, A31, A33, A34, A35, A38, A43. **Screens:** SCR-C03, SCR-C04, SCR-C05, SCR-A01, SCR-A07, SCR-P01, SCR-P05, SCR-S06, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O08, SCR-A05, SCR-F04, SCR-F08, SCR-O02, SCR-W08, SCR-A02, SCR-C01, SCR-F07, SCR-O09, SCR-S07, SCR-A03, SCR-A04, SCR-C06, SCR-O11, SCR-O12, SCR-W06, SCR-W10, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-C02, SCR-S01, SCR-S02, SCR-S03, SCR-S08, SCR-A06, SCR-O10, SCR-W11.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Publish the preview, load, retry, approval and cost-view permissions to D and E. Include denial and mid-run revocation cases for links, exception lists and exported totals.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Enforce current company, assignment, recipient and purpose at search, read, replay, export, download, REST and MCP. Reject manager fallback, revoked offline work and cross-customer evidence. Test private notes, signatures and withdrawn access.

**Lead** · [SV08, SV51](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV05–07, SV12, SV27–28, SV46, SV52, SV54, SV57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Require the current principal at each command, read and replay. Eliminate privileged fallbacks. Test distinct markers in private notes, competitors, contacts and service attachments across sync, cache, portal, counts, Studio, exports, search, restore and logs. Verify scoped unlink, objection before send, retained holds and access after transfer. Obtain an independent privacy decision.

**Lead** · [CR07–09, CR25](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR04, CR10–11, CR14, CR16, CR19, CR22, CR26, CR31, CR40, CR43, CR48–52](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Test the role matrix, salary and bank changes, self-approval refusal and access after transfer or revocation. Inject markers in health, tax and payroll data. Prove absence from ordinary sync, cached devices, GL, search, attachments, Studio, exports, logs and restored copies before using real data.

**Lead** · [HP03, HP09, HP34](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP04, HP05, HP08, HP16, HP39, HP40, HP49, HP52, HP57](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Own the grants for each channel and action. Revoke during paging and tool calls. Inspect filters, field names, logs, attachments, counts, errors and related records for leaks.

[RM02, RM05, RM15](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Server role/company checks and dashboard document/field filtering exist. Existing generic search/list/form paths still need complete current-user scope qualification.

**Specification 1.14 · pending verification**

- [ ] Revoke cost and warehouse access mid-enquiry. Check grouped totals, pinned views, exports, cached results and import exceptions. No hidden quantity, cost or private mapping may leak.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IP09](../../specification/INVENTORY_PROFILES.md#ip09) · [IP10](../../specification/INVENTORY_PROFILES.md#ip10)

**Remaining work / completion conditions:**

- [ ] Review and remove privileged default/hard-coded-role paths where inappropriate; enforce record, field, company and export scope end to end.
- [ ] Verify approvals, segregation of duties, session revocation and forbidden actions after stale/offline sessions.
- [ ] Cover attachments, portal/report lookups and all navigation/deep links; presentation preferences must not grant permissions.

**Specification 1.4 · awaiting verification**

- [ ] Deny financial submit, cancel, period changes and protected self-approval to an administrator without separate grants. Test the positive grant and its removal at the server.
- [ ] Exercise a cost-restricted warehouse user, reassigned driver and read-only reviewer across direct links, history, cached results, exports, attachments, operation lookup and both UI and API.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Desktop 1.5 · awaiting verification**

- [ ] Revoke finance access while two windows are open. Check server responses, sync, cached rows, saved filters, labels, totals, clipboard, contextual commands, restored tabs, print and export with a restricted operator and finance user. Restrict a warehouse and credit view. Check linked panels, totals and shortage messages for leakage.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [DT13](../../specification/DESKTOP_WORKFLOWS.md#dt13) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Enforce planner, picker, loader, dispatcher, driver, receiver, cashier and supervisor grants in the Rust authority. Test restricted credit, customer and cost data, crew reassignment, denied offline replay, self-approval and a revoked device.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Separate terms maintenance, review authorisation, accrual, payment, release, write-off and reversal grants. Deny self-approval where independent review is required. Restrict simulator traces, original PDFs, provider usage, statement rows and exports across roles and companies.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Check tenant, membership, book, action, field and object on every request. Separate company roles from group administration, sharing, comparison, consolidation, approval, drill-through and export. Verify a local grant cannot post in a partner book.
- [ ] Test unequal rights, revoked membership, wrong links, delayed results, device lock and restored windows. Remove affected previews, suggestions, downloads and subscriptions. Suppress restricted names, costs and inferred totals. Prove unaffected companies continue.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Enforce separate grants for prepare, approve, post, settle, write off, release a hold, export, lock and reopen at the server. Administration and approval of one's own protected action are insufficient.
- [ ] Revoke access after preview and before commit. Try an old approval after a bank, amount or policy change. Check the original business, current grant and no financial effect or disclosure.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC04, FC05, FC28, FC33](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Implement host-side capability and hook dispatch for registered Rust extensions. Intersect actor, application and host grants at every command, job, report and export. Deny self-grant, cross-book links, stale or revoked access and attempts to bypass protected writes.
- [ ] Exercise missing or incompatible required handlers, resource limits and isolation failures through direct API and non-UI entry paths. Roll back affected operations and preserve unaffected scopes.

[XF02, XF04](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Prove separate grants for counting, recount approval, holds, stock release, short pick, write-off, cost inquiry, close and reversal. Deny self-approval and suppress restricted values in totals, exports, cached views, print and links. Recheck offline actions after reassignment or revocation.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW04, SW22, SW24, SW42, SW44](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Separate design, local source, preview, publication, activation, recovery and business grants. Deny direct links, API calls, support traces and cached results after revocation. Test an operator, a configurator and a developer without installation authority.

[STU01, STU02, STU04, STU06, STU07](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Separate quote publication, order amendment, credit exception, bid opening, supplier onboarding, bank verification, tolerance release and payment. Deny self-approval, stale authority and unauthorised Studio changes across UI, server, exports, cached views, output and jobs. Record the decision without exposing restricted data.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP01, SP03, SP18, SP31, SP33, SP40, SP43, SP47, SP50, SP54](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Separate authoring, release, quality disposition, cost review and reversal. Revoke a device with unsent work. Prove the server denies stale approval and protects costs in exports, print, previews and drill-through.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP01, MP03, MP07, MP21, MP26–27, MP36, MP45, MP48, MP50](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Separate preparation, approval, commissioning, valuation, physical verification and write-off. Restrict cost to authorised roles in all views, exports and jobs. Revoke a device with unsent work and refuse stale or foreign-company instructions on reconnect.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-11) · [FA02–03, FA19, FA31–32, FA48, FA50–51](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Separate contributor, project approval, cost and rate visibility, purchasing, billing, write-off, reopening and Finance duties. Reject self-approval and unauthorised work on hold. Test revoked access, deep links, attachments, search, totals, exports and extensions across companies. Hidden rates must also be protected in derived figures.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ03, PJ14, PJ25, PJ48, PJ50](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT02–03, RT16, RT24, RT30, RT37, RT48, RT55](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R02, R04, R07, R09, R12, R13, R15, R16, R17, R18, R21, R25, R26](../../specification/retail/RETAIL_FINDINGS.csv) · [RV10](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Deny unauthorised price, void, refund, count and export actions in Flutter and on the host. Require a separate approver and retain only restricted evidence.
- [ ] **RT03 · Operator and manager.** Sign a cashier into an enrolled till. Attempt a restricted override, own refund approval, drawer opening without sale and another store report. Revoke a manager between preview and commit. Record actual actors and device. Reject self-approval and stale authority. Hide restricted totals, attachments, costs and exports.
- [ ] **RT16 · Override and void.** Attempt an invalid rate, out-of-limit markdown, free item, quantity correction, price override, line void and full pre-sale cancellation. Change the basket after approval. Reject invalid or expired approval. Record reason, original values and supervisor. Release unused holds. After issue require a linked correction.
- [ ] **RT55 · Privacy and retention.** Inspect authorised examples of printed and digital copies, exports, diagnostics, support bundles and backup. Revoke a profile and exercise retention and anonymisation rules. No sensitive payment credentials in Atlas. Retain safe references. Customer consent and identity minimisation are distinct from accounting evidence. Mask cashier and cost details by role.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E02, E03, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Negative tests with distinct operational and finance users against the current backend, including hidden fields, exports, search and direct document links.

**Source/test references inspected (presence is not a new test result):**

- [lib/experience/team/team_access.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team/team_access.dart)
- [lib/platform/core_ui/src/views/generic_form_view.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/platform/core_ui/src/views/generic_form_view.dart)
- [lib/platform/core_ui/src/views/generic_list_view.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/platform/core_ui/src/views/generic_list_view.dart)
- [test/platform/core/list_filter_and_row_access_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/list_filter_and_row_access_test.dart)
- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)

</details>

<a id="task-m3-t08"></a>

<details>
<summary><strong>M3-T08 — Partial: Implement and qualify selected posting profiles and voucher preview</strong></summary>

**Issue:** [M3-T08 #10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T04.

**Requirements:** F01, F02, F05, F06, F07, F08, F10, F11, F12, F13, F14, F15, F16, F17, F19, F20, F21, F22, F23, F27. **Acceptance:** A02, A03, A04, A06, A11, A12, A20, A21, A23, A24, A25, A28, A30, A31, A32, A33, A34. **Screens:** SCR-F03, SCR-P05, SCR-S07, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-A04, SCR-A05, SCR-C05, SCR-F04, SCR-F08, SCR-O02, SCR-O10, SCR-W11, SCR-A07, SCR-F07, SCR-M01, SCR-M02, SCR-O01, SCR-O09, SCR-P02, SCR-P03, SCR-P04, SCR-S03, SCR-S05, SCR-D04, SCR-F05, SCR-M03, SCR-O11, SCR-O12, SCR-R01, SCR-S01, SCR-S08, SCR-W06, SCR-H02, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-W12.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Hand E a signed expected journal with separate debit and credit distributions, currency and dimension splits. Change the current policy and show inherited history stays unchanged.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Preview each SE decision under the active book. Separate covered cost, billable supplies and time, recovery, ordinary repair and independently approved improvement. Show zero effects and prove each posted source and reversal.

**Lead** · [SV32, SV49](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV18, SV35, SV43, SV50](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Define exact component and obligation controls. Trace the March bridge and atomic voucher through employee, tax, SSC, employer fund and paid state. Clear €320 project and €720 WIP estimates once. Test cent splits, reversals, provider overlap, incomplete imports and round-trip precision through the persisted GL.

**Lead** · [HP33, HP36](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP17, HP19, HP23, HP26, HP28, HP29, HP34, HP35, HP38, HP45, HP53, HP56](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Require explicit authorised invoice commands and existing preview, approval and locking rules. Prove immutable posted data, refused status edits and one linked correction. Prevent all posting through tools.

[RM07, RM08, RM09](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The posting engine, default account resolution and 16 shared legacy accounting fixtures exist. The selected policy-driven account/dimension/posting-role profiles and full preview contract are not qualified.

**Specification 1.14 · pending verification**

- [ ] Implement native policy and preview from independently approved Q07 cases. Vary account codes and reject ambiguous rules. Imported vouchers own their original effects. Demonstrate a native reversal after import without consulting a source reader.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03)

**Remaining work / completion conditions:**

- [ ] Implement versioned posting configuration for enabled common source/event families with account, dimension, date, currency and posting-role attribution.
- [ ] Show an explanatory preview with source line and resolution rule; revalidate source/configuration revisions atomically at commit.
- [ ] Preserve correction signs and historical profile snapshots; reject unknown enabled events, invalid decimals and missing accounts before effects.

**Specification 1.4 · awaiting verification**

- [ ] Freeze policy versions and the independent source-to-voucher expectation per enabled mode. Include exchange gain, exchange loss, distinct customer revenue, outbound freight, inbound freight, purchase freight surcharges and other purchasing charges.
- [ ] Compare each side, original signs, correction flag, role, dimensions, three currency bases and exact allocations. Exercise missing and ambiguous rules, zero classification, standard-cost change versus rounding, changed preview and different posting stages.

**Worked checks** · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09)

**Desktop 1.5 · awaiting verification**

- [ ] Review the signed voucher preview by source line and posting role at the same scope as its printout. Mark a changed source stale across open tabs and require renewed review before confirmation.

**Desktop checks** · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Approve distinct expected entries for delivery-note and enabled invoice stock policies, returns, clearing, handover, card settlement and authorised variances. Compare original and reversing vouchers. A route state change has no independent accounting effect.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Qualify scheme accounts and dates for accrual, credit, AP, source VAT, cancellation, forfeiture and recoveries. Compare exact vouchers and signed reversals. Manual adoption of a valid issued credit must add no ledger entry.
- [ ] Verify a free-text preview with separate income, VAT and dimensions per row, one customer open item and no stock. Compare the posted voucher, correction and restricted write-off to approved expectations.

[Settlement](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#settlement) · [Free-text billing](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#billing) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Resolve local book, chart, tax, currency, dates, sequences and overrides independently of shared templates. Preview both sides of an authorised pair and its mapping versions. Reject missing or conflicting rules without altering issued documents.
- [ ] Version directional relationships, counterparties, reciprocal accounts, prices, unit mappings, approval limits, transfer of title and dates. Require separate authority for automatically posting the receiving side. Prove identical codes do not merge two companies.

[Shared records](../../specification/MULTI_COMPANY.md#masters) · [Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**M3 financial completeness · 1.9 · pending**

- [ ] Preview the exact profile revision, role, signed side, account, dimensions, line shares and transaction, base and reporting values. Reject invalid decimal text, unknown, group and protected accounts, tied rules and stale previews before numbering.
- [ ] Demonstrate 10 split as 3.33, 3.33 and 3.34 after reordering. Reverse original shares. Match each active profile to independently approved business examples including the Q07 gaps. A balanced total alone cannot pass.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC01–FC03, FC06, FC36](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Bind extension proposals to the preview, policy and package revision. Recheck under lock. Reject stale or undeclared effects. Prove handler failure leaves no voucher or numbering residue and cancellation uses the recorded basis.

[XF04, XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Freeze exact scale, supported valuation, rounding residual owner, financial dimensions, inventory, COGS, interim, variance and transit accounts. Compare physical posting on and off, invoice versus Delivery Note issue, negative policies, standard returnables and movements between balancing units. Missing or ambiguous rules block posting.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-15) · [SW01, SW20, SW24, SW32–35, SW50](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Compare Studio preview with the approved voucher policy for the same synthetic inputs. Verify previews consume no live numbers and produce no official effects. Reject a stale policy or changed approval at real submission.

[STU07, STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Preview and post direct and staged sales, authorised zero, delivery interim, GRNI relief, provisional supplier clearing, variance, credit, service and tax roles. Prove balanced SP56 and fail atomically on a changed profile, missing account, invalid amount or period change.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP01, SP10, SP21, SP41, SP44, SP50, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Approve the 27 economic decisions, including events with no financial effect. Preview and reconcile materials, time, overhead, custody, loss, receipts, WIP and settlement by book. Prove separate actual and standard examples and reversals.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-17) · [MP01, MP09, MP33–35, MP40–43, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Define versioned G13 rules for recognition, CWIP, component lives, calendars, residuals, methods, allocations, currency, impairment, revaluation, held-for-sale, partial retirement and reversal. Show each source share and balanced distribution by book before approval.
- [ ] Qualify AV01–28 with the responsible streams. Prove a €1 basis over 60 periods never produces a negative final charge. Rebuild revised estimates prospectively, preserve prior charges, protect charge rights across revisions and prove no corporate GL entry from the memorandum book.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-8) · [FA03–07, FA11–20, FA25, FA27–30, FA33–37, FA40–41, FA43, FA45, FA54–56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Version and approve PV01–32, including no-entry events, cost source, rate, funding, recognition, WIP and reversal. Lock spending and contract shares. Freeze original changes, caps and rates. Compare billed, earned, retained and collected balances across periods.
- [ ] Prove the €320 labour accrual and €10 final difference separately from reuse of existing expense. Reject duplicate depreciation and internal sales. Reconcile the worked job with #17 and #37.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-12) · [PJ05, PJ09–11, PJ15–16, PJ22–24, PJ29, PJ31–32, PJ34–36, PJ38, PJ55–56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT05, RT13–14, RT18–19, RT23, RT32–36, RT39–41, RT44, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R04, R06, R08, R10, R11, R12, R13, R18, R19, R20, R21, R22, R23, R24, R26, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV01, RV03–04, RV06–09, RV12–13, RV17, RV19–26, RV29](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Reconcile all applicable posting and no-effect cases. Compare drawer, clearing, revenue, tax, inventory, fees, deposits and customer liabilities by source. A balanced but misclassified entry fails.
- [ ] **RT19 · Split settlement.** For €23.60 accept €10 cash and €15 confirmed card. Compare tender detail, receipt, drawer, provisional view, official ledger and report. Try a missing tender code. Store €1.40 change. Debit drawer €8.60 and card clearing €15. Credit revenue €20 and tax €3.60. No trade receivable. Reject unknown mapping.
- [ ] **RT33 · Gift value.** In the deferred-value example sell a €50 gift card, redeem €30, then attempt €25. Test reversal, expiry, replacement and another issuer. Separately test a tax-at-issue profile. €20 remains on the first basis. Liability reconciles by issuer. No second sales or tax entry at the wrong event. Expiry has a documented accounting decision.
- [ ] **RT36 · Cash movements.** Top up €20 from the safe, remove €50 in a sealed bag and pay an approved €5 expense. Require independent bag acceptance and try a missing and repeated bag. Transfer custody through transit. Expected drawer €73.60 on the split sale. Safe €80 after acceptance from €50 opening. No extra revenue or duplicated expense.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Independent expected debit/credit distributions and subledger/stock/tax outcomes for each selected profile; historic fixture counts alone cannot qualify a policy.

**Source/test references inspected (presence is not a new test result):**

- [src/posting/engine.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/engine.rs)
- [tests/fixtures.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures.rs)
- [test/accounting_contract_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/accounting_contract_test.dart)

</details>

<a id="task-m3-t09"></a>

<details>
<summary><strong>M3-T09 — Partial: Complete CRM, quotations, pricing, sales orders and credit control</strong></summary>

**Issue:** [M3-T09 #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F04, F05, F06, F07, F12, F13, F14, F16, F20, F21, F22, F27. **Acceptance:** A04, A05, A07, A09, A21, A25, A28, A31, A32, A33, A34, A35, A42. **Screens:** SCR-S01, SCR-S02, SCR-S03, SCR-S04, SCR-S05, SCR-S06, SCR-P02, SCR-O04, SCR-C05, SCR-C06, SCR-F03, SCR-O01, SCR-O09, SCR-S07, SCR-A07, SCR-F04, SCR-F05, SCR-F08, SCR-O11, SCR-R01, SCR-W01, SCR-W02, SCR-H04, SCR-A01, SCR-A04, SCR-A05, SCR-C02, SCR-O10, SCR-A02, SCR-A08, SCR-C03, SCR-C04, SCR-D04, SCR-W06.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Give #34 an opening order with two identical products on different lines and one partially committed share. Carry forward only outstanding demand. A new price or credit rule must leave history intact.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Own the shared S02 timeline, deduplicated intake, owner, independent deadlines, escalation, knowledge, replies, remedy and reopen. A copied reminder stays due. An ambiguous send requires enquiry. Verify basic resolution without dispatch.
- [ ] Issue alternatives with revision, coverage, payer, expiry, cap and approved variations. Allow a single authorised conversion and recover its job after retry. Keep renewal, warranty and settlement separate.

**Lead** · [SV01, SV05, SV17](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV02–03, SV06–07, SV09, SV13](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#desk) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Capture, review identity collisions, qualify, nurture, transfer and reopen with dated owners, first-response clocks and preserved activities. Require a next action, recover ambiguous replies, protect notes and book capacity once.
- [ ] Keep one forecast basis per need, including alternative bids, dates, currency, probability, competitors and partial losses. An approved handover produces one party link and one draft after failure or retry. Support prospect-only preparation without activating credit.
- [ ] Release only approved current quotations. Race expiry, opposite decisions and partial awards. Of ten offered and six accepted, order four once. Two remain accepted, four undecided. Confirm the binding win once. Recheck exact price, agreements, availability and credit. Prevent a second project or retail commitment.
- [ ] Demonstrate campaign authority and attribution after returns, case ownership, objection handling, renewal reviews, targets and customer history through collection. Show that copying a reminder keeps it due. Reconcile all 24 CRM outcomes and the related selling interfaces to the linked checks with Sales and Finance.

**Lead** · [CR02, CR04, CR06, CR11–18, CR20, CR27, CR29, CR32–33, CR35–38, CR42–43](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR01, CR03, CR05, CR07, CR19, CR21, CR23–26, CR28, CR30–31, CR34, CR41, CR44–49, CR51, CR53–54, CR56–57](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Evidence so far.** Source inspection found seven conflicts (CF02, CF04, CF05, CF12 and CF15–17). The independent [examples](../../specification/WORKED_ACCEPTANCE_CASES.md#crm-run) and register checks exercise reference results only. Native, database, integration and physical-device approval remain open.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Define the employee commission entitlement at the approved commercial event. Bind beneficiary, share, trigger and revision. Prove that a broker payment and customer rebate cannot become employee earnings.

**Lead** · [HP30](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Deliver the first sales-order draft through REST with repeated item lines. Test credit restrictions, a stale edit and eligible draft retirement. Compare read-only MCP with the permitted order view.

[RM04, RM06, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** CRM/selling metadata, conversion actions, quotation status, pricing and fulfilment helpers exist.

**Specification 1.14 · pending verification**

- [ ] Reserve against eligible supply for the exact order line. Narrow the warehouse claim to a lot without a second deduction. Show a shortage on a conflicting order and release the original once.

[IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [IP05](../../specification/INVENTORY_PROFILES.md#ip05)

**Remaining work / completion conditions:**

- [ ] Complete leads/opportunities/activities and quote-to-order history; forecasting must not post GL.
- [ ] Qualify prices, discounts, promotions, charges, credit limits, payment terms and schedules, preserving explicit zero prices.
- [ ] Handle repeated item lines, mixed positive/negative exchanges and stable line-level fulfilment/billing references.

**Specification 1.4 · awaiting verification**

- [ ] Prove one customer and quotation after a lost reply. Verify agreement limits, expiry, cancellation and dated price and discount precedence. Retain the frozen price after confirmation.
- [ ] Hold €1,050 exposure against a €1,000 limit without recounting invoiced deliveries. Verify +10/−2 gives +8 and N4 +3/−3 preserves two warehouse tasks at zero net.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11)

**Desktop 1.5 · awaiting verification**

- [ ] Enter 30 order lines without a mouse. Paste repeated items and an invalid rate, navigate to the exact error, correct, preview, apply and undo. Recheck prices and credit limits. Keep the grid at 150% scaling. Keep stock linked to the active line. Test the Central shortage, pinning and offline local save with no reservation. Revalidate on reconnect.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Expose remaining order demand by stable line after all routes, holds and fulfilled shares. Split a repeated item across two runs, separate two addresses and block the last-piece race. Recheck credit and prevent direct delivery from consuming committed route quantities.

[Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Carry sales pool, group, delivery mode, Incoterm and shipping rule through order and fulfilment. Preserve overrides. Author a Trade Agreement Journal and matrix, simulate using the issuing rules and publish an approved version atomically.
- [ ] Apply eligible end discounts after line discounts. Verify €9.99 across three €33.33 rows with an excluded €20 row. A credit must reproduce original terms. Keep rebate eligibility separate.
- [ ] Compare before enforcing due and critical dates, invoice tolerance, payment-days exemption and exposure. Keep €50 excess on €1,050 against €1,000. Validate and consume an exact one-use release at its stage. Recheck order, dispatch, billing and direct free-text charges.

[Commercial terms](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#pricing) · [Credit control](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#credit) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Publish shared party identities, price lists and discounts by approval. Keep separate local trading accounts, credit terms, holds and overrides. Show the winning price and preserve the original version after group changes.
- [ ] Check local and pooled credit using dated rates and deduplicated commitments. Prove the €1,050 group exposure against a €1,000 limit and race the last €100 with two €75 orders. Require independent releases without disclosing other balances.
- [ ] Generate or match a linked purchase order once from an approved intercompany sale. Accept a purchase-initiated pair without a creation loop. Track revisions, remaining quantities, price differences and blocked partners.

[Shared records](../../specification/MULTI_COMPANY.md#masters) · [Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Retain pricing precedence, sequential discounts, promotion and coupon evidence, apportioned freight and the credit decision. Discounts of 10% then 5% on 100 give 85.50. Surface the difference against 85.00.
- [ ] Test disputed instalments, hold release and settlement after notice preparation. Suppress stale notices and keep selected commissions separate from Customer Rebates.

[Billing and output](../../specification/CORE_FINANCE.md#reference) · [FC19, FC39](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Own the sample credit-review rule and approval records through the shared Rust interface. Exercise 100.00 and 100.01, wrong-book and revoked approval, changed amounts and ordinary credit controls with the application absent.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Resolve packs, variants, effective prices and approved substitutions. Distinguish gross demand, committed stock, free now and dated promise. Show 104 local against 120 requested. Do not spend remote stock automatically. Replan shortages once and preserve each repeated order row.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-7) · [SW02, SW12, SW14, SW26](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Supply the credit review package and linked approval to D. Create the overlay in Studio and prove the €100.00 and €100.01 boundaries, wrong-book and revoked approval and vanilla credit behaviour under XF05.

[STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Prove party and site qualification, opportunity handover, consent, versioned offers and pro formas, expiry, partial acceptance across channels, conversion and amendment. Race the same acceptance twice and preserve the original promise, remaining quantity and short-close reason.
- [ ] Explain published price selection, zero versus absent, eligible line and end discounts, bundles, promotions, charges, schedules, blanket releases and rounding. Recheck local and shared credit at release, promise and reserve by source line and trigger traceable replenishment. Show one winner in a concurrent credit race.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-6) · [SP02, SP04–19, SP28, SP30–32, SP36–37, SP49, SP51–52, SP54, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Consume matching forecasts once. Preserve protected orders, changed demand, frozen supply and dated pegging. Distinguish firm availability from capacity-dependent promises. Reproduce the 115 demand, 80 make example.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-7) · [MP10–13, MP16, MP18, MP52](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Preserve estimate, risk allowance, quoted price, cost, accepted revision and payer. Convert an approved split award once, keeping the remainder. Reject invalid or foreign awards. Retain the €430 estimate margin on repricing. Exercise free work, a disputed milestone and an approved scope change.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-3) · [PJ02, PJ05, PJ09, PJ15, PJ33](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT06, RT12, RT15–16, RT34–35](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R05, R07, R09, R20](../../specification/retail/RETAIL_FINDINGS.csv) · [RV22–25](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Use the same published quote from label through checkout and return. Test eligibility, stacking, overrides, coupon contention, commissions, credit and return reversals.
- [ ] **RT12 · Published prices.** Publish future shelf and member prices in two stores. Reprice at the exact boundary with a customer change and a stale offline revision. Compare label, grid, basket, receipt and return. One approved price basis and version per line. Record shelf discrepancy, override and re-consent. Preserve original terms on return.
- [ ] **RT15 · Promotions.** Apply 10% then 5% on €100. Separately allocate a €1 basket discount across equal €10 lines, including a return. Exercise bundle, mix-and-match, exclusive and sponsor-funded offers. €85.50 first result. Stable allocations €0.34, €0.33, €0.33. Return original shares only. Preserve funding and prevent stacking forbidden offers.
- [ ] **RT35 · Coupons and commission.** Claim one unique coupon from two registers. Test shop-funded, supplier-funded and rejected claims. Accrue 5% commission on eligible €20 net then return half. One authorised redemption. Record sponsor claim or discount once. Commission €1 then €0.50 net. Reverse exact source and avoid a second incentive.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current order/pricing and credit-control scenarios, partials and mixed exchanges; exact source-line identity survives every conversion.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/crm](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/crm)
- [lib/modules/selling](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling)
- [test/pricing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pricing_test.dart)
- [test/hub_conversion_fulfilment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_conversion_fulfilment_test.dart)

</details>

<a id="task-m3-t10"></a>

<details>
<summary><strong>M3-T10 — Partial: Complete sales delivery, free-text invoices and credits, service and recurring billing</strong></summary>

**Issue:** [M3-T10 #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12). **Owner area:** Flutter + backend. **Dependencies:** M3-T08 M3-T09 M3-T17.

**Requirements:** F02, F04, F05, F06, F08, F10, F14, F15, F16, F17, F19, F20, F21, F22, F27, F28. **Acceptance:** A04, A05, A06, A07, A11, A21, A23, A24, A25, A26, A27, A28, A31, A34, A41. **Screens:** SCR-S07, SCR-S08, SCR-W05, SCR-S04, SCR-S06, SCR-O07, SCR-F04, SCR-F08, SCR-O02, SCR-P05, SCR-A05, SCR-C01, SCR-C04, SCR-C05, SCR-C06, SCR-F05, SCR-M01, SCR-M02, SCR-O05, SCR-O06, SCR-O09, SCR-O10, SCR-W11, SCR-A03, SCR-A04, SCR-D03, SCR-D04, SCR-F03, SCR-M03, SCR-O11, SCR-O12, SCR-W03, SCR-W06, SCR-H04, SCR-S01, SCR-S02, SCR-A07, SCR-F07, SCR-S03, SCR-S05, SCR-W12.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Supply the first linked sale, delivery, invoice and partial payment to A, B and E. Trace each posted source portion once and block duplicate stock, tax, communications and rebate earning on replay.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Share an approved allocation across job, project and visit invoices. Prove 8 hours less 2 posted and 3 held leaves 3. Reject 4, cancel only that hold and show 6 available. Reject malformed or zero quantities and retain agreed zero rates.
- [ ] Reconcile mixed cover, deposit, part billing, tax, signed price credit and unbilled balance. Drafts cannot close jobs, consume stock again or inflate revenue.

**Lead** · [SV18, SV31, SV33](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV13–14, SV17, SV32, SV34–35, SV39](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Carry issued share and recipient evidence to billing and retail. Reconcile posted net value, linked credits, original attribution, first and repeat purchase dates and commission sources. Keep receipts, reprints and pro formas separate from a new sale.

**Support** · [CR28, CR39, CR42, CR44](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Carry the approved commission source through delivery, partial invoicing and credits. Retry the event and prove one remaining employee right. Keep the sale and the payroll obligation distinct.

**Support** · [HP30](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Expose delivery, invoice, credit and service lines with stable source links. Run the Review rule through an approved invoice command. Refuse direct edits of posted totals and automated repeat billing.

[RM04, RM08, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Sales Invoice and Delivery Note server posting, existing forms, conversion and recurring-invoice helpers are present; broader lifecycle and automated Team routes remain incomplete.

**Specification 1.14 · pending verification**

- [ ] Dispatch the selected eligible lot and show the separately allocated issue cost. Bill without a second stock issue. An imported invoice cannot issue new stock, mail or fiscal work.

[IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP07](../../specification/INVENTORY_PROFILES.md#ip07) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03)

**Remaining work / completion conditions:**

- [ ] Qualify direct and staged sales, partial deliveries/invoices, repeated lines, goods-before-billing and permitted billing-before-goods.
- [ ] Complete cash/service/free-text billing, instalments, dunning and recurring generation through official Team commands.
- [ ] Reconcile quantity, revenue, tax, COGS, receivables and source links without duplicate goods or billing effects.

**Specification 1.4 · awaiting verification**

- [ ] Deliver six, invoice four and collect €50. Show four units on hand, €20 interim and €30 open under the sample policy. Compare direct, staged and early billing and the physical-GL switch. Retry and reverse without duplicate goods.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08)

**Desktop 1.5 · awaiting verification**

- [ ] Keep order, delivery, invoice and payment open. Use keyboard-only conversion and drill-through, preserving unsaved lines and position. Match Q03 with no repeat goods or posting on navigation.

**Desktop checks** · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Generate route documents from verified load lines with exact sales, pick and tracking links. Block early departure. Fail one stop and resume only its missing documents. Prove one stock issue under each enabled policy and preserve ordinary partial and direct sales.

[Warehouse](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#warehouse) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Implement native S07 Free Text Invoice and Free Text Credit Note modes with description, income account, quantity, rate, discount, inclusive or exclusive VAT and dimensions per line. No item, stock, order, dispatch, COGS or automatic ordinary rebate. Preserve ordinary item checks.
- [ ] Extend Rust posting, contract and settlement targets to produce one protected voucher and one independent customer open item per document. Preserve internal number, external reference, output, dates and original line limits through partial credit, cancellation and amendment.
- [ ] Prove €100 at 18% plus €50 at 0% posts €168. Allocate €59 credit and €100 receipt to leave €9. Undo only the receipt allocation for €109 due plus €100 unapplied. Verify statement, voucher, ageing, tax and controlled write-off with T12–T14.

[Free-text billing](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#billing) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Link partial dispatch to an expected receipt and authorised sales billing to the correct supplier invoice share. Enforce each issuer's numbers, currency, tax, period and approval. A blocked buyer and a lost reply must leave exactly one seller result.
- [ ] Keep free-text charges, credits, service and recurring invoices with their issuer. Reuse shared party identity only through an approved local account. Verify legal output, local settlement and no stock movement for item-free lines.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Distinguish delivery, invoice and collection. Bill six of eight delivered units once and preserve the interim 20. Run the independent Q03 free-text example including its 168 invoice, 59 credit, receipt and undo. Require line accounts and tax with no goods effect.
- [ ] For subscriptions bill 10 of 30 days at a cycle price of 90 once for 30. Replay, cancel, credit approved unused service and reconcile earned and deferred amounts separately.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC10, FC14, FC38](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Extend Sales Invoice through the public package interface. Show the review field and action. Deny the unapproved 100.01 case in Flutter and via direct API. Authorise a valid credit sale, retry and reconcile one 100.01 receivable and revenue posting.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Give each fulfilled share exactly one issue owner. Keep routed allocations protected from direct sales. For delivery of six and billing of four, recognise €40 cost and retain €20 delivered unbilled under the interim profile. Preserve free-text neutrality, zero-net gross lines and the matching return path.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW13, SW15–16, SW28, SW30, SW33](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Use Customise this form on an authorised invoice and return to the unsent draft. Verify an ordinary sales user sees the credit panel and no Studio controls. Refuse an unapproved direct API call and reconcile the single authorised posting.

[STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Trace collection, delivery, eligible grouped or split invoices, service intervals, cash sales, authorised early billing and retained interim. Repeated items at different rates must consume only their selected lines. Preserve original output and instalments and reconcile tax, cost, AR and cash.
- [ ] Retry recurring service and cross-channel claims safely. Separate non-stock free-text invoices and credits from returns, allocation, refund and rebates. Demonstrate SP56 with Purchasing and expose remaining billable and creditable shares.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP07, SP11–13, SP16–18, SP20–28, SP30–31, SP49, SP51–52, SP54, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Bill only accepted service against customer-owned inputs and return unused property. Link credits to original charges and keep customer materials out of inventory value. Follow finished sales to the production lots.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP39](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Link the approved disposal share, invoice or credit, proceeds, tax, derecognition and gain or loss. Prove partial sale and scrap, remove only the retired share and keep a separate, balanced buyer acquisition on an intercompany sale.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-13) · [FA36–37, FA39](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Select only eligible work through cutoff. Hold six of eight hours plus a reimbursable item. Edit, remove, reject and expire drafts. Release unused shares. Race the same units. Link posted lines, official rights, journal, tax and receipt exactly once.
- [ ] Prove split funding, ceilings, milestone approval, deposit, credit and reissue, certification, retention, linked company and service billing. A draft or free-text invoice cannot silently exhaust or recreate approved work.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ21, PJ25–28, PJ30–33, PJ39, PJ41, PJ56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT13–14, RT18–19, RT26–27, RT29, RT43–44, RT49, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R06, R08, R10, R11, R12, R15, R16, R17, R22, R23, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV03–04, RV14, RV18, RV28–29](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Implement one sale across fulfilment, tender, collection, output and delivery. Refuse unexplained short payment and duplicate billing of a collected order.
- [ ] **RT18 · Change and tender coverage.** For €23.60 present €25 cash. Try a short payment, negative input, €25 card only and a zero-value approved exchange. Only cash can fund €1.40 change. Record gross received and net retained. Reject unfunded sales or excess card. Zero due closes under policy without fictitious tender.
- [ ] **RT43 · Order collection.** Pick a prepaid order for store collection and a deposit-backed order with a balance due. Race courier dispatch against till handover. Cancel an expired pickup. Release one reserved share, collect only the balance. Honour prior billing and stock ownership. No second receipt of cash, revenue, issue or route collection.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Source -> delivery -> invoice -> collection across period boundaries, plus mixed lines, retry and service-only paths.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/selling/hub_document_conversion.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_conversion.dart)
- [test/invoice_status_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/invoice_status_service_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t11"></a>

<details>
<summary><strong>M3-T11 — Partial: Complete procurement, intercompany orders, receipts and supplier-invoice matching</strong></summary>

**Issue:** [M3-T11 #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13). **Owner area:** Flutter + backend. **Dependencies:** M3-T08 M3-T17.

**Requirements:** F04, F05, F07, F08, F12, F13, F14, F15, F16, F17, F19, F20, F21, F22, F27. **Acceptance:** A04, A05, A06, A11, A12, A19, A21, A23, A24, A25, A28, A30, A31, A34. **Screens:** SCR-P01, SCR-P02, SCR-P03, SCR-P04, SCR-P05, SCR-P06, SCR-O03, SCR-O04, SCR-O05, SCR-O07, SCR-C05, SCR-F04, SCR-F08, SCR-O02, SCR-O10, SCR-S07, SCR-W11, SCR-C01, SCR-F05, SCR-F06, SCR-M02, SCR-O01, SCR-O09, SCR-W03, SCR-W04, SCR-W07, SCR-H04, SCR-H08, SCR-S01, SCR-S02, SCR-D01, SCR-F03.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Supply a prior receipt, a partial supplier bill and a late charge. Reconcile unbilled units with B and the interim account with A. Include an asset purchase without a second receipt.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Place and partially accept a controlled external repair. Match supplier bill and custody to actual scope. Reconcile a €30 recovery request, €18 approval, €12 denial, €10 collection and €8 open independently of customer billing.

**Lead** · [SV16, SV44](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV20, SV49](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#cover) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Demonstrate that one organisation may be a prospect in one company, customer in another and supplier in a third. Reuse an approved identity without copying buyer permissions, supplier banking details, terms or balances into CRM.

**Support** · [CR05](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Approve a €100 employee travel claim with €40 advanced. Require evidence, tax and project allocation. Pay €60 once. Try both reimbursement routes and block duplicate supplier cost, AP settlement or wage expense.

**Lead** · [HP31](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Trace partial purchase receipt and supplier matching with scoped supplier and intercompany links. Neither channel may disclose the other company through a shared reference.

[RM02, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Purchase documents, receipt/invoice server posting, conversion and duplicate-bill checks exist.

**Specification 1.14 · pending verification**

- [ ] Receive part of a line into inspection under the effective profile. After restoring prior history, bill the outstanding share and clear its interim amount once. Reject an unknown required lot.

[IP01](../../specification/INVENTORY_PROFILES.md#ip01) · [IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [HI02](../../specification/HISTORICAL_IMPORT.md#hi02)

**Remaining work / completion conditions:**

- [ ] Complete requests/RFQs/comparison, supplier defaults/scorecards, approvals, tolerances and service acceptance.
- [ ] Support many receipts per invoice and partial/cross-period invoices with exact allocated interim amounts.
- [ ] Reconcile received-not-billed, tax, stock cost, expenses and payables; invoicing must not receive the same goods again.

**Specification 1.4 · awaiting verification**

- [ ] Route purchase demand to P02. Compare equivalent units and currencies, split awards once, control supplier call-offs, duplicate references and service evidence. With zero tolerance block a bill for 90 against 80 received.
- [ ] Receive 100 at €10, bill 40 at €12. Under immediate capitalisation clear €400, add €80 value and post €480 payable. Check €600 remaining accrual, €1,080 inventory and no duplicate receipt.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11)

**Desktop 1.5 · awaiting verification**

- [ ] Compare offers in adjustable panes, paste a supplier schedule and correct invalid UOMs before applying. Enter the receipt by keyboard. Validate receipt variance and matching by immutable line after sorting.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] For enabled capture, resolve supplier rules and attachment duplicates across devices. Route only reviewed drafts to supplier invoice, order or journal. Preserve source, corrections, matching controls and manual entry. A rescan or retry must not duplicate work.

[Capture and AI](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#controls) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04)

**Multi-company 1.8 · awaiting verification**

- [ ] Generate a reciprocal sales order from a purchase once. Match the seller's dispatch to an expected receipt. Require buyer confirmation for physical receipt, including partial, rejected, short and in-transit quantities.
- [ ] Generate the linked supplier invoice from authorised billing shares. Match purchase order, goods and billing independently. Exercise price, currency, tax and lock differences, controlled approval and retry without double stock or payables.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Trace order, service acceptance or receipt, bill, expense and open payable. Bill 40 of 100 received at 10 for 12 each. Relieve 400, capitalise 80 under Q04 and leave 600 accrued. Protect supplier references across imports and concurrent submissions.
- [ ] Test approved early billing, partial and duplicate lines, unpaid supplier expenses, late credits and different company policies. Match each reciprocal item and preserve unsettled differences for consolidation.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC11, FC14, FC30](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Validate an application-defined supplier reference through receipt and matching. Check each leg of linked trade under its own active revision and grants. Preserve destination privacy and prevent duplicate receipts after refusal.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Receive 80 owned and two supplier-owned rejects against 100 ordered. Show 20 open and block billing 90 before additional receipts at zero tolerance. Match partial bills to the correct receipt portions and resolve charge, transit, early bill and partner-title exceptions. Reconcile SW50 with FC31.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-6) · [SW06–07, SW12–13, SW21, SW29, SW32, SW37, SW50](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Reuse a scoped supplier reference in the design preview and import path. Deny unrelated book data on linked purchases. Verify preview does not accept a receipt, reserve a number or expose another company's package.

[STU04, STU07](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Qualify suppliers and payee changes. Prove demand, commitment, approved requisition, versioned RFQ, comparable offers, partial and split awards, agreement release, acknowledged schedules, amendments and short-close. Reconcile capacity, budget, performance and paired-company links.
- [ ] Test partial receipts, rejected goods, certified services, invoice before goods, duplicate reference across channels, cumulative tolerances, dispute and payment eligibility. For 100 received at 10 and 40 billed at 12 prove GRNI 600 and inventory 1,080 before sales. Test many receipts, final cents, subsequent credit, late costs and SP56.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-15) · [SP02–03, SP10, SP13, SP15–16, SP19, SP26, SP32–49, SP51–52, SP54, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Turn approved buy shares into orders once, replan around a late receipt and trace a supplier-held lot through partial output, loss, unused returns and the matched service invoice.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-8) · [MP13–15, MP17–18, MP26, MP38, MP44](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Demonstrate the purchase-to-charge workflow by 31 January with Finance and the host owner. Cover order approval, receipt accrual, direct and matched bills, partial bundles, construction, repairs, improvements, foreign purchase and credits. Prevent duplicate tax, vendor balance or capitalisation.
- [ ] Show eligible, claimed and remaining quantity and amount by line. Distinguish an operating repair from replacement and require linked derecognition. Reconcile later price changes, receipt clearing and each company’s separate leg.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-6) · [FA05–09, FA12, FA26–27, FA39–40, FA56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Trace a €400 commitment from request to order. Accept €240, match €200 and prove €160 still committed and €40 accrued. Match the last €40 at €44 plus €8.80 tax. Add €4 to cost once. Cancel only the unused amount.
- [ ] Test simultaneous spend, rejected subcontract work, supplier retention and credits, employee claims, exchange rates and intercompany work. Reconcile source, budget, receipt, AP and GL.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-8) · [PJ10–11, PJ17, PJ20, PJ39–41, PJ56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT10](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Replenish against usable store stock and inbound supply. Follow the selected purchase through receipt and matching without duplicating a transfer or an ordered quantity.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** PO -> partial receipts -> partial/many-receipt invoices -> settlement, including goods/billing timing and duplicate invoice rejection.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/buying](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/buying)
- [test/duplicate_supplier_bill_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/duplicate_supplier_bill_test.dart)
- [test/hub_document_conversion_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_document_conversion_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t12"></a>

<details>
<summary><strong>M3-T12 — Partial: Complete independent goods returns, credits, refunds and exchanges</strong></summary>

**Issue:** [M3-T12 #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14). **Owner area:** Flutter + backend. **Dependencies:** M3-T10 M3-T11 M3-T13 M3-T20.

**Requirements:** F04, F05, F06, F07, F08, F09, F13, F14, F15, F16, F18, F19, F20, F21, F22, F27, F28. **Acceptance:** A07, A08, A09, A10, A12, A22, A23, A24, A25, A26, A27, A28, A31, A34. **Screens:** SCR-W06, SCR-P06, SCR-S07, SCR-O08, SCR-F04, SCR-O02, SCR-F05, SCR-M02, SCR-O09, SCR-C05, SCR-M01, SCR-O11, SCR-S08, SCR-W10, SCR-W12, SCR-W13, SCR-H04, SCR-O10, SCR-S01, SCR-S02, SCR-S06, SCR-D04.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] On a restored copy return the second of two repeated lines. Match the original lot and cost, retain any held units and show the remaining credit entitlement after a retry.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Follow customer custody, depot intake, loan, exchange, returned core, repaired unit, collection and authorised remedy. Separate goods, claim, credit and refund decisions and retry each without duplication.

**Lead** · [SV15](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV02, SV16](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#cover) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Follow a short delivery from complaint to authorised return, credit and refund decisions. Repeat a partial remedy and credit. Preserve original attribution and sales split. No extra stock, payment, promise, commission or reopened opportunity.

**Support** · [CR28, CR40–41, CR44](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Apply a return to the original employee commission share. Link an approved difference if already paid. Prove partial and repeated returns leave one corrected balance, with no second deduction.

**Support** · [HP30](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Expose returned quantity, financial credit, refund eligibility and original links separately. A read or replay must never repeat an exchange or refund.

[RM08, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Return flags, source-document links, reversal logic and stock-return tests exist. Full independent goods/credit/money limits and disposition policies are not accepted.

**Specification 1.14 · pending verification**

- [ ] Return against the exact earlier portion. Preserve lot or serial, original cost and remaining credit rights. Hold damaged stock outside free quantity. Retry without duplicating goods or cash.

[IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06)

**Remaining work / completion conditions:**

- [ ] Support goods-first, credit-first, combined and price-only corrections, paid-invoice refunds and advance refunds.
- [ ] Preserve original price/tax/discount/cost, return reasons, quarantine/damage, warehouse/UOM/batch/serial provenance.
- [ ] Enforce separate return, credit and settlement limits under concurrent requests, including zero-net mixed exchanges.

**Specification 1.4 · awaiting verification**

- [ ] Choose the second of two same-item, same-warehouse lines at €8 and €12. Restore €12 even after reordering. Reject ambiguity, excess and competing returns. Prove N4 and the independent €10 price credit and refund without stock movement.

**Worked checks** · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05)

**Desktop 1.5 · awaiting verification**

- [ ] Sort repeated items with distinct origin costs. Select the second source line by keyboard and context menu. Confirm goods, credit and refund stay separate through navigation and paste validation.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Separate undelivered, later returned, planned pickup, damaged, quarantine and redelivery outcomes. Verify the original issue, warehouse, lot, invoice row and pricing share. Require one goods return and one permitted credit. Redelivery of an existing billed share cannot bill again.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Support standalone and linked partial free-text credits with historical accounts, tax and dimensions. Race remaining net, VAT and total limits. Prove a reference alone leaves credit unallocated. Reverse dependencies before cancellation. Reject this credit type for manual rebate matching.
- [ ] Reproduce original end discounts and reverse only eligible rebate shares on linked returns, including after transfer, payment or a threshold change. Keep goods, credit and refund independent.

[Free-text billing](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#billing) · [Calculation](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#claims) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Link both companies' return, cancellation, credit and replacement shares to the original pair. Verify partial returns, a closed partner period and replay. Preserve separate inventory, tax, cost and cash decisions and reconcile the remaining quantities.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08)

**M3 financial completeness · 1.9 · pending**

- [ ] Preserve separate quantities for physical return, original cost, price credit, settlement and refund. Restore the second repeated line at its original 12. Verify price-only credits have no stock effect.
- [ ] Return 20 from a receipt of 120 against 100 once. Exercise discounts, write-off limits, cancellation and partial undo on separate copies. Check source tax, cash, inventory, entitlement and remaining item after each step.

[Receivables and payables](../../specification/CORE_FINANCE.md#items) · [FC10, FC12, FC16, FC18](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Cancel or credit an extended invoice after a rule upgrade. Retain the original basis and reference, check current authority, and prove a retry cannot return the same goods or refund the same value twice.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Return the exact second €12 issue despite a first €8 line and different row order or destination. Lock cumulative rights against concurrent reuse. Keep holds, replacement, supplier return, price-only credit, cash and attributable later cost separate. Verify mixed +3 and −3 remain two tasks and €12 net cost.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW27–30](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Preview the extended credit or return with a restricted role. Keep original policy and linked approval visible only as authorised. Verify no real refund, reversal or stock return until the official command succeeds.

[STU07, STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Run goods-first, credit-first, combined, price-only, replacement, mixed exchange, supplier debit and refund paths. Lock original rights separately across channels and test competing requests. Use the corrected layer for SP56, reverse eligible discounts, taxes and rebates and account for unapplied credit without automatic cash movement.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP11, SP25–29, SP46, SP54, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Trace a delivered lot after recall. Quarantine its return until disposition. Preserve the reversal, credit and exchange chain. A return cannot silently release other held lots or duplicate usable inventory.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-15) · [MP37](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Reverse retirement through linked corrections in the right period. Resolve dependent collection, tax, stock or credit events first. Restore exact component cost, accumulated balances and charge eligibility once, preserving the original sale and protected periods.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-13) · [FA38](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Reverse settlement, authorise a one-hour quantity credit, reissue once and apply a separate price concession. Restore only that approved hour. Reconcile the original invoice, corrected entitlement, tax and payment trail without rewriting prior postings.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ30](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT27–32](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06, R15, R16, R19, R21](../../specification/retail/RETAIL_FINDINGS.csv) · [RV14–16, RV18–19](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Return against original price, tax, unit, cost, quantity and remaining tender. Complete partial exchange and controlled exceptions with separate physical and financial outcomes.
- [ ] **RT27 · Partial return.** Return one of yesterday’s two units on a new till. Use the original sale revision and its original card payment. Attempt a further two units simultaneously at another till. New receipt in the current open shift. Refund €11.80 once, restore €6 eligible cost and €1.80 tax. Only one unit remains returnable.
- [ ] **RT29 · Exchanges.** Credit €11.80 and replace with €14.16, then equal and lower priced alternatives. Interrupt between the two legs and repeat the same intent. One linked exchange with both goods and tax legs. Collect €2.36, zero or approved refund respectively. No duplicate reservation, receipt or tender.
- [ ] **RT30 · Exceptions and disposition.** Try a missing receipt, outside-window return, different outlet of the same company, different company, repeated serial, quarantine and damaged goods. Separate policy and approval for each exception. Independent company route where required. Inspection stock stays unavailable. Preserve the return and any later write-down.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Original-source return fixtures, partial/over-return rejection, credit without goods and goods without refund; compare each ledger independently.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/selling/hub_document_lineage.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_lineage.dart)
- [test/ledger_returns_stock_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_returns_stock_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t13"></a>

<details>
<summary><strong>M3-T13 — Partial: Complete dated AR/AP, employee payments, payment allocation, advances, cash and bank reconciliation</strong></summary>

**Issue:** [M3-T13 #15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15). **Owner area:** Flutter + backend. **Dependencies:** M3-T08.

**Requirements:** F04, F05, F06, F07, F08, F09, F14, F17, F19, F20, F21, F22, F27, F28. **Acceptance:** A06, A08, A09, A23, A24, A25, A26, A27, A28, A31, A35, A41. **Screens:** SCR-M01, SCR-M02, SCR-M03, SCR-M04, SCR-S08, SCR-P05, SCR-O07, SCR-F04, SCR-O02, SCR-O10, SCR-S07, SCR-F05, SCR-F06, SCR-O09, SCR-A04, SCR-A05, SCR-F03, SCR-F07, SCR-F08, SCR-O11, SCR-O12, SCR-W11, SCR-H01, SCR-H03, SCR-H04, SCR-H05, SCR-H07, SCR-H08, SCR-S01, SCR-S04, SCR-S06, SCR-P03, SCR-P04, SCR-P06.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Supply a partially paid opening invoice, advance and unapplied amount. Apply and undo a later match between older records. Reconcile original due dates and residuals by currency at both cutoffs.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Apply deposits and partial receipts by payer and currency. Reconcile recovery, vendor settlement, employee payment, returns, credits and reversals. Keep drafts and denied claims out of collectable balances.

**Lead** · [SV34](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV16, SV33, SV44, SV50](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Reconcile exposure, delivery, invoice and allocations on the dated customer overview. Hold €850 plus €200 against €1,000. Replace each prior contribution once. Separate unapplied credits, refunds and disputed balances. Keep supplier and unrelated group balances outside the card.

**Lead** · [CR40](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR36, CR39](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Prove HP38 before general payment reuse. An employee and supplier share a code. Refuse the generic path before posting, settle €100 once through employee control and reverse it with €0 AP impact. Test advances, loans, mandates, verified beneficiaries, dual release, unknown responses, partial rejection, confirmed returns and remittance matching.

**Lead** · [HP29, HP38, HP40, HP41, HP42](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP09, HP16, HP31, HP44](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Compare dated AR/AP, allocations and outstanding amounts after one partial settlement and a retry. Keep bank details out of restricted fields and tool responses.

[RM04, RM09, RM16](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Payment Entry, settlement, deposits, guided payments, bank import/matching and statements exist; some foreign-currency deposit and refund paths remain restricted.

**Specification 1.14 · pending verification**

- [ ] Continue a partially paid imported invoice. Apply payment, undo and a later backdated match. Tie historical and current residuals to original dates by party, currency and book.

[HI02](../../specification/HISTORICAL_IMPORT.md#hi02) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06)

**Remaining work / completion conditions:**

- [ ] Separate money movement from allocation, with settlement/undo history, split tenders, overpayment, write-off, cash discounts and partial refund.
- [ ] Qualify customer/supplier advances, cash/bank transfers, fees, ordinary cheques and posting-versus-clearing dates.
- [ ] Reconcile bank imports/rules and historical AR/AP cutoffs without double-booking cash or allocating twice.

**Specification 1.4 · awaiting verification**

- [ ] Reconcile €80 invoice, €50 receipt and allocation undo with no second bank entry. Repeat dated partial undo for customer and supplier, distinguishing €60 open from €40 net.
- [ ] Record, monitor, expire and release a bank guarantee under authority. Reject duplicates and verify no automatic cash or GL entry from tracking.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] Allocate from the keyboard with a filtered invoice list open. Keep selected versus total amounts separate, preserve pending work and verify the allocation, undo and bank effect in linked tabs.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Record partial and multi-invoice tenders, credit use, driver clearing, cheque maturity, handover and cashier session under the chosen policy. Test duplicate cashier claims, late receipts and variance investigation. Transfer the exact captured total on confirmation. Distinguish an unhanded receipt, a counted variance and a ledger mismatch. Reconcile card and bank independently without a second receipt.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Extend target resolution, live balances, ageing, split receipt, allocation, undo, refunds and authorised small-balance write-off to free-text open items. Block payment above remaining due from the document. Prove undo changes no cash.
- [ ] Reconcile adopted credit, deduction, AP transfer, bank payment and remaining entitlement separately. A supplier payable cannot automatically repay a loan. Ensure a worksheet transfer already posted is matched without a new payment.

[Free-text billing](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#billing) · [Settlement](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#settlement) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Link buyer payment and seller receipt references. Keep bank, allocation, advances, exchange differences and clearing company-owned. Exercise partial and unmatched settlement. Evidence on one side cannot mark cash received by the other.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**M3 financial completeness · 1.9 · pending**

- [ ] Align Flutter settlement choices and server eligibility for invoices, credits, approved party openings and adjustments, unpaid expenses and advances. Preserve dated allocations and partial undo, instant cash, unapplied amounts and historic AR/AP separately. Prove the two-payment race with [#8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8).
- [ ] Match individual and grouped bank legs including fees, provider clearing, own transfers, cheques, dishonour and driver cash. Validate mandates and beneficiary changes. Reconcile 1075 less 100 to 975, and 100 gross less fee 3 to payout 97, with no second collection.
- [ ] Qualify refunds, discounts, write-offs, disputes, dunning, supplier differences, currency changes and the approved 80 borrowing against a 100 invoice. Keep external provider delivery evidence with [#40](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40).

[Receivables and payables](../../specification/CORE_FINANCE.md#items) · [FC04, FC10, FC14–FC23, FC26, FC37, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Attempt a settlement from an extension action with insufficient rights and then an authorised allocation. Reconcile one payment and allocation through the official service. Reject attempts to write balances directly.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Separate warehouse receipt, driver cash, card clearing, cashier session, customer credit and refund. Distinguish a missing €2 capture from a €2 count variance. Reject duplicate handover or refund. No match, refund or settlement may recreate the goods.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW17–18, SW28](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Verify a Studio preview cannot allocate or release money or acquire payment rights. Confirm the approved credit example produces one correct receivable and an authorised settlement still uses the normal service.

[STU07, STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Prove advances, instalments, payment discounts, refunds, netting where approved, partial settlement and undo. Reconcile statements by cutoff, held and eligible AP, changed beneficiaries and paid amounts. A later receipt or payment must leave the earlier SP56 statement unchanged.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP03, SP13, SP17, SP21, SP23, SP25, SP27, SP29, SP39, SP43–44, SP46–47, SP49, SP51, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Match both subcontract directions to accepted shares. Reconcile partial service bills and credits, advances, dated open balances and settlement. Neither custody nor service payment creates another material receipt.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP38–39](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Reconcile supplier payments, customer proceeds, insurance recovery, FX settlement, collection and reversal to their original open items. Separate compensation and gain or loss. Replaying a receipt must leave one settlement.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-13) · [FA33, FA36, FA38, FA40](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Apply a €300 advance once against the €700 tax-free example. Prove €400 still open. Limit refunds to available credit and undo settlement before reversal. Reconcile travel advances, foreign currency settlement, unapplied amounts and cash separately from project revenue.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-16) · [PJ17, PJ30, PJ32, PJ40](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT19–20, RT31–33, RT36, RT39, RT41–42, RT49, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R04, R08, R10, R11, R12, R15, R18, R19, R21, R23, R24, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV03–04, RV06–09, RV12–13, RV16–17, RV19–21, RV27](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Reconcile split payment and partial repayment through terminal, clearing, bank, credit and dispute. Query uncertain outcomes before retry. Match the €15 to €14.55 bank and €0.45 fee.
- [ ] **RT20 · Card state.** Simulate a decline, timeout after capture, status query, delayed success and failure of a second tender. Retry a cancellation before capture and reversal after capture. No second charge. Unknown stays unresolved until reconciled by external identity. Reverse or refund confirmed partial funding under approval. No unfunded receipt.
- [ ] **RT31 · Refund limits.** Reserve €11.80 against a €15 card payment. Race a second refund over the balance. Simulate unknown refund state, provider rejection and approved fallback. Remaining capacity €3.20 once committed. Unknown stays held. A rejected transfer leaves a payable until exactly one approved route pays it. Never silently replace with cash.
- [ ] **RT32 · Store credit.** Issue €12 customer credit instead of an approved cash refund. Spend €7 then try to spend €6 twice, including another store. Lose a response. Liability €5 after spend. No simultaneous cash refund or second credit. Disallow spending outside the issuer or permitted group agreement.
- [ ] **RT41 · Bank settlement.** Settle €15 gross card with €0.45 fee and €14.55 payout. Match a subsequent €11.80 card refund, missing batch, duplicate callback and split bank credit. Clearing returns to zero after both events. Net bank €2.75. Sales unaffected by settlement. Trace every gross payment, fee, reversal and deposit.
- [ ] **RT42 · Disputes and rounding.** Dispute €8 of a settled capture. Test resolution both ways and reversal. Separately apply a supported cash increment and foreign-currency clearing with dated rate and fee. Dispute and fee separate from commercial return. No automatic inventory move. Explicit base difference and cash rounding. Disallow unconfigured currencies.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Payment, cancellation/unallocation, partial/overpayment, FX and import/retry fixtures against current Team authority.

**Source/test references inspected (presence is not a new test result):**

- [test/guided_payment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/guided_payment_test.dart)
- [test/deposit_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/deposit_test.dart)
- [test/bank_matching_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/bank_matching_service_test.dart)
- [test/customer_statement_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/customer_statement_test.dart)
- [tests/c5_authority.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/c5_authority.rs)

</details>

<a id="task-m3-t14"></a>

<details>
<summary><strong>M3-T14 — Partial: Qualify Malta payroll rules and filings, generic tax, charges and signed corrections</strong></summary>

**Issue:** [M3-T14 #16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T08.

**Requirements:** F05, F06, F07, F08, F10, F14, F15, F17, F19, F20, F21, F22, F27. **Acceptance:** A03, A11, A12, A23, A24, A25, A26, A27, A28, A29, A31, A32, A33. **Screens:** SCR-F05, SCR-S07, SCR-P05, SCR-S05, SCR-O07, SCR-F04, SCR-O02, SCR-M02, SCR-O09, SCR-F06, SCR-F08, SCR-M01, SCR-M03, SCR-O11, SCR-O12, SCR-W01, SCR-W06, SCR-H02, SCR-H03, SCR-H04, SCR-H06, SCR-H07, SCR-H08, SCR-F03, SCR-F07, SCR-O10, SCR-S03.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Give E independent dated tax controls and signed credit examples across a rate change. Reconcile historical tax and a later correction to their own periods without regenerating either.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Apply the correct tax basis per charge, covered share, deposit and original signed credit. Prove €9 illustrative tax on €90 and €1 on the €10 credit. Reconcile the posted and corrected amounts by period.

**Support** · [SV18, SV32, SV34](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Qualify the dated Malta matrix independently. Cover WRO and collective terms, COLA, statutory bonus and allowance, overtime, FS4, seven 2027 schedules, FSS methods, caps and exceptions, Class 1 A–F, eligible Mondays, employer fund and benefits. Validate FS5, FS3, FS7, amendments and the current submission route against actual control totals.

**Lead** · [HP20, HP21, HP22, HP23, HP24, HP25, HP26, HP27, HP28, HP46, HP47](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP18, HP31, HP33, HP43, HP48, HP50, HP53, HP56](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Reconcile posted tax and signed charge allocations including exact decimal scales, currency and residuals. Reject client overrides of calculated amounts.

[RM04, RM09](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Tax templates/calculation, inclusive pricing and tax transactions exist. The revised common configuration/role matrix remains to be qualified.

**Specification 1.14 · pending verification**

- [ ] Compare historical taxable basis, signed correction, tax date and relief with independent controls. A later policy change must leave earlier tax unchanged. No duplicate tax on replay.

[HI03](../../specification/HISTORICAL_IMPORT.md#hi03) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05)

**Remaining work / completion conditions:**

- [ ] Qualify inclusive/exclusive, exempt, recoverable/nonrecoverable tax, rounding and selected configurable withholding.
- [ ] Trace discounts/charges and tax recognition to original sources and corrections; preserve signed debit/credit correction conventions.
- [ ] Require Malta payroll declarations, returns and amendments under F27. Keep unrelated country returns, fiscal certification and specialist tax branches deferred.

**Specification 1.4 · awaiting verification**

- [ ] Compare signed corrections, independent side and tax basis. For three €0.05 lines at 10% half-up expect €0.03 by line or €0.02 by invoice. Freeze the selected rule, reverse exactly and reject malformed amounts.
- [ ] Qualify sales and purchase freight and charge treatments separately, including tax and capitalisation with one liability.

**Worked checks** · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09)

**Desktop 1.5 · awaiting verification**

- [ ] Verify signed amounts, currencies, precision and line versus invoice rounding across pasted values, the tax review, saved draft and authorised printed output.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Check inclusive and exclusive free-text amounts and original tax on credits. For taxable payable claims of €10 each at evidenced 0%, 5% and 18%, require €2.30 VAT and €32.30 payable. Block missing evidence and inconsistent manual-credit tax.
- [ ] If classification approval is enabled, require Finance approval by company, sale or purchase, group, code and effectivity. Material changes invalidate approval. Protect history and keep source-specific mappings private.

[Settlement](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#settlement) · [Finance](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#finance) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Multi-company 1.8 · awaiting verification**

- [ ] Resolve each company's tax identity, treatment, rounding, date, charge and credit rules independently. Reconcile cross-currency differences and preserve local tax returns after group eliminations and reversals.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09)

**M3 financial completeness · 1.9 · pending**

- [ ] Qualify tax determination, compounding order, inclusive and exclusive pricing, apportionment, exemptions and original credit shares. Recover 12 of 20 input tax on 100 and post 108 cost against AP 120. Verify the 0.03 versus 0.02 rounding policies.
- [ ] Prove half payment and undo release and restore 10 deferred tax once. Reconcile invoice versus payment timing, a 90 payment and 10 withheld and remitted, return version and late correction. No duplicate recognition.

[Tax and withholding](../../specification/CORE_FINANCE.md#tax) · [FC24, FC25, FC39](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Recompute tax and charges on the server for an extended document and its correction. Reject a package-supplied override of protected tax values. Reconcile to the approved standard policy for the same inputs.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Separate recoverable tax, nonrecoverable duty, freight, restocking fees and corrections. Match each charge to one owner and assign only approved cost to stock or consumed units. Replay and reverse a source-specific adjustment without repeating the payable, tax or physical movement.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW28, SW37](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Attempt a protected tax override in the designer and on the server. Refuse it and reconcile a permitted extended invoice and correction to approved tax inputs, including the no-tax credit fixture.

[STU07, STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Test tax and rounding by line and eligible end discount, charges, inclusive and exclusive prices, currency, non-recoverable purchase amounts, credits, free text and direct sales. Demonstrate reproducible totals on splits and the final fraction, including SP56.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-7) · [SP09, SP11, SP13, SP23, SP25, SP34, SP43, SP51, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Prove tax, currency, rounding and signed credit handling on partial outside processing. Separate recoverable tax from absorbed cost and forbid a second charge on retry.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP38](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Trace output tax from approved disposal to its tax evidence and exact signed reversal. Separate net proceeds from tax. For the worked sale collect €15,000 once and show €12,500 proceeds, €2,500 tax and €420 gain.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-13) · [FA36](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Validate tax on employee expenses, mileage, supplier receipts and recharges under declared profiles. Reject duplicate claims. Reconcile recoverable tax, customer credits, revised taxable bases and rounding to the original source and return period.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-16) · [PJ17, PJ30](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT08, RT13–15, RT29, RT33, RT42](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R05, R07, R08, R15, R19, R20, R21](../../specification/retail/RETAIL_FINDINGS.csv) · [RV18, RV20–21, RV27](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Prove the two-unit inclusive example totals €23.60 throughout. Compare mixed rates, weighted units, penny allocation, changes of terms and partial reversal.
- [ ] **RT13 · Tax-inclusive checkout.** Ring two units at €11.80 inclusive of an illustrative 18%. Compare to two at €10 exclusive. Check both the amount requested before tender and the posted receipt. Both produce €20 net, €3.60 tax and €23.60 due. Never ask for €27.85 on the inclusive fixture. Any change after preview needs fresh agreement.
- [ ] **RT14 · Mixed tax and rounding.** Use €11.80 at 18% inclusive, €10.50 at 5% inclusive and €4 zero rated. Return the second line. Run a residual-cent case and cash rounding separately. Original net €24, tax €2.30, gross €26.30. Return €10.50 with €0.50 tax. Allocate rounding once and explain tender rounding outside the tax base under the sample policy.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Independent source/tax/voucher fixtures at event and period cutoffs; no jurisdictional compliance claim from generic calculation tests.

**Source/test references inspected (presence is not a new test result):**

- [test/hub_tax_engine_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_tax_engine_test.dart)
- [test/tax_inclusive_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/tax_inclusive_test.dart)
- [test/tax_return_builder_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/tax_return_builder_test.dart)
- [tests/fixtures.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures.rs)

</details>

<a id="task-m3-t15"></a>

<details>
<summary><strong>M3-T15 — Partial: Complete GL, accruals, FX, fiscal close, controlled reopening and group eliminations</strong></summary>

**Issue:** [M3-T15 #17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T08 M3-T13.

**Requirements:** F04, F05, F06, F07, F08, F09, F11, F12, F14, F15, F16, F19, F20, F21, F22, F23, F27. **Acceptance:** A13, A16, A19, A20, A21, A24, A25, A27, A28, A30, A31, A32, A33, A35. **Screens:** SCR-F01, SCR-F02, SCR-F04, SCR-F06, SCR-F07, SCR-P03, SCR-P05, SCR-O03, SCR-O05, SCR-O06, SCR-A04, SCR-C05, SCR-F08, SCR-O02, SCR-S07, SCR-W11, SCR-A07, SCR-C01, SCR-F03, SCR-M02, SCR-O01, SCR-O07, SCR-O09, SCR-P02, SCR-P04, SCR-P06, SCR-W12, SCR-W13, SCR-A01, SCR-A05, SCR-D03, SCR-F05, SCR-M03, SCR-O11, SCR-O12, SCR-S08, SCR-H01, SCR-H02, SCR-H04, SCR-H05, SCR-H07, SCR-S02, SCR-M01, SCR-O10.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Provide expected period, year-transfer and consolidation results. Pair intercompany vouchers and show a mismatched account hidden by a balanced total. Include these controls in the 24 February close.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Reconcile service expense, approved capital work, payable, recovery, payroll allocation, FX and late cost to the original and corrected periods. Reject an unapproved closed-period rewrite and duplicate labour cost.

**Lead** · [SV50](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV34, SV49](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Freeze rate direction, reporting currency and knowledge date on a pipeline snapshot. Reproduce €1,540 gross and €670 weighted. Later changes must leave the published figures reproducible. Missing rates block complete totals. Forecast FX creates no journal.

**Support** · [CR45–46](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Replay a retroactive change across closed service periods. Preserve issued pay, recompute later cumulative balances, post only the authorised difference and trace amendments, cash and cost shares. Reconcile employer controls, recharges and group eliminations.

**Lead** · [HP43](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP07, HP35, HP37, HP42, HP46, HP51](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Test closed-period refusals, group-only visibility and FX and elimination evidence at a fixed cutoff. Prevent a group role from browsing ungranted company journals.

[RM02, RM09](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Server journals/expenses/deposits, base-currency stamping and one authoritative period lock exist. Several automatic journal-generating paths still submit locally and are refused in Team.

**Specification 1.14 · pending verification**

- [ ] Reconcile opening, period activity and year transfer once per book. Trace late postings through authorised corrections, counterparty pairs and group totals. Reject a balanced voucher on the wrong account.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI02](../../specification/HISTORICAL_IMPORT.md#hi02) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05)

**Remaining work / completion conditions:**

- [ ] Route enabled recurring/accrual/deferral, year-end and other generated journals through official commands.
- [ ] Qualify dimensions, allocations, realised/unrealised FX, reporting currencies where selected and controlled period reopening.
- [ ] Distinguish fiscal opening and closing from ordinary category-zero journals and settlements. Qualify mandatory group reporting and any selected extra books.

**Specification 1.4 · awaiting verification**

- [ ] Prove USD 100 at €0.90, €0.92 and €0.95 gives €2 revaluation and €3 additional net gain. Inspect realised and reversal entries and all signed correction fields.
- [ ] Reject reopening by lock or administration rights alone. Require a separate grant, previous lock, reason and audit. Test a stale client at period close.

**Worked checks** · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] Enter a balanced journal by keyboard, paste a draft range, confirm debit and credit totals, drill to the original and reversal, and block changes to locked or posted rows.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] When the Journal Entry Worksheet is selected, deduplicate bank-transfer CSV by external row identity across files. Validate VAT, dimensions and balance, approve a frozen preview and link vouchers. Resume and reverse safely. Keep bank matching separate.

[Finance](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#finance) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04)

**Multi-company 1.8 · awaiting verification**

- [ ] Implement company-owned ledgers, posting calendars, locks and independent year-end. Map company accounts and dimensions to a dated reporting group. Freeze rates and fiscal cutoffs. Reject incomplete mappings, double inclusion and missing FX.
- [ ] Preview, independently approve and post balanced group-only adjustments and eliminations for reciprocal balances, turnover, cash movements and unsold margin. Keep local books intact, release on resale once and audit a superseded close.
- [ ] Prove the €1,000 reciprocal balance, €160 unrealised margin, €540 consolidated gross profit and €1,340 assets. Verify translation from 140 to 145 creates a new version while retaining the first.

[Consolidation](../../specification/MULTI_COMPANY.md#reports) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Control manual and generated journals, aliases, allowed AR/AP offsets, recurring entries, distributions, accrual reversal and prepayment release. Reconcile the 30 accrual then 34 bill and the first 10 of 120 deferred. Guard control accounts, immutable originals and approvals.
- [ ] Prove FX gains of 5 cumulatively or 55.20 carrying value after partial settlement on a separate copy. Isolate financing principal and fees. Reconcile local books before group translation and eliminations.
- [ ] Issue and lock a complete period. Run year-end once, reject stale writes, independently approve reopening, recognise a further 6 expense and reclose. Preserve the 96 original and 90 revised transfer, one carry-forward and both statement versions.

[Opening and close](../../specification/CORE_FINANCE.md#close) · [FC05–FC08, FC26, FC28, FC30, FC36, FC37, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Try an extension action against a locked period, control account and group-only journal. Prove the normal grant and close rules hold, no unauthorised entries appear and signed results remain reproducible after package changes.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Reconcile inventory, GRNI, delivered asset, interunit balances, transit and title at the same cutoff. Eliminate €20 unrealised profit on four owned units with €5 internal margin each in the example. Preserve both local books, closed periods and issued versions across recost, reopen and reversal.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-10) · [SW20–21, SW36, SW39, SW41](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Try to use preview, publish or activation rights to change a locked period, control balance or issued report. Confirm denial and unchanged issued books through a package upgrade.

[STU07, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Reconcile supplier commitments separately from liabilities. Show cutoff FX, accrued rebates, open clearing, local balances, linked intercompany documents, timing exceptions and authorised eliminations. Reopening must preserve original decisions and earlier reports.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-17) · [SP29, SP34, SP36, SP47, SP49](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Bridge opening WIP, period additions, relief and remaining work through the fiscal lock. Reconcile overhead sources, unmatched costs, close blockers, approved corrections and group books at both cutoffs.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-18) · [MP40–41, MP46, MP53](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Reconcile cost, construction, accumulated depreciation, impairment, reserve, disposal, FX and control accounts by book and cutoff. Reject an unexplained difference or unsupported journal. Prove closed-period correction, controlled reopening, prior snapshots, next due rights and group reconciliation.
- [ ] By 28 February reconcile the first close after takeover. Test day boundaries, leap year, changed life, idle status, held-for-sale and late price changes. Keep prior decisions reproducible.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-16) · [FA09, FA13–14, FA18, FA24–25, FA29–30, FA34–35, FA38–40, FA43–46, FA55–56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Independently reconcile conditional earnings, unearned invoices, retention, receivables, labour, WIP, loss assessment, FX, construction and group elimination. Test the €960 reduction to €3,840 earned and the change from €840 asset to €1,160 liability. Require signed explanations for exceptions.
- [ ] Block financial close with unresolved rights, balances or work. Require authorised reopening. Carry the open job into a new year without renewed billing rights. Preserve the €100 March result as issued and the €96 final result.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ03, PJ11, PJ16, PJ19–20, PJ34–41, PJ43–45, PJ55–56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT24, RT38–40, RT42, RT45–46, RT50, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R04, R08, R11, R12, R13, R18, R19, R22, R23, R24, R26, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV11–12, RV26–27, RV30–31](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Authorise and correct variance once, reconcile clearing across cutoffs, trace cross-company statements and prove that Z or consolidation never reposts receipts.
- [ ] **RT39 · Variance and correction.** Approve €0.60 short. In a separate case count above expectation. Recount after the period is locked and authorise correction. Post the exact difference in the right direction once. Keep original count, signed Z and issued books. Corrections link a new version and permitted date.
- [ ] **RT40 · Statement posting.** Summarise already posted receipts. Separately import source-only detail and statement-only external activity. Try overlapping dates, switched ownership and repeated totals. No second revenue, tax, inventory or tender. Explicit per-effect coverage. Reject overlap or insufficient detail for declared rights. Show receipt-to-statement bridge.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current C5 authority/period-lock cases plus cross-period FX, automated journal and year-end/opening reconciliation.

**Source/test references inspected (presence is not a new test result):**

- [test/year_end_close_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/year_end_close_service_test.dart)
- [test/team_books_lock_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_books_lock_test.dart)
- [test/team_e2e/team_authority_c5_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_authority_c5_e2e_test.dart)
- [tests/c5_authority.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/c5_authority.rs)

</details>

<a id="task-m3-t16"></a>

<details>
<summary><strong>M3-T16 — Partial: Complete item, warehouse, reservation and traceability operations</strong></summary>

**Issue:** [M3-T16 #18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F02, F04, F05, F07, F13, F14, F15, F16, F18, F19, F20, F21, F22. **Acceptance:** A05, A09, A10, A17, A19, A20, A21, A22, A24, A25, A28, A31, A34, A35, A41. **Screens:** SCR-W01, SCR-W02, SCR-W03, SCR-W04, SCR-W10, SCR-P04, SCR-W07, SCR-W09, SCR-S04, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-O02, SCR-W11, SCR-O09, SCR-D03, SCR-F05, SCR-O11, SCR-P03, SCR-S05, SCR-W05, SCR-S02, SCR-S03, SCR-C05, SCR-H03, SCR-O10, SCR-S01, SCR-W06, SCR-W13.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Freeze the position, lot, serial, custody and status mapping with E. Include held stock, an incomplete status, and two bins sharing a pool. Verify eligible quantity separately from carrying value.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Keep serial inventory, installed unit, financial asset, metering history and customer custody distinct. Trace site transfers, loan equipment, kit availability, batch substitutions, unused returns and van shortages.

**Lead** · [SV11](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV15, SV19, SV24, SV29–30, SV40–41](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Keep stable need, option, product, unit and schedule identities for alternatives and repeated items. Resolve a bundle, quantity break and explicit zero price through the applicable terms. No demand or reservation from speculative offers.

**Support** · [CR17, CR35](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Read items, positions, reservations, lots and location restrictions under two roles. Check trace links and filter permissions against the active Inventory Profile.

[RM02, RM10](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Stock/item/warehouse metadata, UOM conversion, availability and stock checks exist; full dimension, reservation and warehouse-work coverage is not qualified.

**Specification 1.14 · pending verification**

- [ ] Deliver editable Inventory Profiles with all five decisions, configurable tracking requirements, allocation stages, handling units, status restrictions, release dates and safe conversions. Prove unique identities and reject overlapping claims.

[IP01](../../specification/INVENTORY_PROFILES.md#ip01) · [IP02](../../specification/INVENTORY_PROFILES.md#ip02) · [IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [IP05](../../specification/INVENTORY_PROFILES.md#ip05) · [IP06](../../specification/INVENTORY_PROFILES.md#ip06) · [IP07](../../specification/INVENTORY_PROFILES.md#ip07) · [IP09](../../specification/INVENTORY_PROFILES.md#ip09) · [IP10](../../specification/INVENTORY_PROFILES.md#ip10) · [IP11](../../specification/INVENTORY_PROFILES.md#ip11) · [IP12](../../specification/INVENTORY_PROFILES.md#ip12)

**Remaining work / completion conditions:**

- [ ] Support enabled variants/barcodes/UOMs, batches/serials/expiry, stock status and item/warehouse account mapping.
- [ ] Separate tracking dimensions from financial cost pools; preserve immutable posted dimension facts.
- [ ] Qualify reservations, picking/putaway and quality holds; expected returns and reservations must not create physical stock.

**Specification 1.4 · awaiting verification**

- [ ] Reserve six, dispatch four and explain the two remaining. Verify item, unit, bin, lot, serial, warehouse and ownership constraints. Deny duplicate serial use and disclosure of restricted cost.

**Worked checks** · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Desktop 1.5 · awaiting verification**

- [ ] Use multi-warehouse filters and saved item views. Open availability and lot detail by keyboard or right-click. Verify unit, warehouse scope and restricted cost fields after switching roles. Exercise S04 with W03. Confirm 104 free at Central versus 142 overall, a 16-piece local shortage and no reservation for the unsaved draft. Ignore obsolete lookup replies.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Link Picking Hub and handheld work to the route release. Claim lists, scan cases, loose units, locations, lots and serials, approve actual shortages and return only the remainder to planning. Reject a wrong vehicle, wrong route, duplicate document, excess loading or stale pick.

[Warehouse](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#warehouse) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Keep linked item and packaging defaults distinct from a decision to charge, issue, track custody or grant a rebate. Verify overrides, group membership and unit conversions by effective date.

[Commercial terms](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#pricing) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Publish product, unit and barcode identities to named companies. Resolve local codes, tracking, prices, taxes, costs and overrides. Detect alias conflicts and incompatible units. Keep independent warehouses, lots, serials and reservations.
- [ ] Show permitted availability by owner, unit, site and freshness. Prove 8 plus 7 gives 15 available for comparison while a local request for 9 fails in the first company. Suppress hidden quantities and costs. Offer a linked trade request.

[Shared records](../../specification/MULTI_COMPANY.md#masters) · [Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Freeze item, unit conversion, warehouse, owner, quantity and source-row identity at reservation and release. A reservation alone creates no journal.
- [ ] Use repeated item rows and changed master data to prove delivery, return and later valuation trace to the original row in the correct company.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC12](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Own the sample lot-inspection Rust rule and custom Inspection record using the shared contract. Check selected lot, warehouse, owner and approval. Block mismatches without consuming reservations or changing balances.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Release variants, substitutes, packs, units, barcodes, shelf life, owner and warehouse hierarchy with leaf, status, mixing and capacity rules. Separate stock position and valuation pool. Prevent conflicting keys, duplicate live serials, invalid factors and expired or held picks.
- [ ] Implement receipt, inspection, directed putaway, pick-face replenishment, FEFO, reservations, staged release and shortage recovery. Race two claims, trace a converted lot upstream and downstream, contain recall, and demonstrate core holds with XF06 both absent and enabled. Prove the SW52 position breakdown.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) · [SW01–15, SW19, SW25, SW42, SW51–52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Own the lot inspection workflow and supply the scoped lot, hold, reservation and approval states to D. Verify the Studio extension respects ordinary item, warehouse and quality restrictions, including on an excluded book.

[STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Prove unit conversions, packs, promotion components, availability, reservation, shortage and replenishment against requested and promised dates. Block held and rejected quantities from availability until authorised. Prove route and inspection checks survive Studio changes.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-8) · [SP10, SP12, SP15, SP19–20, SP32, SP34, SP38, SP54](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Prove effectivity, units and yield, lot eligibility, ownership, holds, approved substitutes and order protection. Replace broad claims by selected shares atomically. Same-position staging cannot free reserved stock. Trace and isolate every affected lot.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-12) · [MP02–03, MP05–06, MP12–14, MP16, MP21–24, MP26, MP35–37, MP53, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Prove stock-to-owned-use eligibility by company, site, physical position, serial, reservation and exact selected share. Protect another claim at the same location. Link tag and component without creating free stock or duplicating the serial.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-6) · [FA10](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Reserve six under the Inventory Profile, move four, issue four and return one on its original layer. Release the balance. Prove retained protection at the same physical position and no job expense on reservation, picking or staging. Keep other projects and owners isolated.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT06–10, RT43](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R05, R06, R22](../../specification/retail/RETAIL_FINDINGS.csv) · [RV28](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Resolve assortment, shelf label, barcode, unit, scale and trace identity. Distinguish a pack conversion from separately stocked merchandise. Reserve collections and protect stock by outlet.
- [ ] **RT06 · Outlet assortment.** Publish a variant in store A only. Change assortment dates and test blocked stock, a recalled batch, restricted item approval and a retired code. Show permitted assortment only. Preserve historical lookups. Block prohibited sales with a reason even after basket restore.
- [ ] **RT07 · Scan identity.** Scan a unit, outer pack of six, repeated unit and two labels on one item in a supported scanner event. Repeat on the same SKU in two lots. Try duplicate mappings. Contrast a separately converted pack. Use 1, 6 and 1 base units for three deliberate scans. One dual read adds one item. Keep different lots distinct. Reject ambiguous codes. A prebuilt pack issues once without consuming its components again.
- [ ] **RT08 · Weighted goods.** Ring 1.250 kg at €8 per kg on a supported scale or manual quantity workflow. Test tare, stale measurement, zero weight, fractional precision and quantity reversal. €10.00 on the priced basis. No double application of pack factor or tare. Reject invalid readings and retain original quantity precision on return.
- [ ] **RT09 · Stock entitlement.** Give two same-location units to a firm order and leave one available. Sell from floor stock, then try reserved, quarantine, customer-owned and in-transit positions. Only the unclaimed eligible unit can be selected. Preserve ownership and status. Releasing another claim requires its own authority.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Quantity/UOM/dimension/ownership fixtures, concurrent availability and blocked-stock selection, including traceability from source line to movement.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/stock/stock_module.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/stock/stock_module.dart)
- [test/ledger_uom_posting_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_uom_posting_test.dart)
- [test/ledger_service_stock_filter_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_service_stock_filter_test.dart)
- [src/posting/stock.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/stock.rs)

</details>

<a id="task-m3-t17"></a>

<details>
<summary><strong>M3-T17 — Partial: Complete detailed stock transactions and independent goods/billing progress</strong></summary>

**Issue:** [M3-T17 #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T08 M3-T16.

**Requirements:** F02, F04, F05, F06, F07, F08, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F27. **Acceptance:** A04, A05, A06, A07, A09, A10, A11, A12, A21, A22, A23, A24, A25, A28, A31, A34. **Screens:** SCR-W11, SCR-W12, SCR-W03, SCR-W05, SCR-W06, SCR-P03, SCR-P04, SCR-P05, SCR-S04, SCR-S07, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-F04, SCR-F08, SCR-O02, SCR-O10, SCR-O09, SCR-W07, SCR-M03, SCR-O11, SCR-O12, SCR-W02, SCR-W13, SCR-H03, SCR-H04, SCR-A04, SCR-A05, SCR-S01, SCR-S02, SCR-S03, SCR-S06, SCR-C06, SCR-W10.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Give C and E stable source, portion and event identities for the first sale. By 31 January rebuild stock from split receipts, the issue and a value-only change without duplicating quantity.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Prove each actual van issue, transfer, return and permitted substitution once. Separate planned, reserved, issued and billed quantities. Retain the issue when the invoice is credited for price only, including after import and device retry.

**Lead** · [SV29, SV40](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV11, SV15, SV30–31, SV39, SV43, SV55, SV57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Race order and project allocation for the same final two accepted units. Lock original line capacity, expiry and base units. Prove a single commitment and controlled release, including a partially consumed opening and identical item codes on distinct lines. Support supply and credit checks.

**Lead** · [CR34](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR17–18, CR33, CR36, CR53](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Allocate eight approved hours once across four factory, two project and two indirect hours. Keep machine time, POS sessions and billable units separate. Carry each share and original clearing credit to WIP and any later adjustment.

**Lead** · [HP13](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP36, HP37](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Expose stable movement and split-line IDs with physical and billed progress. Trace the same committed import checkpoint through REST, MCP and native enquiry without double counting.

[RM04, RM10, RM16](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Stock Ledger Entry, Bin and voucher references exist. They do not yet establish the complete agreed line/movement, physical/financial and dated-adjustment model.

**Specification 1.14 · pending verification**

- [ ] Persist original portion, quantity and value events, physical position, tracking, custody, policy revision and linked allocations. Rebuild balances by position. Separate posting batches from product lots and refuse ambiguous keys.

[IP02](../../specification/INVENTORY_PROFILES.md#ip02) · [IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP06](../../specification/INVENTORY_PROFILES.md#ip06) · [IP12](../../specification/INVENTORY_PROFILES.md#ip12) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03)

**Remaining work / completion conditions:**

- [ ] Introduce/preserve stable source-line and movement identities, quantities/UOMs, ownership and physical/financial dates.
- [ ] Track expected/reserved/registered/received/delivered versus invoiced/credited/settled progress independently.
- [ ] Retain immutable original movements and cost facts with exact source and GL allocations; keep ordinary receipts/deliveries/invoices as user workflows.

**Specification 1.4 · awaiting verification**

- [ ] Persist exact source-line, movement and quantity allocations through staged sales, repeated items, receipt accruals, returned costs and late adjustments. Reconcile physical, financial and recorded dates without a second goods event.

**Worked checks** · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06)

**Desktop 1.5 · awaiting verification**

- [ ] Freeze source keys, inspect separate goods and billing progress and select the original movement in a split pane. Restore filters, row and position after a tab round trip including repeated items.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Maintain the chain from original order row through allocated, released, picked, short, loaded, dispatched, billed and returned quantities. Reconcile exact movement and GL shares. Warehouse checks and arrival status cannot create a second economic issue.

[Records](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#records) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Expose purpose, original voucher and line, effective date, execution time and reversal links through inventory transactions. Preserve imported classifications, batch ancestry and before and after costs in inquiry and export.

[Inventory](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#inventory) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Multi-company 1.8 · awaiting verification**

- [ ] Trace each owner's movement, batch, title, source row and independent goods and billing progress across linked documents. Reconcile expected, dispatched, accepted, billed and disputed shares without double-counting transit or combining stock ledgers.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04)

**M3 financial completeness · 1.9 · pending**

- [ ] Reconcile quantity and value against GL separately for physical, billed and unbilled portions. FC09 leaves 22 units worth 252, receipt accrual 48 and delivered goods 20.
- [ ] Test direct, staged and permitted invoice-first operations, duplicate bill and return. Trace each remaining share and blocked overconsumption in both directions.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC11, FC12](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Issue 2 units from 5 at 4.00 on the approved lot. Verify 3 units and 12.00 remain. Reverse to 5 and 20.00 with 8.00 linked each way to GL. Demonstrate zero effects for a denied attempt and exact-once retry.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Store origin, revision, gross line and split portion keys, entered and base quantities, owner, custodian, tracking, effective time and recorded sequence. Allocate order, goods, invoice, credit and return rights independently. Eliminate item-only fulfilment and return matching.
- [ ] Persist signed stock value independently of quantity with exact GL shares and purpose. Test a reordered duplicate SKU, zero-net order, lost response and the 15 SW52 checkpoints. Distinguish unpriced from genuine zero and preserve age, cost and lock history.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-13) · [SW11, SW13, SW16, SW19, SW23, SW27, SW29–30, SW32–33, SW43, SW50, SW52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Run the Studio-authored inspection example with XF06 and SW08. Refusal preserves five units at €20 and the reservation. Issue two to leave three at €12. Reverse to five at €20. Reconcile linked GL effects of €8 in each direction.

[STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Persist order, schedule, receipt, issue, bill and credit allocations for duplicate products with distinct prices, lots and dates. Track neither, goods-only, billed-only and matched shares. Reconcile interim and physical balances after partial actions, cancellation, concurrent retry, import and SP56.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-8) · [SP08, SP14–16, SP19–23, SP26, SP35, SP37–38, SP41–42, SP44–45, SP52, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Record measured use, returns, cumulative residual backflush, intermediate lots, repeated partial output, rework and scrap through official stock effects. Drill to the original event, receipt and correction.
- [ ] Fail between writes and recover the same receipt. No local completion, premature order closure or duplicate stock after retry.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-14) · [MP02, MP05, MP21–25, MP30–32, MP34–35, MP37–40, MP45, MP47, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Trace receipt, stock issue, owned work, service consumption and return into the asset or construction event. Preserve physical movement, valuation layer, source and correcting voucher separately. Reconcile quantity and cost once without a second purchase or inventory effect.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-6) · [FA06, FA10–11, FA26, FA56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Persist exact position, source, task, valuation book, layer and quantity for split movements, returns, work orders and capital work. Prove €90 net material and one cost path for each share. Drill both ways from original movement through later adjustment to job and GL.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18, PJ21–22, PJ56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT09, RT22, RT28, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R05, R06, R08, R11, R13, R16, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV15](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Trace issue, shortage, original-cost return and value adjustment to the source line and ledger. Reconcile physical counts with the two-day example.
- [ ] **RT28 · Exact original cost.** Sell the same item on two lines at costs €6 and €8. Return just the second after a linked €0.50 landed cost adjustment. Repeat under a locked original period. Return the correct €8 layer plus explained €0.50 adjustment under policy. Retain the original report. Reject an unlinked average or first-match guess.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Repeated-item partials, many-receipt allocations and the 100-at-10/40-at-12 recognition fixture; no duplicated quantity/value or overwritten originals.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/stock/stock_module.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/stock/stock_module.dart)
- [lib/ledger/ledger_derivation.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/ledger/ledger_derivation.dart)
- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)
- [src/posting/model.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/model.rs)

</details>

<a id="task-m3-t18"></a>

<details>
<summary><strong>M3-T18 — Partial: Qualify counts, transfers, transit and interunit stock accounting</strong></summary>

**Issue:** [M3-T18 #20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T17.

**Requirements:** F05, F07, F13, F14, F15, F16, F20, F21, F22. **Acceptance:** A10, A17, A18, A19, A21, A22, A25, A28, A31, A34, A35, A37, A43. **Screens:** SCR-W07, SCR-W08, SCR-W10, SCR-W11, SCR-P03, SCR-S04, SCR-O04, SCR-O05, SCR-O06, SCR-O09, SCR-W03, SCR-C05, SCR-O11, SCR-P04, SCR-S05, SCR-W04, SCR-W06, SCR-W13, SCR-O10.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Supply an opening transfer with six sent and four received. Reconcile the remaining owner, age and value in transit. Complete it on a restore and reject a second receipt.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Move a kit through transit to the technician van. Record short receipt, controlled variance, count, unused return and interunit balancing with both locations reconciled.

**Lead** · [SV30](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV29](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Check both transfer legs, transit, counts and restricted destination visibility. Distinguish pending from committed quantities without leaking the receiving book.

[RM02, RM10](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Stock Entry, count workflow and value-neutral transfer fixtures exist; broader transit/ownership/interunit rules require qualification.

**Specification 1.14 · pending verification**

- [ ] Split and relocate a pallet, repeat a scan and receive only part of a transfer. Preserve owner, unreceived quantity and layer age. Prove a bin change within a pool leaves value unchanged.

[IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [IP06](../../specification/INVENTORY_PROFILES.md#ip06) · [IP10](../../specification/INVENTORY_PROFILES.md#ip10)

**Remaining work / completion conditions:**

- [ ] Complete count snapshots and differences without overwriting concurrent movements or unaffected layers.
- [ ] Qualify warehouse and transit events, internal warehouse work, interunit balances and mandatory linked intercompany ownership changes.
- [ ] Keep gross receipt/issue operations and source lineage even when financial net movement is zero.

**Specification 1.4 · awaiting verification**

- [ ] Ship six via transit and receive four. Reconcile two in transit, ownership, valuation and unit dimensions. Retry after failure, complete the remaining transfer once and retain the count and difference history.

**Worked checks** · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Desktop 1.5 · awaiting verification**

- [ ] Paste counts into a draft with serial, location and unit validation. Check keyboard correction and follow linked transfer and transit rows without merging sites or posting twice.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Distinguish count, opening and valuation correction from a cost adjustment or close. Protect imported purpose, require correction authority and trace the reversing event without overwriting the original.

[Inventory](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#inventory) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep ordinary moves within one company. Route a change of legal owner through paired sales and purchase documents. Dispatch six of ten and accept four. Account for two in transit under the declared policy and four still to ship. Resolve a shortage once.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**M3 financial completeness · 1.9 · pending**

- [ ] Reconcile counts, transit, transfer, receipt and shortage to the correct company and economic owner at both cutoffs. A count from 100 to 98 at 10 produces a 20 shortage once.
- [ ] Check in-transit clearing and cancelled or partial receipt. Separate an internal transfer from a sale to another company, including stock and elimination evidence.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC12, FC30](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Validate the inspection requirement on transfer and receipt in each active book. Try a mismatched lot or missing destination grant. Verify recoverable transit and no duplicate stock or GL on retry.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Implement full, cycle, spot and blind counts. Distinguish unobserved, invalid, zero and unchanged entries. Store roster and sequence, enforce independent recount and approval and handle moving versus frozen scopes. SW23 ends at 97 after the single −2 adjustment.
- [ ] Preserve paired costs and origin age for direct and staged transfers. Ship six at €10, receive four and show two worth €20 in accountable transit. Resolve damage, loss, replays, interunit accounts and the SW52 receiving-bin discrepancy without clearing a separate shortage.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-11) · [SW07, SW12, SW19–24, SW40, SW43, SW51–52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Preview transfer and receipt for separate book roles with the inspection overlay. Verify no live transit or reservation effect and no cross-book data leakage. Keep authoritative movement and retry outcomes reconciled.

[STU07, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Distinguish stock in transit from a commercial sale and purchase across entities. Reconcile custody, paired promise, independent receipt, billing and timing before and after a delayed counterparty response.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-17) · [SP49](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Replan with transfer supply in transit and unavailable until eligible receipt. Reconcile both positions, partial arrival and shortage. Use separate commercial legs between legal owners.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-12) · [MP15, MP48](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Transfer project-reserved units through staging and transit, including an interrupted receipt. Check physical counts and remaining entitlement at both ends. Preserve the original protected share. Only authorised consumption or reversal changes the job balance.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT10–11, RT30](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06, R15, R16](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Prove replenishment, store transfer, partial receipt and in-transit discrepancy, count during trade and approved difference. Distinguish transfers from intercompany trading.
- [ ] **RT10 · Replenishment.** Suggest replenishment to maximum 12 from usable 3, firm inbound 2 and no other demand. Transfer seven, receive six and dispute one. Compare a purchase receipt. Suggest seven once. Six become available on receipt. One remains in transit or dispute. No sale, duplicate purchase, duplicate replenishment or stock creation.
- [ ] **RT11 · Count and markdown.** Count 8 against 10 at €6 with a sale during the count. Apply a shelf markdown and separately authorise a valuation change on remaining goods. Reconcile movements at the count cutoff. For a true two-unit loss record €12 once. A price markdown alone leaves inventory carrying value unchanged.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03; use the ledger above for revision and execution limits.

**Verification to close:** 100-to-98 count at cost 10, concurrent movement, transfer/transit cancellation and interunit stock-to-GL tie-outs.

**Source/test references inspected (presence is not a new test result):**

- [test/stock_count_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_count_test.dart)
- [test/stock_cogs_acceptance_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_cogs_acceptance_test.dart)
- [tests/fixtures/0008-transfer-value-neutral.json](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures/0008-transfer-value-neutral.json)

</details>

<a id="task-m3-t19"></a>

<details>
<summary><strong>M3-T19 — Partial: Implement bounded BOM conversion, repacking and reversal</strong></summary>

**Issue:** [M3-T19 #21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T17 M3-T20.

**Requirements:** F05, F07, F13, F14, F15, F16, F20, F21, F22. **Acceptance:** A05, A10, A11, A12, A19, A20, A21, A22, A25, A28, A31, A34. **Screens:** SCR-W09, SCR-W10, SCR-W12, SCR-S05, SCR-O03, SCR-O05, SCR-O06, SCR-O09, SCR-O10, SCR-W11, SCR-O11, SCR-W01, SCR-A01, SCR-C05, SCR-C06, SCR-F04, SCR-F08, SCR-O02, SCR-O04, SCR-O08.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Pass E a partly completed conversion with original component lots and output cost. On restore finish only the remainder and prove reversal links. Include the case with factory functions disabled.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Separate maintenance kits from conversion and WIP. Test internal breakdown, expired tool, failed tolerance and independent reinspection. Merge overlapping stops for capacity, preserve separate failures and keep unrelated quality holds active.

**Lead** · [SV45, SV47](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV43, SV46, SV48](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#plans) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Trace conversion inputs, outputs, repacking and linked reversal in both read paths. Prevent direct changes to stock, lot approval or valuation.

[RM08, RM10](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** BOM/manufacturing and Stock Entry costing components exist; the agreed bounded conversion/reverse workflow is not fully qualified for Team.

**Specification 1.14 · pending verification**

- [ ] Consume tracked inputs into a new output lot, preserving genealogy, exact allocations and package contents. Trace and reverse the conversion once under the original policy.

[IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP06](../../specification/INVENTORY_PROFILES.md#ip06) · [IP07](../../specification/INVENTORY_PROFILES.md#ip07)

**Remaining work / completion conditions:**

- [ ] Connect component consumption, finished output and additional costs to stable source quantities and cost lineage.
- [ ] Support reverse conversion, partials, UOMs and corrections without duplicating consumed materials or output.
- [ ] Keep this common stock workflow independent of enabling the full manufacturing/MRP/WIP module.

**Specification 1.4 · awaiting verification**

- [ ] With full production disabled consume €12 components and €3 additional cost into one €15 output. Prove partials, retry, reversal and refusal after downstream use. Bounded W09 acceptance is independent of the factory profile A21.

**Worked checks** · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Desktop 1.5 · awaiting verification**

- [ ] Keep material input and output visible through resize. Enter the conversion by keyboard, compare costs, drill to the source and verify the reversal without changing the manufacturing selection.

**Desktop checks** · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Prove €100 duty-free stock plus €12 charge yields €112 once. Convert back at carrying value with no automatic duty recovery. Assemble a hamper with packaging. Verify unit and batch lineage, shortage, changed preview, duplicate submission and reversal.

[Inventory](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#inventory) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Multi-company 1.8 · awaiting verification**

- [ ] Resolve shared products to the acting company's BOM, units, consumption, output and cost rules. Prevent conversion or reversal from consuming another company's stock. Require a completed ownership change for externally sourced inputs.

[Shared records](../../specification/MULTI_COMPANY.md#masters) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**M3 financial completeness · 1.9 · pending**

- [ ] Reconcile bounded conversion inputs, eligible charges, output, waste and variance to stock and GL on the same batch. Prove one reversal and one retry without doubled cost.
- [ ] Keep basic conversion available with production disabled. On the mandatory factory profile reconcile work in progress and finished output separately.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC12, FC32](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Check a custom lot reference during conversion. Refuse an invalid component before consumption. Prove a valid conversion and reversal preserve source lots, genealogy, valuation and extension references.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Commit actual component lots, packaging, versioned factors, yields, scrap, approved charge shares and output genealogy together. Prove €100 plus €12 once, convert back at €112 without automatic duty recovery, and build a €15 hamper with full production disabled.
- [ ] Separate virtual bundles from assembled stock. Expose trace in either direction and block shortages, stale previews and blind reversal after sale. Attribute late cost once through dependent transformations.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-12) · [SW09, SW25–26, SW37](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Reuse the inspection fixture in conversion and reversal. Verify a preview leaves inputs unchanged. Refuse a held or mismatched component even after a UI rule changes. Preserve authorised genealogy and valuation.

[STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Prove bundle or conversion inputs, outputs, substitutions and shortfalls against remaining sales demand. Avoid double issue or hidden purchase demand. Keep ordinary promotions usable when the factory profile is off.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-7) · [SP12, SP55](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Preserve W09 and reversal with production disabled. With it enabled, distinguish one conversion from work-order issue and receipt. After five measured inputs, four good at two each consume only three more.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-13) · [MP02, MP06, MP25](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Trace materials and labour through linked production, output and project handover. Exercise a service visit with a van part and a repeated claim. Prevent double charging at issue, conversion, WIP, delivery and billing. Preserve warranty cost and independent W09 controls.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ21](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT07](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R05](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Compare one unit plus a six-pack plus one unit with a stocked assembled pack. Reverse once without issuing components and finished merchandise twice.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Synthetic conversion/reversal with source-cost, stock/GL and replay comparisons against current backend authority.

**Source/test references inspected (presence is not a new test result):**

- [test/manufacturing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_test.dart)
- [test/ledger_production_cost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_production_cost_test.dart)
- [lib/manufacturing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/manufacturing)

</details>

<a id="task-m3-t20"></a>

<details>
<summary><strong>M3-T20 — Partial: Qualify costing methods and physical/financial negative-stock policies</strong></summary>

**Issue:** [M3-T20 #22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T08 M3-T17.

**Requirements:** F06, F08, F13, F14, F15, F16, F18, F19, F20, F21, F22. **Acceptance:** A07, A09, A10, A11, A12, A18, A20, A21, A24, A25, A28, A31, A34. **Screens:** SCR-W01, SCR-W12, SCR-W03, SCR-W11, SCR-P06, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-F04, SCR-F08, SCR-O02, SCR-F03, SCR-O09, SCR-W07, SCR-W13, SCR-O11, SCR-S05, SCR-W02, SCR-W06, SCR-W08, SCR-W10, SCR-C04.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Hand off opening layers with original age, recognised value and outstanding shares. Issue once using independent physical selection and costing. Reconcile the remaining quantity and carrying amount.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Apply the approved valuation method and physical and financial shortage policy to each consumed part. Reproduce original and revised issue cost and the blocked shortage case.

**Support** · [SV36](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Compare cost layers and negative-stock decisions at a common cutoff. Show that a quantity-only identity cannot recover cost through ordering, filtering, totals or errors.

[RM05, RM10](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** FIFO/moving-average behaviour and existing stock-cost tests are present. Standard-cost returnables, additional selected methods and profile-specific physical/financial policies are not qualified.

**Specification 1.14 · pending verification**

- [ ] Choose an earlier-expiring lot with a different oldest cost layer. Reconcile both independently. Exercise status changes, physical and financial negative rules and a controlled change of pool without rewriting prior facts.

[IP07](../../specification/INVENTORY_PROFILES.md#ip07) · [IP08](../../specification/INVENTORY_PROFILES.md#ip08) · [IP11](../../specification/INVENTORY_PROFILES.md#ip11)

**Remaining work / completion conditions:**

- [ ] Preserve FIFO/moving average; qualify each additional enabled method, including bounded standard-cost returnables and LIFO only when selected.
- [ ] Separate physical and financial negative-stock rules, physical GL posting on/off, purchase accrual/expenditure and enabled physical-revenue/tax options.
- [ ] Resolve exact source/variance/settlement/GL roles; keep standard-cost change variance and rounding variance distinct.

**Specification 1.4 · awaiting verification**

- [ ] Select return cost from an exact eligible issue, even for repeated lines. Test later adjustments, physical and financial negative-stock rules, backdating and distinct FIFO and moving-average results. Trace standard-cost changes and settlement rounding independently where enabled.

**Worked checks** · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07)

**Desktop 1.5 · awaiting verification**

- [ ] Save a valuation view with basis, cutoff and currency. Restore it across tabs, compare layer attribution and show incomplete or restricted cost history explicitly.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Under each declared costing policy, reconcile carrying value and available quantity across both directions of conversion. Confirm an unauthorised shortage cannot bypass negative-stock policy and original imported cost cannot replace book cost.

[Inventory](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#inventory) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep independent seller issue and buyer receipt valuation methods and negative-stock rules. Trace transfer cost, invoiced price, title and FX to each receiving layer. Group stock totals cannot override local limits.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06)

**M3 financial completeness · 1.9 · pending**

- [ ] Reconcile the FIFO test month and each supported method to original source costs, dated revisions, negative-stock decisions and reversals. Restore repeated lines at their own cost.
- [ ] Test a late price change after partial sale. Attribute the change to stock, cost of sales or approved variance exactly once.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC09, FC12](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Attempt to override valuation or negative-stock policy from a package. Reject protected changes. Show the same layers and financial result as vanilla for identical approved input.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Preserve FIFO layer age and restore the €8 priority after cancellation. Deplete three units worth €32 exactly under moving average. Qualify the €3 standard-cost container profile, purchase and standard-change variances, and every other selected method separately.
- [ ] Enforce independent physical and financial negative rules, explicit deficit settlement and the issued offline POS exception. Verify exact original-line returns, effective-order backdating and preservation of issued balances. Reject silent method fallback.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-15) · [SW18, SW27, SW31, SW34–36, SW51](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Confirm a designer or preview user cannot override valuation method or negative-stock policy. Compare official layers for identical authorised inputs with and without the scoped overlay.

[STU07, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Trace an accepted return to its corrected originating cost and a late price to sold and remaining shares. Exercise depleted and negative-layer cases under each qualified policy. Reconcile inventory, cost of sales and quarantine independently.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP26, SP45](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Compare estimates, intermediate layers, joint shares, recoveries and variances. Run actual and standard close independently and reconcile sold and unsold shares after a supplier adjustment.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-17) · [MP09, MP32–33, MP42–44, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Prove exact inventory-layer cost on own use and restoration. Charge machine depreciation once. For the €240 charge trace €180 to absorbed production cost and €60 to unabsorbed expense. Reconcile WIP, finished goods, variance, reversal and the asset ledger.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-15) · [FA10–11, FA41](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Reconcile issued material and the returned layer by book. Allocate €1,000 equipment cost across 30 and 20 hours as €600 and €400. Reject duplicate depreciation in a loaded rate. Handle a zero driver explicitly and show any residual.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-13) · [PJ18–19, PJ23](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT09, RT11, RT22, RT28](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R05, R06, R13, R16](../../specification/retail/RETAIL_FINDINGS.csv) · [RV15](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Force a disconnected shortage and protect both issued receipts. Show the actual deficit, approved resolution and original cost of the return without inventing inventory.
- [ ] **RT22 · Concurrent shortage.** Two authorised tills each sell two of three available units offline. Confirm both, restore a unit, recalculate and compare all devices and financial books. Retain both issued sales exactly once. Explain minus one as a controlled shortfall and track correction to zero. No silent site substitution or rejection purely for shortage.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent per-method cases for backdating, returns, negative stock, source costs, rounding and concurrency; never silently convert a book to another method.

**Source/test references inspected (presence is not a new test result):**

- [test/stock_costing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_costing_test.dart)
- [test/ledger_valuation_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_valuation_test.dart)
- [src/posting/stock.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/stock.rs)

</details>

<a id="task-m3-t21"></a>

<details>
<summary><strong>M3-T21 — Partial: Complete landed costs, invoice price adjustments and cost allocation history</strong></summary>

**Issue:** [M3-T21 #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23). **Owner area:** Backend + Flutter stock/finance. **Dependencies:** M3-T17 M3-T20.

**Requirements:** F07, F08, F14, F15, F16, F19, F20, F21, F22, F23, F27. **Acceptance:** A05, A06, A11, A12, A13, A16, A20, A21, A24, A25, A28, A31. **Screens:** SCR-P06, SCR-W12, SCR-P05, SCR-W11, SCR-P04, SCR-O05, SCR-O06, SCR-F04, SCR-O02, SCR-F08, SCR-O07, SCR-P03, SCR-W13, SCR-O11, SCR-W06, SCR-H04, SCR-C04.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Give #34 a late supplier charge split between remaining stock and cost of sales. Show dated before and after amounts, exact allocation and no second charge after rerun.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Allocate €4 late freight to the original consumed parts. Preserve the source issue, signed allocation and earlier view. Prevent a second charge or duplicate quantity.

**Support** · [SV36](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Distinguish late labour corrections from supplier and landed-cost changes. Trace each original allocation and the remaining eligible share. Repeated settlement must leave inventory, expense and clearance unchanged.

**Support** · [HP37](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Use the HI03 charge to trace original and revised values. Verify zero quantity effect, €40 to stock and €60 to cost of sales on one posting.

[RM04, RM10, RM16](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Receipt valuation, stock costing and valuation services exist. Full immutable original-versus-adjusted cost allocation and late-cost handling remain incomplete.

**Specification 1.14 · pending verification**

- [ ] Apply a late cost across issued and remaining units by original source. Show the prior basis and signed adjustment. Block duplicate attribution through another bill, import or run.

[IP08](../../specification/INVENTORY_PROFILES.md#ip08) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04)

**Remaining work / completion conditions:**

- [ ] Allocate freight, generic duty/charges and invoice-price changes to exact source receipts and downstream issues.
- [ ] Handle partial consumption and fully sold stock with correct inventory/expense destinations and no repeated allocation.
- [ ] Expose original, dated adjustment and latest attributed costs with exact movement and GL links.

**Specification 1.4 · awaiting verification**

- [ ] Relieve each receipt’s original provisional amount. Allocate the separate price or freight difference to remaining and sold goods under the selected model. Preserve layer and residual attribution and post the supplier liability only once.

**Worked checks** · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09)

**Desktop 1.5 · awaiting verification**

- [ ] Select a landed-cost line and show receipt, allocation split, previous cost, change and resulting value in the inspector. Preserve exact identities through sort, resize and navigation.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Distinguish a posted conversion charge from later landed-cost corrections. Preserve source invoice row, original cost, adjustment and as-of date. Prove no duplicate duty in stock or contribution.

[Finance](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#finance) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Multi-company 1.8 · awaiting verification**

- [ ] Link late charges, price changes and local cost allocations to the original intercompany shares. Recalculate affected realised and unsold margin with a dated correction. Retain the previous local and group evidence.

[Consolidation](../../specification/MULTI_COMPANY.md#reports) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06)

**M3 financial completeness · 1.9 · pending**

- [ ] Use original receipt shares when posting a price difference. In the 480 bill case release only 400 and retain the 80 increase separately. Check sold, unsold and zero-on-hand shares.
- [ ] Allocate landed costs by stable source amounts with one final residual. Reverse or reapply the approved amount once and trace to the bill without another supplier liability.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC11, FC12](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Carry permitted extra receipt references through landed-cost inquiry. Reject a package attempt to rewrite original costs. Prove one official allocation, retained history and correct correction after a rule upgrade.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] A €480 invoice matched to 40 units at €10 clears €400 accrual and adds €80 to value. Prove €1,080 inventory and €600 GRNI. Preserve the final exact residual and trace differences through sold, returned, transferred, converted and fully consumed units.
- [ ] Lock charge entitlements across bills, landed cost, recalculation and closing. Compare a linked return with an unrelated older one. Repeated allocation must not duplicate duty, freight, supplier liability or a journal.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW25, SW29, SW32, SW37–38, SW43, SW50](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Retain authorised custom receipt references in cost inquiry after a metadata upgrade. Verify preview produces no allocation and cannot change original landed costs or posted history.

[STU09, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Clear each receipt at its original accrual, including many-to-many residuals. Allocate a late price and landed charge to eligible layers, sold cost and returns. In SP56 prove 100 relieved, 8 to stock and 12 to cost of sales before the return. Recover partial imported matches.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-15) · [SP38, SP41–42, SP45–46, SP52, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Follow a late input charge through intermediate and finished layers to stock and cost of sales. Preserve original allocation, dates, before and after values, stable residuals and reversal without changing quantity.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-19) · [MP02, MP33, MP42, MP44](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Apply a later supplier credit, price difference or eligible landed cost to original shares only. Separate recoverable tax, FX and non-qualifying expense. Reconcile the adjustment before and after commissioning without duplicating quantity or rewriting closed history.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-6) · [FA09](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Assign invoice differences, landed cost and subcontract variances through surviving and returned shares. Match a €40 accrual at €44 plus €8.80 tax. Prove €4 extra cost and €52.80 payable. Reverse the credit with its lineage intact.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ19–20](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT28](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06, R16](../../specification/retail/RETAIL_FINDINGS.csv) · [RV15](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Allocate a late landed charge to a sold and partly returned line. Trace original and adjusted cost shares and reverse the allocation without changing receipt value.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Late-charge fixtures after partial sale/all goods sold, replay adds zero, stock/COGS/GL agree with independent expected allocations.

**Source/test references inspected (presence is not a new test result):**

- [test/valuation_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/valuation_service_test.dart)
- [test/ledger_valuation_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_valuation_test.dart)
- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)

</details>

<a id="task-m3-t22"></a>

<details>
<summary><strong>M3-T22 — Outstanding: Implement cost close/recalculation, before/after values and reversal</strong></summary>

**Issue:** [M3-T22 #24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). **Owner area:** Backend + Flutter stock/finance. **Dependencies:** M3-T17 M3-T20 M3-T21.

**Requirements:** F08, F14, F15, F16, F20, F21, F22, F23, F27. **Acceptance:** A12, A13, A14, A15, A16, A18, A20, A21, A25, A28, A31, A34, A37. **Screens:** SCR-W13, SCR-W11, SCR-W12, SCR-F04, SCR-F08, SCR-P06, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-O11, SCR-O12, SCR-S05, SCR-W06, SCR-W08, SCR-W10, SCR-H03, SCR-H04, SCR-H07, SCR-C04, SCR-F07, SCR-O02, SCR-W07.

**[Migration priority · initial handoff by 24 Feb 2027](#migration-evidence)**

- [ ] Supply close, recalculation, reversal and interrupted replay evidence to #34 before the assessment. Distinguish imported adjustments from subsequent native close and report any untested sequence.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Close, adjust and reverse service consumption with before/after valuation, transit effects, affected book, original issue and GL lineage. Reopen only under existing period authority.

**Support** · [SV30, SV36, SV50](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Follow late payroll through project and factory clearing, WIP, finished goods and cost of sales on actual costing and approved variance on standard costing. Reverse the original shares. Reconcile the €320 estimate to €330 actual with one €10 difference.

**Lead** · [HP37](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP13, HP36, HP56](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Trace close, adjustment and reversal with before, delta, after and ledger links. Repeat a read after replay and verify original history remains available to permitted users.

[RM09, RM10, RM16](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The agreed model and independent accounting cases are specified. No completed current Team close/recalculation lifecycle or before/after execution evidence was found.

**Specification 1.14 · pending verification**

- [ ] Show before, delta and after value for a dated adjustment. Recalculate, close and reverse, including a prior imported close. Preserve original layers, signed GL links and zero additional quantity or duplicate cost.

[IP08](../../specification/INVENTORY_PROFILES.md#ip08) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04)

**Remaining work / completion conditions:**

- [ ] Implement atomic zero-quantity adjustment batches with blank movement unit cost, before/delta/after values and exact source/value/GL allocations.
- [ ] Keep physical/original financial/adjusted costs, as-of reports, prior closes and previously issued reports distinguishable.
- [ ] Support close versus recalculation identity, cancellation/restart after subsequent activity, period policy, write-down and limited reversal without double expense.

**Specification 1.4 · awaiting verification**

- [ ] Freeze source revisions, eligible cost, method and lock scope. Verify 12 units and inventory/COGS €116/€84 → €136/€104 → unchanged on replay → €146/€114. Never expose the €156 intermediate balance.
- [ ] Restart and restore across commit boundaries. Reverse the second charge once, then test dependent issues, returns, bills, locks and changed inputs. Retain earlier issued and as-of reports.

**Worked checks** · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] Show Q06 value-only rows by default. Display before, change and after with exact GL links in the grid, inspector and PDF. Never expose an intermediate balance as committed or invent a unit price.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Filter original-cost adjustment, recalculation, close and reversal by purpose and run. Retain effective and execution time, original voucher, zero-quantity cost change and linked reversal across restart and month-end.

[Inventory](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#inventory) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12)

**Multi-company 1.8 · awaiting verification**

- [ ] Close and reverse each company's cost run independently. Invalidate affected draft consolidations and supersede issued adjustments under approval. Trace revised unsold margin and release exactly once on resale without rewriting local valuations.

[Consolidation](../../specification/MULTI_COMPANY.md#reports) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**M3 financial completeness · 1.9 · pending**

- [ ] Post the Q06 value-only close and retain original, change and resulting values. Verify 116 to 136, a repeat still 136, then a different cost to 146. No extra quantity or duplicate AP.
- [ ] Qualify restart, reversal and reclose with locks and dependent reports. Block financial close for an unfinished required cost batch or unexplained stock-to-GL difference.

[Opening and close](../../specification/CORE_FINANCE.md#close) · [FC12, FC28](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Reproduce a prior cost close and reversal after a package update. Compare before, delta, after and GL links. A handler cannot rewrite closed movements or silently recalculate issued history.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Implement versioned cost previews, locked charge claims and atomic zero-quantity events with blank movement rates, before, change, after and GL lineage. Prove €116 to €136, unchanged on retry, €146 after new cost and €136 after reversing only the latter. Never publish €156.
- [ ] Test a changed preview, open and closed periods, revaluation, capped impairment recovery, crash, restore, reversal dependencies and a no-change run. Recalculation and close must preserve separate lock and history semantics.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-17) · [SW31, SW36, SW38–40](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Reproduce the inspected movement, original values and GL links after an application change. Demonstrate that Studio cannot recalculate a signed close, bypass period controls or duplicate a reversal.

[STU09, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Receive a late supplier charge following partial sale and period close. Show the authorised adjustment period, attribution, before and after values, reversal and restart. Preserve prior reports and prevent a second allocation on replay.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP45](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Prove cross-period WIP, settlement and downstream close in dependency order. Refuse duplicate relief, unexplained balances and locked-period rewrites. Reopen or post a linked correction only with authority.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-18) · [MP42–46, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] By 24 February exercise late cost and recalculate after reversal. Apply €2 to each of three retained units. Reconcile €6 additional project cost with zero physical movement. Preserve the original issued view, locked period, adjustment voucher and later attributed view.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ19](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT11, RT22, RT28, RT46](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06, R13, R16, R24](../../specification/retail/RETAIL_FINDINGS.csv) · [RV15](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Show cost before and after close, recalculation and reversal for a shortage, count, late charge and return. Reconcile margin to inventory, cost of sales and GL.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Run A13 numerical sequence (12 units/value 136/COGS 104, then value 146/COGS 114), zero replay, fully consumed stock, reversal and report-cutoff fixtures.

**Source/test references inspected (presence is not a new test result):**

- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)
- [docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md)

</details>

<a id="task-m3-t23"></a>

<details>
<summary><strong>M3-T23 — Partial: Add document View transactions and correct dashboard ledger navigation</strong></summary>

**Issue:** [M3-T23 #25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25). **Owner area:** Flutter + backend projections. **Dependencies:** M3-T07 M3-T17; adjustment tab depends on M3-T22.

**Requirements:** F03, F04, F05, F06, F07, F08, F11, F13, F14, F15, F16, F18, F19, F20, F21, F22, F23, F27. **Acceptance:** A05, A13, A14, A15, A16, A21, A22, A24, A25, A27, A28, A31, A35. **Screens:** SCR-C04, SCR-F04, SCR-W11, SCR-W12, SCR-W13, SCR-P05, SCR-S07, SCR-O04, SCR-O05, SCR-O08, SCR-A04, SCR-F08, SCR-O02, SCR-A07, SCR-C03, SCR-F07, SCR-O01, SCR-O09, SCR-C05, SCR-O11, SCR-O12, SCR-H07, SCR-S01, SCR-S04, SCR-S08, SCR-O10.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Start the secure ledger enquiry with A. Follow the first imported sale into stock, tax, payment and voucher allocations. Add adjustment drill-down after #24 and disclose missing paths on 25 February.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Navigate in native Flutter from job and visit to stock issue, original cost, adjustment, affected voucher and return path. Distinguish forecast, approved unbilled, posted and corrected amounts.

**Lead** · [SV36](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV35](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#settlement) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Add permission-filtered drill-down in both directions from the customer timeline to issued offer, fulfilment, bill, credit, settlement and the underlying authorised transactions. Preserve filters, cutoff and selected row. Explain why an enquiry or case has no ledger movement.

**Support** · [CR39](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Drill from a permitted REP31 or REP32 aggregate to the supporting voucher. Require a separate protected server check before showing payroll detail, including after switching companies, restoring history or following an old link.

**Support** · [HP51](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Match authorised REST and MCP record IDs and links to Flutter View transactions for the same document. Resolve repeated lines and deny inaccessible drill-through.

[RM04, RM09, RM10](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Account ledgers, GL/stock registers, voucher references and Related document lineage exist. A consistent document-to-GL/stock/settlement view is missing. Dashboard Open ledger currently lacks an account selection.

**Specification 1.14 · pending verification**

- [ ] Drill from a saved group to positions, claims, movements, value changes and voucher shares. Preserve cutoff, selected line and permissions across pages for imported and native history.

[IP09](../../specification/INVENTORY_PROFILES.md#ip09) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05)

**Remaining work / completion conditions:**

- [ ] Add View transactions to posted deliveries, receipts, invoices/credits, payments, stock documents and journals, filtered by company and exact source identity.
- [ ] Show GL, relevant stock, party/tax and allocation/settlement entries, reversals and linked adjustments; payments must not invent stock movements.
- [ ] Fix Open ledger to select an account or open a meaningful ledger register; support source-line drill-through and report-filter equivalence.

**Specification 1.4 · awaiting verification**

- [ ] Start with the paired delivery, partial invoice and receipt. Default to This document. Separate related goods and amounts, exact source lines, voucher allocations, reversals, adjustments and settlement undo. Prove no stock on payment.
- [ ] Correct the cash, outstanding and bill tiles and general ledger entry point. Preserve scope on return. Test restricted, no-effect, missing-history, pending and stale results separately on desktop and handheld.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Desktop 1.5 · awaiting verification**

- [ ] Implement This document and Related documents in tabs or a detached inquiry. Restore filter, focus and position, keep Q03 payment stock empty, fix Open ledger and prove role-safe exact source allocations.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Drill from a route, stop, load line or Feedback record to authorised picks, delivery, invoice, stock movements, container records, receipts, cashier transfer, adjustments and GL. Restore the selected run and original source when returning. Never infer links from an item or stop sequence alone.

[Records](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#records) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] From S07 and R01–R03 open exact source rows, owned voucher, accrued share, previous credit, payment and any reversal. Preserve period and permission scope. Show an empty stock history for free-text billing separately from unavailable or denied data.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Bind View transactions, related tabs, source links and attachment previews to their original company and book. Expose a counterpart or group adjustment only under the relevant grant. Test the same document number in two windows and a revoked deep link.

[Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Open the exact source voucher and related effects separately for all 22 events. Trace signed distributions, quantity and value, party, tax, allocations, bank and reversal through both directions. Pure matching adds no second GL.
- [ ] Inspect equal and opposite faults, later pages and denied data. Preserve checkpoint and scope through navigation, export and return to the original Flutter tab.

[Reporting](../../specification/CORE_FINANCE.md#reports) · [FC29, FC31, FC35](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] From an extended source open the exact stock and GL effects and return to the correct book. Show authorised historical values after disable. Verify fields, actions and deep links respect current access.

[XF05, XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] From the exact source line open This document and Related documents separately. Preserve company, cutoff, selection and focus. Show both value-only freight rows together, cost history, reversal and source GL allocations. Withhold restricted costs and explain legitimate missing effects.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW38, SW41](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Implement the authorised Customise this form handoff from document context. Return to the same field, book, draft and selection. Operators retain business-only source and ledger inquiry. Check both example workflows.

[STU01, STU08, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Navigate in both directions from order, receipt or delivery share to invoice, direct voucher, layer, open item, settlement and correction. Retain the selected line, company and cutoff. Demonstrate denied fields and no double-counted totals across splits in SP56.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP21–22, SP41–42, SP51, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] From any order or suspect lot drill to demands, method version, time, inputs, inspections, outputs, shipments, vouchers and corrections and back. Preserve company, cutoff, selection and cost restrictions.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP37, MP47, MP51](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Open the exact asset, source, split, charge, settlement and correcting voucher from either direction. Retain company, book, effective date, recorded checkpoint and filters. Compare original and restated balances with a permission-scoped history and no duplicate summary rows.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-19) · [FA24, FA28, FA42, FA44, FA46, FA49](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] From REP23, REP24 and O09 drill through task, source, quantity, allocation, rate basis, stock layer, accrued or posted journal, invoice, credit and settlement. Explain non-posting steps. Preserve original cutoff, permissions and return navigation through corrections.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ42, PJ44, PJ49](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT46–47](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R09, R17, R24, R25](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Navigate from a receipt, Z, payout or exception to related operations, allocations, inventory cost and posted vouchers and back. Keep the correct book and enforce access on each drill.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Post and reverse complete sale/purchase/payment chains against the pinned backend; each view matches source-derived reports and respects restricted fields/company scope.

**Source/test references inspected (presence is not a new test result):**

- [lib/screens/account_ledger_screen.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/screens/account_ledger_screen.dart)
- [lib/modules/selling/hub_document_lineage.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_lineage.dart)
- [lib/experience/team/team_dashboard.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team/team_dashboard.dart)
- [test/account_ledger_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/account_ledger_test.dart)

</details>

<a id="task-m3-t24"></a>

<details>
<summary><strong>M3-T24 — Partial: Reconcile historical and current finance reports, consolidation, contribution and exports</strong></summary>

**Issue:** [M3-T24 #26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). **Owner area:** Flutter + backend reporting. **Dependencies:** M3-T07 M3-T13 M3-T15 M3-T22 M3-T23.

**Requirements:** F04, F05, F06, F07, F08, F09, F10, F11, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F27. **Acceptance:** A13, A14, A15, A16, A19, A20, A21, A24, A25, A27, A28, A30, A31, A35, A40, A42. **Screens:** SCR-F08, SCR-S08, SCR-F01, SCR-P01, SCR-P05, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-A07, SCR-F04, SCR-O02, SCR-S07, SCR-W11, SCR-A04, SCR-C01, SCR-C04, SCR-F03, SCR-F07, SCR-O01, SCR-O09, SCR-M02, SCR-M03, SCR-O11, SCR-O12, SCR-W01, SCR-W13, SCR-H01, SCR-H04, SCR-H05, SCR-H07, SCR-C02, SCR-S01, SCR-S02, SCR-S03, SCR-S04, SCR-C05, SCR-F05, SCR-M01, SCR-O10, SCR-W12.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Define the independent monthly comparison with E. Include trial balance, subledgers, tax, cost, contribution, assets, work in progress and eliminations. Separate exported control results from incomplete native reports.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Reproduce REP36–38 at effective and known-at cutoffs with the same grants in screen, export and drill-down. Exclude the €500 draft. Prove €33 due and the margin change from €2 to −€2 after freight, without changing customer charges.
- [ ] Reconcile clock cohorts, van variance, claims, REP23, downtime union and maintenance compliance. Keep ongoing failures and empty denominators visible. Repeat after migration.

**Lead** · [SV35, SV48](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV04, SV32, SV34, SV36, SV50, SV55](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#reports) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Reconcile REP33–35 and all nine report outcomes through dated owner, division, rates and permitted detail. Prove €670 weighted, 30 working minutes to reply, 75 to qualify, 50% conversion, €560/€240 net attribution, 4.00 times and unavailable ratios. Preserve loss episodes, reopened opportunities, replies and published versus restated figures.

**Lead** · [CR28, CR45–48](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR16, CR18, CR43, CR56](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Deliver REP30–32 and safe group totals. Rebuild authorised 2026 category and variable-pay history. Test the six workforce boundaries, requests, small groups, gap statistics, joint assessment and remediation. Obtain a local decision on regulation 9(5) timing. Reconcile person, cost, FS5, FS3, FS7 and bank totals.

**Lead** · [HP49, HP51](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP42, HP46, HP47, HP55](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Reconcile permitted reporting totals and contribution at one checkpoint across interfaces. Test hidden cost, cross-book links, export denial and stable pagination.

[RM05, RM09](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Financial statements, GL/stock/party registers, report builder, customer statements and accountant exports exist. Full cutoff/currency/filter and revised cost/contribution equivalence is incomplete.

**Specification 1.14 · pending verification**

- [ ] Reconcile physical quantities, financial pools, GL and contribution across companies. Distinguish imported original, adjusted and current cost. Demonstrate unchanged totals when regrouping by bin or status.

[IP09](../../specification/INVENTORY_PROFILES.md#ip09) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05)

**Remaining work / completion conditions:**

- [ ] Reconcile GL, stock, AR/AP, tax and every enabled module at declared date/currency/book bases; show exact source allocations.
- [ ] Complete reusable financial report templates and original/as-of/latest cost/contribution views without changing issued historical reports.
- [ ] Make filtered exports match visible queries and enforce the same permissions; close historical cutoff and export coverage gaps.

**Specification 1.4 · awaiting verification**

- [ ] For every enabled report record the formula, cutoff, currency, exclusions, source, permission, export and independent control total. Verify dated AR/AP, earned rebates, original/as-of/latest cost and labelled imported profitability.
- [ ] Add REP04 working capital and a separate REP05 forecast. Verify €700 and €575 in the sample cases. Identify the source of a €20 stock-to-GL difference and block a false reconciliation.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] Provide virtualised reports with database-level multi-filter, stable sort and paging, frozen adjustable columns, grouping, subtotals and personal layouts. Find a match after 200 and reconcile selected cells, full totals, PDF and Excel output at one checkpoint.
- [ ] Cross a page boundary with equal sort keys during a concurrent insert. Require one checkpoint with no missing or repeated records. Show offline scope and keep restricted amounts out of all aggregates.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Reconcile REP18 and REP19 from demand through released, picked, loaded and returned goods, documents, containers, cashier sessions, driver clearing and approved exceptions. Match full outputs to inventory, receipts, credits, bank and GL at one cutoff.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Reconcile REP20 eligibility, exclusions, holds, accruals, adjustments, issued credits, AP, payments, disposal and remaining balances. REP15 deducts earned benefits once. Compare historical line cost and dated adjustments with booked and latest cost.
- [ ] Produce the monthly Finance pack with independent GL, AR, AP, stock, VAT, cost of sales, contribution, rebate and enabled loan totals. Link each difference to a document, amount, owner and resolution.

[Finance](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#finance) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Multi-company 1.8 · awaiting verification**

- [ ] Deliver REP29 for individual companies, permitted subsets and full groups. Freeze member, calendar, account, currency, rate and checkpoint versions. Show member columns, combined amounts, adjustments, eliminations and consolidated balances with controlled drill-down and export.
- [ ] Reconcile trial balance, balance sheet, income, cash flow, AR/AP, inventory and contribution. Check a shared party statement before and after a later settlement. Match internal documents, assign discrepancies and block incomplete issue. Preserve prior reports and prevent a subset being labelled as a complete group.
- [ ] Reproduce the three-company proof through the source vouchers. Show €900 external sales, €360 cost of sales, €240 stock and €540 gross profit. Reissue without duplicates and prove the €160 subsequent release.

[Consolidation](../../specification/MULTI_COMPANY.md#reports) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Rebuild AR and AP at both effective and recorded cutoffs. Exclude future invoices, replay partial undo and keep issued January AR 151 after February clears. Reconcile base-currency GL, trial balance, result, balance sheet, cash and tax through full export.
- [ ] Reconcile all applicable report outcomes in the 52-row report subset, including zero denominators, service lines, credit timing and original versus revised versions. Find both offsetting 7 faults. Tie local reports and group-only eliminations to source without changing member books.

[Reporting](../../specification/CORE_FINANCE.md#reports) · [FC15, FC19, FC28–FC31, FC35, FC37, FC39, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Register a scoped report through the extension interface. Match credit and lot figures to independent GL, stock and group totals. Check restricted columns and report exports before and after a version change.

[XF05, XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Tie REP10–REP19 and contribution to open layers, authorised accounts, positions, custody, original, issued and latest bases. Inject a €20 discrepancy and two offsetting account errors. Identify the first differing event. Match FC31 to SW50 and reconcile group margin without rewriting members.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW21, SW33, SW36, SW38, SW40–41, SW50–51](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Compare the scoped credit and lot examples with authoritative report totals. Test restricted fields, exports and historical views. Preview-only activity must never appear in a live report or consolidation.

[STU07, STU08, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Rebuild the order book, conversion, service, GRNI, commitments, supplier performance, ageing, disputes, commissions, rebate and contribution reports at historical and current cutoffs. Distinguish original and adjusted cost and reconcile SP56 and group totals to exact owners.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP29–30, SP48–49, SP51, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Reconcile forecast accuracy, demand coverage, bottlenecks, yield, scrap, downtime, WIP ageing, quality, estimate versus actual and contribution. Trace every total to source at the selected cutoff and reconcile exports.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP10–11, MP28, MP40, MP46–47, MP51–52, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Deliver REP22 for gross cost, construction, accumulated charges, impairment, reserves, transfers, retirement, proceeds, gain and closing value. Tie balances to GL by class and book. Reconcile analysis books independently. Eliminate internal gain and excess depreciation in group reporting.
- [ ] Prove historical cutoffs, identical filtered exports, volume limits and the factory allocation bridge. Drill to the unresolved source and block close on unexplained differences.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-16) · [FA04, FA17–18, FA39, FA41–44, FA53, FA56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Reconcile REP23 actual and forecast margin and REP24 budget and commitments by project, task, period, book and group. Compare €290 available to commit with €200 forecast headroom and €1,000 final forecast cost. Never count commitments twice.
- [ ] Show the €150 earnings evidence and the alternative €50 loss without it. Preserve as-issued and corrected figures, linked company elimination and imported history. Match totals and paged exports under restricted roles.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-5) · [PJ12, PJ36–37, PJ41–44, PJ46, PJ53, PJ56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT41, RT46, RT54, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R08, R11, R14, R19, R24, R25, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV13, RV17](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Reconcile REP26 per store, currency and cutoff to receipts, movement, tax, clearing, fees, margin, liabilities, bank and group totals. Check role-filtered exports and late adjustments.
- [ ] **RT46 · Reports and margin.** Compare store, shift, cashier, item, tax, promotion and provider totals with posted books and original and later cost adjustments. Drill from statement to exact line and back. Gross profit €8 day one and €4 cumulative. Independent views distinguish fees, till loss, paid-out expense and profit. Issued and adjusted reports retain cutoffs.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent expected period/currency totals and source allocations, export comparisons, role-restricted reports and cost-close before/after snapshots.

**Source/test references inspected (presence is not a new test result):**

- [lib/reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/reports)
- [lib/manifest/hub_reports.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/manifest/hub_reports.dart)
- [test/financial_reports_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/financial_reports_test.dart)
- [test/accountant_export_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/accountant_export_test.dart)

</details>

<a id="task-m3-t25"></a>

<details>
<summary><strong>M3-T25 — Partial: Implement Transport Process and Routes from planning through reconciliation</strong></summary>

**Issue:** [M3-T25 #27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27). **Owner area:** Flutter + backend distribution. **Dependencies:** M3-T06 M3-T07 M3-T09 M3-T10 M3-T12 M3-T13 M3-T16 M3-T17.

**Requirements:** F04, F05, F06, F09, F13, F14, F15, F16, F18, F21, F22, F27, F28. **Acceptance:** A05, A08, A09, A10, A22, A26, A28, A31, A34, A35, A41. **Screens:** SCR-D01, SCR-D02, SCR-D03, SCR-D04, SCR-W03, SCR-W04, SCR-W05, SCR-W06, SCR-S04, SCR-S06, SCR-O08, SCR-C01, SCR-F08, SCR-O11, SCR-S08, SCR-H03, SCR-O10, SCR-S01, SCR-S02, SCR-S03, SCR-S07, SCR-P03, SCR-P04.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Give #34 a partially delivered route with staged goods, outstanding driver cash and a return. Resume only unresolved work on restore. Check no duplicate dispatch, receipt or collection.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Include travel, job duration, site access and vehicle capacity when evaluating dispatch. Reject the impossible gap and retain the original booking if rescheduling fails. Keep a visit distinct from a delivery stop.

**Support** · [SV20](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#visits) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Link site and receiving contact to the frozen delivery promise. After a route delay or failed delivery expose the correct customer commitment, next action, owner and dispute. Block a superseded site at release. Route one authorised remedy without leaking driver or other customer details.

**Support** · [CR06, CR36, CR39, CR41](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Use the dated roster and driver qualifications to flag shift conflicts and swaps. Transfer route evidence into one approved attendance interval. Prevent duplicate pay for a route also represented by a time-clock event.

**Support** · [HP10](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Read route progress and reconciliation with a driver and a supervisor. Exclude unrelated stops, personal details and proof attachments outside the grant. A read cannot close a route.

[RM02, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Delivery Route groups Delivery Notes and tracks driver stops and proof. Resolving all stops can set Completed. The technician dispatch board covers service jobs. See E09 for the gap to the Insight process. Warehouse release, checked dispatch, Route Feedback, cashier and supervisor closure require implementation and qualification.

**Specification 1.14 · pending verification**

- [ ] Follow a handling unit from an existing reservation through load, proof and a partial return. Honour inspection and destination rules. Retries cannot issue twice or free staged goods.

[IP03](../../specification/INVENTORY_PROFILES.md#ip03) · [IP05](../../specification/INVENTORY_PROFILES.md#ip05) · [IP06](../../specification/INVENTORY_PROFILES.md#ip06)

**Remaining work / completion conditions:**

- [ ] Connect sales-line readiness, route planning, picking, loading and driver stops to delivered and undelivered quantities and proof of delivery.
- [ ] Generate linked goods returns, credits, tenders, driver clearing and allocations using ordinary authoritative commands.
- [ ] Track child results, retries and discrepancies. Block route closure on failed or unresolved effects. Never manufacture a settlement.

**Specification 1.4 · awaiting verification**

- [ ] Dispatch ten, record one undelivered and one returned, credit €40 and collect €120 cash plus €40 card. Fail and retry the credit only. Keep €2 still held by the driver in clearing and the customer at zero. Separately test a confirmed €120 handover with €118 counted and a recorded €2 variance. Test reassignment.

**Worked checks** · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Desktop 1.5 · awaiting verification**

- [ ] Operate dispatch and route reconciliation in adjacent panes with keyboard navigation. Restore unresolved exceptions after a driver sync. Keep the single-task handheld flow and offline recovery.

**Desktop checks** · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Implement the Insight Transport Process and Routes in native Flutter with the Rust Team authority. One Transport Route controls each vehicle run. No parallel load, wave or warehouse work hierarchy. Retain normal direct sales.
- [ ] Deliver D01 Load Planning Hub with daily plans, multiple runs, vehicle and crew conflicts, stop visits by ship-to, partial line allocation, cases and loose units, planned pickups, full readiness and role-specific next steps. Keep manual planning. If AI Plan is enabled, review the proposal and reject stale or duplicate application.
- [ ] Link W03–W05 to incremental Pick Lists, approved shortages, verified vehicle loading and controlled amendments. Generate linked documents once, preserve successful stops after partial failure, print the manifest and confirm dispatch under server checks.
- [ ] Deliver D02 assigned route and stop capture, proof, partial and refused delivery, planned and unplanned returns, containers and tenders. Replay the durable outbox safely after a lost reply. Reassignment requires review. A terminal stop cannot declare vehicle return or close the route.
- [ ] Deliver D03 Route Reconciliation Hub with one Transport Route Feedback record, document registration, goods and empties counts, cashier handover, credits, clearing, child status and technical review. Link D04 container work to the same run. Preserve already successful postings.
- [ ] Require Returned, fresh closure checks under lock and explicit independent approval for permitted exceptions. Block failed posts and unmatched clearing. Seal one immutable snapshot. Record late evidence and adjustments separately. Preserve prior route and proof history on upgrade.
- [ ] Run all Q13 examples on the pinned pair. Include two competing allocations, a short pick, a wrong truck, corrections, offline recovery, two cashiers, a late event and a direct-delivery regression. Record each expected and actual stock, party, custody and GL outcome with the owning tasks.

[Decision](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#decision) · [Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Warehouse](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#warehouse) · [Driver](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#driver) · [Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] In the Load Planning Hub list outstanding pickups across addresses. Race one Collection Note per selected share. Show omitted pickups and mandatory blockers in the versioned route pack. Reconcile originals and returned documents with Route Feedback.
- [ ] Revalidate order, dispatch and billing credit decisions against current exposure. Preserve order delivery overrides. Keep free-text charges independent of route documents.

[Output and pickups](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#documents) · [Credit control](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#credit) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep each Transport Plan, Route, pick, dispatch, feedback, collection and reconciliation bound to its owning company. Detect clashes for shared vehicles and crew privately. Require a linked trade for any stock ownership change.

[Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**M3 financial completeness · 1.9 · pending**

- [ ] Trace money received at a stop to driver clearing, handover, cashier count and bank deposit. A 40 cash and 60 card split clears separately. Prove no second receipt on retry.
- [ ] Reconcile pending custody, shortage, undelivered goods, credit and customer open items independently at cutoff. Route closure cannot hide a financial exception.

[Cash and bank](../../specification/CORE_FINANCE.md#bank) · [FC13, FC22](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Exercise a registered Flutter action during an assigned warehouse or route step. Revalidate the lot and current grants after reconnect. Denied or retried actions must leave custody, dispatch and collection totals correct.

[XF06, XF07](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Use Insight Transport Plan, Route, Pick List, verified truck and Route Feedback. Split 30 as 24 and six. Pick 18, approve the short six and issue only 18. Verify Collection Notes for applicable visits, pack seals, current manifest, blocked amendments and independent retry of failed stops.
- [ ] Capture offline evidence once. A terminal stop cannot close the run. Reconcile documents, incoming goods, approved exceptions, driver clearing, handover and sync under a supervisor lock. Route late evidence to review. Preserve direct sale and SW52.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-8) · [SW05, SW09, SW14–18, SW42, SW52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Review the inspection panel on desktop and handheld. Retain the selected lot and task after return or reconnection. Confirm driver and warehouse roles cannot enter Studio or override inspection and custody controls.

[STU03, STU07, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Use Transport Process and Routes for enabled distribution. Recheck holds and availability before release. Trace collection, dispatch, failed and partial stops, proof, returned quantities, billing and cash to the exact order. Replay route feedback safely on two devices.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP17–20, SP55, SP57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Propagate a new output hold to affected route lines before dispatch. Trace shipped lots through route, return and inspection. Reconcile exceptions without silently replacing or releasing a batch.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-15) · [MP37](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT43, RT45](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R22, R24](../../specification/retail/RETAIL_FINDINGS.csv) · [RV28, RV30](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Retain Transport Process and Routes. Follow an order across reservation, collection or dispatch and route reconciliation. Deny a second handover, issue, invoice or receipt across channels.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** J12/A41 and Q13 from planning through closure on the exact candidate. Include partial deliveries, damaged and undelivered goods, existing credits, split collections, retries and reconciliation of gross effects. Preserve prior driver proof and event history without inferring closure.

**Source/test references inspected (presence is not a new test result):**

- [lib/deliveries](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/deliveries)
- [test/deliveries_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/deliveries_test.dart)
- [test/driver_today_logic_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/driver_today_logic_test.dart)
- [test/pod_capture_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pod_capture_test.dart)

</details>

<a id="task-m3-t26"></a>

<details>
<summary><strong>M3-T26 — Outstanding: Implement returnable containers and separate commercial deposits</strong></summary>

**Issue:** [M3-T26 #28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28). **Owner area:** Backend + Flutter distribution. **Dependencies:** M3-T12 M3-T20 M3-T25.

**Requirements:** F04, F05, F06, F13, F14, F15, F16, F18, F21, F22, F28. **Acceptance:** A09, A10, A12, A20, A22, A26, A28, A31, A41. **Screens:** SCR-D04, SCR-W06, SCR-W12, SCR-S04, SCR-O08, SCR-F04, SCR-O11, SCR-O10, SCR-S01, SCR-S02, SCR-W10.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Supply a custody balance and its separate financial deposit to C and E. Reconcile an earlier issue and partial return, then demonstrate the outstanding amount is cleared once.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Link customer-held loan units and returned cores to their original custody and complaint. Prove that exchange, returnable deposit, refund and replacement remain independent on replay.

**Support** · [SV02, SV15](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#cover) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Link an affected returnable unit to one customer complaint and authorised return path. On retry preserve item, custody, deposit and refund decisions independently. Basic intake works with field service disabled and moves no goods or money.

**Support** · [CR41](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Read container custody and deposit liability separately through return and correction. Confirm neither tool nor a replay can release money or alter quantities.

[RM09, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** General stock and customer monetary-deposit components exist; neither establishes the selected returnable-container stock/charge lifecycle.

**Specification 1.14 · pending verification**

- [ ] Track reusable packaging by custody and owner separately from deposits. Continue a migrated obligation with a partial return. Verify unit, value and financial settlement exactly once.

[IP06](../../specification/INVENTORY_PROFILES.md#ip06) · [IP10](../../specification/INVENTORY_PROFILES.md#ip10) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06)

**Remaining work / completion conditions:**

- [ ] Track containers issued/returned/lost by source/customer/location separately from refundable charges and cash advances.
- [ ] Qualify bounded standard-cost and variance treatment, partial returns, damaged/lost containers and corrections.
- [ ] Reconcile quantity/cost, refundable charges, tax, payment and route and custody history without treating every deposit item as zero-cost stock.

**Specification 1.4 · awaiting verification**

- [ ] Return four of ten containers at €3 cost and €5 charge. Restore €12 of value, leave six in custody and show €20 eligible credit. Prove separate charge, credit, refund, loss and over-return controls.

**Worked checks** · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Desktop 1.5 · awaiting verification**

- [ ] Filter custody by customer and container, compare quantities with deposits and charges separately, then reconcile the authorised statement and its linked ledger lines.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Link D04 to Transport Route Feedback. Count deliveries, declared empties and warehouse receipts independently, including a collection without an invoice or payment. Trace the ten issued and four returned in Q13. Reconcile custody, valuation, charge, credit and refund without offsetting cash.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Reconcile suggested linked items, separately authorised charges, container custody and ordinary rebate exclusions. A template alone cannot issue a container, charge a deposit or earn a benefit.

[Commercial terms](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#pricing) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Preserve company-specific container ownership, custody, deposit, refund and loss balances. Reject a return against a different issuer with the same local reference. Trace approved changes of ownership through the linked operation.

[Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**M3 financial completeness · 1.9 · pending**

- [ ] Prove separate histories for container movement, refundable commercial liability and customer cash advance. A return, forfeiture or refund consumes only its own live share.
- [ ] At month-end tie physical custody and deposits to independent controls. Reconcile the 50 advance, 30 applied and 20 refund without duplicating a return.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC13, FC17](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Test a custom tracking reference through container issue and return. Reconcile physical custody and the separate deposit. Deny a duplicate return or direct package adjustment of stock or money.

[XF06](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] For ten returnables at €3 cost and €5 charge, four good returns restore €12 under the stock-return policy. Track six in custody and €30 remaining after a €20 credit. Verify standard variances, loss, damage, mixed pickup and excess refusal with no automatic cash refund.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW16–18, SW35](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Use the scoped tracking field during the returnable example. Compare operator and vanilla views. Confirm preview and role changes create no custody transfer, deposit or refund.

[STU07, STU09](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Reconcile returnable custody, expected returns, actual recovery, deposits, charges and credits independently of sale quantities and settlement. Prove no duplicate effect after delayed route feedback. Preserve core balances when optional variations are off.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20, SP55](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] For a recalled packed item, reconcile product lot, returnable custody, damaged containers and deposit separately. The manufacturing return cannot create an automatic duplicate deposit or saleable quantity.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-15) · [MP37](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT44](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R06, R22](../../specification/retail/RETAIL_FINDINGS.csv) · [RV29](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Track returnable units separately from deposits charged and refunded. Reconcile custody, balances, partial returns and duplicate refusal across stores.
- [ ] **RT44 · Returnable deposits.** Sell goods with three separately refundable containers at €2. Return two at another register. Try an excess, damaged and cross-issuer return. Deposit €6 then €2 outstanding under the sample policy. Trace custody, liability and refunds once. Preserve product revenue and reject excess or foreign claims.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent returnable fixtures through sale/delivery/return/credit/payment and route reconciliation; no current executed result recorded.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/INITIAL_COMMON_POSTING_PROFILE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/INITIAL_COMMON_POSTING_PROFILE.md)

</details>

<a id="task-m3-t27"></a>

<details>
<summary><strong>M3-T27 — Outstanding: Implement Customer Rebates from agreement through Finance review and settlement</strong></summary>

**Issue:** [M3-T27 #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29). **Owner area:** Backend + Flutter commercial agreements. **Dependencies:** M3-T08 M3-T10 M3-T13 M3-T14.

**Requirements:** F04, F05, F06, F09, F14, F15, F16, F21, F23, F27, F28. **Acceptance:** A08, A20, A21, A26, A28, A31, A34, A42. **Screens:** SCR-R01, SCR-R02, SCR-R03, SCR-S07, SCR-S08, SCR-O05, SCR-C01, SCR-D03, SCR-F04, SCR-F08, SCR-O11, SCR-S01, SCR-S05, SCR-H04, SCR-S02, SCR-S03, SCR-S06.

**[Migration priority · initial handoff by 12 Feb 2027](#migration-evidence)**

- [ ] Provide a historical accrual with one unpaid agreement. Prove import never earns it again. Continue a deduction and a payable settlement separately on restored copies.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Keep customer rebates, partner fees, campaign attribution and employee remuneration separate. At €1,000 and 5% split 60/40, reverse €6/€4 after €200 credit against the original people despite transfer. Demonstrate €24/€16 remaining with HR and Finance. No duplicate reimbursement.

**Lead** · [CR44](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR35, CR40](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Prove that a customer rebate and an external broker payment stay outside employee payroll. On linked return or settlement, preserve the employee’s original commission owner and adjust only the eligible share.

**Support** · [HP30](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Trace agreement, qualification, accrued claim, approval and settlement. Hide commercial rates from restricted roles and reject attempts to force approval or pay a claim.

[RM02, RM11](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The selected rebate modes and source-output findings are documented. No completed Atlas agreement-to-accrual/credit/payable/payment lifecycle is evidenced.

**Specification 1.14 · pending verification**

- [ ] Preserve historical accruals as recorded. Import only outstanding obligations for continuation. Prove history earns nothing again and an eligible new transaction earns and settles once.

[HI03](../../specification/HISTORICAL_IMPORT.md#hi03) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06)

**Remaining work / completion conditions:**

- [ ] Implement versioned agreements, eligible sales, exclusions, periods, calculation, approval and entitlement ownership.
- [ ] Qualify the selected customer credit/deduction and transfer-to-payables/payment routes, including tax and correction policy.
- [ ] Link source sales, agreement version, accrual, credit/payable, payment and contribution; prevent duplicate consumption across changes and retries.

**Specification 1.4 · awaiting verification**

- [ ] Version eligibility, exclusions, competing tiers, tax and accrual date. Verify €800 eligible earns €40, then a linked return leads to €35 and just a €5 reduction. Correct after payment without consuming a share through both credit and payable or deducting it twice in contribution.

**Worked checks** · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] Save and reopen a rebate review grouped by agreement and customer. Trace a qualifying sale, exclusion and correction to their exact entries. Preserve the cutoff and distinguish selected from full totals.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Make Customer Rebates the primary Flutter workspace. R01 supports shared contract, type, scheme, customer and item scope, selected items, unit conversion, date basis, minima and bands. Validate, Remove Validation with reason, freeze earned terms and Copy and Revise. Keep validation separate from claim approval.
- [ ] Preview bulk expiry, copy, update, revalidation and cash-discount assignment or rate changes. Retain per-row results. Test ordinary item and group exclusions separately from invoice-line and grant exclusions.
- [ ] Use one effective owner per logical agreement and posting date across CRA and TIA. Preserve source identities, incompatible active terms and prior obligations. Block unsupported activation. Two representations of one entitlement earn once. An independent agreement may also earn.
- [ ] In R02 explain and simulate priority reductions, percentage, fixed and per-unit awards, signed returns and holds. Retain zero contributions and restricted traces. Prove the €1,500 monthly threshold case earns €60 on €2,000, adds nothing on rerun and records a €60 reduction after the €600 return.
- [ ] Review omissions and prospective changes across the full period. Bind prior, forecast, revised, VAT and difference to immutable inputs, cutoff and independent approval. Invalidate stale statements. Create only the approved difference without posting from the review.
- [ ] In R03 preview approval and accrual, dates, source VAT, payee, grouped totals and exclusions. Test explicit turnover cap zero. Resume an interrupted frozen run once. Carry, forfeit or cancel only after payment processing succeeds.
- [ ] Adopt only eligible standalone stock-neutral posted Sales Invoice return rows under an approved statement. Match €40 once against €100 leaving €60 without another posting. Reject journals, free-text credits, duplicate rows and mismatched VAT, dimensions, dates or party.
- [ ] Race customer credit against AP. Keep one consumption per share. Reconcile €32.30 mixed-rate payable and hold missing source VAT. Trace recoveries after payment through REP20 and REP15 without repeating cost or loan settlement.

[Agreements](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#rebates) · [History and transfer](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#migration) · [Calculation](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#claims) · [Finance review](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#review) · [Settlement](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#settlement) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep Customer Rebates primary. Support local and pooled earning with dated participants, agreed basis, source currency, eligibility, exclusions and independent local tax, accrual, approval and settlement. Default internal sales out of external turnover and deduplicate earlier representations.
- [ ] Prove two €1,000 contributions earn €60 at the pooled threshold, split €30 each. A €600 return removes both awards once. Recover a blocked share without paying twice. Test rounding residuals, paid claims and local-only terms.

[Commercial controls](../../specification/MULTI_COMPANY.md#commercial) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Preserve Customer Rebates as primary. Trace earned, held, approved, accrued, settled, paid and corrected shares by original eligibility and company. Exercise both credit and payable settlement, legacy ownership, original tax and a previously issued credit.
- [ ] Accrue 9 in the worked month and deduct once from revenue. Reconcile the liability and contribution on replay, reversal, return and subsequent settlement. No double claims or duplicate cost.

[Trade and inventory](../../specification/CORE_FINANCE.md#trading) · [FC13, FC31](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Keep Customer Rebates in the common product. Exercise a scoped additional eligibility check with a recorded rule revision and a denied claim. Prove one authorised settlement and unchanged historical calculations after upgrade.

[XF05](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Tie Customer Rebates to the precise qualifying invoice share and dated return or allowance. Apply the agreed correction once, distinguish actual stock return from price-only and free-text credits, and reproduce prior and current contribution without posting inventory from the rebate.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW28, SW30, SW41](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Preview a scoped commercial condition without changing the product rebate engine. Confirm no live claim, approval or settlement from preview. Retain historical terms and verify the vanilla comparison.

[STU07, STU08](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Use Customer Rebates as primary. Prove agreement version, eligible base, exclusions, tier overlap, returns and late corrections, accrual, review, settlement and reversal. Prevent historic incentive or free-text duplication. Recover migrated open claims and reconcile SP56 rebate 4.28 and contribution 21.22.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP28–30, SP51–52, SP54, SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Rerun contribution and rebate views after a production cost correction reaches sold units. Reconcile revised cost of sales without duplicating sales, accruals, eligible turnover or awards.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-19) · [MP44](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT34–35, RT45](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R20, R22, R24](../../specification/retail/RETAIL_FINDINGS.csv) · [RV22–25, RV30](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Keep Customer Rebates primary. Distinguish ordinary offers, points, coupon funding and commissions from rebate entitlement. Reconcile exceptions and returns without duplicated benefits.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** J13/A42 independent source/calculation/voucher/settlement fixtures for both selected outcomes; a reviewed payable voucher alone does not pass.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/INITIAL_COMMON_POSTING_PROFILE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/INITIAL_COMMON_POSTING_PROFILE.md)

</details>

<a id="task-m3-t28"></a>

<details>
<summary><strong>M3-T28 — Partial: Deliver Atlas Studio, Rust and Flutter extensions, metadata, approvals, attachments, printing and work inbox</strong></summary>

**Issue:** [M3-T28 #30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30). **Owner area:** Flutter + backend. **Dependencies:** M3-T04 M3-T07 M3-T31.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F14, F15, F16, F18, F19, F20, F21, F22, F24, F25, F26, F27. **Acceptance:** A10, A17, A21, A22, A24, A25, A28, A31, A32, A33, A34, A35, A36, A37, A38, A40, A41, A43. **Screens:** SCR-C03, SCR-C04, SCR-C05, SCR-C06, SCR-A02, SCR-A03, SCR-W10, SCR-P02, SCR-P05, SCR-S03, SCR-S07, SCR-O03, SCR-O05, SCR-O06, SCR-O08, SCR-O02, SCR-A05, SCR-O09, SCR-A07, SCR-O11, SCR-H01, SCR-H02, SCR-H08, SCR-A01, SCR-S02, SCR-S05, SCR-A06, SCR-O10.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Give #34 a scoped extension fixture and an inactive profile. Compare imported values with extensions enabled and disabled. No hook may issue a new notification, charge or claim from history.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Version work cards, tolerances, conditional proof, knowledge review and release templates. Resume interrupted uploads, verify digests and quarantine unsafe evidence. Separate internal notes from the approved report.
- [ ] Preview and roll back a Studio change under current grants. Prove neither Flutter nor Rust extensions can bypass release, booking, posting, duplicate or recipient controls.

**Lead** · [SV07, SV27, SV54](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV26, SV45–46, SV52–53](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Deliver a native Studio preview for stage, required facts, permissions, terms and layout. Install a synthetic Rust rule and Flutter panel. Reject bypass of hidden fields, marketing objections, issued-only decisions and protected history. Prove upgrade, disable, uninstall and rollback with the original terms intact.

**Lead** · [CR52](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR15, CR37](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Apply field and purpose controls to Studio, workflow, extension events, REST and read-only MCP. Deny private schema discovery, unsafe aggregates and generic pay actions. Support controlled onboarding, credentials, approvals and confidential evidence without revealing case details.

**Lead** · [HP52](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP06, HP08, HP18](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Publish an installed custom record with child rows and a standard-field extension through Studio. Verify schema changes, package-specific Rust rules, permission preview, rollback and isolation against vanilla.

[RM03, RM08, RM12, RM19](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Metadata forms/lists, workflow rules, approval inbox, notifications, attachments and print formats exist; complete current Team governance and operation-state UX remain to qualify.

**Specification 1.14 · pending verification**

- [ ] Expose approved profile and hold actions through Studio and scoped applications. No extension may bypass Rust eligibility, alter a posted position, inject historical effects or see a private reader.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [IP11](../../specification/INVENTORY_PROFILES.md#ip11)

**Remaining work / completion conditions:**

- [ ] Preserve custom fields/entities/history through migrations and version workflow changes; never let customisation bypass posting authority.
- [ ] Complete approval limits, actionable notifications, saved views and safe bulk-action preview/retry.
- [ ] Qualify attachment permissions/retention, printing/export fidelity and durable send/job status; backend email delivery is M4-T01.

**Specification 1.4 · awaiting verification**

- [ ] Enforce approval by company, delegated scope, period, amount and currency. Invalidate approval after material or beneficiary changes. Verify protected self-approval denial and the same restrictions on metadata, print, attachments, exports and cached results.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Desktop 1.5 · awaiting verification**

- [ ] Deliver shared metadata editors, pinned and resizable columns, keyboard traversal, range clipboard preview/validation/undo, private layouts, accessible right-click alternatives, selectable permitted text and full-width print/PDF.
- [ ] Exercise Shift+F10, keyboard and screen-reader equivalents. Test copy restrictions, repeated lines, invalid cells, leading zeroes, signed quantities, formula-like text and cancellation. Block the whole invalid paste.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [DT13](../../specification/DESKTOP_WORKFLOWS.md#dt13) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Provide controlled pick sheets, outstanding work, collection notes, route manifest, original invoice pack, cashier receipts and closure record. Preserve permissions, issued basis and revision on reprint. Printing and scanning a returned document cannot post money or close a route.

[Warehouse](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#warehouse) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Freeze the selected layout and source data. Retrieve the exact issued PDF after edits, mark copies, retain original invoice references and identify imported output. Handle conflicting order layouts and missing route pack documents. Enforce output permissions and audit.

[Output and pickups](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#documents) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Bind approvals, attachments, inbox actions, print, original copies and exports to issuer and book. Show legal identity, numbers and local templates. Reject stale access or an approval made invalid by a scope or version change.

[Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**M3 financial completeness · 1.9 · pending**

- [ ] Invalidate approvals on material changes, retain the approved revision and enforce field-level access through print, attachment, background job and retry.
- [ ] Prove reprints, guarantee expiry and authorised statement regeneration do not post money. Keep the original issue, recipient authority, copy, void and replacement references.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC03, FC05, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] D leads delivery of the mandatory Rust and Flutter framework with A, B, C and E. Use the T04 contract, T07 Rust host and T31 registry. Integrate custom DocTypes and child rows, standard field and workflow extensions, typed form hooks, registered actions, reports, widgets and a bespoke Flutter page.
- [ ] Supply the versioned developer interface, two separate runnable sample applications and install/upgrade guide. Publish metadata to a second device without rebuilding. Demonstrate executable Rust rules and compiled Flutter behaviour for both profiles on a common release, plus clean vanilla.
- [ ] Reject conflicting packages, stale definitions and unauthorised actions. Preserve custom records and issued documents through migration, disable and restore. Hand the integrated evidence to T35 and T36.

[XF01–XF04, XF07, XF10](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Apply XF06 and native stock restrictions to the same locked facts. A denied inspection must leave five units at €20 and the original reservation intact. Approve two to leave €12 and reverse to €20. Keep approval evidence, controlled print copies and vanilla holds independent of installed packages.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW08, SW15, SW42, SW44, SW49](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] D leads the native Atlas Studio workspace within SCR-A02. Deliver Administration entry and Customise this form, application selection, searchable object and dependency explorer, protected core ownership, proper field inspector, custom and linked DocTypes, workflow editing, visual drag-and-drop and equivalent keyboard actions, undo, redo, conflict handling and draft comparison.
- [ ] Integrate the Rust hook and Flutter component views, references, safe local scaffolding, real VS Code file and line handoff, local test results and traces, desktop and phone layouts, preview by synthetic role, vanilla comparison, separate publish and activation permissions, change and recovery review.
- [ ] Use A’s contract and grants, B’s inspection and C’s credit workflows and E’s package lifecycle. Demonstrate the native implementation by 15 March and supply evidence to T35 and T36. The HTML and two PNGs are design references. Preserve metadata, approval, attachment, printing and inbox obligations.

[STU01–STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Publish versioned commercial rules, approvals, exceptions, issued originals and controlled copies. Use Studio to extend a sales and purchase form, restrict an action and roll back without losing open transactions. Reject attempts to weaken pricing, credit, matching, tax or approval checks.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP06, SP09, SP15, SP24–25, SP31, SP33, SP35, SP37, SP39, SP48, SP50, SP54](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Use Studio to preview a scoped inspection field, enforce approval and publish and roll back safely. Prove that previews, extensions and template changes cannot post, release held goods or rewrite past inspections.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP03–04, MP36, MP50](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Exercise Studio, Rust and Flutter extension changes against O02 and REP22. Restrict configuration and queries by role. Refuse a package or job that can override approval, alter posted values, leak cost, bypass period control or submit a second acquisition.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-18) · [FA50](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Prove Studio fields, workflows, reports, exports and Rust and Flutter extensions obey the same project access, posting and audit rules. Deny direct changes to billed state, hidden rates, approval, budget overrides or official balances. Retest after upgrade and disabling an extension.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ50](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT48](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R25, R26](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Exercise permitted Studio and extension changes and rollback. Refuse overrides of fiscal identity, authority, settlement, protected fields, posted evidence and historic output.
- [ ] **RT48 · Studio and extensions.** Change a receipt layout, extension offer and report. Try to write posted rate, liability, settlement, Z or role directly, then disable or upgrade the extension. Only authorised service commands can commit. Preserve original template, price version, permissions, audit and import compatibility.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Native Studio demonstrations with the required editor handoff and role separation. Metadata/customisation upgrade, role-specific approvals, attachment and bulk retry tests; print/export output agrees with source documents.

**Source/test references inspected (presence is not a new test result):**

- [test/platform/core/permission_granularity_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/permission_granularity_test.dart)
- [test/approval_inbox_source_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/approval_inbox_source_test.dart)
- [test/hub_print_formats_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_print_formats_test.dart)
- [test/platform/core/sync_attachment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/sync_attachment_test.dart)

</details>

<a id="task-m3-t29"></a>

<details>
<summary><strong>M3-T29 — Partial: Finish native customer support, field service, maintenance, CRM, HR, payroll, Atlas Studio and multi-company Flutter workspaces for operators and accountants</strong></summary>

**Issue:** [M3-T29 #31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31). **Owner area:** Flutter / Team UI. **Dependencies:** M3-T02; each owning business task below.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F26, F27. **Acceptance:** A10, A17, A21, A22, A23, A24, A25, A28, A31, A34, A35, A38, A40, A41. **Screens:** SCR-C01, SCR-C02, SCR-C03, SCR-C04, SCR-C05, SCR-C06, SCR-W01, SCR-W02, SCR-W03, SCR-W04, SCR-W05, SCR-W06, SCR-W07, SCR-W08, SCR-W09, SCR-W10, SCR-W11, SCR-W12, SCR-W13, SCR-A02, SCR-P01, SCR-P02, SCR-P03, SCR-P04, SCR-P05, SCR-P06, SCR-S01, SCR-S02, SCR-S03, SCR-S04, SCR-S05, SCR-S06, SCR-S07, SCR-S08, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-F04, SCR-F08, SCR-O02, SCR-A01, SCR-A05, SCR-A07, SCR-O01, SCR-O09, SCR-A03, SCR-F05, SCR-O11, SCR-O12, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-O10, SCR-A06, SCR-D01.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Demonstrate the operator path from package preview to progress, exception, retry and reconciliation on A04–A06. Label simulated responses and repeat against the pinned server before acceptance.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Deliver the accessible native Flutter queue, dispatcher day/week board, assigned visit, depot, maintenance and billing review in the existing desktop shell. Provide a compact field layout and keyboard alternatives. Capture screenshots of accepted, refused and pending outcomes.
- [ ] Demonstrate skill expiry, overnight and clock-change visits, no access, follow-up, refusal and device restart. Retain unsent evidence locally, show conflicts on reconnect and prevent closure by an invalid or revoked technician.

**Lead** · [SV19, SV23, SV26, SV28](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV01, SV05, SV08, SV20–22, SV24, SV27, SV31, SV39, SV45, SV47, SV51, SV54, SV57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#visits) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Deliver the native S01–S08 journey including a sales-only queue, keyboard-accessible pipeline and list, calendar, conversation history, customer overview, cases, campaigns and reports. Keep original selection after drill-down. Show who owes the next reply and why an action is held.
- [ ] Capture actual Flutter layouts at compact and desktop widths. Prove copy remains due, partial decision quantities, correct filters, no access through cached data and safe revalidation on reconnect. Include denied, pending, restored and conflicting states. Do not count the S02 design as application evidence.

**Lead** · [CR19, CR22, CR24, CR39, CR49–50](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR01, CR06, CR10, CR12–15, CR17, CR20–21, CR23, CR27, CR31–33, CR37–38, CR42, CR47–48, CR52, CR57](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Deliver H01–H08 as native Flutter workflows with protected navigation, accessible light and dark states, expired-session handling and keyboard recovery. Issue immutable, itemised payslips with private receipt, corrected copies and authorised leaver access. Verify all 80 Team families and support the two-device decision.

**Lead** · [HP39](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP03, HP04, HP05, HP09, HP10, HP11, HP12, HP14, HP15, HP52, HP57](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Deliver native A01/A02/A05/A07 controls for scoped grants, safe testing, revocation and support. Show a redacted audit trail and prevent offline or cross-window escalation.

[RM02, RM19, RM21](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The first dashboard/nav slice uses the new design. The 80 Team screen families remain a design/functional target; existing generic screens are not completion of their revised contracts.

**Specification 1.14 · pending verification**

- [ ] Deliver original native profile, grouping, enquiry, exception and import workflows. Demonstrate 100 owned, 55 free, then 65 after release. Preserve totals under regrouping and redact restricted exports.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IP09](../../specification/INVENTORY_PROFILES.md#ip09) · [HI01](../../specification/HISTORICAL_IMPORT.md#hi01)

**Remaining work / completion conditions:**

- [ ] Complete dashboard queues/date filters/report scope and apply the visual system to each enabled operational and finance screen mapped below.
- [ ] Wire real commands, source drill-through and correct loading/empty/error/offline/retry states; keep actions and financial detail role-appropriate.
- [ ] Record keyboard, screen-reader, 200% text, compact layouts and real operator/accountant task completion on selected native platforms.

**Specification 1.4 · awaiting verification**

- [ ] Trace all 80 Team screens to both acceptance and task ownership. Exercise P02 and S02 retry checks. Verify keyboard focus and return, 44 px touch targets, text scaling, both themes, reduced motion and a handheld partial scan through reconnection.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Desktop 1.5 · awaiting verification**

- [ ] Own native Flutter desktop interaction across the enabled families. Preserve the modern home and touch flows. Deliver compact and comfortable density, resizable and collapsible panes, document tabs, safe close/restore, independent windows, reattach and dual-monitor recovery. Support New workspace, split, tile, Manage tabs and safe Close all. Demonstrate follow and pin, last sync and separate draft and queue states.
- [ ] At 1920 × 1080 and 150% scaling collapse side panes first. Keep the line editor, totals, validation and keyboard focus reachable when the detail area falls below 720 logical pixels. Verify both themes and independent text enlargement.
- [ ] Keep linked documents open and restore the exact context on return. Move an inquiry to a second physical display, unplug it and recover on the main display with the same authority, draft and operation identity.

**Desktop checks** · [DT01–DT14](../../specification/DESKTOP_WORKFLOWS.md) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Implement the two Flutter hubs inside Delivery. Show filtered Sales Lines alongside route, readiness, stop and crew detail. Link the returned-route list to Documents, Goods, Money and Technical checks. Restore focus, vehicle and run after drill-through. Retain handheld picker and driver tasks.

[Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Complete keyboard and linked-pane workflows for Customer Rebates and item-free billing. Preserve cutoff, selected rows, focus, unsaved edits and access restrictions. Verify clear separation of terms validation, period approval, accrual and settlement.

[Scope](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#decision) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Deliver a native Flutter company switcher, keyboard navigation, explicit code and name, accessible colour cues and visible role and sync state. Support simultaneous labelled tabs, split panes, tiled views and detached windows. Preserve context on handheld screens.
- [ ] Save, keep, deliberately discard or cancel dirty work in its original company. Restore independent layouts and drafts. Verify late results, shortcuts, filters, pasted data and queued requests cannot move between windows or companies after focus changes.

[Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Deliver the F01–F08 and M01–M04 controls in native Flutter. Show active book, cutoff, currency, open and unused amounts, denied state, reason, next action, pending outcome and direct drill-through.
- [ ] Use simultaneous operator and accountant workspaces. Confirm eligible targets agree with the server, stale edits do not post, history survives company switching and full output matches the checkpoint.

[Receivables and payables](../../specification/CORE_FINANCE.md#items) · [FC04, FC14, FC15, FC29, FC31](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Wire the native credit panel and lot-inspection page via typed Flutter registration. Verify load, field and child-row edits, error focus, keyboard, screen reader, offline draft, refresh and denied navigation. Clear stale state after a scope switch.

[XF02, XF03, XF07](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Deliver W01–W13 and the stock portions of P04–P06 and D01–D04 in native Flutter. Demonstrate split availability, keyboard entry, handheld scan focus, accessible states, blocked costs, detached ledger, pending offline work, interrupted printing and restart through SW52.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW03, SW10–11, SW15, SW22, SW34, SW42, SW52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Qualify Studio navigation and the administrator, developer and configurator workspaces by 17 March. Check resizable panes, focus return, drag and keyboard parity, screen reader, 200% text, both themes, compact preview and editor fallback. Keep every developer control out of normal business roles.

[STU01, STU03, STU05, STU07](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Complete keyboard-driven S01–S08 and P01–P06. Enter a 30-line order with repeated products and a multi-receipt bill using linked panes. Preserve drafts, company, selected line and validation state. Show rejected and unknown outcomes and prove recovery on two real devices.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP02, SP04–06, SP08–09, SP51, SP54, SP57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Deliver O03–O08 in native Flutter. Prove split demand and capacity panes, keyboard scheduling, job and stock links, scans, touch controls, accessible errors, labels and receipt recovery with no loss of context.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP07–08, MP18–20, MP27–30, MP47, MP49, MP56–57](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Deliver the core O02 register with paging, keyboard and accessible status, resizable panes, component and book comparisons, review queues, pending receipts and drill-through. Prove blind tag checks and contested handover on a real mobile device. Preserve focus, rights and unsent observations across reconnect.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-19) · [FA19, FA32, FA42, FA48–49, FA56–57](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Deliver native Flutter O09 and O01 with keyboard, focus, split views, dense accessible grids and narrow layouts. Show baseline, dependencies, shared capacity, progress, time, forecast, billing rights and close exceptions. Demonstrate six working days with two days of float and seven with one crew before leave.
- [ ] Prove offline draft recovery, revoked rights, conflict decisions, drill-through, scale and device contention. Keep proposed, reserved, invoiced, earned and collected amounts distinct.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ04, PJ06–08, PJ13, PJ42, PJ48–49, PJ51, PJ53, PJ57](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT03, RT05, RT07–08, RT12–13, RT16–18, RT26, RT37, RT47, RT54–55, RT57](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R02, R04, R05, R07, R08, R09, R10, R12, R14, R17, R18, R21, R25, R26, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV01–02, RV10](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Deliver accessible native O11 and O12 for scanner, keyboard, touch and desktop. Preserve cashier focus and privacy across lock, suspend and resume. Show terminal, receipt, sync, print and close outcomes separately.
- [ ] **RT26 · Receipts and reprint.** Print an 80 mm receipt and optional digital copy. Interrupt printing after financial commit. Retry after template and store details change. Request a masked gift receipt. Receipt identity, original values, tax and change stay fixed. Only one original dispatch entitlement. Record uncertain delivery and label copies. Do not retry the sale.
- [ ] **RT47 · Native workflow.** Run the same sale by scanner and keyboard, accessible touch, second monitor and recovery from a modal. Switch business, reopen and drill from exception back to receipt. Clear operator, outlet, business date, totals, confirmation and payment states. Safe focus and no duplicate input. Preserve or clear state deliberately. Restrict cost to authorised roles.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Production widget/integration checks plus human/device evidence per enabled screen; synthetic render snapshots alone do not accept usability.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/screens/SCREEN_REGISTER.csv](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/screens/SCREEN_REGISTER.csv)
- [docs/specification/VISUAL_DESIGN_SYSTEM.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/VISUAL_DESIGN_SYSTEM.md)
- [test/edition/team_dashboard_widget_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_widget_test.dart)
- [docs/release/ACCESSIBILITY_ACCEPTANCE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/ACCESSIBILITY_ACCEPTANCE.md)

</details>

<a id="task-m3-t30"></a>

<details>
<summary><strong>M3-T30 — Partial: Deliver customer support, field service, maintenance, CRM, HR and native Malta payroll, POS and retail, project management and costing, fixed assets, manufacturing and planning and qualify selected modules</strong></summary>

**Issue:** [M3-T30 #32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). **Owner area:** Product scope + Flutter + backend. **Dependencies:** M3-T04 M3-T08 M3-T17 M3-T31.

**Requirements:** F04, F05, F06, F07, F08, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F27. **Acceptance:** A01, A11, A20, A21, A22, A23, A24, A25, A28, A30, A31, A38, A43. **Screens:** SCR-O01, SCR-O02, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-O09, SCR-O10, SCR-O11, SCR-O12, SCR-P03, SCR-S04, SCR-A05, SCR-C05, SCR-F04, SCR-F08, SCR-P05, SCR-S07, SCR-W08, SCR-W11, SCR-A01, SCR-A04, SCR-A07, SCR-A08, SCR-C01, SCR-C03, SCR-C04, SCR-C06, SCR-F01, SCR-F03, SCR-F05, SCR-F07, SCR-M02, SCR-S03, SCR-S05, SCR-A06, SCR-D03, SCR-M01, SCR-M03, SCR-P04, SCR-R01, SCR-S01, SCR-S08, SCR-W01, SCR-W02, SCR-W03, SCR-W04, SCR-W05, SCR-W06, SCR-W07, SCR-W09, SCR-W10, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-S02, SCR-S06, SCR-A02, SCR-C02, SCR-D01, SCR-D04, SCR-P06, SCR-W12.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Name both asset and production reviewers. Supply an asset with accumulated charges and a partial work order with protected components, custody and WIP. On 25 February disclose any pending two-period close or continuation checks.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Own F22 from shared case to closure. Prove intake, clocks, safe communication, knowledge and portal, reopen, authorised case conversion and continuation with dispatch disabled. Resolve the 12 conflicts in SF03, SF05, SF11–13, SF16–21 and SF26.
- [ ] Prove commissioned equipment, past ownership, warranty, agreement caps, estimates, variation, depot custody, loan, exchange, subcontract and recovery. Reject expired, declined or superseded authority.
- [ ] Demonstrate crew and travel reservations, several visits, reassignment, no access, interrupted upload, refusal, cancellation and offline conflict. Record actual parts and time separately from planned lines. Keep visit finish, job closure, invoice and payment independent.
- [ ] Qualify internal breakdown and preventive work by calendar, meter and condition. Suppress duplicate cycles and preserve missed work, meter resets, shutdown, calibration, inspection, independent release and residual holds.
- [ ] Reconcile SE01–24 and REP36–38 with stock, projects, HR, assets, production and finance. Prove mixed cover, held billing, corrected costs, migration and the two-device run alongside all earlier domains.

**Lead** · [SV02, SV09, SV13, SV20, SV24–25, SV38–39, SV41, SV43, SV46](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV01, SV03–04, SV07, SV10–12, SV14–19, SV21, SV23, SV26, SV29, SV31, SV33, SV35, SV37, SV40, SV42, SV44–45, SV47–49, SV53, SV55, SV57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#scope) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Evidence so far.** Source inspection found 12 conflicts, nine partial foundations and seven unproven areas. The independent [examples](../../specification/WORKED_ACCEPTANCE_CASES.md#service-run) define expected results only. Native, PostgreSQL, integration and device checks remain pending.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Link retail, project and employee effects to the same commercial source. Prove one binding award and one reversal. Keep case intake, response, escalation, remedy and renewal in core. If O10 is enabled issue a single authorised job. With O10 disabled preserve case follow-up and closure.

**Lead** · [CR41](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR03, CR18, CR34–35, CR38, CR40, CR42, CR44](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Lead the complete J18 journey with the other four streams. Deliver approved vacancies, terms, onboarding, training, performance and cases, rosters, attendance, leave, benefits, claims, gross-to-net, corrections, Jobsplus, final pay and rehire. Exercise H01–H08 with the protected Rust service and independent Malta expectations. Prove both native operation and provider continuity.

**Lead** · [HP05, HP06, HP08, HP10, HP12, HP14, HP15, HP16, HP17, HP18, HP19, HP44](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP01, HP02, HP07, HP13, HP20, HP21, HP22, HP24, HP25, HP28, HP29, HP30, HP31, HP32, HP33, HP34, HP36, HP39, HP43, HP45, HP49, HP50, HP53, HP56, HP57](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Register useful reads for manufacturing, assets, projects and retail. Compare a partial order, charge, billable cost and linked return to native outcomes. Test deactivation and unrelated companies.

[RM04, RM12](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Existing manufacturing, assets, projects, service and POS components/tests are present. They are not blanket acceptance of all optional ERPNext modules.

**Specification 1.14 · pending verification**

- [ ] For each enabled module document its own business outcome, provenance, imported opening and pending-work rules. Test independent examples on the common build without a source installation.

[IE01](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks)

**Remaining work / completion conditions:**

- [ ] For each optional family, record enabled-for-candidate or explicitly deferred with reason; preserve existing data/functions. No new milestone is created.
- [ ] Require full production planning and execution, WIP, intermediate and finished goods, scrap and same-position reservation protection. Prove commitment ownership for projects and any wider selected budgets.
- [ ] Require both subcontract directions, custody and quality inspection, nonconformance, recall and stock eligibility controls.
- [ ] Require fixed asset management from acquisition through physical control, measurement, retirement and close with authoritative automation. Require project management, time and costing through close. Qualify standard customer support, warranty, field service and maintenance in full under F22. Prove activation by company separately.
- [ ] Require standard POS sales, returns, tenders, loyalty, shifts and cash-up in M3. Preserve bounded offline issuance and prove authoritative server close before acceptance.
- [ ] Retain employee references and controlled payroll and expense import. Deliver full native HR and Malta payroll with EU controls under F27 and G19. Keep unrelated specialist applications deferred.

**Specification 1.4 · awaiting verification**

- [ ] Record enabled and deferred modes separately. Sales call-offs and W09 remain independent of full production. Check quality hold and warranty versus paid service in M3. Keep customer POS activation separate from mandatory RT01–57 product qualification and P3 proof.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q12](../../specification/WORKED_ACCEPTANCE_CASES.md#q12) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Apply the relevant controls to enabled optional modules. Confirm comfortable touch mode on operator tablets and offline till continuity. Record deferred profiles explicitly without adding optional scope.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] For mandatory standard POS use the same published terms in grid, basket, checkout and returns. Preserve original price revision and permitted offline behaviour after changes. Declare selected specialist agreement options without requiring a second TIA editor by default.

[Commercial terms](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#pricing) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep company groups, shared records, linked trade, consolidated statements and eliminations in Team core outside optional selectors. Scope enabled modules to the correct owner. Verify independent offline till identities, receipt series and recovery under the existing P3 rule.

[Company model](../../specification/MULTI_COMPANY.md#scope) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M3 financial completeness · 1.9 · pending**

- [ ] Record each enabled module and its accounting proof or approved exclusion. For mandatory project budgets and other activated budgets a 100 commitment accepted and matched for 40 becomes 60 committed and 40 actual. Reconcile all mandatory asset books to depreciation, disposal and closing value. Keep memorandum books separate.
- [ ] Verify mandatory project, WIP, POS, cash-up and commission effects and all other activated effects. Preserve P3 and mandatory basic conversion. Core finance, group reporting and required commercial paths cannot be deselected.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC32](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Separate optional business modules from the mandatory M3 framework. Exercise an application dependency on a disabled module. Block unsafe activation or retirement, preserve existing data and show a precise compatibility remedy.

[XF09](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Prove standard production, quality and subcontracting. Record evidence for standard POS and every enabled service or other variation. Keep core trace, inspection holds, bounded W09, returnable costing, direct trading and independent stock controls mandatory with options off. Confirm the dedicated P3 proof remains required.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-12) · [SW01, SW08, SW26, SW35, SW49](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Studio is mandatory independent of optional module selection. Inspect dependencies, reject a missing module before activation and preserve historic records when disabling an approved application. Keep private implementations outside the product.

[STU02, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Declare selected modes and safe exclusions with samples and retained history. Qualify required project cases and relevant direct-supply, recurring, bundle and service cases. Disabling an option must preserve ordinary sales, purchasing, service approval, returns, audit and open work.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-21) · [SP12, SP32, SP39, SP55](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Lead the factory through the existing five streams. Prove an official partial and repeatable net plan by 31 January, finite scheduling, repeated partials and outside processing by 15 February, then WIP and recovery by 28 February.
- [ ] By 15 March integrate approved multi-level methods, resources, forecast consumption, master and materials plans, finite schedules, firming, order ownership, time, measured use and residual consumption, output, subcontract, inspection, recall, loss, rework and two-period settlement. Pass A21–23 independently of optional modules.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-23) · [MP01–28, MP30, MP32–39, MP41, MP45–46, MP48–53, MP55–57](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Assign an asset owner in C and integrate J15 with A, B, D and E. Require the complete profile independently of activation, including component construction, physical verification, custody, servicing, damage, estimate changes, valuation, impairment, recovery, split, replacement, partial disposal, scrap, settlement and reversal.
- [ ] Show purchase and one official charge with retry by 31 January, replacement and sale by 15 February, upgraded register close by 28 February and full integration by 15 March. Qualify an inactive company, fresh book and second profile. Preserve all manufacturing requirements.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-21) · [FA01–03, FA05, FA08, FA10–17, FA20, FA22, FA25–38, FA41, FA54–57](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Lead J16 with A, B, D and E. Demonstrate time and materials, fixed milestones, internal work and capital construction from estimate and award through WBS, resources, changes, progress, time, claims, overhead, procurement, stock, production, billing, recognition and financial close. Include a fresh book and inactive company.
- [ ] By 31 January demonstrate an approved costed job. Join the 12 February week. By 15 February prove partial billing, discarded draft and retry. By 28 February reconcile a populated month and successor. Integrate by 15 March. Prove the €12,000 eligible construction handover in two transfers, with training expensed and no duplicated asset cost. Preserve all prior fixed asset and factory obligations.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-6) · [PJ01–09, PJ12–17, PJ21–27, PJ31, PJ33–35, PJ37–38, PJ43, PJ45, PJ49, PJ54, PJ56–57](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT01–02, RT05–07, RT10, RT12–13, RT15, RT17–21, RT27, RT29, RT33–38, RT43, RT45, RT47, RT50, RT52, RT56–57](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R02, R03, R04, R05, R06, R07, R08, R09, R10, R11, R12, R13, R14, R15, R16, R17, R18, R19, R20, R21, R22, R23, R24, R25, R26, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV01–11, RV14, RV18, RV20–25, RV28, RV30–31](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Own J17 across all five streams. Demonstrate the corrected sale by 31 January, a retail day in the linked week, a next-day refund by 15 February and late cost by 24 February. Complete every standard path from setup to bank, including safe retirement.
- [ ] **RT05 · Open and hand over.** Count €100 by denomination. Race two opens for one drawer. Enter invalid or negative counts. Change cashier across midnight and lock the outgoing workspace. Reject bad input. One active custody record per drawer. Opening existing float creates no sale or new money. Date and handover remain explicit.
- [ ] **RT17 · Park and resume.** Park discounted basket A with a named customer. Start B. Resume A on a non-empty screen, race two devices and interrupt after retrieval. Try cross-company recall. No customer, warehouse, tax or discount leakage. One resume entitlement. Recover intact after crash. Never append without explicit validated merge.
- [ ] **RT34 · Loyalty.** Allocate €100 consideration under the illustrated material-right policy to €90 goods and €10 rewards. Redeem half the evaluated obligation. Reverse the originating sale in a separate case. €5 released and €5 deferred after redemption. Reverse or flag used entitlements. Avoid duplicate Customer Rebates. Keep points quantities distinct from accounting amounts.
- [ ] **RT37 · X and blind count.** Request two authorised snapshots during the shift. Count denominations blind at €73. Reject malformed, missing and negative counts. Require a second count over tolerance. X has no posting. Only a permitted reviewer sees the €73.60 expectation and €0.60 shortage before final approval. Preserve both counts and reasons.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Require A21–23 and all assigned M3 factory checks. Apply A24–25, A28 and A30 to their required core and enabled variants. Record decisions for remaining options.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/manufacturing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/manufacturing)
- [lib/modules/assets](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/assets)
- [lib/modules/projects](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/projects)
- [lib/modules/field_service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/field_service)
- [test/pos_checkout_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pos_checkout_test.dart)
- [test/manufacturing_autopost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_autopost_test.dart)

</details>

<a id="task-m3-t31"></a>

<details>
<summary><strong>M3-T31 — Partial: Route service, dispatch, maintenance, CRM decisions, payroll, employee settlement, POS, shift close, project costing, billing, fixed assets, production and generated postings through Team authority</strong></summary>

**Issue:** [M3-T31 #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33). **Owner area:** Flutter + backend integrations. **Dependencies:** M3-T06 M3-T08.

**Requirements:** F02, F04, F06, F08, F11, F14, F15, F16, F17, F19, F20, F21, F22, F24, F25, F27. **Acceptance:** A10, A21, A23, A24, A25, A26, A28, A30, A31, A33, A34, A35, A36, A37, A41. **Screens:** SCR-A05, SCR-P05, SCR-S03, SCR-S08, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-A06, SCR-A07, SCR-C05, SCR-F04, SCR-F08, SCR-O02, SCR-S07, SCR-W11, SCR-A02, SCR-A04, SCR-C04, SCR-C06, SCR-O09, SCR-A01, SCR-A03, SCR-F03, SCR-F07, SCR-M01, SCR-M02, SCR-M03, SCR-O11, SCR-O12, SCR-W12, SCR-W13, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-S01, SCR-S02, SCR-S04, SCR-A08, SCR-C02, SCR-C03, SCR-O10, SCR-W03, SCR-W07, SCR-W10.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Publish one versioned synthetic package with source identities, control counts, dependencies and allowed actions. Document the import-to-live boundary. All consumers must suppress historical outbound effects and report changes safely.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Route the published F22 commands through scoped Rust services and PostgreSQL. Bind intent, request digest, version, current grants, resource locks, effect references and outbox in one transaction. Reconcile unknown results and refuse changed intent.
- [ ] Prove atomic handover and rebooking, independent clock escalation, allowance and billing races, cancellations, evidence replay, leased generation, meter resets and trigger convergence. No privileged client fallback or automatic posting from templates.
- [ ] Run actual Flutter, REST and read-only MCP clients, restricted extensions, stopped providers and restored queues against the same candidate. Capture conflicts and operation IDs with no sensitive payloads.

**Lead** · [SV04, SV06, SV22, SV37, SV42, SV53](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV03, SV05, SV08–10, SV14, SV19, SV21, SV23, SV25, SV28, SV33, SV38, SV40–41, SV47, SV51, SV54, SV56–57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Implement Rust/PostgreSQL authority for actual users, contact projections, issued-only portal access, immutable decisions, atomic audit and recoverable handover. Apply the same locks and payload rules to typed REST, native, portal and extension actions. Keep MCP read-only. Reject generic status writes and unapproved replication.
- [ ] Thread inbound evidence by company, deduplicate provider events and recheck suppression at dispatch. Prove no repeated send after timeout and no message from imported history. Race two real clients and exercise rollback on the paired service.

**Lead** · [CR10, CR21, CR26, CR31, CR51](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR02, CR09, CR22, CR24–25, CR27, CR29–30, CR32–33, CR52–53, CR55, CR57](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Implement the restricted Rust/PostgreSQL commands. Freeze the population and rule revisions, reject changed approvals, reserve economic sources and commit all balances, costs, safe GL and delivery intents atomically. Prove old-device isolation, duplicate refusal, current filing validation, unknown results and recovery. Hand the accepted service to #41 for HP58.

**Lead** · [HP04, HP32, HP35, HP48](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP11, HP12, HP38, HP40, HP41, HP45, HP52, HP54, HP55, HP56, HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Own the Rust REST API, OpenAPI contract and read-only MCP server. Deliver real schema, list, get, draft lifecycle and explicit command paths. Run all three tools over stdio and Streamable HTTP. Share permissions with Flutter, preserve sync and keep migration separate.

[RM03, RM04, RM05, RM06, RM07, RM08, RM13, RM14, RM15](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** API/protocol contracts, recurring/channel/manufacturing/asset helpers and durable queues exist. Several generated financial flows still use local submit and are blocked in Team.

**Specification 1.14 · pending verification**

- [ ] Publish the versioned neutral package and typed commands. Reject an incompatible manifest and cross-company reference. Remove private adapters and demonstrate normal operation with suppressed historical side effects.

[IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI01](../../specification/HISTORICAL_IMPORT.md#hi01) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03)

**Remaining work / completion conditions:**

- [ ] Declare ownership/idempotency/reconciliation for imports, webhooks, scheduled jobs and external payroll/expense journals.
- [ ] Route every enabled automatic financial workflow through official server commands, with durable per-operation retry/status.
- [ ] Keep integration failure separate from committed invoices; redact secrets from business exports and support bundles. External delivery/provider acceptance remains in M4.

**Specification 1.4 · awaiting verification**

- [ ] Prove version negotiation, typed amounts and durable delivery identity. Interrupt after commit and before acknowledgement. Resume each child once and reconcile an unknown external result before sending again, including after restore.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q09](../../specification/WORKED_ACCEPTANCE_CASES.md#q09) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] Show one durable job identity and current status across windows. Reopen or retry from another tab after timeout without reissuing a successful external action. Check stale results and revocation.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Keep manual route planning independent of external maps, optimisation and AI. Where enabled, require explicit proposal review, scoped input, apply-once identity, stale rejection and manual fallback. An adapter failure cannot release, post or dispatch work.

[Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] For enabled capture and route proposals enforce company consent, provider and data rules, shared budgets and usage accounting once per request. Preserve review, duplicate checks, manual fallback and current server approval on retry or provider failure.

[Capture and AI](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#controls) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Bind external credentials, source identities, jobs, files, webhooks and generated transactions to explicit authorised companies. Reject mismatches and replay safely across identical local codes. Route cross-company effects through the typed coordinator.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**M3 financial completeness · 1.9 · pending**

- [ ] Use the same Team authority for journals, subscriptions, schedules, payment files, bank feeds and provider events. Keep occurrence keys, external identity, approved revision and restart checkpoints. Never infer successful payment from sending a file.
- [ ] Force lost replies, interrupted releases, duplicate callbacks and stale statement recipients under controlled adapters. Reconcile each external effect before retrying. Signed operational proof follows in M4.

[Journals and schedules](../../specification/CORE_FINANCE.md#journals) · [FC07, FC08, FC20, FC21, FC23, FC38, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Deliver the versioned registry, trusted install and dependency checks and scoped activation APIs against A’s shared contract. Verify signature, digest, supported host and Flutter component versions, hook order and revocation. Reject cycles, conflicting handlers and incompatible packages before activation.
- [ ] Route internally generated operations, scheduled work and integrations through the same Rust host. Bound retries, use durable post-commit events and reconcile uncertain delivery. Suppress duplicate effects and historical sends.

[XF01, XF04, XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Pass actionable imports, carrier callbacks, warehouse devices and extension work through the same Team authority. Replay a changed or delayed event after reassignment or recall. Preserve source, company and approval boundaries. No duplicate movement or unauthorised release.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW09, SW44, SW49](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [Command rules](../../specification/stock/STOCK_COMMANDS.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Expose scoped manifest ownership, dependencies, source symbols and approved test identifiers. Coordinate trusted local tooling with D under A’s contract. Reject arbitrary commands, paths outside the package and untrusted targets. Show diagnostics without private source or credentials.
- [ ] Provide the registry and package lifecycle behind Studio. Reject unsigned or incompatible changes before activation. Isolate synthetic tests and suppress real jobs, deliveries and production credentials.

[STU02, STU05, STU06, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Demonstrate reliable campaign, offer, service job and external bill ingestion through the same authority as Flutter. Prove concurrent channel decisions, duplicate handling, late responses, status lookup, recovery and no second posting. Supply the enabled live service scenarios to M4.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP05–07, SP24, SP40, SP53, SP55, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Route native, generated and any external execution through one authoritative Team declaration. Prove operation ownership, stable event identity, original receipt across channels, changed-content refusal and recovery after connection loss. Never post twice.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP17, MP29–31, MP49, MP54, MP56, MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Keep the Team local posting guard. Replace helper submission with authorised commands that commit state, economic claim, voucher allocation, receipt, audit and outgoing work together. Record non-posting events explicitly. No posted flag or duplicate after retry, failure, reschedule or concurrent retirement.
- [ ] By 31 January return the original receipt on a lost charge reply. Prove partial batch restart, rejected stale approvals, generated-job restrictions, migration recovery and linked reversals. Provide the M3 command evidence for M4 service qualification in #41.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-18) · [FA20–24, FA50–52, FA54, FA56, FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Implement server preview, reservation, release, approval, commit and linked reversal with ordered locks, decimal arithmetic and versioned rights. Roll back a mid-post failure. Commit invoice, tax, journal, source applications, audit, receipt and durable dispatch together. Reject a local posted flag, stale content and repeat claims.
- [ ] Test legacy upgrade, offline conflict, retry, scheduled work, restored queues and access changes. Quarantine ambiguous billed markers. Supply the recovery proof to #41 for PJ58.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ26–29, PJ39, PJ47, PJ50–52, PJ54, PJ56, PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT04, RT19–25, RT31, RT38, RT40, RT48–49, RT51, RT53, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R03, R04, R06, R08, R10, R11, R12, R13, R14, R15, R18, R19, R23, R25, R26, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV03–05, RV11, RV16, RV26, RV32](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Enforce Rust and PostgreSQL authority for issue, value claims, settlement and Z. Inject failure between writes, contend on residual rights and retry after lost replies. A local count is provisional. Supply RT58 service evidence to M4.
- [ ] **RT23 · Replay and disagreement.** Lose the reply after posting. Repeat identical receipt and separately submit a changed split for that same identity. Retry once with a different transport key. Return the original result for the identical event. Conflicting economic content is quarantined. No extra stock, charge, tax or journal.
- [ ] **RT38 · Authoritative shift close.** Race the final sale and seal. Hold a missing sequence and an unresolved return. Reconnect, settle exceptions and close twice with an interrupted reply. One immutable manifest and final receipt set. Identical retry returns the same Z. No late orphan, changed submitted total or duplicate sales posting.
- [ ] Hand off to M4 for RT58. Keep the original milestone and lead for each check.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E02, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Negative local-authority checks plus end-to-end recurring, channel, manufacturing, depreciation and other enabled automation; timeout replay produces one effect.

**Source/test references inspected (presence is not a new test result):**

- [test/team_posting_guard_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_posting_guard_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)
- [test/manufacturing_autopost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_autopost_test.dart)
- [test/asset_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/asset_service_test.dart)
- [src/protocol.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/protocol.rs)

</details>

<a id="task-m3-t32"></a>

<details>
<summary><strong>M3-T32 — Partial: Complete supported opening/history migration and continuity of pending work</strong></summary>

**Issue:** [M3-T32 #34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34). **Owner area:** Backend + Flutter migration. **Dependencies:** M3-T04 M3-T17 M3-T22.

**Requirements:** F01, F02, F04, F05, F06, F07, F08, F13, F14, F15, F16, F17, F19, F20, F21, F22, F25, F27. **Acceptance:** A10, A19, A21, A23, A24, A25, A28, A30, A31, A36, A37, A43. **Screens:** SCR-A04, SCR-W10, SCR-M02, SCR-P03, SCR-P05, SCR-S04, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-A05, SCR-A06, SCR-F04, SCR-F08, SCR-O02, SCR-S07, SCR-W11, SCR-A07, SCR-F07, SCR-O01, SCR-O09, SCR-M03, SCR-O11, SCR-O12, SCR-W01, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H06, SCR-H07, SCR-H08, SCR-A01, SCR-C06, SCR-S01, SCR-S02, SCR-S03, SCR-A08, SCR-O10.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Coordinate the first staged package and shared run record. Prove openings, history, restart, the linked week and populated month with A–D. Freeze results on 25 February for the 26 February review. Keep #6, #19 and #24 as completion dependencies.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Keep migration first. Add one open service case with a prior issue, elapsed clock and partial charge to the January and February handoffs. Independently prove opening-only and full-history adoption with stock, claims, holds, cursor, entitled balance and device reconciliation. No historical send, execution or double posting.

**Lead** · [SV55](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV12, SV37, SV56](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Start with original identities, contact evidence, unresolved owners, old replies and one partially committed quote. Load opening-only and full history with zero outreach. Replay overlapping chunks, late corrections, orphan links and conflicting keys. Reconcile totals, deadlines and residuals per company. Submit evidence or named gaps on 25 February for assessment on 26 February.

**Lead** · [CR53–54](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR01–04, CR08, CR26, CR55](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Stage the protected provider register, opening and full history first. Keep 2026 equality evidence, prior service, pay and leave, YTD, weekly contributions, paid and reserved obligations, filings and revisions. Recover interrupted imports. Compare March from both routes. Require exclusive handover and suppress all historical and comparison effects.

**Lead** · [HP45, HP53](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP01, HP02, HP14, HP17, HP20, HP24, HP27, HP47, HP56](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Keep bulk loading staged and resumable. Compare committed opening-only and full-history data over both channels against HI03 and Q16. Hide quarantined data and suppress historical side effects.

[RM07, RM16](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Opening tools and a one-time reconciled Solo-to-Team take-on path exist, with historical tests. The generic full-history importer and independent reconciliation have yet to be qualified.

**Specification 1.14 · pending verification**

- [ ] Deliver opening-only and full-history import. Stage distinct keys once, commit complete dependency groups and resume from durable checkpoints. Reconcile an entire period, its successor and a late correction. Restore and continue pending work. Separate private adapter evidence.

[HI01](../../specification/HISTORICAL_IMPORT.md#hi01) · [HI02](../../specification/HISTORICAL_IMPORT.md#hi02) · [HI03](../../specification/HISTORICAL_IMPORT.md#hi03) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06) · [IP12](../../specification/INVENTORY_PROFILES.md#ip12)

**Remaining work / completion conditions:**

- [ ] Qualify both opening-only and full-history operation through the same neutral package. Keep source-specific adapters, calendars, permissions, mappings and data in private deployment work.
- [ ] Preserve IDs, dates, cost layers, GL/tax/party history and pending order/receipt/return/credit/payment progress; no historical sends.
- [ ] Make import resumable/idempotent; avoid opening-plus-history double counting and reconcile private deployment mappings separately.

**Specification 1.4 · awaiting verification**

- [ ] Declare both import modes, action limits and missing-cost policy. Certify each private reader separately. Interrupt and resume both advertised routes on differently mapped companies. Reconcile a fresh book independently.
- [ ] Complete partially billed and paid items, a historic return and close. Verify counts, periods, signed voucher sides, tax, settlements, stock layers and no overlap or historical sends.

**Worked checks** · [Q05](../../specification/WORKED_ACCEPTANCE_CASES.md#q05) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Desktop 1.5 · awaiting verification**

- [ ] Query imported records beyond the first page, follow original history with provenance and compare full filtered export totals. Show unavailable historical detail without substituting zero.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Retain original route evidence and any imported load references as historical links. Map open quantities, document origins and cashier custody by stable identity. Quarantine ambiguous rows. Never recreate stock, receipts or closure from a legacy status.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Inventory agreement import preferences, live mode, dated owners, unconverted rules, open periods, prior payments, grants and holds. Compare source sales and returns before and after transfer. Require approved carry-in and compatible terms. Reimport without changing effective owner.
- [ ] Preserve historical claims, statements, original output copies and source-line posted cost, adjustment and as-of date. Keep reference history inert. Prove a €100 obligation already settled for €70 leaves only €30 after migration and retry.

[History and transfer](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#migration) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Multi-company 1.8 · awaiting verification**

- [ ] Take on each company's balances, history, source keys, pending work and original costs separately. Approve master links, chart mappings and open intercompany pairs independently. Reconcile by company and group and prove resumption without duplicate payments, postings or earnings.

[Migration and recovery](../../specification/MULTI_COMPANY.md#migration) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**M3 financial completeness · 1.9 · pending**

- [ ] Reconcile openings, part-paid history, original dates, dimensions, allocations, unused cash, stock layers, bank timing, tax, aliases and pending operations by company. Preserve a 100 obligation with 70 already paid as 30 once.
- [ ] Re-import, stop and resume. Reject unexplained plugs, double-counted opening plus history and duplicate delivery. Reproduce earlier issued statements before accepting take-on.

[Opening and close](../../specification/CORE_FINANCE.md#close) · [FC27, FC36](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Import custom DocTypes, child records, legacy IDs and pending work twice. Compare live validation with Flutter and direct API. Preserve approved historical facts and policy snapshots without live re-posting or messages. Validate subsequent actions against current grants.

[XF03, XF09](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Migrate opening or full history with precise source, purpose, residual layer age and amount, lot, serial, custody, claims, pending transit, unbilled shares and used charges. Reject overlaps and changed retries. Complete a historical return, a partly billed delivery and a cost close after restore.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) · [SW43](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Use Studio to publish a compatible field change. Verify normal form and import validation agree, approved historical values retain stable IDs, and retries preserve pending work without duplicate submissions or live notifications.

[STU04, STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Import versions, open promises, reservations, accepted unbilled receipts, partial allocations, service progress, advances, rebates, disputes, credits and original references. Reconcile remaining authority and opening values. Resume processing exactly once without recreating historical effects.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP52, SP56](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Rehearse portable openings and full history with part-complete orders, earlier declarations, custody, component lots, cost layers, time, open WIP and pending inspection. Resume at the cutoff without replay. Keep readers and mappings separate.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP04, MP53, MP56](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Prove portable opening-only and full-history imports, rerun and continuation. Preserve asset, component, gross cost, accumulated movements, remaining life, source and charge rights. Reject duplicate opening effects and quarantine ambiguous local journal links. Reconcile to the next close by 28 February.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-17) · [FA45–47, FA52, FA56](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Start now with #6, #19 and #24 as closure dependencies. Share opening and restart by 29 January and a partially billed job in the linked week on 12 February. Give #37 evidence or explicit gaps on 25 February for 26 February assessment. Keep the 28 February review.
- [ ] Prove HI01–07 in opening-only and full-history modes including the next close. Restore two unbilled hours, €40 unmatched accrual, €160 commitment and €240 AR. Quarantine uncertain prior flags. Reject overlap, prove replay and carry forward the next invoice exactly once. Keep restricted extraction separate.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-19) · [PJ45–47, PJ54–56](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT49–52, RT54, RT56](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R03, R08, R11, R14, R23, R25, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV31–32](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Start with migration. Demonstrate opening and restart on 29 January and full history independently. Retain series, open work, clearing, claims, original cost and liabilities. Compare resumed outcomes to fresh books and submit February evidence.
- [ ] **RT49 · Retail import.** Stage two external files for sales and payments in both orders. Repeat a record, amend another, omit a line and include an unlinked merchant reference. Quarantine ambiguous coverage. Reconcile counts and signed amounts by store, day, tax and method. Replaying a known source cannot create a second economic effect.
- [ ] **RT50 · Opening balances.** Open after day-one Z before payout. Preserve sold lines, two refundable units, unsettled €15 card, outstanding vouchers and prior shifts. Process payout and one return. No historic sale reposted. Opening drawer €73, safe €80, stock eight worth €48, €15 clearing. Reproduce day two delta and residual rights. Reconcile separated loyalty example.
- [ ] **RT51 · Full history.** Replay a linked week, month, successor and later correction. Mix native, connector and statement references. Import a partial refund and rerun after interruption. No duplicate opening, send, redemption, payout or charge. Rebuild historical, current and remaining positions. Identify gaps by 25 February for assessment on 26 February.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E04; use the ledger above for revision and execution limits.

**Verification to close:** Two synthetic imported profiles plus fresh book, interrupted import/resume, post-take-on business continuation and accountant reconciliation.

**Source/test references inspected (presence is not a new test result):**

- [test/opening_take_on_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/opening_take_on_test.dart)
- [test/solo_to_team_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/solo_to_team_test.dart)
- [test/team_e2e/solo_to_team_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/solo_to_team_e2e_test.dart)
- [tests/solo_migration.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/solo_migration.rs)

</details>

<a id="task-m3-t33"></a>

<details>
<summary><strong>M3-T33 — Partial: Qualify data preservation, upgrade, backup and recovery on the current candidate</strong></summary>

**Issue:** [M3-T33 #35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). **Owner area:** Flutter + backend operations. **Dependencies:** M3-T06 M3-T17.

**Requirements:** F02, F04, F05, F06, F07, F08, F14, F15, F16, F19, F20, F21, F22, F25, F26, F27. **Acceptance:** A16, A21, A24, A25, A28, A31, A34, A36, A37, A38. **Screens:** SCR-A06, SCR-A07, SCR-P05, SCR-S07, SCR-O06, SCR-A04, SCR-A05, SCR-F04, SCR-F08, SCR-O02, SCR-C06, SCR-O09, SCR-A01, SCR-M03, SCR-O11, SCR-O12, SCR-H06, SCR-H08, SCR-S01, SCR-S02, SCR-S04, SCR-O10.

**[Migration priority · initial handoff by 29 Jan 2027](#migration-evidence)**

- [ ] Supply a recoverable opening checkpoint and evidence of an interrupted group, replay and restore. Measure recovery separately. Recheck a later-period correction and protect post-activation writes.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Isolate a restored checkpoint. Restore files, grants and revocations, compare later events and held effects to independent acknowledgements and reconcile one interrupted upload. Quarantine uncertain work before enabling dispatch, generation or posting.

**Lead** · [SV56](../../specification/service/SERVICE_ACCEPTANCE.csv) · **Support** · [SV27, SV52](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Restore before a handover reply and message receipt. Reapply restrictions before startup. Rebuild historical projections and resume once on a replacement device. Compare source keys, snapshots, confirmed awards, queues, deadlines and clocks. Report measured recovery and hold unknown external outcomes.

**Lead** · [CR55](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR07–08, CR54](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Restore and upgrade immediately after posting and after bank release with the reply missing. Keep sends paused, verify current rights and external status by original reference, reconcile open balances and resume once. Check protected attachments and older devices.

**Lead** · [HP54](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP04](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Upgrade and restore both stores as applicable. Prove durable command recovery and schema compatibility. Keep restored endpoints isolated until current permissions and revocations are revalidated.

[RM07, RM17](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Backup/recovery, history divergence, device recovery, protocol and migration components have historical container evidence. Current native/current-pairing qualification remains open.

**Specification 1.14 · pending verification**

- [ ] Upgrade an earlier aggregate balance in a shadow copy, quarantine ambiguous identities and restore a partly committed import. Verify old and new views, unchanged amounts, claim ownership and one resumed outcome.

[IP11](../../specification/INVENTORY_PROFILES.md#ip11) · [IP12](../../specification/INVENTORY_PROFILES.md#ip12) · [HI04](../../specification/HISTORICAL_IMPORT.md#hi04) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06)

**Remaining work / completion conditions:**

- [ ] Verify upgrades/rollback and old-book preservation, including custom data, IDs, financial history, cost allocations and attachments.
- [ ] Restore server/device state with pending work, numbering floors and report checkpoints; pause integrations until explicitly resumed.
- [ ] Complete current protocol/contract drift and restore/fault evidence without requiring deferred Solo UX or a production cutover.

**Specification 1.4 · awaiting verification**

- [ ] Restore a checkpoint with pending work, cost batches, attachments, issued reports and settlement history. Keep external sends paused. Prove original operation IDs, no replay duplication, mixed-version upgrade and measured loss and recovery windows.

**Worked checks** · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] Restore an authorised draft and an unknown outcome after restart and upgrade. Revalidate layout keys, move lost windows onto the main screen and verify no stale disclosure or repeated posting. Recover a locally saved offline sales draft without implying a reservation or implicit submission.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Upgrade existing Delivery Route stops, status events and proofs with stable links. Preserve historical Completed records without awarding reconciliation. Reopen pending scans and driver evidence safely after restore. Reconcile unknown effects before any retry.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Rehearse upgrade, interruption, restore and rollback with legacy agreements, issued PDFs, pending runs, adopted credits and free-text allocations. Preserve stable IDs, review approvals, settled shares and protected classifications. Prevent historical sends or replayed payments.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Multi-company 1.8 · awaiting verification**

- [ ] Upgrade a single-company installation with verified provenance. Preserve IDs, roles, sequence state, issued records, private stores and outboxes. Exercise version mismatch, ambiguous rows, interrupted migration, rollback and replacement devices.
- [ ] Restore one company behind its partner. Pause affected work and reconcile durable receipts and issued documents before recovery. Invalidate stale group outputs and prove no duplicate cash, stock or partner effects.

[Migration and recovery](../../specification/MULTI_COMPANY.md#migration) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**M3 financial completeness · 1.9 · pending**

- [ ] Rehearse exact-value migration, comparison, quarantine, rollback and restore on copies. Reconcile every historical difference by source, side, period, currency and affected control.
- [ ] Inject a missing 7 and an unrelated extra 7 into a derived test projection. Isolate both, rebuild from a fixed checkpoint twice and prove unchanged official vouchers, payment instructions and pending work.

[Ledger controls](../../specification/CORE_FINANCE.md#retained) · [FC02, FC27, FC33, FC35](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Deliver journalled app migrations, backup, compatibility checks, safe disable, re-enable and tested recovery. Interrupt an upgrade on populated books. Upgrade the common release across all three profiles and restore with delivery suppressed. Compare records, totals, grants, outbox, issued output and original links.

[XF09, XF10](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Restore and rebuild from the same authoritative sequence. Compare live serials, balances by position, layer priority, pending operations, used charge shares and immutable issued outputs. Interrupt an upgrade and stock close. Prove neither partial publication nor duplicate confirmation on reconnect.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) · [SW39, SW43, SW45, SW51](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Recover an interrupted Studio upgrade across two installed applications and vanilla. Restore a coherent active revision, draft, grants, application data and job checkpoint. Test disable and re-enable with permitted history intact and no external sends.

[STU10](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Interrupt commercial posting before commit, after commit and during external dispatch. Restore open quotes, agreements, pending receipts, jobs, locks and replay results. Demonstrate safe retry, application upgrade and reversal without duplicated rights or missing history.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP50, SP53](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [Command rules](../../specification/trading/TRADING_COMMANDS.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Interrupt before and after commitment. Restore and upgrade with a queued declaration and outstanding work. Reconcile receipt identities, assignments, stock, time, quality and WIP before resuming.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP29, MP31, MP54](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Upgrade an existing register and restore interrupted import, approval and posting work in isolation. Compare event identities, pending queue, next due dates, receipts and signed balances. Reject orphaned legacy marks and prove safe restart without a second charge.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-17) · [FA21, FA23, FA47, FA52](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [Command rules](../../specification/assets/ASSET_COMMANDS.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] By 15 March upgrade existing time, invoice and expense links. Isolate draft, cancelled, edited and missing claims without resetting all markers. Restore held work, a committed invoice with lost response and pending dispatch. Reconcile pre- and post-restore balances, remaining rights and the next legal transaction.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-19) · [PJ47, PJ52, PJ54](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT25, RT50, RT52–53, RT55](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R02, R03, R14, R17, R21, R23, R26, R27](../../specification/retail/RETAIL_FINDINGS.csv) · [RV31](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Upgrade and restore a till with pending issue, lost reply, unsettled batch and remaining return rights. Preserve sequence and custody. Quarantine missing evidence and measure recovery.
- [ ] **RT25 · Loss before sync.** Fail a till after issue, restore from a permitted independent journal and compare with a case where its only copy is lost. Try reusing the former series. Recover once from the first source. Quantify and escalate the second gap. No claim of guaranteed recovery without another copy. Freeze old series, document the gap and block clean close.
- [ ] **RT52 · Existing till upgrade.** Upgrade historic cash-only, split, missing-method, unmatched change, duplicate-series, parked and local-only closed shifts. Reconcile printed and final figures. Preserve original documents. Quarantine uncertain evidence without guessing tenders or resetting series. Require a signed bridge or restrict continuation.
- [ ] **RT53 · Backup and recovery.** Restore with unconfirmed, already-confirmed and response-lost receipts, a pending refund and a partially matched bag. Protect post-backup writes and suppress external actions during drill. Recover the same open obligations and high-water marks. One legal next transaction. No repeat provider operation, print, issuance, dispatch or posting.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current client/server recovery E2E, crash/migration tests and native restore of a representative book; production backup drill is separately M4-T05.

**Source/test references inspected (presence is not a new test result):**

- [test/team_e2e/team_restore_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_restore_e2e_test.dart)
- [test/platform/core/migration_safety_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/migration_safety_test.dart)
- [test/platform/core/crash_safety_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/crash_safety_test.dart)
- [tests/history.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/history.rs)
- [scripts/restore_drill.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/restore_drill.sh)

</details>

<a id="task-m3-t34"></a>

<details>
<summary><strong>M3-T34 — Partial: Measure performance and produce installable native RC packages</strong></summary>

**Issue:** [M3-T34 #36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36). **Owner area:** Flutter + backend performance/release. **Dependencies:** M3-T29 M3-T33.

**Requirements:** F02, F04, F05, F06, F07, F08, F14, F15, F16, F19, F20, F21, F22, F23, F24, F25, F26, F27. **Acceptance:** A21, A24, A25, A28, A31, A34, A37, A38, A40. **Screens:** SCR-C03, SCR-A04, SCR-A05, SCR-A06, SCR-P05, SCR-S04, SCR-O03, SCR-O04, SCR-O06, SCR-A07, SCR-F08, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-W01, SCR-H04, SCR-H07, SCR-C06, SCR-S01, SCR-S02, SCR-S03, SCR-C02, SCR-O10.

**[Migration priority · initial handoff by 15 Jan 2027](#migration-evidence)**

- [ ] Agree workload, hardware and timing definitions with E. By 25 February submit sustained rates, peak volume, operator time, exceptions and recovery reserve, or identify missing evidence. Repeat on the actual candidate by 19 March.

**Mandatory M3 Service · 1.22 · pending**

- [ ] Package the native RC against the actual pin. Measure backlog, due generation, concurrent scheduling, history, uploads and exports under peak and degraded conditions against the agreed #6 budgets. Report distributions and recovery time.

**Support** · [SV38, SV56](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv)

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Measure the same paired build on populated customer histories and the approved peak workload. Record p50, p95 and p99 for cold and warm queue, search, board, forecast, export, contention and sync recovery. Retain throughput, memory, backlog and explicit comparison with agreed budgets. Verify offline draft and reconnect behaviour.

**Lead** · [CR56](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR50](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Freeze population, storage, p95, batch, recovery and deadline budgets in advance. Measure freeze, pricing, review, publication, statutory output and interrupted restart under realistic concurrent work. Prove every expected worker accounted for once.

**Lead** · [HP55](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Measure both interfaces alongside import, sync and posting against agreed budgets. Verify bounded queries, cancellation and throttling. Package the server and test installed clients on claimed platforms.

[RM05, RM18](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Native runners, selected-platform workflow, host benchmarks and device benchmark harness exist. New candidate native builds and device workload measurements have not been recorded.

**Specification 1.14 · pending verification**

- [ ] Benchmark reconciliation on a populated book including peak activity, restart and late changes. Record the sustained unique accepted rate, time per stage, review effort, remaining hours and recovery reserve. Distinguish prepared reruns. Inspect release contents.

[IE03](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI07](../../specification/HISTORICAL_IMPORT.md#hi07)

**Remaining work / completion conditions:**

- [ ] Declare the pilot-supported platforms and measured workload budgets; build/install those targets and validate startup, updates and plugin behaviour.
- [ ] Measure realistic large lists/reports/imports, posting concurrency, memory, attachments, backup/restore and job resumption.
- [ ] Fix measured bottlenecks while preserving financial/recovery contracts; host timing is not device performance.

**Specification 1.4 · awaiting verification**

- [ ] Agree device, server, network, concurrency, volume and numeric budgets before running. Measure authoritative five-line posting p95, concurrent edits, report p95, import throughput, close duration and resume time. Record observed values and failures. The 1.5 s device proposal remains provisional.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] Measure 100,000 ledger entries and a 500-line document with budgets agreed before execution. Capture p95 input, filter, first page, page change, export, frame time, memory and bounded fetch/build counts. Test Windows at 100/125/150/200%, 200% text and a physical mixed-DPI disconnect.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Measure filtered sales demand, grouped readiness, route detail, scan response and reconciliation with declared line and stop volumes. Include repeated items, simultaneous releases and an offline backlog. Record agreed budgets and results against the actual native candidate.

[Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Measure period recalculation, pricing matrix preview, settlement resume, claim drill-down and Finance pack exports at declared volumes. Report latency, memory, paging and contention against approved budgets on the packaged native pair.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Multi-company 1.8 · awaiting verification**

- [ ] Measure company discovery and switch time, isolated sync lag, comparison queries, outstanding pair age and consolidated report time under the declared workloads. Record latency, memory, company counts, hardware and recovery on the native packages.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**M3 financial completeness · 1.9 · pending**

- [ ] Measure close, reversal, historical ageing, GL inquiry, consolidation and full-result output against declared budgets on installable Flutter candidates. Include results beyond the first 200 rows.
- [ ] Compare screen, PDF, print and exported values under concurrent change. Retain one authorised snapshot including totals, identifiers and exact amounts across paging and restart.

[Reporting](../../specification/CORE_FINANCE.md#reports) · [FC29, FC31](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Package the compiled Flutter extensions and pin the Rust host and package digests. Install the same candidate for both synthetic applications and vanilla. Test missing components. Measure startup, posting, bulk processing and recovery against the agreed limits.

[XF07, XF11](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Measure hot-item contention, scan bursts, concurrent counting, large-ledger drill, import, close and restore under the declared volumes and budgets. Record latency, throughput, queue depth, retries and final reconciled balances on native candidate devices.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW45](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Qualify the installable native Studio package, supported desktop editor handoff and missing-editor fallback. Measure explorer, form, validation and preview workloads against T04 budgets. Pin the exact binaries, schema and signed applications. Keep tests local.

[STU05, STU06, STU10, STU11](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Measure agreed concurrent quotation, order, matching, settlement, reporting and recovery loads on the installable pair. Capture latency, throughput, contention and retry outcomes with before and after totals. Preserve correctness under load and interrupted upgrades.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP50, SP53](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] Agree measurable bounds for planning depth, lots, horizon, stations and concurrent operators. Measure native scheduling, partial entry and history access. Reproduce results after changed input ordering and safe abort. Retain timings and hardware.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP08, MP19, MP55](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] Agree and record a representative asset volume and contention budget. Measure native register paging, search, preview, export, batch restart and concurrent operations on the candidate. Record dataset, hardware, timing, memory and failures. Detect per-row fetches and blocked UI.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-19) · [FA49, FA53](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Measure native register, schedule, forecast, cutoff reports, exports and competing proposals with agreed volumes and restricted roles by 19 March. Report p50 and p95, waits, errors, memory and hardware. Keep HI07 unique reconciled headers per elapsed hour separate. Supply early measurements or gaps for 26 February.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ53](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT54](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R14, R25](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Measure representative catalogue, receipt, outage queue and period volume on declared hardware. Report latency, availability and recovery against agreed budgets by 19 March.
- [ ] **RT54 · Volume and availability.** Use the agreed product catalogue and peak shift with limited roles, concurrent tills and reconnection. Measure initial load, scan, quote, print, close, searches and replay under disk pressure. Report p50/p95, p99 where agreed, memory, waits, errors and recovery volume. Separate UI timing from unique reconciled headers per elapsed hour. No unmeasured pass.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Installable exact-SHA native artifacts and physical device measurements; use local builds first and one selected candidate build round.

**Source/test references inspected (presence is not a new test result):**

- [docs/release/PERFORMANCE_BASELINES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/PERFORMANCE_BASELINES.md)
- [test/perf/host_benchmark_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/perf/host_benchmark_test.dart)
- [integration_test/device_benchmark_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/integration_test/device_benchmark_test.dart)
- [.github/workflows/release-build.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/release-build.yml)

</details>

<a id="task-m3-t35"></a>

<details>
<summary><strong>M3-T35 — Outstanding: Qualify customer support, field service, maintenance, CRM, HR and Malta/EU payroll, POS and retail, projects and costing, fixed assets, factory, finance, warehouse, sales, purchasing, Studio and extensions on the full RC</strong></summary>

**Issue:** [M3-T35 #37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37). **Owner area:** Flutter + backend / validation. **Dependencies:** All enabled M3 implementation tasks.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F11, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F25, F26, F27. **Acceptance:** A01, A02, A03, A04, A05, A06, A09, A10, A11, A12, A13, A14, A15, A16, A17, A18, A19, A20, A21, A22, A23, A24, A25, A28, A30, A31, A34, A35, A36, A37, A38, A40, A41, A43. **Screens:** Cross-cutting / candidate gate, SCR-P03, SCR-P05, SCR-S04, SCR-S07, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-C05, SCR-F04, SCR-F08, SCR-O02, SCR-W11, SCR-A04, SCR-O09, SCR-M03, SCR-O11, SCR-O12, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-A01, SCR-A02, SCR-A05, SCR-C02, SCR-C06, SCR-O10, SCR-S01, SCR-S02, SCR-S03, SCR-S05, SCR-S06, SCR-S08, SCR-A06, SCR-A07, SCR-A08, SCR-C03, SCR-C04, SCR-D01, SCR-D04, SCR-F03, SCR-F05, SCR-F07, SCR-M01, SCR-M02, SCR-P04, SCR-P06, SCR-W03, SCR-W06, SCR-W07, SCR-W10, SCR-W12, SCR-W13.

**[Migration priority · initial handoff by 25 Feb 2027](#migration-evidence)**

- [ ] Collect the five evidence sets and list each unproved dependency for 26 February. Reuse verified results only on matching revisions. Require complete HI01–HI07 and all existing suites at the formal RC review.

**Mandatory M3 Service · 1.22 · pending**

- [ ] On 24 March require SV01–56, SE01–24 and all SF01–28 resolved. Verify all linked checks, enabled and support-only profiles, unrelated field and plant operators, the three-company group, clean and imported books and independent adverse cases.
- [ ] Use the exact native pair, PostgreSQL and actual integration clients. Record expected and actual stock, journal, allocations, calendar, custody and release evidence. No core deferral, unresolved duplicate, unauthorised disclosure or unexplained difference. Keep #38 mandatory.

**Support** · [SV01–57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Evidence so far.** Source inspection found 12 conflicts, nine partial foundations and seven unproven areas. The independent [examples](../../specification/WORKED_ACCEPTANCE_CASES.md#service-run) define expected results only. Native, PostgreSQL, integration and device checks remain pending.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Require CR01–56, CE01–20 and closure evidence for CF01–28 on the exact native Flutter and pinned Rust/PostgreSQL candidate by 24 March. Reconcile the 24 CRM outcomes and 35 selling interfaces alongside SP01–56, real REST and read-only MCP. Include two independent profiles, a linked three-company group, clean and imported books, disabled connectors and an unrelated tenant.
- [ ] Trace a complete sale, loss, contact objection, case, return, credit, forecast and cash. Confirm zero speculative effects and independent Sales, Finance, privacy and operations review. No missing core CRM capability, unresolved discrepancy, duplicate, hidden disclosure or unverified control can pass M3.

**Support** · [CR01–57](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Evidence so far.** Source inspection found seven conflicts (CF02, CF04, CF05, CF12 and CF15–17). The independent [examples](../../specification/WORKED_ACCEPTANCE_CASES.md#crm-run) and register checks exercise reference results only. Native, database, integration and physical-device approval remain open.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] Collect the 25 February evidence and 26 February assessment. On 24 March require HP01–56, HV01–32 and the M3 aspects of all 28 findings. Check two unrelated profiles, linked three-company operations, fresh, inactive and provider cases, both imports and all controls on the same pair. Hold RC for any incomplete capability or unexplained difference.

**Lead** · [HP56](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP57](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Collect results or gaps on 25 February. Require RM01–RM20 by 24 March on the exact pair, including PostgreSQL, native Flutter and independent REST and MCP clients. Missing evidence blocks M3.

[RM01–20](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Earlier broad unit/widget runs and narrower current UI checks exist. There is no complete acceptance run for the revised current M3 profile.

**Specification 1.14 · pending verification**

- [ ] Require all independent design, profile and import checks on the pinned Flutter and Rust/PostgreSQL RC alongside all existing suites. Attach failures, corrections and evidence of reruns. A reference calculation alone cannot pass.

[IE01](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IE02](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IE03](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IP01–IP12](../../specification/INVENTORY_PROFILES.md#ip01) · [HI01–HI07](../../specification/HISTORICAL_IMPORT.md#hi01)

**Remaining work / completion conditions:**

- [ ] Capture exact client/Solo/backend SHAs and matching backend pin; finish affected local financial, permission, storage, protocol and recovery suites.
- [ ] Run independent profiles/fresh book and all enabled common/priority scenarios against the actual backend/PostgreSQL; record expected/actual results and unresolved blockers.
- [ ] Perform one coordinated manual hosted candidate round when ready, reusing unchanged exact-revision evidence and avoiding duplicate unit runs.

**Specification 1.4 · awaiting verification**

- [ ] Require evidence per enabled Q01–Q18 outcome on the exact client, backend pin, schema and profile. Distinguish refused and successful paths. Retain independent expected versus actual outputs and all outstanding differences.
- [ ] Run the relevant suites locally and coordinate the planned manual M3 validation round. Do not equate example arithmetic or a passing dashboard subset with paired acceptance.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Record DT01–DT14 results for the exact native client/backend pair. Include negative permissions, concurrent paging, clipboard validation, keyboard, accessibility, two displays and reconciled report output. Link evidence and unresolved blockers per enabled screen.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Qualify Q13 end to end on the exact client, backend and declared pin. Include restricted and concurrent users, incremental release, denied dispatch, lost replies, verified closure, late adjustments, restore and direct delivery. Reconcile all source shares and financial effects independently.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Run Q03/Q05 and Q11–Q16 with the existing gates on the exact native Flutter, Rust and PostgreSQL candidate. Include two synthetic profiles, a fresh book, mixed VAT, competing settlements, stale approval, denial and interrupted recovery. Attach actual results and failures.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Multi-company 1.8 · awaiting verification**

- [ ] Qualify the complete group contract on the exact Flutter and Rust/PostgreSQL pair. Retain the independent profiles and fresh book. Include a three-company group, unrelated tenant, changed membership, repeated local keys, denied access, concurrency, partial failure, upgrade, restore and load.
- [ ] Record expected and observed stock, credit, pooled rebate, trade, translation and consolidation values separately. Resolve material discrepancies before RC. Use the existing coordinated manual candidate validation budget.

[Qualification](../../specification/MULTI_COMPANY.md#qualification) · [Worked examples](../../specification/MULTI_COMPANY.md#examples) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**M3 financial completeness · 1.9 · pending**

- [ ] Own the mandatory M3 technical decision for every required finance outcome. Trace all 40 checks by stage and all 136 references to results or a permitted scope decision. Record the Flutter and Rust commit IDs, matching backend pin, PostgreSQL version, protocol, schema, independent expectations and actual output.
- [ ] Run the 22 input events through the application on a clean book and second profile. Reconcile each step, both cutoffs, every control, the separate group case and fiscal reopen. Run concurrency, migration, restore and corruption checks. A fixture-only pass is insufficient.
- [ ] Block RC on a missing, failed, stale, unsupported or unexplained mandatory result. Supply the reconciled evidence to [#38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38). Keep every pre-existing candidate check.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC31, FC33, FC35](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Block M3 until the executable Rust and Flutter framework passes XF01–XF11 on the exact native client, matching pin and PostgreSQL. Record independent expectations, actuals, package hashes, scope, commands, timings and failures for both applications and the fresh book.
- [ ] Require T28 integration, T31 authority paths, T33 recovery, T34 native builds and all financial checks. Reject partial, stale or unexecuted evidence. Pass the approved pair to T36.

[XF01–XF11](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] Block M3 until SW01–SW45, SW50–SW52 and the selected paths of SW49 pass on one pinned Flutter, Rust and PostgreSQL candidate alongside required FC checks and XF01–XF11. Inspect each of the 115 outcome decisions. Prepare the SW46 record for independent T36 approval.
- [ ] Require observed source and GL evidence, the warehouse run, interruption and recovery, €116 to €136 freight close and 22 units worth €252 in FC31. A reference checker, screen or prior run cannot establish acceptance.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW45–46, SW50, SW52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv) · [All stages](../../specification/stock/README.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Block M3 until native Studio passes STU01–STU11 on the exact Flutter and pinned Rust/PostgreSQL pair. Require the T28 and T29 workspace, actual source handoff, test runner, permission denials, scoped examples, T33 recovery and T34 packaging. Record expected and actual effects, versions, devices and failures.
- [ ] Retain financial completeness, stock and warehouse completeness and XF01–XF11. No optional-module decision, prototype, mockup or historical result can clear this gate. Supply the accepted candidate to T36.

[STU01–STU11](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] Require SP01–56, resolution of all 28 findings including seven conflicts, decisions on all 145 outcomes and observed results for each core and selected case. Retain exact builds, independent expected results, exceptions and source-to-GL evidence. Prepare SP57 for the independent review.
- [ ] Run SP56, FC31 and SW52 on separate books using the same pair. SP56 ends with five units worth 60, AR 24.05, AP 32, cash 170 and contribution 21.22. Require existing finance, stock, XF01–11 and STU01–11 gates. Any missing core result blocks M3.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP56–57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv) · [Command rules](../../specification/trading/TRADING_COMMANDS.md) · [All stages](../../specification/trading/README.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] By 24 March prove MP01–56, resolve the 28 manufacturing findings for M3 and trace all 80 outcomes and 27 posting decisions. Leave only M4 operating evidence pending. Run the connected order, separate planning, custody, settlement, failure and distributor cases.
- [ ] Preserve IE01–03, IP01–12, HI01–07, FC31, SW52, SP56, XF01–11, STU01–11 and all earlier gates on the same pair. Record failures and withhold the RC until corrected.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP56–57](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Command rules](../../specification/production/PRODUCTION_COMMANDS.md) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv) · [All stages](../../specification/production/README.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] By 24 March require FA01–56, resolution of the M3 aspects of all 28 findings and evidence for AV01–28. Reconcile the worked J15 case, different owner and book settings, fresh and inactive operation, legacy regression, upgrade and recovery on the exact RC.
- [ ] Confirm March €11,520 and April €12,080 corporate value, €420 sale gain and €41,440 per trial balance side. Keep the second book separate. Preserve every earlier gate and hand the same pair to #38. Any missing mandatory proof blocks M3.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-21) · [FA56–57](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Command rules](../../specification/assets/ASSET_COMMANDS.md) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv) · [All stages](../../specification/assets/README.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] Record the 26 February assessment including #34 evidence, gaps and retest owners. By 24 March require PJ01–56, the M3 resolution of all 28 findings and PV01–32 on the same recorded Flutter, Rust and database candidate as all prior gates. Require both import modes, restart and independent expected results.
- [ ] Verify the worked March and April trial balances of €4,010 and €4,052.80 per side and margins of €100 and €96. Reject duplicate rights, unreliable cost, unsupported recognition or missing decisions. Cross-link PJ57 in #38 on the identical pair before M3 exit.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-21) · [PJ46, PJ56–57](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv) · [All stages](../../specification/projects/README.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT51, RT56–57](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R08, R11, R23, R27, R28](../../specification/retail/RETAIL_FINDINGS.csv) · [RV32](../../specification/retail/RETAIL_POSTING.csv)

- [ ] Block the 24 March M3 decision unless RT01–56, the M3 aspects of R01–28 and RV01–32 pass alongside all earlier gates. Compare independent expectations for two profiles, linked companies, clean and inactive cases and both import modes. Use the same candidate for RT57.
- [ ] **RT56 · Integrated candidate.** Execute the two-day fixture on a recorded Flutter, Rust and PostgreSQL candidate, including offline confirmation, till seal, payout, refund, retry, both imports and restored continuation. Trial balance €233.60 each side day one and €221.80 after return before closing profit. Check independent journals and physical count. Resolve all M3 findings and posting decisions.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** E01, E02, E03, E04; current full run NOT EXECUTED; use the ledger above for revision and execution limits.

**Verification to close:** Current complete candidate evidence, not an old green job or test-file inventory; no required acceptance gate is waived for CI cost.

**Source/test references inspected (presence is not a new test result):**

- [tool/team_backend.pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/team_backend.pin)
- [.github/workflows/full-acceptance.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/full-acceptance.yml)
- [test/team_e2e](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e)
- [.github/workflows/ci.yml](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/.github/workflows/ci.yml)

</details>

<a id="task-m3-t36"></a>

<details>
<summary><strong>M3-T36 — Outstanding: Require support, field service, maintenance, CRM, HR, Payroll, Retail, Project, Billing, Asset Custody, Planning, Production, Quality, Warehouse, Finance, Sales, Purchasing, Studio and extension decisions on two physical devices</strong></summary>

**Issue:** [M3-T36 #38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38). **Owner area:** Product acceptance + Flutter + backend. **Dependencies:** M3-T35 M3-T34.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F26, F27. **Acceptance:** A09, A17, A21, A22, A23, A24, A25, A28, A31, A34, A35, A38, A40, A41, A43. **Screens:** Cross-cutting / candidate gate, SCR-P05, SCR-S07, SCR-O04, SCR-O05, SCR-O06, SCR-C05, SCR-F04, SCR-F08, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-A01, SCR-A02, SCR-A04, SCR-A05, SCR-C02, SCR-C06, SCR-O10, SCR-S01, SCR-S02, SCR-S03, SCR-S04, SCR-S05, SCR-S06, SCR-S08, SCR-W11.

**[Migration priority · initial handoff by 25 Feb 2027](#migration-evidence)**

- [ ] Record which workflows users can actually continue after import, device coverage and missing approvals. Require two real users on two physical devices and independent domain review on the pinned pair before signing.

**Mandatory M3 Service · 1.22 · pending**

- [ ] On 26 March require SV57. With two real operators on two physical devices and the same Flutter and Rust candidate, race conversion, booking, the last part, final entitlement and billing. Interrupt a signed visit, lose a response, work offline, revoke or reassign, reconnect and verify one authorised outcome with independent evidence.

**Lead** · [SV57](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#visits) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**Mandatory M3 CRM · 1.21 · pending**

- [ ] Require the approved CR01–56 and CE01–20 result. Witness CR57 on 26 March with two actual users on two physical devices and the identical build. Race a handover, conflicting decisions and expiry, lose a reply, disconnect, revoke, reconnect and reconcile. Capture actual native evidence, audit, timing and independent sign-off. Keep 31 March conditional.

**Lead** · [CR57](../../specification/crm/CRM_ACCEPTANCE.csv) · **Support** · [CR01–56](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**Mandatory M3 HR and payroll · 1.20 · pending**

- [ ] On 26 March require HP57 on the #37 pair with two actual operators and two physical devices. Demonstrate H01–H08 with HR, supervisor, payroll, Finance, treasury and employee perspectives. Race an approval, revoke access and lose a reply. Record accessible recovery, independent decisions and zero leaked or repeated effects.

**Lead** · [HP57](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**Mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Obtain independent user decisions by 26 March on the same pair as #37. Demonstrate scoped enrolment, a lost reply, tool parity, revocation and audit. Hold the 31 March RC until both interfaces and all other gates pass.

[RM21](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The required protocol is documented. Historical multi-device runs used multiple databases in a container, not real users/devices.

**Specification 1.14 · pending verification**

- [ ] Retain independent Warehouse, Finance, operational and technical approval. Demonstrate a profile change, stock enquiry and continuation after restore on two real devices. Confirm provenance and package review before M3 approval.

[IE03](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [IP01–IP12](../../specification/INVENTORY_PROFILES.md#ip01) · [HI05](../../specification/HISTORICAL_IMPORT.md#hi05) · [HI06](../../specification/HISTORICAL_IMPORT.md#hi06) · [HI07](../../specification/HISTORICAL_IMPORT.md#hi07)

**Remaining work / completion conditions:**

- [ ] Run actual operational and accountant journeys with two real users/devices, forced concurrent edits/submissions, intermittent connectivity and revocation.
- [ ] Reconcile goods/billing/money/GL, returns and all enabled priority flows; record accessibility, native installation and recovery outcomes.
- [ ] Resolve blocking defects and record owner acceptance of the declared Team RC scope. RC sign-off is not production cutover approval.

**Specification 1.4 · awaiting verification**

- [ ] With two real users on two devices follow delivery, invoice and payment to their authorised results. Check restricted costs, cached access after revocation, conflict, interrupted work and role-specific keyboard and touch navigation. Record dated observations and sign-off.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Observe two real users on two devices. Complete order entry and finance review by keyboard, follow a source onto another display, unplug it, recover focus and reconcile authorised output. Retain the independent handheld checks. Have the operator find a local shortage beside the order without losing entry focus.

**Desktop checks** · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Demonstrate the two Flutter hubs and handhelds with real authorised users on at least two devices. Observe a stock shortage, loading, driver disconnection and recovery, returns, cash handover and controlled closure. Record the exact pair and unresolved issues.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Observe two users and devices completing an agreement revision, independent review, accrual, matched credit, settlement and the item-free invoice journey. Retry a lost reply, deny a revoked role and reconcile balances with Finance before RC acceptance.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Run real two-user, two-device acceptance with different company grants. Exercise simultaneous windows, a pending reply during switching, revocation, partner recovery and restricted drill-through. Obtain independent checks of each local result and the consolidated pack.

[Qualification](../../specification/MULTI_COMPANY.md#qualification) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M3 financial completeness · 1.9 · pending**

- [ ] Require the accepted [#37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) evidence on the same build. Two real users on two devices must demonstrate separated grants, a competing payment, authorised correction and a reproducible member and group close. Record independent Finance review and device evidence.
- [ ] Verify January profit 96, AR 151, AP 72.40 and bank 975, then February AR zero with January preserved. Require the authorised 96 to 90 fiscal reclose on a copy. Keep [#1](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1) open for any mandatory gap. M4 cannot absorb unfinished core finance.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC04, FC15, FC28, FC30, FC31](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**Mandatory M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Require accepted T35 and two actual users on two devices on the identical pair. Observe both applications, refusal via server, reconnection, isolation and vanilla behaviour. Record independent review, package versions and the human decision alongside required financial sign-off. Missing evidence blocks RC.

[XF12](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**Mandatory M3 stock and warehouse completeness · 1.11 · pending**

- [ ] After T35 complete SW46 and XF12 with two actual users on two devices. Observe competing claims, receipt to issue and return, count, interrupted scan, denied action and recovery. Obtain independent Warehouse and Finance approval on the same pair. Missing mandatory results block M3 and pilot entry.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW46, SW52](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv) · [All stages](../../specification/stock/README.md)

**Mandatory M3 Atlas Studio · 1.12 · pending**

- [ ] Require accepted T35, including STU01–STU11. Demonstrate native Studio and role-limited forms with two real users on two devices. Observe denial, scope change, return to draft, reconnect, approval and untouched vanilla. Target 26 March on the same pair. Retain XF12, SW46 and independent Warehouse and Finance approvals.

[STU12](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**Mandatory M3 sales and purchasing completeness · 1.13 · pending**

- [ ] After T35 require SP57 with two real users on two actual devices, a competing action and lost reply. Sales and Purchasing attest independently. Warehouse and Finance reconcile quantity, value, tax, obligations and money. Preserve SW46, XF12 and STU12. Withhold M3 if any decision is missing or invalid.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP57](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv) · [All stages](../../specification/trading/README.md)

**Mandatory M3 manufacturing and production planning completeness · 1.15 · pending**

- [ ] By 26 March prove MP57 with two actual users on two physical devices. Contend for the last allocation and recover a lost output response on the T35 pair. Require independent Planning, Production, Quality, Warehouse and Finance decisions alongside Sales and Purchasing.
- [ ] Retain SW46, SP57, XF12 and STU12. Missing proof, a disputed quantity or value, unsafe recovery or an unresolved hold blocks the 31 March M3 target.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP57](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv) · [All stages](../../specification/production/README.md)

**Mandatory M3 fixed asset management completeness · 1.16 · pending**

- [ ] By 26 March require FA57 with two actual users on two physical devices on the #37 pair. Race charges, interrupt a reply and recover one receipt. Exercise custody, restricted values and approval separation. Require independent Finance, Purchasing, Custody, Warehouse and Operations decisions alongside all earlier decisions.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-21) · [FA57](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv) · [All stages](../../specification/assets/README.md)

**Mandatory M3 project management and costing completeness · 1.17 · pending**

- [ ] By 26 March require PJ57 on the #37 pair. Two actual users on two physical devices contend for the same approved work and recover a lost response. Verify one invoice, correct residual entitlement, one journal and no unauthorised disclosure.
- [ ] Record named Project Management, contributor, Billing, Purchasing, Warehouse and independent Finance decisions alongside all existing approvals. Capture devices, roles, versions, exceptions and retests. Missing proof blocks M3.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-21) · [PJ57](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv) · [All stages](../../specification/projects/README.md)

**Mandatory M3 POS and retail completeness · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT57](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Block the 26 March M3 decision until two actual operators on two physical tills complete RT57 on the identical pair with at least 60 minutes disconnected. Obtain cashier, store manager, inventory and independent accountant decisions.
- [ ] **RT57 · Independent acceptance.** Two operators use two physical tills with independent approval and Finance review. Contend over a return and a single coupon. Disconnect for an hour, recover lost responses and printer failure. Cashier, store manager, inventory and independent accountant decisions on identical builds. Record actual money simulations, devices, exceptions and remediation. No hidden approvals.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Company activation is separate from product acceptance.

**Actual evidence:** No real-device RC acceptance recorded; use the ledger above for revision and execution limits.

**Verification to close:** Dated users/devices/builds/scenarios/results and sign-off after T35; developer tests or screenshots do not substitute.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [docs/ATLAS_TEAM_SMOKE_TEST.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/ATLAS_TEAM_SMOKE_TEST.md)

</details>

<a id="task-m4-t01"></a>

<details>
<summary><strong>M4-T01 — Outstanding: Deliver backend transactional email and observable send status</strong></summary>

**Issue:** [M4-T01 #39](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/39). **Owner area:** Backend + Flutter communication. **Dependencies:** M3-T28 M3-T31; M3 RC before production use.

**Requirements:** F02, F04, F05, F06, F07, F14, F16, F19, F20, F21, F22, F24, F27, F28. **Acceptance:** A21, A24, A25, A28, A31, A34, A35, A41. **Screens:** SCR-C06, SCR-A05, SCR-P02, SCR-S03, SCR-O06, SCR-A06, SCR-A07, SCR-O02, SCR-O09, SCR-A03, SCR-O11, SCR-O12, SCR-H05, SCR-H07, SCR-H08, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Prepare a local replay with historical invoices and an unsent message. Show zero past sends and exactly one authorised new message. Recheck queue ownership after restart on the accepted pair.

**M4 verification of Service · 1.22 · pending**

- [ ] For SV58 before pilot entry prove live transactional mail with approved recipients and attachments. Hold ambiguous sends, recover callbacks, suppress disallowed or repeated notices and document monitoring and escalation.

**Lead** · [SV58](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#desk) · [Evidence](#service-evidence)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**M4 verification of CRM · 1.21 · pending**

- [ ] After full M3 dispatch and recovery qualification, operate production transactional mail with approved recipients and the configured templates. Reconcile copy, queue, provider acceptance, delivery, failure and unknown statuses. Demonstrate a late objection, duplicate callback and restoration with no prohibited or repeated messages before pilot entry.

**Lead** · [CR58](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Prove protected statement notification and receipt with minimal content, short-lived access and a fresh employment check. Retry after a lost acknowledgement. Suppress duplicate deliveries and ensure logs contain no pay details.

**Support** · [HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Observe transactional email through approved status fields. Repeat a read and a lost-reply recovery. No duplicate send, recipient disclosure or exposed message body.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Print/export and reminder preparation exist. The historical Team scope records no complete backend sending/delivery-tracking capability.

**Specification 1.14 · pending verification**

- [ ] Replay historical invoices and confirm no mail is queued or sent. Enable live delivery under the right identity, retry and prove a single new authorised communication with traceable status.

[HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Implement durable sends for the selected quotes, invoices, statements, reminders and purchase orders.
- [ ] Track queued/sent/provider-accepted/failed states and replay-safe retries; claim only status actually supplied by the provider.
- [ ] Preserve posting when delivery fails and qualify recipient permissions/templates and attachment output.

**Specification 1.4 · awaiting verification**

- [ ] Interrupt transactional mail after dispatch and before acknowledgment. Reconcile a provider result by durable delivery identity, recheck recipient and attachment access, and prove no duplicate after restart or restore.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] Preview recipient and authorised output in a second window. Close after an uncertain send and recover the same delivery status from the original tab. Verify no duplicate email or unauthorised attachment.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Insight 1.7 · awaiting verification**

- [ ] Send the authorised issued PDF or approved statement revision to the intended recipient. Retain original versus copy identity. Retry failed delivery without recreating the document, claim, credit, allocation or voucher.

[Output and pickups](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#documents) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11)

**Multi-company 1.8 · awaiting verification**

- [ ] Send only the authorised issuer's original using its legal identity, sender policy, recipients and attachment scope. Revalidate delayed work after a switch or revocation. Prove retries and status remain company-specific.

[Company workspaces](../../specification/MULTI_COMPANY.md#workspace) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] On the signed build, prove that statement reminders and payment communications respect the issuing company, recipient, version, grants and cutoff. Payment after preparation suppresses a stale notice.
- [ ] Lose the send acknowledgement. Reconcile the provider outcome before retry, with one authorised delivery, one audit record per attempt and no extra financial event.

[Billing and output](../../specification/CORE_FINANCE.md#reference) · [FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Verify authorised extension notifications on the signed pair. Suppress historical import and rolled-back messages. Reconcile lost acknowledgement, retry and issuer-specific access to one logical delivery.

[XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Verify access to the correct authorised shipment and collection originals. Reprinting, retrying a failed send or replaying delivery status cannot issue stock, acknowledge receipt, release holds or close a route. Include delivery evidence in SW47.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW47](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Prove Studio previews and isolated tests cannot send live email. Verify approved release notifications use the correct issuer and recipient permissions. Reconcile retry and rolled-back operations.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Prove authorised live delivery of selected offers, invitations and original documents. Check recipient access, attachment version, opt-out where applicable, observable failures, retries and copy markings. A repeated provider response cannot repeat acceptance or billing.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-6) · [SP05, SP31, SP33, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Exercise approved factory notifications and issued documents after commit. Verify recipient scope, failure, resend and delivery status without repeating a declaration or releasing held output.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Exercise authorised delivery of an approved asset document where enabled. Check recipient, book permissions, version, redaction, refusal and send status. Retry a lost acknowledgement with no duplicate document, financial action or sensitive attachment.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ58 deliver authorised invoice and claim documents to the correct company recipient from committed work only. Exercise a failed send, retry, revoked access and retained delivery status. Prove no duplicate message or new invoice.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R17, R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Deliver the issued version and marked copies with scoped access and observable retry. A delayed or repeated message must not trigger a new sale or unintended duplicate output. Carry RT26 evidence into RT58.
- [ ] Retain the M3 prerequisite evidence for RT26. Keep the original milestone and lead for each check.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Provider-backed send/retry/failure evidence for the declared communication scope; no current executed delivery result.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [lib/modules/selling/hub_reminder_actions.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_reminder_actions.dart)

</details>

<a id="task-m4-t02"></a>

<details>
<summary><strong>M4-T02 — Partial: Complete payment-provider clearing, fees, payouts and reconciliation</strong></summary>

**Issue:** [M4-T02 #40](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40). **Owner area:** Backend + Flutter payments. **Dependencies:** M3-T13 M3-T31.

**Requirements:** F06, F08, F09, F14, F17, F19, F20, F21, F24, F27, F28. **Acceptance:** A23, A24, A25, A27, A28, A31, A34, A41. **Screens:** SCR-M01, SCR-M03, SCR-A05, SCR-P05, SCR-S07, SCR-O06, SCR-A06, SCR-A07, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-H05, SCR-H07, SCR-H08.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Prepare partially settled imports and an unsettled payment. Reconcile provider clearing and cash. Replay cannot request a new collection or charge. Verify the remaining settlement once after activation.

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Verify the selected payroll bank format, beneficiary decision, control sum, payment status, rejection, return and bank match. Separate wage and statutory obligations from merchant payouts. Retain the original references and check one settlement per amount.

**Support** · [HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Inspect permitted settlement, fee and payout status. Prove replay cannot repeat capture or refund. Exclude provider credentials and restricted payment data from both channels.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** A provider abstraction, verified Stripe webhook and payment posting tests exist. Full clearing/fees/payout and live end-to-end reconciliation is not complete.

**Specification 1.14 · pending verification**

- [ ] Verify existing receipts and prior settlements create no new provider request, fee or clearing event. Continue one unpaid residual and reconcile exactly one live payment after a retry.

[HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Finish one selected provider: invoice link, verified event, clearing, payment/settlement, refund, payout and fees.
- [ ] Reconcile provider and bank totals with ordinary GL/settlement without merely setting an invoice Paid.
- [ ] Document enabled/disabled marketing scope; do not advertise payment links before provider-backed accounting acceptance.

**Specification 1.4 · awaiting verification**

- [ ] Replay a provider notification after a timeout and restore. Reconcile gross receipt, fees, payout, settlement and dated undo separately. A payout or imported statement must not recollect the customer balance or move goods.

**Worked checks** · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**Desktop 1.5 · awaiting verification**

- [ ] On the signed build, group receipt, fee and payout entries by provider with drill-through. Reconcile the complete filtered clearing report and print against settlement totals after a retry.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Reconcile route card receipts and provider settlement separately from driver cash on the signed build. Repeat a provider notification after a lost reply. Verify one customer credit, correct clearing and no change to physical cash due.

[Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] For enabled providers reconcile actual receipt or payout, fees and clearing to the exact free-text or payable allocation. Duplicate callbacks must never consume another entitlement, post another payment or infer loan recovery.

[Settlement](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#settlement) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Keep provider accounts, external references, charges, refunds, payouts and reconciliation with their company. Test repeated references across companies and delayed or duplicate callbacks. Never settle a partner's balance from an unrelated provider event.

[Intercompany operations](../../specification/MULTI_COMPANY.md#trade) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15)

**M4 finance verification · 1.9 · pending**

- [ ] Carry forward the M3 controlled accounting proof. With the configured provider reconcile 100 received, fee 3 and payout 97 through the bank without a duplicate receipt. Exercise duplicate, delayed and out-of-order notifications.
- [ ] Trace refunds, reserves, chargebacks and payout timing across close to the originating share. No unexplained provider balance or second customer collection.

[Cash and bank](../../specification/CORE_FINANCE.md#bank) · [FC23](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Verify a payment response linked to an extended document. Use the official clearing and allocation commands. Prove duplicate callbacks, expired grants or missing required rules cannot duplicate money or cross books.

[XF05, XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] During SW47 tie card/provider activity and independent driver handover to the same route and credit. A late capture, refund or replay cannot create or undo a stock movement, restore containers or clear an unresolved physical exception.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW47](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Check that preview or package administration cannot create a payment or call a live provider. Replay a permitted signed event and reconcile one official result through the existing clearing controls.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Reconcile live payment, refund and payout identities, charges, partial amounts and bank results to AR and AP. Test a delayed callback, dispute and changed beneficiary. Show a single final settlement after retry.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP23, SP27, SP47, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] For enabled settlement paths reconcile external service charges, partial supplier payment, credits, fees and provider retries. Preserve custody and production cost through outages.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Where the provider is enabled, trace a disposal collection, fee, clearing, payout and refund to the original event. Prove one settlement after webhook replay. For an inactive provider record the boundary and verify the standard settlement route.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ58 exercise enabled payment routes against project invoices, advances, refunds, retention, charges and failed callbacks. Reconcile clearing and settlement to the party and project exactly once. Payment must not create revenue or release disputed work.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Use the declared provider configuration to exercise delayed status, duplicate notification, reversal, partial refund, fees and payout. Trace every external result to one settlement.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E04, E05; provider end-to-end NOT VERIFIED; use the ledger above for revision and execution limits.

**Verification to close:** Provider sandbox/live-approved test evidence for success, duplicate/reordered callbacks, refund, fees and payout-to-bank matching.

**Source/test references inspected (presence is not a new test result):**

- [src/pay.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/pay.rs)
- [tests/payments.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/payments.rs)
- [test/payout_import_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/payout_import_test.dart)

</details>

<a id="task-m4-t03"></a>

<details>
<summary><strong>M4-T03 — Partial: Qualify support, field service, maintenance, CRM and payroll services, selected always-on integrations, portals and scheduled jobs</strong></summary>

**Issue:** [M4-T03 #41](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41). **Owner area:** Backend + Flutter integrations. **Dependencies:** M3-T07 M3-T31.

**Requirements:** F04, F05, F06, F14, F15, F16, F17, F19, F20, F21, F22, F24, F27. **Acceptance:** A21, A23, A24, A25, A26, A28, A31, A34, A35, A40, A41. **Screens:** SCR-A05, SCR-S08, SCR-S03, SCR-O06, SCR-A06, SCR-A07, SCR-O02, SCR-O09, SCR-M01, SCR-O11, SCR-O12, SCR-H05, SCR-H06, SCR-H07, SCR-H08, SCR-C06, SCR-S01, SCR-S02, SCR-F08, SCR-O10, SCR-W11.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Map the owner of every pending integration message, job and offline event. Rehearse queue pause, checkpoint and restart without reissuing earlier documents, asset charges or factory declarations.

**M4 verification of Service · 1.22 · pending**

- [ ] For SV58 operate the real portal, selected integrations, escalation and preventive scheduler. Prove current grants, lease recovery, revoked access, no duplicate work and no sends from disabled profiles. Continue monitoring in SV59.

**Support** · [SV58–59](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#desk) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Qualify selected CRM providers, portal and scheduled work on the signed release. Check only permitted issued content, bounced and delayed messages, revocation, actual provider recovery, no repeated reminders or duplicate renewals. Keep unselected routes disabled. Support the operational pilot with traceable controls.

**Support** · [CR58–59](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Lead HP58 before pilot entry. Operate protected statements, provider handoff, bank and filing channels, including validation, receipts, corrections, unknown outcomes and safe restart. Obtain actual channel evidence. Reference M3 results for HP45 and HP48 without moving the features into M4.

**Lead** · [HP58](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP45, HP48](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Install the approved REST client and MCP server with separate scoped identities. Verify interoperability, expiry, rotation, provider isolation and independent suspension. Require both M3 implementations before entry.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Portal and webhook components and client channel/recurring helpers exist. Complete provider/portal security and current Team end-to-end operation are not accepted.

**Specification 1.14 · pending verification**

- [ ] Restart workers after a historical load. Prove scheduled jobs, integrations and portal notifications remain suppressed for prior facts and process only approved new work once.

[HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Select the supported commerce, banking/shipping, scheduled-job and customer/accountant-portal scope; explicitly defer unused adapters.
- [ ] Complete authentication, ownership, replay/resumption, status/diagnostics and financial reconciliation for enabled connectors.
- [ ] Verify portal restrictions and production monitoring; integrations must not become prerequisites for Solo operation.

**Specification 1.4 · awaiting verification**

- [ ] Test each selected job, portal or integration after access revocation, unsupported schema, timeout and restore. Prove no repeated external action, no stale disclosure and visible progress for every failed child.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] For selected connectors, verify status, current access and recovery in concurrent operations views. Reject stale actions and keep secrets out of previews, window titles and clipboard.

**Desktop checks** · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] For enabled planning integrations verify failure, stale results, repeated response, privacy, monitoring and manual fallback on the signed candidate. Keep external optimisation independent of posting and route closure.

[Planning](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#planning) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] With enabled capture, AI or scheduled processing, test company isolation, duplicate suppression, shared usage caps, provider failure, approval and manual fallback. Resume only eligible work. Automatic proposals cannot post bills or dispatch routes.

[Capture and AI](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#controls) · [Q04](../../specification/WORKED_ACCEPTANCE_CASES.md#q04) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13)

**Multi-company 1.8 · awaiting verification**

- [ ] Bind portals and scheduled jobs to explicit company or approved group assignments. Recheck access, policy and effective membership at execution and retrieval. Reconcile failures and retries without duplicate counterpart or group effects.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**M4 finance verification · 1.9 · pending**

- [ ] Run signed scheduled postings, subscription cycles, statement generation and selected connectors through outage and restart. Reconcile due, skipped, failed and committed occurrences and the corresponding external effects.
- [ ] Recheck recipient access and policy expiry after restart. A lost acknowledgement must not duplicate an invoice, release, payment or send.

[Billing and output](../../specification/CORE_FINANCE.md#reference) · [FC33, FC38, FC40](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Verify active and revoked application identities in selected portals, connectors and jobs. Retain originating scope and revision. Quarantine incompatible queued work, reconcile uncertain delivery and demonstrate restart without replayed effects.

[XF02, XF04, XF08](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Exercise enabled production connections and SW49 across duplicate, out-of-order and revoked warehouse events. Confirm correctly scoped retries, no duplicate issue and a visible exception for an inactive integration or failed authorisation.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW47, SW49](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Verify sandbox isolation across connectors, scheduled jobs and portals. Revoke a grant, quarantine obsolete work, restart the approved configuration and demonstrate no duplicate external effects.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Prove enabled portals, scheduled billing and integrations with production-like availability and live service evidence. Race portal acceptance against a staff decision. Recover a missed interval without duplicate invoices, output or postings.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP07, SP24, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Coordinate MP58 entry. Exercise enabled planning jobs, external execution, scanning and printing on release infrastructure. Prove bounded retries, one declaration owner and safe recovery from a missed callback.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-21) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Lead FA58 before pilot entry. Prove the enabled scheduled charge, scoped integration, retry and dead-letter recovery on the release infrastructure. Reuse #33 evidence, recheck permissions and reconcile receipts. Collect #39–44 decisions without creating duplicate vouchers or sends.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] Coordinate PJ58 before pilot entry. Prove scheduled cutoffs, proposal expiry, integrations, delivery, enabled payments, monitoring and recovery with #33 and #39–44. Replay interrupted work and out-of-order results. Require one authorised effect and an accountable owner for each exception.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R10, R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Lead RT58 before pilot entry. Prove terminal uncertainty, service recovery and connector replay using original references. Retain RT20 as an M3 prerequisite.
- [ ] **RT58 · Services before pilot.** Exercise enabled terminal, payment, signed receipt delivery, identity revocation, deployment, monitoring, restore and delayed status in the release configuration before entry. No duplicate authorisation, refund, sale, email, print or payout. Each alert has an owner, history and recovery. No provider credentials in evidence.
- [ ] Retain the M3 prerequisite evidence for RT20. Keep the original milestone and lead for each check.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E01, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Declared connector/provider and portal end-to-end tests, negative access/replay tests and operational failure/recovery evidence.

**Source/test references inspected (presence is not a new test result):**

- [src/portal.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/portal.rs)
- [tests/portal.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/portal.rs)
- [test/channel_import_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/channel_import_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)

</details>

<a id="task-m4-t04"></a>

<details>
<summary><strong>M4-T04 — Partial: Prove production deployment, monitoring, alerting and rollback</strong></summary>

**Issue:** [M4-T04 #42](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/42). **Owner area:** Backend operations + release. **Dependencies:** M3-T33 M3-T36.

**Requirements:** F02, F04, F05, F06, F07, F08, F14, F15, F16, F19, F20, F21, F22, F26, F27. **Acceptance:** A21, A24, A25, A28, A31, A34, A37, A38, A40. **Screens:** SCR-A05, SCR-A07, SCR-O06, SCR-A06, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-H05, SCR-H07, SCR-H08, SCR-C06, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Draft the timed freeze and recovery runbook with #43. Identify the last safe fallback point, sole writer, numbering, queue controls, operator and alarms. Rehearse on isolated infrastructure before pilot entry.

**M4 verification of Service · 1.22 · pending**

- [ ] Before pilot entry observe queue age, due cycles, upload failures, held sends, stale bookings and service errors. Exercise alerts, safe writer fencing, rollback and recovery with a named responder.

**Support** · [SV58](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Prove rollout, monitoring, queue backlog alerts, incident owner, connector stop, controlled resume and deployment rollback. Exercise an uncertain receipt and a revoked contact. Redact recipient information, sensitive content and credentials from all operational evidence.

**Support** · [CR58](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Verify deployment and rollback with alerts for missing workers, held obligations, expiring rules, deadlines and uncertain transmissions. Test safe diagnostics and suspension of all outbound effects during recovery.

**Support** · [HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Exercise deployment, health, redacted alerts, traffic limits, channel shutdown and rollback under load. Keep ordinary Team work and bulk import available during an isolated adapter fault.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Health/readiness, logs, monitor/backup scripts and deployment/operations runbooks exist. Actual production configuration and firing alerts are not evidenced.

**Specification 1.14 · pending verification**

- [ ] Deploy without a source reader or any private mapping in the release. Observe stage latency and exceptions, control the write boundary, stop before the recovery deadline and prove safe fallback.

[HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Deploy the explicitly qualified client/backend pairing with documented schema migration, rollback, secrets and capacity/retention policy.
- [ ] Configure external uptime, backup-age and job/error monitoring and prove representative alerts fire.
- [ ] Record support diagnostics, incident response and operational ownership; no production deployment is authorised by this task-register update.

**Specification 1.4 · awaiting verification**

- [ ] Measure outage and recovery, demonstrate stale-backup and service alerts, isolate pending external work and verify rollback retains supported clients, operation identities, report checkpoints and reconciled totals.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] On a controlled deployment and rollback verify version negotiation, safe invalidation of open queries, recoverable pending operations and no stale session after desktop reconnection.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Monitor pending driver sync, rejected scans, failed child operations, stalled handovers and review queues. On rollback recover operation status without republishing a manifest, resending a payment or closing a route twice.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Monitor failed rating, period holds, stale statements, payment groups, missing credit evidence and enabled provider usage. Exercise alerts, safe status lookup, controlled resume and rollback with no duplicate financial result.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Multi-company 1.8 · awaiting verification**

- [ ] Monitor isolated sync, missing counterpart acknowledgements, stale reconciliations, group reporting and backup lag. Demonstrate redacted alerts, containment and rollback of an affected company while preserving independent operations.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] Demonstrate monitoring and rollback for blocked account resolution, unmatched cash, stalled close, missing rates, job backlog and indeterminate external outcomes per company.
- [ ] Trace each alert to its checkpoint and owner. Reconcile controlled rollback and resume before permitting more writes or external delivery.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC33](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Deploy the approved package inventory with the signed pair. Monitor version drift, handler failures, latency and outbox backlog. Trigger an alert and rehearse a compatible rollback without silent rule removal or loss of queued work.

[XF01, XF10, XF11](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Monitor pending warehouse acknowledgements, stale positions, stuck transit, failed closing and unresolved reconciliation differences. Prove deployment and rollback preserve committed batches and replay state. Test alert ownership and safe resumption before pilot entry.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) · [SW47](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Deploy the signed Studio and application configuration. Verify privileged entry, alerting, denied local execution, incompatible versions and rollback on a controlled copy. Keep the prior compatible scope recoverable.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Verify monitoring, paging, rollback and status lookup for stale commercial work, failed queues, unmatched receipts, missing counterparties and ambiguous responses. Exercise recovery under load and reconcile before and after balances.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP53, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Monitor stale plans, resource conflicts, stalled declarations, rejected postings and WIP exceptions. Prove alert ownership, controlled rollback and reconciliation before resuming production.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Deploy the approved asset configuration and monitor overdue runs, stale claims, posting failures, missing links and unreconciled amounts. Exercise alerts and safe rollback. Reconcile interrupted work with its existing receipts before resuming.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ58 deploy the supported configuration. Monitor stale holds, failed posting or delivery and blocked close. Interrupt a worker and test rollback with new live writes protected. Reconcile command receipts, job status and pending work before resuming.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Demonstrate release deployment, monitoring, alerts and rollback with pending sync, a stalled terminal and an incomplete shift. Preserve external payment references and operator decisions.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E03, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Deployment/rollback rehearsal, forced outage/stale-backup alerts, readiness/log redaction and measured operational limits.

**Source/test references inspected (presence is not a new test result):**

- [docs/OPERATIONS.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/OPERATIONS.md)
- [docs/DEPLOYMENT_DIGITALOCEAN.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/DEPLOYMENT_DIGITALOCEAN.md)
- [scripts/monitor.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/monitor.sh)

</details>

<a id="task-m4-t05"></a>

<details>
<summary><strong>M4-T05 — Partial: Complete production-backup restore drills and recovery objectives</strong></summary>

**Issue:** [M4-T05 #43](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/43). **Owner area:** Backend operations + product owner. **Dependencies:** M3-T33 M4-T04.

**Requirements:** F02, F04, F05, F06, F07, F08, F14, F15, F16, F17, F19, F20, F21, F22, F25, F26, F27. **Acceptance:** A16, A21, A23, A24, A25, A28, A31, A34, A36, A37, A38. **Screens:** SCR-A06, SCR-O06, SCR-A05, SCR-A07, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-H05, SCR-H07, SCR-H08, SCR-A04, SCR-C06, SCR-S01, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Record the preliminary recovery budget and restore gaps. Rebuild a populated book and verify layers, allocations, register, WIP and checkpoints. Support both isolated rehearsals and protect writes after activation.

**M4 verification of Service · 1.22 · pending**

- [ ] Rehearse operational restore with isolated providers, queued evidence, clocks, future visits, reservations and posted references. Reconcile external effects before restart and repeat on the signed release pair within agreed objectives.

**Support** · [SV58, SV60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Restore the production-shaped backup in isolation with contact restrictions, operation history, accepted shares and pending dispatch preserved. Reconcile receipts before resuming. Measure recovery and rehearse both timed cutovers including the signed pair without sending historical messages.

**Support** · [CR58, CR60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [Commands](../../specification/crm/CRM_COMMANDS.md)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Restore an isolated production-like backup with private records and in-flight payroll, delivery, bank and filing requests. Verify access, retention, recovery budgets and external acceptance before any resend. Prove one remaining liability per amount.

**Support** · [HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Restore the release configuration in isolation. Prevent stale grants, pending commands and notifications from resuming automatically. Measure recovery and confirm one result after reconnection.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Encrypted backup and isolated restore-drill tooling have historical container evidence. Real production-backup drill and explicit recovery-objective acceptance remain pending.

**Specification 1.14 · pending verification**

- [ ] Time two isolated recovery exercises, one on the final candidate. Rebuild positions, claims, cost layers, voucher links and checkpoints. Preserve every new native write if activation has already occurred.

[HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Declare acceptable RPO/RTO and retention; accept the documented 24-hour RPO or implement/qualify tighter recovery when required.
- [ ] Run a clean-host restore from the actual off-site production backup and reconcile documents, stock/cost/GL links and pending work.
- [ ] Establish the operational drill schedule and record device recovery, lost-history reporting and controlled integration resumption.

**Specification 1.4 · awaiting verification**

- [ ] Prove the documented maximum 24-hour loss and four-hour service restoration against timed clean-host drills. Record the last recovered posting, lost-record report, reconciled attachments and pending work. Obtain business acceptance of actual exposure or meet stricter approved objectives.

**Worked checks** · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Desktop 1.5 · awaiting verification**

- [ ] Include a signed desktop reconnect after the timed restore. Verify a missing display, preserved operation identity, safe history checks and no silent repost or replay from a restored tab.

**Desktop checks** · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Restore a run with open picks, completed document children, an uncertain capture and a pending handover. Recover a sealed route and a late event separately. Reconcile allocations, proof, stock and money before allowing retries. Record recovery time.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Restore owner intervals, historic statements, pending settlement groups, matched credits, unused free-text balances, original PDFs and usage records. Reconcile available and consumed shares before resuming integrations. Verify one result through retry.

[History and transfer](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#migration) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16)

**Multi-company 1.8 · awaiting verification**

- [ ] Perform restore drills for one company, a complete group and different checkpoints. Reconcile source vouchers, partner receipts, files, queues and approved group journals. Record measured recovery and the decision to resume each scope.

[Migration and recovery](../../specification/MULTI_COMPANY.md#migration) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] Restore a production-shaped backup to isolation with partially settled items, outstanding bank instructions and unequal company checkpoints. Measure recovery against the approved objectives.
- [ ] Reconcile GL, open shares, valuations, tax, reconciliation versions, files and issued reports before restart. Confirm no duplicate bank action or lost pending work.

[Opening and close](../../specification/CORE_FINANCE.md#close) · [FC27, FC33, FC35](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Restore package manifests, code digests, data, grants, migration journals and pending events into isolation. Suppress delivery. Measure recovery, compare totals and show that a missing required package blocks affected changes until recovery.

[XF09, XF10](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Rehearse isolated production-backup recovery. Compare owner quantities, serials, reservations, goods in transit, pending driver evidence, cost layers, charge claims, GL control and issued snapshots before resuming the signed pair.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) · [SW47](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Restore scoped drafts, published definitions, package versions, permissions, audit and pending jobs from backup. Confirm disabled external delivery, restored document links, control totals and measured recovery against the existing objectives.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Restore pending approvals, accepted offers, source allocations, unpaid supplier bills, disbursements, rebate claims and external results. Meet approved recovery objectives and replay outstanding work without duplication or loss.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP53, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Restore a live-scale backup containing open work, held lots and a committed declaration with its reply missing. Recover receipt, WIP and custody and verify the agreed recovery bounds without reposting.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Restore an authorised backup on isolated infrastructure. Compare books, history, attachments, open batches, official receipts and next due rights. Record recovery time and data loss against targets. Suppress live deliveries and prove one charge on continuation.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ58 restore a protected copy with open proposals, accrued cost, retention and pending sends. Recover to the agreed point, inhibit external delivery during rehearsal and compare rights, journals, control totals and first resumed transaction before authorising service.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [Command rules](../../specification/projects/PROJECT_COMMANDS.md)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Restore the release service with an outstanding clearing batch, unconfirmed receipt, value balances and return rights. Demonstrate measured recovery and safe device reconnection.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E03, E04; production drill NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Filed production-backup restore report and accountant comparison; a development seed restore is not this evidence.

**Source/test references inspected (presence is not a new test result):**

- [scripts/restore_drill.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/restore_drill.sh)
- [docs/evidence/restore-drill-2026-10-23-local.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/evidence/restore-drill-2026-10-23-local.md)
- [docs/team/TEAM_RESTORE_RECOVERY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_RESTORE_RECOVERY.md)

</details>

<a id="task-m4-t06"></a>

<details>
<summary><strong>M4-T06 — Partial: Complete security and privacy acceptance for the commercial profile</strong></summary>

**Issue:** [M4-T06 #44](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/44). **Owner area:** Backend + Flutter / security review. **Dependencies:** M3-T07 M3-T36 M4-T02 M4-T03.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F13, F14, F15, F16, F18, F19, F20, F21, F22, F23, F24, F26, F27. **Acceptance:** A21, A22, A24, A25, A28, A31, A33, A34, A35, A37, A38, A43. **Screens:** SCR-A01, SCR-A07, SCR-P01, SCR-O06, SCR-A05, SCR-A06, SCR-O02, SCR-O09, SCR-O11, SCR-O12, SCR-H01, SCR-H05, SCR-H07, SCR-H08, SCR-A04, SCR-C06, SCR-S01, SCR-S02, SCR-S03, SCR-S08, SCR-F08, SCR-O10, SCR-W11.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] List access, review and distribution blockers for migration. Verify restrictions on private inputs, diagnostics and exports. Require revocation, redaction and recovery evidence on the approved infrastructure before entry.

**M4 verification of Service · 1.22 · pending**

- [ ] Review site access, contact and technician visibility, internal notes, signature and photo release, retention, withdrawal, lost devices and sanitised logs before entry, at close and after release fixes. Record independent approval or blockers.

**Support** · [SV58–60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#authority) · [Evidence](#service-evidence)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**M4 verification of CRM · 1.21 · pending**

- [ ] Obtain documented local channel and privacy review before live operation. Validate sender, lawful purpose, marketing authority, opt-out, access, unlink, holds, retention, signed filters and backup restrictions through pilot and release. Keep private customer evidence out of GitHub. Refuse release with unresolved disclosure.

**Support** · [CR58–60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Recheck HP03 on the release service. Sign off legal basis, special-category restrictions, audit, retention, monitoring review, access requests and revocation. Repeat marker and small-group disclosure tests after backup restore across devices, exports, integrations and support.

**Support** · [HP03, HP58](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Review authorisation, token audiences, transport boundaries, revocation, untrusted tool output and audit redaction. Sign off data handling before pilot entry. No external model access is implied.

[RM22](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Historical tenant-isolation, role, replay, revoked-device and abuse tests exist. Current complete attachment, dependency, portal/provider and native credential qualification is still open.

**Specification 1.14 · pending verification**

- [ ] Review access separation, authorised transfer, prior exposure, retention, private input exclusion and redacted diagnostics. Record permitted use, unresolved risks and independent disposition on the signed candidate.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Revalidate tenant/company enumeration, row/field/export boundaries, roles, stale revisions, revoked credentials and official posting authority.
- [ ] Qualify attachment handling, provider/webhook replay, rate abuse, secret/token storage/redaction and selected public endpoints.
- [ ] Run dependency/security checks and resolve critical/high release findings; record scope and residual decisions.

**Specification 1.4 · awaiting verification**

- [ ] Repeat the effective permission matrix on the signed release, including administrators without financial grants, protected bank changes, device revocation, related documents, attachments, exports, cached aggregates, operation lookup and tenant isolation.

**Worked checks** · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10)

**Desktop 1.5 · awaiting verification**

- [ ] Repeat the disclosure and revocation matrix on the signed build. Include clipboard, saved views, native windows, search, print/PDF, export and accessibility labels. Capture evidence using sanitised examples.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [DT13](../../specification/DESKTOP_WORKFLOWS.md#dt13) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Verify crew reassignment, lost device, protected proof and addresses, cashier separation and denial of self-approved variances on the signed pair. Check server responses, offline records, print and report exports as well as both hubs.

[Driver](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#driver) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Verify access to terms, credit releases, Finance approvals, settlement, manual adoption, write-offs, simulation detail, exports and archived output on the release pair. Test changed roles, stale approvals and cross-company denial. Review optional provider data handling.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14)

**Multi-company 1.8 · awaiting verification**

- [ ] Verify role separation and revocation across signed clients, server, background jobs, links, search, attachments, exports, cached results and support records. Prove no other-company totals, names or private data are disclosed through restricted views.

[Server and client controls](../../specification/MULTI_COMPANY.md#authority) · [Q10](../../specification/WORKED_ACCEPTANCE_CASES.md#q10) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] Revoke one assignment while a signed approval, print, scheduled report and payment are pending. Prove separation of duties and denial across screens, server, files, audit, exports and caches.
- [ ] Verify recovery and support access do not expose another company or allow an unauthorised reopen, approval, adjustment or send.

[Posting and authority](../../specification/CORE_FINANCE.md#posting) · [FC05, FC29, FC33](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Require accepted M3 framework evidence. Verify package trust, least privilege, resource limits, forbidden effects, revocation, tenant and device separation, restricted diagnostics and unavailable-handler behaviour before pilot entry.

[XF01, XF02, XF04, XF07](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Prove warehouse, site, company, book, extension and cost restrictions under revocation, offline replay, report drill, export, attachments and support access. Confirm no inference of restricted quantities, unit costs or margins.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-14) · [SW47](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Before pilot entry verify direct-link and server denial for operators, revoked authority, developer versus administrator separation, sandbox isolation, trusted local editor paths and redacted traces. Confirm signed packages and no cross-tenant source or metadata exposure.

[STU13](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Repeat negative role, company and access tests on enabled services and native clients. Verify independent beneficiary change and payment approval, bid confidentiality, limited exports and revocation. Check excluded options preserve rights and history without permitting new use.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP03, SP55, SP58](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Revoke a station, operator and approver. Test company and site separation, cost visibility, inspection authority and restricted audit evidence across queues, reports and exports.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP58](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Verify least privilege for operators, custodians, controllers and service identities. Revoke an active session and deny cross-company or unauthorised cost access through mobile cache, exports, attachments, integrations and delivery. Record privacy and retention decisions.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA58](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ58 verify company, task, cost, rate and attachment restrictions on signed builds, services, logs, offline state, exports and restored copies. Revoke a role mid-session. Verify scoped support access and approved evidence handling before entry.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ58](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT58](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R19, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Before entry test revocation, cashier and supervisor separation, company boundaries, retention, print and export redaction and restricted support access. Keep provider secrets out of evidence.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current negative-test results and reviewed findings for actual release SHAs and selected endpoints; historical checks are not a full release assessment.

**Source/test references inspected (presence is not a new test result):**

- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)
- [tests/abuse.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/abuse.rs)
- [tests/authority_guard.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/authority_guard.rs)
- [test/capture_key_storage_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/capture_key_storage_test.dart)

</details>

<a id="task-m4-t07"></a>

<details>
<summary><strong>M4-T07 — Outstanding: Run the three-company pilot with live customer support, field service, maintenance, CRM, two payroll cycles, live retail, active projects, factory, fixed asset and WIP reconciliation and signed month-end evidence</strong></summary>

**Issue:** [M4-T07 #45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45). **Owner area:** Product owner + pilot users + implementation team. **Dependencies:** M3-T36 M4-T04 M4-T05 M4-T06; enabled integrations qualified.

**Requirements:** F02, F04, F05, F06, F07, F08, F09, F11, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F25, F27, F28. **Acceptance:** A09, A10, A11, A13, A16, A17, A19, A20, A21, A22, A23, A24, A25, A28, A30, A31, A35, A36, A37, A38, A41, A42, A43. **Screens:** Cross-cutting / candidate gate, SCR-P03, SCR-P05, SCR-S04, SCR-O04, SCR-O05, SCR-O06, SCR-A07, SCR-F08, SCR-O02, SCR-A08, SCR-F07, SCR-O09, SCR-A06, SCR-M03, SCR-O11, SCR-O12, SCR-H01, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-S01, SCR-S02, SCR-S03, SCR-S08, SCR-O10, SCR-W11.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Reserve pilot participants, authorised profiles and a separate environment. Carry forward opening controls and continue prior work through four real weeks and month-end with three companies, an operating factory and an active asset register.

**M4 verification of Service · 1.22 · pending**

- [ ] Run SV59 through the existing four-week three-company pilot and actual April close. Include support-only, chargeable, covered, depot and internal maintenance work across the group. Reconcile clocks, calls, vans, time, downtime, claims, service margin and GL weekly and at close. Obtain named operational and financial sign-off.

**Lead** · [SV59](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**M4 verification of CRM · 1.21 · pending**

- [ ] Operate CR59 in the existing three-company pilot over four weeks through actual April close. Reconcile weekly and month-end first response, owner, loss, acceptance, partial sale, service, returns, credited turnover, campaign attribution and forecast. Include Sales, Finance, privacy and two active devices. Record independent exceptions privately.

**Lead** · [CR59](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Include an active employer in the three-company pilot. Compare two consecutive complete pay cycles and actual month-end against the authoritative provider with no duplicate posting, statement, payment or filing. Rehearse a historical year-end separately. Obtain HR, payroll and Finance sign-off. Extend the pilot if the second cycle does not fit.

**Lead** · [HP59](../../specification/hr/HR_ACCEPTANCE.csv) · **Support** · [HP60](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Include authorised REST and read-only MCP clients in the existing three-company pilot over four real weeks through 30 April. Reconcile scoped enquiries, access changes and an incident against signed native results.

[RM23](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** A four-week pilot including one month-end and forced scenarios is documented. No completed real-business pilot evidence is recorded.

**Specification 1.14 · pending verification**

- [ ] During the existing three-company April pilot, explain held, free and committed units, trace a return and reconcile actual month-end layers, vouchers and group results. Keep trial writes isolated and obtain independent approvals.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08) · [IP04](../../specification/INVENTORY_PROFILES.md#ip04) · [IP09](../../specification/INVENTORY_PROFILES.md#ip09)

**Remaining work / completion conditions:**

- [ ] Approve the private deployment/take-on plan separately from product acceptance; use the standard commercial build and the qualified scope.
- [ ] Run P1–P10 with multiple roles and devices. Include concurrency, the declared P3 environment, revocation/replacement, restore, alerts, journals/expenses/deposits and period lock.
- [ ] Reconcile ordinary trading plus Transport Route collections, returns/returnables, rebates, contribution and stock close through month-end; obtain written acceptance.

**Specification 1.4 · awaiting verification**

- [ ] Retain four weeks including real month-end and all P1–P10 records. Prove one hour offline POS in the pilot or a separate POS-enabled setup on the same candidate. For a non-POS deployment also run the agreed disconnected draft recovery test there.
- [ ] Reconcile selected collections, returns, rebates, working capital, contribution and stock close with the accountant. Retain dated evidence and written approval separately from cutover.

**Worked checks** · [Q06](../../specification/WORKED_ACCEPTANCE_CASES.md#q06) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] During the existing four-week pilot through month-end, observe order entry, Excel transfer, saved register, multi-window reconciliation, display recovery and authorised output. Record time, errors, assistance, operator and accountant sign-off. Observe the order and stock split during an offline interruption. Recheck stock on reconnect before submission.
- [ ] Record one complete keyboard-only entry and a two-display inquiry during real work. Compare the signed candidate with independent source, stock, journal and output totals at month-end.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT09](../../specification/DESKTOP_WORKFLOWS.md#dt09) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] During the existing four-week pilot through month-end, observe a real distribution run across planner, warehouse, driver, returns receiver, cashier and supervisor. Cover split demand, picking, vehicle checks, dispatch, proof, declared return and signed closure. Use a controlled copy for failure cases.
- [ ] Obtain accountant reconciliation of the manifest, physical movements, credits, empties, handovers, remaining driver balance, card settlement and GL. Trace one controlled late correction without changing original Feedback. Retain P1–P10, the other commercial cases and the direct sale.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Reconciliation](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] During the existing four-week pilot through month-end observe commercial terms and credit, item-free invoice and credit, Customer Rebates agreement through approved adjustment, prior credit, accrual and remaining settlement, pickups, conversion and applicable options. Keep deliberate faults on controlled copies.
- [ ] Obtain independent Finance sign-off on source eligibility, credits, accrual, AP, VAT, cash, AR and the full monthly Finance pack. Record original versus booked contribution, selected loans, unresolved differences, owners and exact signed revisions. Separate observed results from controlled substitutes.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Finance](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#finance) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q11](../../specification/WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Run the same four-week pilot through month-end with three participating legal companies and authorised users. Retain P1–P10 and the signed candidate. Record live evidence separately from controlled exercises and keep company details private.
- [ ] Obtain independent reconciliation of each company's books, cash, tax, stock, contribution and rebate shares. Match trade, transit and settlements. Approve translated statements, eliminations and unsold margin release. Keep unresolved material differences open.

[Qualification](../../specification/MULTI_COMPANY.md#qualification) · [Consolidation](../../specification/MULTI_COMPANY.md#reports) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M4 finance verification · 1.9 · pending**

- [ ] Run P1–P10 over the existing four weeks through a live month-end in three companies. Obtain independent accountant sign-off for each member and group using actual books, control accounts, custody, rebates, inventory, tax, FX and bank statements.
- [ ] Reconcile opening to closing and all group eliminations. Repeat the historical cutoff after subsequent cash. Rehearse year-end and disruptive recovery on controlled copies if needed. Label live and simulated results separately and route discrepancies to [#46](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46).

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC13, FC20, FC28, FC30, FC31, FC34](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Record the signed application inventory and enabled scope in the existing four-week three-company pilot. Observe active rules, UI, rejected actions and reconciled monthly effects with P1–P10 and FC34. Record disabled scope and keep controlled synthetic checks separate from live observations.

[XF02, XF05–XF08, XF12](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Run SW47 with P1–P10, FC34 and signed application checks in the existing three-company pilot. Preserve four full weeks through a real month-end. Obtain local Warehouse sign-off on custody, counts, variances, route, trace and transit, plus independent Finance decisions for each book and the group.
- [ ] Reconcile opening, activity, adjustments, closing, pending work and control accounts on one cutoff. Separate controlled fault exercises from real observations. Missing evidence, unsafe operations or unexplained differences keep the pilot open.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW47–48](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv) · [All stages](../../specification/stock/README.md)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] During the existing signed four-week three-company pilot through actual month-end record the active application inventory, normal role-limited workflows and reconciled effects. Record any inactive application. Keep synthetic design and fault exercises separate from live observations. Retain P1–P10, FC34 and SW47.

[STU14](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Require SP59 over four full weeks across three actual companies through month-end after SP58. Reconcile promises, orders, disputed shares, receipts, interim, GRNI, returns, rebates, contribution and group pairings with P1–P10, FC34, SW47, live SW49 where selected and STU14.
- [ ] Obtain Sales and Purchasing decisions, Warehouse and local Finance reconciliation per company and independent group review. Carry forward only explained, owned timing items. Renew invalidated evidence after changes for SP60.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP59–60](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv) · [All stages](../../specification/trading/README.md)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] MP59 requires four full weeks across three actual companies including a working factory through genuine month-end. Reconcile demand change, reschedule, split completion, held output, outside work, late cost, counts, WIP and member and group books.
- [ ] Retain P1–P10, FC34, SW47, SP59, STU14, HI08 and IE04. Record independent operating and finance decisions. Separate rehearsals and preserve full duration if entry moves.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP59–60](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv) · [All stages](../../specification/production/README.md)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Run FA59 during four actual weeks through month-end with the same three companies, an operating factory and an owner of tangible assets. Reconcile custody, construction, due charges, actual movements, WIP and group elimination. Obtain independent operational and accounting signatures. Separate rehearsals from genuine activity.
- [ ] Retain signed results for FA60. Reforecast if entry, a genuine close or substantive resolution slips. Never shorten the pilot.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA59–60](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv) · [All stages](../../specification/assets/README.md)

**M4 project management and costing verification · 1.17 · pending**

- [ ] Run PJ59 for four actual weeks through real month-end in the same three companies, including an active project operator, an operating factory and an asset owner. Roles may overlap. Trace live time, purchases, billing, earned amounts, payments, forecasts, margins and group balances. Target 30 April.
- [ ] Obtain signed operational and independent financial decisions. Distinguish genuine activity from isolated exercises. Carry exceptions and retest evidence to PJ60. Preserve the two timed migration rehearsals including one on the signed pair.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ59–60](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv) · [All stages](../../specification/projects/README.md)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT59–60](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Run a trading outlet in the same three companies for four real weeks through 30 April month-end. Retain P1–P10 and P3. Reconcile store, inventory, local and group books independently. A separate till drill cannot replace live activity.
- [ ] **RT59 · Live pilot.** Keep four real weeks and three companies through actual month-end. Include an operating retail outlet and tills. Prove P3 and compare real drawer custody, refunds, inventory, bank and obligations. Signed store, inventory, local and group Finance evidence. Clearly separate isolated exceptions and timed import rehearsals from genuine activity.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** Pilot NOT STARTED in available records; use the ledger above for revision and execution limits.

**Verification to close:** Dated real-use log, exports/screenshots, accountant reconciliation, restore/alert evidence and customer sign-off; automated tests never count as pilot evidence.

**Source/test references inspected (presence is not a new test result):**

- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)

</details>

<a id="task-m4-t08"></a>

<details>
<summary><strong>M4-T08 — Outstanding: Resolve pilot findings and requalify changed candidates</strong></summary>

**Issue:** [M4-T08 #46](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46). **Owner area:** Flutter + backend + pilot acceptance. **Dependencies:** M4-T07.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F11, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F26, F27. **Acceptance:** A16, A17, A21, A22, A23, A24, A25, A28, A31, A34, A35, A37, A38, A41. **Screens:** Cross-cutting / candidate gate, SCR-P05, SCR-S04, SCR-O04, SCR-O05, SCR-O06, SCR-A07, SCR-F08, SCR-O02, SCR-A08, SCR-F07, SCR-O09, SCR-A06, SCR-M03, SCR-O11, SCR-O12, SCR-H01, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-A04, SCR-A05, SCR-S01, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Prepare triage for source coverage, mappings, product defects and operator errors. After the pilot repair only authorised scopes, rerun affected periods and downstream balances and renew invalidated approvals.

**M4 verification of Service · 1.22 · pending**

- [ ] Prioritise pilot defects in allocation, equipment, field execution, planning, recovery and release. Correct and requalify every affected M3 and M4 result on the signed pair. A core failure reopens M3.

**Support** · [SV60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Repair pilot findings at their source. Reopen invalidated M3 decisions and repeat affected CRM, stock, attribution, access, recovery and no-effect checks on the corrected pair. Record impact and before/after evidence for every change.

**Support** · [CR60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Classify payroll, privacy and settlement differences by person and component in restricted evidence. Fix and replay affected inputs, dependent periods, interfaces and recovery on the changed pair. Retain the original results and independent approvals. Repeat affected operating evidence.

**Support** · [HP59, HP60](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Classify pilot findings with A–E. Resolve blocking defects by 7 May and rerun affected permission, migration, contract, stock and financial checks on the replacement pair.

[RM24](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** No real pilot findings are available because the pilot has not been run.

**Specification 1.14 · pending verification**

- [ ] Classify pilot findings by native policy, UI, package, deployment mapping or permissions. Requalify all affected periods, claims and reports after correction. Keep private fixes and records outside the product.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Triage pilot defects by posting/stock/settlement, data loss, permissions, recovery and user-blocking severity.
- [ ] Fix root causes, add necessary regressions and repeat affected business/device scenarios on exact revised candidates.
- [ ] Close critical defects with evidence; retain explicit lower-severity release decisions and avoid re-running unchanged full matrices.

**Specification 1.4 · awaiting verification**

- [ ] Link each pilot finding to its affected Q and A cases, data impact, corrective revision and regression evidence. Repeat affected operating and real-user checks. Leave unexplained financial, privacy or recovery differences blocking.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Map each desktop pilot finding to affected DT, Q and A checks. Reproduce on the same display, data volume, role and input path. Retest the fix with the affected users and reconcile any outputs.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Trace each transport pilot defect to its run, role, device, operation and Q13 step. Reproduce with synthetic data. Retest the affected permissions, child effects and reconciliation after fixes on the release pair.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] For every commercial pilot defect reproduce the affected version, balance and source row. Correct through the owning command. Recheck the dependent statements, tax, allocations, inventory and reports on the changed pair. Retain original evidence.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Multi-company 1.8 · awaiting verification**

- [ ] Classify findings by affected company, shared record, pair or group run. Recheck corrections on both sides, with an unaffected company and a fresh single book. Repeat affected pilot and reporting checks against the revised signed candidate.

[Qualification](../../specification/MULTI_COMPANY.md#qualification) · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] Record each financial variance against source, period, amount, owner and build. Preserve the failed comparison. Correct underlying facts through authorised linked events only.
- [ ] Invalidate affected results and rerun their dependent reports, upgrade, member and group checks on the replacement candidate. Obtain reviewer acceptance before resolving the finding.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC34](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] For changes to packages, grants, migrations, client or server, identify invalidated checks and repeat them on the replacement candidate. Reconcile stock, money and isolation across both synthetic profiles and vanilla. Retain original and replacement evidence.

[XF01–XF12](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Map each pilot defect to its affected stock commands, cost layers, screens, reports, policy versions and SW cases. Reopen invalidated M3 or pilot decisions. Reproduce the failure on a controlled copy, retest the changed pair and renew the relevant approvals.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW48](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Identify affected Studio, extension, finance and warehouse results for every code, role, configuration and package change. Re-run affected cases, retain earlier evidence, compare vanilla and both profiles, and require renewed approvals on the corrected pair.

[STU15](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Reproduce pilot exceptions using original facts. Correct through supported reversals or migrations, rerun affected SP checks and downstream finance, stock, extension and Studio cases. Renew affected company and group approvals and retain before and after evidence.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP59–60](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] For each pilot finding map affected proposals, operations, receipts, lots and books. Repeat the affected MP, stock, finance, trading and recovery checks on the revised pair and renew decisions.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP59–60](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] For each asset pilot difference identify the affected books, dates, components, schedules, claims and linked documents. Fix and replay all affected tests on the corrected pair. Reconcile original and corrected results and obtain renewed decisions before final review.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA59–60](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] Classify PJ59 findings by impact and owner. Correct cost, assignment, billing, recovery and migration defects against the original evidence. Repeat every affected decision on the release pair for PJ60. Keep unresolved material differences visible and block release.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ59–60](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT59–60](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Triage real retail findings and rerun affected receipt, cash, stock, liability, settlement and migration paths on the corrected pair. Retain failures, decisions and approval dates.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** No pilot defect/retest evidence yet; use the ledger above for revision and execution limits.

**Verification to close:** Issue-to-fix-to-regression-to-pilot retest links; final accounting and recovery reconciliation remains valid for the release.

**Source/test references inspected (presence is not a new test result):**

- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)

</details>

<a id="task-m4-t09"></a>

<details>
<summary><strong>M4-T09 — Partial: Prepare signed native releases, distribution and upgrade support</strong></summary>

**Issue:** [M4-T09 #47](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47). **Owner area:** Flutter release + backend compatibility. **Dependencies:** M3-T34 M4-T08.

**Requirements:** F02, F04, F05, F06, F07, F08, F14, F15, F16, F19, F20, F21, F22, F25, F26, F27. **Acceptance:** A21, A24, A25, A28, A31, A34, A36, A37, A38. **Screens:** SCR-A06, SCR-A07, SCR-F08, SCR-A08, SCR-O09, SCR-O11, SCR-O12, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-A04, SCR-A05, SCR-S01, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Define upgrade tests with pending imports, open orders, work in progress and unposted charges. Retest the exact signed release and verify the second rehearsal identifies that same build.

**M4 verification of Service · 1.22 · pending**

- [ ] Prove signed native upgrade and rollback with pending evidence, in-flight jobs, entitlement balances, issuer history and scheduled work intact. Record exact package, backend pin and compatible schema for both timed rehearsals.

**Support** · [SV60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Prove signed native upgrade and rollback on populated histories. Preserve aliases, suppression, current grants, customer commitments, offline drafts and provider evidence. Verify pairing and repeat the final timed isolated migration with zero new outreach.

**Support** · [CR60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Verify signed native upgrade and rollback against the exact Rust pin and schema. Preserve protected pay, cumulative rights, unsettled obligations and immutable statements. Keep restored sends paused and link the signed pair to both rehearsals.

**Support** · [HP60](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Verify signed packages, declared client and protocol versions, upgrade, rollback and an isolated restore by 11 May. Check grants, historical references and uncertain operations after upgrade.

[RM24](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Native project identities and manual selected-platform build workflows exist. Signed release/installation/upgrade acceptance for the declared Team platforms is not recorded.

**Specification 1.14 · pending verification**

- [ ] Inspect signed binaries, samples, fixtures, documentation and upgrade bundles for origin and rights. Exclude source readers, mappings, customer material and restricted assets. Match hashes with the final rehearsal.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Build/sign every platform actually claimed, verify clean install and supported upgrades with the qualified backend pairing.
- [ ] Retain accepted binaries/evidence beyond temporary CI artifact expiry and document distribution, rollback and supported versions.
- [ ] Prove safe update/restore and data preservation on representative devices; store publication is a separate authorised action.

**Specification 1.4 · awaiting verification**

- [ ] Verify signed packages and upgrade/rollback on every claimed platform. Exercise a queued draft, unsupported command version, offline status and resumed operation without loss or duplicate posting. Retain exact client and server identities.

**Worked checks** · [Q08](../../specification/WORKED_ACCEPTANCE_CASES.md#q08) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Exercise fresh install, signed upgrade and rollback on each claimed desktop OS. Include private layout migration, dirty tabs, mixed-DPI window restoration and accessibility. Confirm native extension support and licence obligations.

**Desktop checks** · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Verify signed desktop and handheld upgrades with open work, pending evidence and legacy Completed routes. Check old-client behaviour, rollback and outbox recovery without fabricating closure or posting again.

[Server controls](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#authority) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Rehearse native client and server upgrade with a pending rebate run, earlier terms, invoice originals and unsettled free-text credits. Reject unsupported writes. Restore or resume without changing owners, losing history or replaying settled work.

[Server controls](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#authority) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**Multi-company 1.8 · awaiting verification**

- [ ] Qualify signed upgrades and rollback with existing single-company and multi-company stores, supported backend versions, credentials, drafts, outstanding pairs and report history. Block writes when a required scope cannot be carried.

[Migration and recovery](../../specification/MULTI_COMPANY.md#migration) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17)

**M4 finance verification · 1.9 · pending**

- [ ] Qualify signed packages, distribution, upgrade and rollback on each claimed target. Preserve exact values, historical open items, pending commands and issued statements.
- [ ] Compare before and after vouchers and controls on the final pair, including interrupted upgrade and restoration. Record platform, revisions and policy versions.

[Opening and close](../../specification/CORE_FINANCE.md#close) · [FC27, FC31, FC33, FC34](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [FC31 worked month](../../specification/WORKED_ACCEPTANCE_CASES.md#finance-month)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Verify signed client, host and package compatibility, inventory and hashes. Exercise clean install, upgrade, incompatible native component and recovery. Keep private distributions separate and record the precise supported combinations.

[XF01, XF07, XF10, XF11](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Install, upgrade and roll back signed native packages against the supported pin. Check warehouse drafts, queued scans, proofs, identity, decimal values and pending adjustments survive without a second goods or GL event.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) · [SW48](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Verify the signed Studio distribution and upgrade, compatible Rust package versions, registered native components and client restrictions. Confirm metadata-only publication needs no new binary and incompatible native changes cannot activate silently.

[STU15](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Verify signed native Flutter packages against the approved server, protocol, schema and extensions. Upgrade with open commercial commitments and queued responses. Recover to the supported pair and rerun affected acceptance without duplicate effects.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP60](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Verify signed native install and upgrade with a pending partial, suspended order, prior approvals and queued work. Reconnect safely and reconcile the single original receipt.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP60](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Install the signed native packages with the approved backend and schema. Upgrade a register with pending charges and unsent custody observations. Verify safe rollback and recovery, receipt identity, package inventory and exclusion of restricted migration material.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA60](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ60 install signed native packages and upgrade open jobs with reservations, partial invoices, time drafts and pending work. Verify identity, permissions, balances, continued operation and rollback without losing later writes. Supply the signed pair for the timed rehearsal.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ60](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT60](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Upgrade and roll back signed packages with held work, pending offline receipts, payment references and value liabilities. Prove compatibility and continued identity without a second issue.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Exact-SHA signed artifacts, installation/upgrade/rollback and device results for supported platforms; static identity checks alone do not pass.

**Source/test references inspected (presence is not a new test result):**

- [.github/workflows/release-build.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/release-build.yml)
- [tool/check_edition.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_edition.py)
- [docs/team/TEAM_PROTOCOL_CONTRACT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_PROTOCOL_CONTRACT.md)

</details>

<a id="task-m4-t10"></a>

<details>
<summary><strong>M4-T10 — Partial: Complete commercial scope, user guidance and support readiness</strong></summary>

**Issue:** [M4-T10 #48](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48). **Owner area:** Product owner + release/support. **Dependencies:** M4-T04 M4-T07 M4-T09.

**Requirements:** F02, F04, F05, F06, F07, F08, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F24, F26, F27. **Acceptance:** A01, A21, A22, A23, A24, A25, A28, A31, A35, A38, A41. **Screens:** SCR-A07, SCR-P05, SCR-S06, SCR-F08, SCR-A08, SCR-O09, SCR-A06, SCR-O11, SCR-O12, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-A04, SCR-A05, SCR-S01, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Draft operator guidance for paused batches, held records, safe retries, protected history and escalation. Verify support can diagnose a failed run using sanitised evidence and report only measured capability.

**M4 verification of Service · 1.22 · pending**

- [ ] Publish operator and support guidance for activation, escalation, offline recovery, mixed billing, safe deferral and release. Train desk, dispatch, technician, planner and support staff. Record ownership, exclusions beyond F22 and support readiness.

**Support** · [SV60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence)

**M4 verification of CRM · 1.21 · pending**

- [ ] Deliver sales and support guidance for account review, duplicate and ambiguous identities, complaint escalation, carrier issues, grant changes, held messages and uncertain handover recovery. Rehearse escalation with sanitised examples and document the support owner.

**Support** · [CR60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence)

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Publish only qualified years, sectors, employment types, bank and filing formats and provider modes. Provide private employee guidance, rule-update procedures, escalation owners and runbooks for pay exceptions, failed transfers, filing amendments and disclosure incidents.

**Support** · [HP60](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence)

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Publish operator and developer guidance for setup, scopes, version changes, safe queries, retries, revocation, service shutdown and incident recovery by 13 May. Rehearse support with redacted evidence.

[RM24](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** Functional specifications and operations/policy templates exist. Team-specific approved commercial terms, supported-feature claims, user guidance and support acceptance are not recorded.

**Specification 1.14 · pending verification**

- [ ] Publish original profile, import, support and recovery guidance. Include grouping, release, late-cost exceptions, capability limits and measured service budgets. Demonstrate redacted support on a fresh installation.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Publish the actually qualified feature/platform/integration scope, known limitations and support/incident procedures.
- [ ] Complete operator/accountant onboarding guides, training and administrative recovery documentation.
- [ ] Record owner-approved licensing, privacy/data handling, recovery objectives and service commitments; do not claim country certification or unqualified optional features.

**Specification 1.4 · awaiting verification**

- [ ] Publish only qualified modes and migration routes. Explain direct versus related transactions, missing history, restricted access, cutoff dates, forecast versus cash, recovery exposure and support steps. State company activation and specialist POS boundaries and keep dedicated Solo work deferred.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q02](../../specification/WORKED_ACCEPTANCE_CASES.md#q02) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Publish supported OS and scaling limits, keyboard reference, Excel conventions, print scope, layout reset and lost-window recovery. Verify guidance with operators. State any unqualified limitations.

**Desktop checks** · [DT03](../../specification/DESKTOP_WORKFLOWS.md#dt03) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT05](../../specification/DESKTOP_WORKFLOWS.md#dt05) · [DT06](../../specification/DESKTOP_WORKFLOWS.md#dt06) · [DT08](../../specification/DESKTOP_WORKFLOWS.md#dt08) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [DT12](../../specification/DESKTOP_WORKFLOWS.md#dt12) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Publish role-specific guidance for Load Planning Hub, Picking Hub, Verify Loading, driver capture, Route Reconciliation Hub, cash sessions, safe retry, exceptions and late events. Explain direct delivery, supported policies, offline limits and support escalation.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Publish role guidance for Customer Rebates, held claims, previous credits, recovery, item-free billing, pricing, credit releases and document retrieval. Explain enabled options, supported legacy obligations and escalation for incompatible terms. Keep private mappings out of product guides.

[Scope](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#decision) · [Q03](../../specification/WORKED_ACCEPTANCE_CASES.md#q03) · [Q14](../../specification/WORKED_ACCEPTANCE_CASES.md#q14) · [Q16](../../specification/WORKED_ACCEPTANCE_CASES.md#q16) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace)

**Multi-company 1.8 · awaiting verification**

- [ ] Publish generic setup and operating guidance for a single company and a group. Cover local and shared masters, access, trading, month-end, exceptions and recovery. Keep installation details private and distinguish group reporting from centralised cash settlement.

[Company model](../../specification/MULTI_COMPANY.md#scope) · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18) · [Flutter workspaces](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#company-workspace)

**M4 finance verification · 1.9 · pending**

- [ ] Document the actual supported finance workflows, roles, accountant close and reopen, exceptions, statement reproduction, recovery and private support evidence. Verify user guidance against the signed build.
- [ ] Disclose conditional modules and jurisdiction limits. A disabled feature, pilot result or generic tax fixture cannot establish statutory certification or customer cutover approval.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC32, FC34](../../specification/finance/FINANCE_ACCEPTANCE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Provide developer, administrator and support instructions for package creation, signing, enablement, permissions, compatibility, upgrade, disable, diagnostics, recovery and export. Demonstrate support triage with redacted data and distinguish metadata changes from compiled functionality.

[XF03, XF07, XF10](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Provide role guides for receiving, lot recall, shortage, count, transfer discrepancy, authorised return, route handover and stock close. Document safe retries, escalation, unsupported options and the support evidence needed to trace a single unit without exposing cost.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW48](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Deliver the developer and administrator guides, trusted VS Code setup and fallback, local test instructions, role-specific help, recovery and redacted support procedures. Confirm staff can complete normal workflows without access to Studio.

[STU15](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Publish role guidance for price explanation, holds, partial billing, unbilled receipts, duplicate supplier documents, disputed payment, credit and support recovery. Demonstrate redacted diagnostics and handover from a failed action to a named owner.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP60](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] Publish scoped planner, supervisor, operator, inspector and accountant guidance, supported devices, offline limits, recovery, escalation and close procedures. Distinguish mandatory factory capability from per-site activation.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP60](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] Document standard scope and activation, company policy choices, purchase, tag checks, scheduled work, discrepancy handling, close, upgrade, recovery and escalation. Train operators and Finance. Identify limits and support ownership without excluding any mandatory route.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA60](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ60 publish operator and support guidance for activation, tasks, rate privacy, budget exceptions, proposals, corrections, recognition, reports, close and recovery. Train an operator to resolve a lost reply and locate the original invoice. State tested boundaries and escalation owners.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ60](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT60](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Publish tested payment and hardware combinations, training and support instructions for terminal uncertainty, reprint, shortages, close, recovery and rollout. Distinguish company activation and local certification from product scope.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** E05; commercial approval NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Review guidance against the final executable and pilot experience; commercial/owner decisions require recorded approval, not automated tests.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/USER_FUNCTIONAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md)
- [docs/release/policies/COMMERCIAL_POLICY_CHECKLIST.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/policies/COMMERCIAL_POLICY_CHECKLIST.md)
- [docs/OPERATIONS.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/OPERATIONS.md)

</details>

<a id="task-m4-t11"></a>

<details>
<summary><strong>M4-T11 — Outstanding: Verify customer support, field service, maintenance, CRM, HR, payroll, retail, project, factory, asset, trading, financial, warehouse, Studio and extension evidence for final Team 1.0 approval</strong></summary>

**Issue:** [M4-T11 #49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49). **Owner area:** Product owner + Flutter + backend release. **Dependencies:** All enabled M4 tasks; accepted M3.

**Requirements:** F02, F03, F04, F05, F06, F07, F08, F11, F12, F13, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23, F25, F26, F27. **Acceptance:** A11, A13, A16, A17, A19, A20, A21, A22, A23, A24, A25, A28, A30, A31, A34, A35, A36, A37, A38, A41, A42, A43. **Screens:** Cross-cutting / candidate gate, SCR-P05, SCR-S07, SCR-A07, SCR-F08, SCR-A08, SCR-O09, SCR-A06, SCR-O11, SCR-O12, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-A04, SCR-A05, SCR-S01, SCR-S02, SCR-O10.

**[Migration priority · preparation by 25 Feb 2027](#migration-evidence)**

- [ ] Publish the release decision checklist and record unproved conditions. Require live pilot approval, two timed isolated rehearsals, signed build, verified fallback margin, support and distribution review on 14 May. Keep 17 May conditional.

**M4 verification of Service · 1.22 · pending**

- [ ] Require SV58–60 after accepted SV01–57 and SE01–24. Verify operating and privacy approvals, April close, corrective reruns, both timed isolated cutovers, upgrade, rollback, HI08 and IE04 on the signed pair. Hold the 14 May decision and 17 May availability for any unresolved gate.

**Lead** · [SV60](../../specification/service/SERVICE_ACCEPTANCE.csv) · [F22 · J19](../../specification/CORE_SERVICE.md#gates) · [Evidence](#service-evidence) · [SE01–24](../../specification/service/SERVICE_EFFECTS.csv) · [Findings](../../specification/service/SERVICE_FINDINGS.csv)

Record the exact pair, configured pin, profile and grants, independent expectations, actual results, reviewer and sanitised run references. Keep private customer, site and workforce data out of GitHub.

**M4 verification of CRM · 1.21 · pending**

- [ ] Require accepted CR01–57 and CE01–20, CR58–60, resolved findings, reconciled pilot, signed upgrade and rollback, support, IE04 and HI08. Require two timed isolated rehearsals including the final pair and a current privacy decision. Hold 14 May approval and 17 May availability for any unresolved scope, discrepancy or control.

**Lead** · [CR60](../../specification/crm/CRM_ACCEPTANCE.csv) · [F04 · CRM](../../specification/CORE_CRM.md#gates) · [Evidence](#crm-evidence) · [CE01–20](../../specification/crm/CRM_EFFECTS.csv) · [Outcomes](../../specification/crm/CRM_COVERAGE.csv)

Origin · 2 January 2027 product decision and [CRM review](../../specification/crm/CRM_FINDINGS.csv). Record independent expectations, actual candidate revisions and policy, reviewer and sanitised result. No identifiable contact data in GitHub.

**M4 verification of HR and payroll · 1.20 · pending**

- [ ] Withhold Team 1.0 until HP58–60 pass. Require the exact signed pair, fixed and retested issues, two pay cycles and close, both timed isolated migration rehearsals, signed upgrade, support readiness and independent HR, payroll, accounting and release decisions. Keep employer cutover separate and reforecast gaps.

**Lead** · [HP60](../../specification/hr/HR_ACCEPTANCE.csv) · [F27 and G19](../../specification/CORE_HR_AND_PAYROLL.md#gates) · [Evidence](#hr-evidence) · [HV01–32](../../specification/hr/HR_POSTING.csv)

Origin · 2 January 2027 product decision and [review findings](../../specification/hr/HR_FINDINGS.csv). Record independent expectations, reviewer, rule version, exact build pair and sanitised result. No payroll data in GitHub.

**M4 verification of the mandatory M3 REST API and MCP server · 1.19 · pending**

- [ ] Require accepted RM01–RM23 and complete RM24 with both timed rehearsals and the signed pair. Record the 14 May decision. Keep 17 May 2027 conditional on every release gate and reforecast missing evidence.

[RM24](../../specification/integrations/REST_MCP_ACCEPTANCE.csv) · [Contract](../../specification/REST_AND_MCP.md#gates) · [Evidence](#rest-mcp-evidence)

**What exists:** The GA gate is documented. No accepted Team 1.0 candidate or final pilot/release sign-off is recorded.

**Specification 1.14 · pending verification**

- [ ] Require provenance and distribution decisions, actual pilot sign-off, two timed isolated rehearsals and a verified recovery margin on the final pair. Record the 14 May decision for the conditional 17 May 2027 target. Preserve a separate private handover decision.

[IE04](../../specification/INDEPENDENT_ENGINEERING.md#checks) · [HI08](../../specification/HISTORICAL_IMPORT.md#hi08)

**Remaining work / completion conditions:**

- [ ] Record final exact client/backend/pin/platform revisions and all declared scope dispositions; retain valid unchanged evidence.
- [ ] Run the one coordinated manual M4 candidate validation round and any justified changed/failing checks, without duplicate unit or deferred Solo runs.
- [ ] Close required pilot, security, accounting, recovery, migration and packaging gates and record product-owner sign-off separately from customer cutover approval.

**Specification 1.4 · awaiting verification**

- [ ] Require accepted M3, versioned profile, resolved blockers, signed packages, P1–P10, accountant reconciliation, recovery evidence and final owner approval on the release pair. Coordinate the manual M4 round and revalidate changed evidence only where affected. No automatic CI or implicit customer cutover.

**Worked checks** · [Q01](../../specification/WORKED_ACCEPTANCE_CASES.md#q01) · [Q07](../../specification/WORKED_ACCEPTANCE_CASES.md#q07) · [Q17](../../specification/WORKED_ACCEPTANCE_CASES.md#q17) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Desktop 1.5 · awaiting verification**

- [ ] Require the signed release pair, mapped DT01–DT14 evidence, resolved desktop blockers and real month-end reconciliation. Preserve P1–P10, recovery, security and final product approval.

**Desktop checks** · [DT01](../../specification/DESKTOP_WORKFLOWS.md#dt01) · [DT02](../../specification/DESKTOP_WORKFLOWS.md#dt02) · [DT04](../../specification/DESKTOP_WORKFLOWS.md#dt04) · [DT07](../../specification/DESKTOP_WORKFLOWS.md#dt07) · [DT10](../../specification/DESKTOP_WORKFLOWS.md#dt10) · [DT11](../../specification/DESKTOP_WORKFLOWS.md#dt11) · [DT14](../../specification/DESKTOP_WORKFLOWS.md#dt14) · [Proposed views](../../specification/screens/desktop/README.md)

**Transport 1.6 · awaiting verification**

- [ ] Require the approved Insight route workflow on the signed distribution pair, Q13 and A41 evidence, successful restore, month-end reconciliation, resolved blockers and operator, supervisor and accountant approval. Keep the existing P1–P10, release and product-owner gates.

[Qualification](../../specification/TRANSPORT_PROCESS_AND_ROUTES.md#qualification) · [Q13](../../specification/WORKED_ACCEPTANCE_CASES.md#q13) · [Hub screens](../../specification/USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace)

**Insight 1.7 · awaiting verification**

- [ ] Require approval of the exact paired release, Customer Rebates, free-text billing, selected options and reconciled monthly Finance pack. Record exclusions and unresolved blockers. Reuse valid evidence under manual candidate CI and keep customer cutover approval separate.

[Qualification](../../specification/INSIGHT_BUSINESS_WORKFLOWS.md#qualification) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**Multi-company 1.8 · awaiting verification**

- [ ] Require independent signed three-company month-end and group reconciliation, closed material findings and verified single-company continuity on the release pair. Preserve the two milestones, manual CI budget and separate site cutover decision.

[Qualification](../../specification/MULTI_COMPANY.md#qualification) · [Q15](../../specification/WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](../../specification/WORKED_ACCEPTANCE_CASES.md#q18)

**M4 finance verification · 1.9 · pending**

- [ ] Require the signed M3 financial completion record, M4 operational proofs, independent member and group sign-off, resolved pilot discrepancies and current release pairing. Check prior evidence remains applicable after every change.
- [ ] Withhold Team 1.0 approval for any missing required evidence or unexplained difference. Keep the pilot, commercial release and each private migration or cutover decision separate.

[Acceptance rule](../../specification/CORE_FINANCE.md#gates) · [FC34](../../specification/finance/FINANCE_ACCEPTANCE.csv) · [136 reference outcomes](../../specification/finance/FINANCE_COVERAGE.csv)

**M4 verification of M3 Rust and Flutter extensions · 1.10 · pending**

- [ ] Require both M3 framework decisions and financial sign-off, the signed package inventory, pilot observations, recovery, security, affected rechecks and independent reconciliations. Block release on unresolved extension failures or missing evidence. Record product release separately from customer cutover.

[XF01–XF12](../../specification/EXTENSION_FRAMEWORK.md#acceptance) · [Decision and evidence](#extension-evidence)

**M4 stock and warehouse verification · 1.11 · pending**

- [ ] Require valid M3 SW46, finance and extension decisions, SW47 with full month-end reconciliations, then SW48 on the signed pair. Check stock controls, renewed affected tests, migration continuity, native upgrades, support and independent approvals. No unresolved mandatory stock or finance blocker may pass release.

[Stock contract](../../specification/CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) · [SW48](../../specification/stock/STOCK_ACCEPTANCE.csv) · [Decision and evidence](#stock-evidence) · [115 outcomes](../../specification/stock/STOCK_COVERAGE.csv) · [All stages](../../specification/stock/README.md)

**M4 verification of Atlas Studio · 1.12 · pending**

- [ ] Require preserved STU01–STU12 approvals, signed configuration, access and recovery verification, observed pilot scope, supported upgrades, affected retests and STU13–STU15 sign-off. Retain XF, P1–P10, FC34, SW47–SW48, Warehouse and Finance approvals. Record the decision by 14 May against the conditional 17 May 2027 target. Product approval cannot authorise a customer cutover.

[STU13–STU15](../../specification/ATLAS_STUDIO.md#acceptance) · [Design references](../../specification/ATLAS_STUDIO.md#design) · [Decision and evidence](#studio-evidence)

**M4 sales and purchasing verification · 1.13 · pending**

- [ ] Verify approved SP01–57 and completed SP58–60 on the signed pair, with renewed evidence after changes. Require Sales, Purchasing, Warehouse, local and group Finance decisions, SW48, STU15, support and existing release checks. Missing core evidence, unsafe recovery or an unexplained difference blocks Team 1.0.

[Trading contract](../../specification/CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP60](../../specification/trading/TRADING_ACCEPTANCE.csv) · [Decision and evidence](#trading-evidence) · [145 outcomes](../../specification/trading/TRADING_COVERAGE.csv) · [All stages](../../specification/trading/README.md)

**M4 manufacturing and production planning verification · 1.15 · pending**

- [ ] MP60 requires approved M3 evidence plus MP58–59, real factory month-end, signed upgrades, support and renewed decisions for every affected change. Review by 14 May. Keep 17 May 2027 conditional and deployment approval separate.

[Manufacturing contract](../../specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-24) · [MP60](../../specification/production/PRODUCTION_ACCEPTANCE.csv) · [Decision and evidence](#production-evidence) · [80 outcomes](../../specification/production/PRODUCTION_COVERAGE.csv) · [Posting decisions](../../specification/production/PRODUCTION_POSTING.csv) · [All stages](../../specification/production/README.md)

**M4 fixed asset management verification · 1.16 · pending**

- [ ] By 14 May verify FA01–60, AV01–28, all finding decisions, independent approvals, four live weeks and month-end, retests, support and signed candidate identity. Keep 17 May 2027 conditional. Reforecast any unresolved mandatory item. Preserve separate deployment approval.

[Fixed asset contract](../../specification/CORE_FIXED_ASSETS.md#fa-section-22) · [FA60](../../specification/assets/ASSET_ACCEPTANCE.csv) · [Decision and evidence](#asset-evidence) · [28 findings](../../specification/assets/ASSET_FINDINGS.csv) · [Posting decisions](../../specification/assets/ASSET_POSTING.csv) · [All stages](../../specification/assets/README.md)

**M4 project management and costing verification · 1.17 · pending**

- [ ] For PJ60 review accepted M3 project evidence, PJ58 services, PJ59 signed month-end, two timed isolated rehearsals including the signed pair, upgraded jobs, support and repeated approvals. Resolve all required findings and verify the exact release versions.
- [ ] Review 14 May for conditional Team 1.0 readiness on 17 May 2027. Reforecast outstanding blockers without shortening the pilot. Record deployment as a separate decision. Preserve native Flutter, five workstreams and minimal manual CI.

[Project contract](../../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-22) · [PJ60](../../specification/projects/PROJECT_ACCEPTANCE.csv) · [Decision and evidence](#project-evidence) · [28 findings](../../specification/projects/PROJECT_FINDINGS.csv) · [Posting decisions](../../specification/projects/PROJECT_POSTING.csv) · [All stages](../../specification/projects/README.md)

**M4 POS and retail verification · 1.18 · pending**

[Retail contract](../../specification/CORE_POS_AND_RETAIL.md#gates) · [RT60](../../specification/retail/RETAIL_ACCEPTANCE.csv) · [Evidence](#retail-evidence) · [Command rules](../../specification/retail/RETAIL_COMMANDS.md#commands) · [Owners](../../specification/retail/RETAIL_WORKSTREAMS.csv) · [R01, R28](../../specification/retail/RETAIL_FINDINGS.csv)

- [ ] Require accepted M3 retail and RT58–60 alongside earlier gates. Verify resolved findings, signed upgrade, support, HI08 timed isolated rehearsals including the signed pair and IE04. Record the 14 May decision. Reforecast any gap before conditional 17 May release.
- [ ] **RT60 · Release decision.** Resolve material findings. Upgrade on signed builds with open tenders, offline receipts and value liabilities. Prove support, two isolated timed rehearsals including signed pair, installation and rollback. Recheck all affected evidence. Record tested hardware, declared restrictions and jurisdiction boundaries. Reforecast outstanding gaps at 14 May review. Separate rollout approval from release.
- [ ] Record the assigned results and exceptions on the exact pair, with scoped evidence and dated review. Retain M3 proof and repeat affected checks on the signed pair.

**Actual evidence:** Final GA acceptance NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Complete signed release evidence and accepted real-business reconciliation; neither a green CI badge nor closed task count alone authorises GA.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)
- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)

</details>

## Screen ownership

All 80 Team screen families have owning tasks. These links do not mark a whole screen implemented. T29 supplies the common visual/usability obligations alongside each business owner. The 10 Solo families stay deferred under their existing programme.

| Screen | User outcome | Owning tasks | Scope |
| --- | --- | --- | --- |
| SCR-C01 | Sign in and choose business | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-C02 | Team home and work queues | [M3-T02](#task-m3-t02), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-C03 | Search, lists and saved views | [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T23](#task-m3-t23), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35) | Core |
| SCR-C04 | Document detail and linked history | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-C05 | Approvals, alerts and work inbox | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-C06 | Attachments, output and operation status | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06) | Core |
| SCR-S01 | Customers and contacts | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-S02 | CRM pipeline and activities | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-S03 | Quotation and pricing review | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T14](#task-m3-t14), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07) | Core |
| SCR-S04 | Sales order and mixed exchange | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-S05 | Prices, discounts and sales agreements | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T14](#task-m3-t14), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-S06 | Credit control and fulfilment/billing queue | [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T17](#task-m3-t17), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T10](#task-m4-t10) | Core |
| SCR-S07 | Customer invoice, cash sale and credit | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T02](#task-m4-t02), [M4-T11](#task-m4-t11) | Core |
| SCR-S08 | Customer account, recurring billing and collections | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07) | Core |
| SCR-P01 | Suppliers and purchasing defaults | [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T11](#task-m3-t11), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M4-T06](#task-m4-t06) | Core |
| SCR-P02 | Requests, RFQs and supplier comparison | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M4-T01](#task-m4-t01) | Core |
| SCR-P03 | Purchase order | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T21](#task-m3-t21), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07) | Core |
| SCR-P04 | Goods receipt and service acceptance | [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T21](#task-m3-t21), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Core |
| SCR-P05 | Supplier bill and receipt matching | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T02](#task-m4-t02), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-P06 | Supplier return, credit and landed costs | [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Core |
| SCR-M01 | Money received and payments | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03) | Core |
| SCR-M02 | Match payments, credits and advances | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35) | Core |
| SCR-M03 | Bank import and reconciliation | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T02](#task-m4-t02), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-M04 | Payment runs, deposits and cash transfers | [M3-T13](#task-m3-t13) | Core |
| SCR-W01 | Items, variants and units | [M3-T09](#task-m3-t09), [M3-T14](#task-m3-t14), [M3-T16](#task-m3-t16), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34) | Core |
| SCR-W02 | Warehouses, locations and inventory dimensions | [M3-T09](#task-m3-t09), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-W03 | Availability and reservations | [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-W04 | Picking, putaway and warehouse tasks | [M3-T11](#task-m3-t11), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-W05 | Delivery and dispatch | [M3-T10](#task-m3-t10), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-W06 | Returns, exchanges and disposition | [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T14](#task-m3-t14), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Core |
| SCR-W07 | Stock movement and transfer | [M3-T11](#task-m3-t11), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-W08 | Stock count and reconciliation | [M3-T07](#task-m3-t07), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-W09 | Convert stock and repack | [M3-T16](#task-m3-t16), [M3-T19](#task-m3-t19), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30) | Core |
| SCR-W10 | Batch, serial, quality hold and traceability | [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35) | Core |
| SCR-W11 | Stock ledger | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07) | Core |
| SCR-W12 | Movement cost and landed-cost history | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T26](#task-m3-t26), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-W13 | Cost close, adjustments and write-downs | [M3-T12](#task-m3-t12), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-D01 | Load Planning Hub | [M3-T11](#task-m3-t11), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Priority |
| SCR-D02 | Driver route and stop | [M3-T25](#task-m3-t25) | Priority |
| SCR-D03 | Route Reconciliation Hub | [M3-T05](#task-m3-t05), [M3-T10](#task-m3-t10), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T30](#task-m3-t30) | Priority |
| SCR-D04 | Returnable containers and charges | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Priority |
| SCR-R01 | Customer Rebates · Agreements | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T27](#task-m3-t27), [M3-T30](#task-m3-t30) | Priority |
| SCR-R02 | Customer Rebates · Claims and period review | [M3-T27](#task-m3-t27) | Priority |
| SCR-R03 | Customer Rebates · Settlement runs | [M3-T27](#task-m3-t27) | Priority |
| SCR-F01 | Finance workspace and period checklist | [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) | Core |
| SCR-F02 | Accounts, dimensions and books | [M3-T05](#task-m3-t05), [M3-T15](#task-m3-t15) | Core |
| SCR-F03 | Posting profiles and accounting preview | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T20](#task-m3-t20), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35) | Core |
| SCR-F04 | Journals, vouchers and allocations | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-F05 | Generic tax setup and review | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35) | Core |
| SCR-F06 | Exchange rates and revaluation | [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15) | Core |
| SCR-F07 | Period lock and financial year end | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-F08 | Reports, statements and contribution | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-O01 | Budgets and commitments | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32) | Core |
| SCR-O02 | Assets, depreciation and disposal | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-O03 | BOMs, routings and production resources | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35) | Factory |
| SCR-O04 | Demand, MRP and production planning | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Factory |
| SCR-O05 | Work orders and WIP | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Factory |
| SCR-O06 | Operator job and output tablet | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Factory |
| SCR-O07 | Subcontract processing and custody | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35) | Factory |
| SCR-O08 | Quality inspections and nonconformance | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35) | Factory |
| SCR-O09 | Projects, tasks, time and service billing | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-O10 | Support, warranty and maintenance | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-O11 | POS sale, return and tenders | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-O12 | POS shift and cash-up | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-A01 | Users, roles, devices and approvals | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T15](#task-m3-t15), [M3-T19](#task-m3-t19), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06) | Core |
| SCR-A02 | Atlas Studio — Forms, fields and workflow designer | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-A03 | Print formats, reports and workspace configuration | [M3-T07](#task-m3-t07), [M3-T10](#task-m3-t10), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M4-T01](#task-m4-t01) | Core |
| SCR-A04 | Business setup, opening and history import | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-A05 | Integrations and durable job queues | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-A06 | Backup, restore and upgrade | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-A07 | Audit, diagnostics and data health | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-A08 | Module and commercial profile selection | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T09](#task-m3-t09), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-H01 | People and employment | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-H02 | Pay terms and declarations | [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36) | Core |
| SCR-H03 | Time, rosters and leave | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T22](#task-m3-t22), [M3-T25](#task-m3-t25), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08) | Core |
| SCR-H04 | Pay run review | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-H05 | Payroll payments | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-H06 | Payroll adoption | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T14](#task-m3-t14), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-H07 | Payroll close and reports | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) | Core |
| SCR-H08 | My employment | [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06) | Core |

## Requirement and acceptance coverage

| Requirement | Owning tasks |
| --- | --- |
| F01 | [M3-T01](#task-m3-t01), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T08](#task-m3-t08), [M3-T32](#task-m3-t32) |
| F02 | [M3-T01](#task-m3-t01), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F03 | [M3-T02](#task-m3-t02), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T23](#task-m3-t23), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F04 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F05 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F06 | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F07 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T21](#task-m3-t21), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F08 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T02](#task-m4-t02), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F09 | [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M4-T02](#task-m4-t02), [M4-T07](#task-m4-t07) |
| F10 | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T14](#task-m3-t14), [M3-T24](#task-m3-t24) |
| F11 | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F12 | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F13 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F14 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F15 | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F16 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F17 | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T17](#task-m3-t17), [M3-T24](#task-m3-t24), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F18 | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F19 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F20 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F21 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F22 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F23 | [M3-T02](#task-m3-t02), [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F24 | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M3-T34](#task-m3-t34), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T10](#task-m4-t10) |
| F25 | [M3-T04](#task-m3-t04), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| F26 | [M3-T01](#task-m3-t01), [M3-T03](#task-m3-t03), [M3-T06](#task-m3-t06), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F27 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F28 | [M3-T04](#task-m3-t04), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T07](#task-m4-t07) |

All A01-A43 acceptance cases have task references except A39, which remains explicitly deferred Solo owner/offline acceptance. Relevant shared Solo integrity regressions remain required through T01/T33/T35. Existing ACC-01-ACC-09, N1-N5 and C01-C10 financial fixtures remain referenced by the owning stock/accounting tasks; none is newly marked executed here.

| Acceptance | Owning tasks |
| --- | --- |
| A01 | [M3-T01](#task-m3-t01), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M4-T10](#task-m4-t10) |
| A02 | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T35](#task-m3-t35) |
| A03 | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T14](#task-m3-t14), [M3-T35](#task-m3-t35) |
| A04 | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T17](#task-m3-t17), [M3-T35](#task-m3-t35) |
| A05 | [M3-T06](#task-m3-t06), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T21](#task-m3-t21), [M3-T23](#task-m3-t23), [M3-T25](#task-m3-t25), [M3-T35](#task-m3-t35) |
| A06 | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T13](#task-m3-t13), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T35](#task-m3-t35) |
| A07 | [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20) |
| A08 | [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27) |
| A09 | [M3-T06](#task-m3-t06), [M3-T09](#task-m3-t09), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07) |
| A10 | [M3-T07](#task-m3-t07), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07) |
| A11 | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T14](#task-m3-t14), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A12 | [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T14](#task-m3-t14), [M3-T17](#task-m3-t17), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T26](#task-m3-t26), [M3-T35](#task-m3-t35) |
| A13 | [M3-T15](#task-m3-t15), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A14 | [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T35](#task-m3-t35) |
| A15 | [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T35](#task-m3-t35) |
| A16 | [M3-T15](#task-m3-t15), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| A17 | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| A18 | [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T35](#task-m3-t35) |
| A19 | [M3-T05](#task-m3-t05), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T24](#task-m3-t24), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A20 | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T24](#task-m3-t24), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A21 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A22 | [M3-T04](#task-m3-t04), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T23](#task-m3-t23), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A23 | [M3-T04](#task-m3-t04), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T17](#task-m3-t17), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A24 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A25 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A26 | [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T31](#task-m3-t31), [M4-T03](#task-m4-t03) |
| A27 | [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M4-T02](#task-m4-t02) |
| A28 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A29 | [M3-T14](#task-m3-t14) |
| A30 | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A31 | [M3-T02](#task-m3-t02), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A32 | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T28](#task-m3-t28) |
| A33 | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M4-T06](#task-m4-t06) |
| A34 | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T22](#task-m3-t22), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| A35 | [M3-T02](#task-m3-t02), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T09](#task-m3-t09), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A36 | [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| A37 | [M3-T06](#task-m3-t06), [M3-T18](#task-m3-t18), [M3-T22](#task-m3-t22), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| A38 | [M3-T03](#task-m3-t03), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T30](#task-m3-t30), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A39 |  |
| A40 | [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04) |
| A41 | [M3-T04](#task-m3-t04), [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T16](#task-m3-t16), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A42 | [M3-T09](#task-m3-t09), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A43 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T18](#task-m3-t18), [M3-T28](#task-m3-t28), [M3-T30](#task-m3-t30), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
## Dashboard navigation execution record

Preserved bounded UI evidence from the prior increment. Its open conditions are now tracked by the tasks above. This section does not claim that later documentation edits reran the application tests.

### Revisions and scope

| Component | Revision / status |
| --- | --- |
| Team app before this increment | `7822a32c5821b643001fa3f0b3dc6eb4dbc49752` |
| Solo companion before this increment | `ac834653a71e22fc3a2e60143cfcd7f70cc95460` |
| Implemented client revision | `bb80a3160b68bdbe43681f83dc2cf607fd307e91`; this archived UI result does not refer to later documentation commits |
| Backend pin | `KevinBusuttil/neuradix-atlas-team-backend` at `3cf978c79817a7bef9656e2a89565bcf322dc8fa`, unchanged |
| Backend execution | Not run for this presentation increment; no backend, protocol, financial engine or schema change |
| Product scope | Team dashboard and common navigation; existing routes remain the destination for business actions |
| Milestones / CI | M3 Team RC → M4 Team 1.0; manual-only workflows, no hosted run dispatched |

The shared implementation, tests and licensed font assets are mirrored into the
Solo repository. Its fixed edition still selects its existing theme, shell and
home. This does not start dedicated Solo UX or release work.

### Screen and requirement evidence

| Screen / requirement | State in this increment | Evidence and remaining boundary |
| --- | --- | --- |
| SCR-C02; REQ-F03/F23 | **Limited: dashboard implemented** | Real cache projection for cash, customer outstanding, bills due, recent records and drafts. Loading, error/retry, empty and missing-context states. Tests cover permissions, currencies, dates and refresh. Date-range selection, filtered report equivalence, stock KPIs, full work/approval queues and user acceptance remain open. |
| Common navigation; SCR-C01/C03/C05/C06 entry points | **Implemented navigation; existing destinations reused** | Desktop sidebar, compact rail, phone navigation and More sheet; selected state follows nested document routes. Current business links to existing Team connection settings. Search/Ctrl-or-Cmd-K, notifications, settings and sync status use existing app routes/providers. No new multi-company switcher, search engine, inbox or onboarding flow. |
| REQ-F02/F03 | **Limited: new presentation filters verified locally** | New menu/actions use metadata operations; new dashboard uses document/field grants and passes the current operator/roles to row-filtered reads. Owner/Accountant view preference grants no permissions. End-to-end authority across existing forms, search, exports and server sessions remains an RC qualification item. |
| REQ-F23; A31/A35 | **Limited: dashboard projection only** | Base-currency cash; separate transaction-currency AR/AP amounts; no invented exchange rate or sample production balance. Links open existing ledgers/registers; exact prefiltered reconciliation with every destination is still required before full SCR-C02/A31 acceptance. |
| REQ-F26; A38 | **Existing behaviour preserved; limited local regression evidence** | Last confirmed sync, pending/rejected work and errors visible. Refresh reloads the device cache. Posting authority tests pass; no live backend, native package, two-device or recovery qualification is claimed. |
| Other selected screens and accounting/stock requirements | **Unassessed by this increment** | Existing functionality and previous evidence remain in their owning trackers. This UI change does not establish new posting acceptance, stock-close, report/export or migration acceptance. |

#### Implemented behaviour and data basis

- Team alone opts into `TeamTheme`, `TeamShell` and `TeamDashboard` through
  `buildAtlasRouter`. Light/dark/system appearance uses the existing stored theme
  preference. DM Sans 400/700 is bundled with its OFL licence; there is no runtime
  font download or new package dependency.
- The shell consumes the existing workspace registry, feature switches and
  routes. Quick actions open invoice, receipt, stock, payment or account screens;
  they do not submit or post documents. Existing Team server authority and the
  offline POS exception are unchanged.
- The projection resolves the connected Team company against the local book.
  Unresolved/ambiguous context stops totals. Explicitly differently scoped rows
  are excluded; legacy unscoped rows are accepted only in the single-company
  cache. Full multi-company session/cache isolation remains a release gate.
- Cash sums cash/bank GL entries through today in the business base currency.
  Missing base amounts for a foreign-currency entry prevent a partial total.
  Future entries are excluded and signed reversal entries remain included.
- Customer outstanding uses current balances on submitted, non-future invoices,
  including credit balances, grouped by transaction currency. Bills due use
  positive current outstanding amounts due through the next seven days,
  including overdue bills; a missing due date falls back to the posting date.
  Missing amount/date/currency data produces a visible problem, not a false zero.
- These are cached current balances, not historical as-of receivables or a new
  financial report. Refresh is explicitly a cache reload. Completed sync and
  debounced document events refresh the projection without an extra network loop.
- Recent records show the latest permitted document identities/status/timestamps.
  Draft counts are labelled as drafts, not approvals or dispatch-ready orders.
  Users without finance access receive task-oriented content and permitted actions.

### Local validation

Environment: Flutter **3.44.0**, Dart **3.12.0**. Fixture data is synthetic and uses
the production router, themes, shell, dashboard and projection. Test fixtures
include two different currency/company identities, a fresh book, disconnected
and ambiguous contexts. These are unit/widget cases, not the full A43 company
lifecycle qualification.

| Executed check | Result |
| --- | --- |
| `flutter pub get --offline --enforce-lockfile` | Passed; dependency lockfile unchanged |
| `flutter analyze --no-pub` | Passed; no issues |
| `flutter test --no-pub test/edition test/ux/hub_shell_widget_test.dart test/ux/navigation_scope_test.dart test/platform/core_ui/shell test/owner_kpis_test.dart test/report_refresh_test.dart --reporter expanded --concurrency=2 --timeout=90s` | **171 passed**; includes Team projection/shell and existing Solo/navigation regressions |
| `flutter test --no-pub test/team_posting_guard_test.dart test/team_posting_test.dart --reporter expanded --timeout=90s` | **14 passed**; includes server-only journal submission, disconnected guards, period lock and offline till exception |
| Bundled-font Flutter render capture, `test/edition/team_dashboard_widget_test.dart`, test name `capture implemented dashboard using bundled fonts` | **1 passed** with `ATLAS_UI_CAPTURE_DIR` set; desktop light/dark and phone images rendered and visually inspected |
| Solo companion: `flutter pub get --offline --enforce-lockfile`, followed by `flutter test --no-pub test/edition/edition_experience_test.dart test/edition/edition_posting_guard_test.dart --reporter expanded --timeout=90s` | Dependencies resolved without lock changes; **13 passed** on the mirrored Solo checkout |
| `python3 tool/check_edition.py` in both apps | Passed; both fixed editions and 11 native identity files per app agree |
| `python3 tool/check_shared_sources.py ../merged` from Team | Passed; **747 matching files**, including the new font assets |

The widget suite exercises 360px phone, 390px phone at 2× text, 768px tablet,
1024px tablet at 2× text, and 1440px desktop layouts across light/dark themes;
compact More navigation, actual quick-action route selection, keyboard search,
loading/error/retry, restricted access, local-edit/sync refresh, disconnection,
tap-target semantics and theme persistence. A route-selection test does not
establish that a business form completed its financial lifecycle.

Reproduce images locally without adding a CI job:

```bash
ATLAS_UI_CAPTURE_DIR=/tmp/atlas-team-ui flutter test --no-pub \
  test/edition/team_dashboard_widget_test.dart \
  --plain-name 'capture implemented dashboard using bundled fonts' \
  --reporter expanded --timeout=90s
```

The images are captures of implemented Flutter widgets using synthetic records,
not screenshots of a live customer's connected business. They are separate from
the proposed SVG screen atlas. No screenshots or test data enter production assets.

### Remaining work and release claims at this increment

| Classification | Required next evidence |
| --- | --- |
| BLOCKER-TEAM-RC | Complete the selected SCR-C02 work queues and report-filter drill-through; apply the visual system to the next operational register/detail journeys without changing financial rules. |
| BLOCKER-TEAM-RC | Verify current-user metadata, row/field permissions and server scope across existing search, lists, forms and exports. The existing global search and generic forms are reused; the new dashboard checks are not a security certification of those paths. |
| BLOCKER-TEAM-RC | Run the integrated candidate against the actual pinned backend; qualify onboarding, revocation, retries, concurrent posting and sync/recovery using two users/devices and selected native packages. |
| BLOCKER-TEAM-RC | Complete the selected common trading/stock/accounting fixtures and supported take-on paths in the delivery plan, including independent expected vouchers and current client/backend revision links. |
| PILOT / BLOCKER-TEAM-GA | Observe real operator and accountant tasks, accessibility/device behaviour, month-end reconciliation, restore/upgrade, signing, support and deployment using the declared commercial profile. |
| Deferred Solo | Dedicated plain-language Solo UX, owner observations, pilot and release; preserve its current independent/offline behaviour meanwhile. |

Continue useful implementation within **M3 Team RC**, then pilot/release work in
**M4 Team 1.0**. There is no third milestone, customer-specific product branch,
automatic CI trigger or production cutover associated with this checkpoint.
