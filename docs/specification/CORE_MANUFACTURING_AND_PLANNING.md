# Atlas Team · Manufacturing and production planning

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#plans).** Plan shutdown against the actual resources. Union overlapping stops within the eligible shift, replan around overruns, trace failed calibration to affected lots and release only the reviewed restriction. Keep maintenance expense separate from production WIP.

**M3 · [HR and native payroll](CORE_HR_AND_PAYROLL.md#gates).** Connect MP41 to HP13, HP36–37 and HV05, HV07 and HV29. Never sum attendance, machine minutes, job cards and project hours as independent pay rights. Reconcile estimated labour to actual cost once. Check late corrections through retained WIP, finished stock, cost of sales and approved standard variances.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10)** — Share resource capacity and project demand with planning. Trace eligible work and outside processing to one authorised destination. Never consume a finished issue and its components twice.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-15)** — Trace a single €240 machine charge into €180 absorbed by WIP and €60 unabsorbed. Reconcile the clearing account, capacity basis and reversal. Prevent charging both the complete expense and the absorbed amount. Keep factory resource identity distinct from asset component identity.

**Specification 1.15 · 2 January 2027 · Required for M3.** Implementation and qualification remain open.

[Operator workflows](USER_FUNCTIONAL_SPECIFICATION.md#production-workflows) · [Technical requirements](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#production-authority) · [Commands and calculations](production/PRODUCTION_COMMANDS.md) · [Evidence pack](production/README.md) · [Exit decisions](#gates)

## Contents

1. [Which factory must Atlas support?](#mp-section-1)
2. [What the evidence establishes](#mp-section-2)
3. [Why completion needs attention first](#mp-section-3)
4. [Where quantities and costs diverge](#mp-section-4)
5. [Which recipe can be released?](#mp-section-5)
6. [Can this operation run on this line?](#mp-section-6)
7. [How much should we plan to make?](#mp-section-7)
8. [How material planning should work](#mp-section-8)
9. [A complete planning calculation](#mp-section-9)
10. [Can the promised date be met?](#mp-section-10)
11. [From proposal to released work](#mp-section-11)
12. [Who owns staged material?](#mp-section-12)
13. [What did this operation consume?](#mp-section-13)
14. [Report as finished, one event at a time](#mp-section-14)
15. [Quality, loss, rework and recall](#mp-section-15)
16. [Who owns subcontracted material?](#mp-section-16)
17. [Make production cost explainable](#mp-section-17)
18. [Close one order over two periods](#mp-section-18)
19. [Follow value after production](#mp-section-19)
20. [Give the server one posting decision](#mp-section-20)
21. [Shop-floor execution and ownership](#mp-section-21)
22. [What users must be able to verify](#mp-section-22)
23. [Fit the work into the existing plan](#mp-section-23)
24. [When to accept manufacturing](#mp-section-24)

<a id="mp-section-1"></a>

## 1. Which factory must Atlas support?

The release candidate must run a standard factory from forecast or firm order through time-phased materials and capacity, approved work, execution, inspection, stock, sale, costing and closed books. Product qualification includes both subcontract directions, partial output, intermediate goods, shared resources, multiple outputs, loss and rework. Sections 5–22 and the [command contract](production/PRODUCTION_COMMANDS.md) are binding. A screen, printout, manual journal or external system cannot substitute for a missing operation.

Enable manufacturing by company and site. Require an effective policy, eligible resource calendar, role grants, item and planning rules, physical positions, book costing rules and reconciled opening work. Flag missing setup and deny release until corrected. Switching companies must recheck authority and invalidate stale drafts. Preserve authorised history during suspension. Block retirement until open schedules, reservations, staged stock, inspections, custody, queued declarations and WIP have an owner and are resolved. Test a distributor with the factory disabled and a fresh book as well as a working factory.

W09 conversion and repacking, the stock ledger, traceability and quality holds remain core independently. Require actual settlement and a separate standard-cost comparison on isolated books. Keep specialist lean, advanced process costing, automated plant protocols and advanced optimisation outside the standard gate. Use configurable data for all business-specific choices.

<a id="mp-section-2"></a>

## 2. What the evidence establishes

The [28 findings](production/PRODUCTION_FINDINGS.csv) distinguish seven observed conflicts, eleven partial implementations and ten unproven areas in the reviewed paths. These observations refer to the inspected revisions. A conflict describes behaviour to correct. Partial means an existing path covers a subset. Unproven requires a demonstration. None establishes candidate acceptance. Sections 3 and 4 retain the engineering evidence behind the first corrections. Pin the actual client, server, schema and configuration before retesting.

The numerical controls and document behaviour in this version supersede earlier scope labels in the linked review snapshots. Preserve those snapshots as evidence of the original gap.

The [80 business outcomes](production/PRODUCTION_COVERAGE.csv) and [27 value and custody decisions](production/PRODUCTION_POSTING.csv) express independent Atlas behaviour with synthetic facts. Record origin, decision, prior exposure, reviewer and independent expected results under the owning Team issue in accordance with [independent engineering](INDEPENDENT_ENGINEERING.md). Keep source-system readers, mappings, proprietary reference material and real records in the separate authorised migration project. No claim of independent review or rights clearance follows from publication.

Use [Inventory Profiles](INVENTORY_PROFILES.md#authority) for physical position, reservation shares, ownership, book pool and cost layers. Use [historical import](HISTORICAL_IMPORT.md) for portable opening-only and full-history rehearsals. Application work, review and live evidence all remain outstanding.

<a id="mp-section-3"></a>

## 3. Why completion needs attention first

**Evidence** · One action   /   Two routes   /   A missing confirmation

**The automatic workflow and the operator button both prepare a Stock Entry and call the local document engine. The connected Team app deliberately refuses that form of submission.**

| Step | What the code does | Consequence to prove |
| --- | --- | --- |
| 1 · Finish | The [workflow](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/workflows/hub_workflows.dart#L293-L311) permits completion from InProgress. Its [listener](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L32-L58) saves and submits a derived entry. The [screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/screens/work_order_complete_screen.dart#L58-L94) independently does the same. | A workflow transition and official acceptance of stock are separate operations. Test both entry points. |
| 2 · Authorise | [Team wiring](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/main.dart#L24-L43) installs the [guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/team/team_posting_guard.dart#L82-L99). Stock Entry is a [posting source](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/ledger/ledger_derivation.dart#L40-L54) supported through the [server service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/team/team_posting_service.dart#L200-L237). | Local submit is refused when Team is connected. Keep this protection. Both routes need one authorised command. |
| 3 · Recover | The [automatic path](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L45-L58) exits if an entry exists, even a draft. Errors go to an optional callback. The [provider](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L126-L135) supplies none. | A saved draft can suppress recovery after a failed submit. A completed status alone cannot prove finished goods exist. |

### The order can look finished before posting

The [workflow engine](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/platform/core/src/workflow/workflow_engine.dart#L182-L214) writes the changed state before it emits the event. The [submit interceptor](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/platform/core/src/document_engine/document_engine.dart#L705-L730) checks the derived stock document separately. Show a pending result until a linked server receipt confirms the inventory effect.

### Why an existing test can be green

The [auto-post test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/test/manufacturing_autopost_test.dart#L18-L36) creates a local engine with an empty interceptor list. It [publishes a synthetic event](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/test/manufacturing_autopost_test.dart#L94-L118) from Submitted to Completed. The configured transition starts at InProgress. The test verifies a useful isolated behaviour, without the live Team guard or actual state transition.

> Require MP30–31 with the real provider overrides and pinned server. After a lost reply, query the original declaration. Show accepted, pending, refused or recovery required.

*[Generated posting task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)    /    [Server document types](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25)    /    [Operator workspace](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/workspaces/manufacturing_workspace.dart#L13-L45)*

<a id="mp-section-4"></a>

## 4. Where quantities and costs diverge

**Evidence** · Seven conflicts   /   Six further findings after completion

**Use the following counterexamples before extending the UI. They follow the inspected logic. They are test predictions pending an application run.**

| Area | Observed mechanism | Acceptance requirement |
| --- | --- | --- |
| BOM basis | [Component scaling](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing.dart#L11-L28) substitutes one for zero demand or a nonpositive denominator. Required rows omit the component unit and scrap rate. | Zero demand creates no supply. Reject an invalid batch divisor. Carry conversion and loss rules through every level. |
| Plan release | [Generated IDs](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L68-L122) use row position. Plan BOM and default warehouses can be blank but are [required on orders](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L118-L130). One catch wraps the loop. | Preflight rows. Preserve durable outcomes per source share and a resumable remainder, including a failed middle row. |
| Inputs | [The helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing.dart#L65-L81) copies every required quantity. Reporting four of ten still proposes all 20 components in a two-per-unit job. | If five were consumed, issue just three more for the first four under proportional backflush. |
| Outputs | [One completion ID](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing.dart#L44-L63) per order and a single target row. The screen assigns the latest quantity back to the order. | Accept distinct partial declarations and derive progress from accepted events. A repeated event adds nothing. |
| Joint cost | [Rust allocation](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2056-L2077) spreads consumed cost at one rate across output units. A [Flutter test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/test/ledger_production_cost_test.dart#L136-L174) expects this. | Use a policy per output basis. Equal rates only suit genuinely equivalent units. |
| WIP and GL | [Production skips GL](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2125-L2144) under a single inventory account. The separate [BOM estimate](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/ledger/hub_interceptors.dart#L272-L302) includes operation cost. | Qualify explicit WIP and labour, overhead, receipt and variance rules. Retain the simple case where appropriate. |

*[Reviewed evidence](production/PRODUCTION_FINDINGS.csv) · [Required current scope](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#production-scope) · [Economic decisions](production/PRODUCTION_POSTING.csv)*

<a id="mp-section-5"></a>

## 5. Which recipe can be released?

**Engineering** · O03   /   MP02–06   /   Bills of materials

**A planner must be able to reproduce an order after a BOM has changed. A historical link to today’s active recipe cannot explain yesterday’s consumption.**

| Decision | Required functional and technical rule |
| --- | --- |
| Identity | Store company or approved shared owner, item, variant, site, revision, effective interval, lot-size range, base output and unit. Assign stable IDs to every component occurrence, including the same item used twice. |
| Approval | Draft, reviewed, approved, effective, superseded or withdrawn. At release, resolve the eligible revision at the intended start using the approved site and variant priority. Block missing or equally ranked choices. |
| Snapshot | Freeze component quantities and source units, conversion factors, expected yield, scrap basis, substitutes, issue method, route and released rates. A change to published data creates a successor. |
| Structure | Support make, buy, transfer, external processing and phantom components. Expand a phantom into the parent directly. Track a stocked intermediate through its own requirement, receipt and cost. Reject a cycle with its path. |
| Change control | Show all affected parents and orders before a mass replacement. Record before and after revision, reason, approver, failed rows and restart point. Revalidate affected proposals. Preserve released facts unless a controlled amendment is approved. |

### Quantity example

For 100 good units needing 1.8 kg net each and a 90% material yield, require 200 kg. A 200,000 g input is equivalent. Adding another 10% for that same loss would count it twice. Separate fixed setup loss from a proportional allowance.

> Keep W09 independent. With full manufacturing off, two inputs at €6 plus an approved €3 charge yield €15. A reversal after sale must identify the dependent issue. Also prove the €100 plus €12 conversion without automatic recovery on the reverse direction.

*[BOM fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L57-L107)    /    [O03 requirements](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2452-L2477)    /    [Q12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/WORKED_ACCEPTANCE_CASES.md#L270-L275)*

<a id="mp-section-6"></a>

## 6. Can this operation run on this line?

**Engineering** · O03   /   MP07–09   /   Routing and resources

**Every proposed operation needs an eligible resource, an explicit duration basis and the dependencies that permit it to start. A workstation’s hourly rate answers only the costing question.**

| Record | Decisions to persist |
| --- | --- |
| Route revision | Operation sequence and predecessors, transfer-batch quantity, approved overlap, alternate branches and completion criteria. Reject cycles. Allow parallel work only when inputs and capacity are independent. |
| Operation | Preparation, setup family, run basis per unit or per batch, queue, move, cleaning and inspection minutes. Identify the material issue point, output point and required checks. |
| Resource | Site, centre, individual machine, capacity units, eligible products, tools, skill and crew. Record active dates and fallback priority. A machine and a required shared tool must be available together. |
| Calendar | Use local shifts, holidays, breaks, planned shutdown, overtime approval and exceptions. Store precise instants for bookings. A repeated hour on a clock change remains distinguishable. |
| Cost basis | Separate direct labour, machine time, indirect burden, outside services and setup. Identify whether the rate already includes another element. Use the rate revision on the release or approved amendment. |

### A reproducible estimate

A batch of ten consumes 20 pieces at €6, plus 90 minutes at €20 per hour and €10 overhead. The estimate is €120 + €30 + €10 = **€160**, or €16 per good unit. Estimation changes no inventory or ledger balance. Later rate changes leave the original comparison intact.

The [existing metadata](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L28-L52) and operation rows give a starting point. The [resource calendar](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/scheduling/resource_calendar.dart#L1-L46) may supply presentation ideas. It does not establish a finite manufacturing schedule.

> On the planner’s screen, open an operation to see its required resources, earliest feasible start, limiting resource, alternative line and cost impact.

*[Current cost rollup](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/ledger/hub_interceptors.dart#L272-L302)    /    [User requirement O03](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2452-L2477)    /    [Optional-module owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)*

<a id="mp-section-7"></a>

## 7. How much should we plan to make?

**Planning** · O04   /   MP10–12 and MP52   /   Demand and master schedule

**The current Production Plan can turn entered quantities into draft work orders. The missing decision is how many units the business needs, where and by when.**

| Step | Required rule and operator evidence |
| --- | --- |
| 1 · Demand | Keep remaining sales schedule lines, transfers, service parts, dependent requirements and independent forecasts separate. Classify make-to-order, make-to-stock and protected project demand. A quote requires an explicit scenario decision. |
| 2 · Forecast | Version the baseline by company, site, item or variant, customer pool and period. Preserve original units, corrections, seasonality assumptions, approval and manual overrides. Exclude an outlier only with a reason. |
| 3 · Consumption | Use an approved matching window, ordered by eligible period and stable line. Each firm order consumes one forecast share at most. Preserve the order itself and only the unconsumed forecast. Reopen shares on cancellation or rescheduling. |
| 4 · Master schedule | The master production schedule (MPS) records approved finished or critical intermediate supply by period. Separate simulation, proposed, firm and frozen quantities. Replacement of a proposal by a real order must not leave both as supply. |
| 5 · Change | Inside a frozen period, show the shortage and seek approval. In the firm zone suggest changes with impact. In flexible periods regenerate uncommitted proposals. Record the snapshot and decisions for comparison. |

### Demand example

Forecast 100. Confirm orders for 70 within the same pool, plus 15 bespoke units outside it. Demand equals 70 firm + 30 residual forecast + 15 bespoke = **115**. Adding the order book to the whole forecast would plan 185, overstating demand by 70.

> For a simple forecast option, alpha 0.30 with prior forecast 80 and actual 100 gives 86 next period. Keep forecast accuracy and overrides visible. A model output cannot authorise supply.

*[Existing plan rows](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L167-L198)    /    [Plan service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L68-L122)    /    [O04](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2478-L2503)*

<a id="mp-section-8"></a>

## 8. How material planning should work

**Planning** · O04   /   MP13–18   /   Time-phased net requirements

**For each shortage, the planner should be able to open the demand, see which stock and receipts covered it, and explain the remaining recommendation down to the last unit.**

| Calculation | Minimum deterministic behaviour |
| --- | --- |
| Snapshot | Record run ID, company, plant, planning area, horizon, local calendar, cutoff, master and policy revisions, outstanding demand, usable positions, reservations, dated supply and existing decisions. Never pool separate companies implicitly. |
| Available supply | Start with eligible owned stock. Exclude expired, blocked and third-party amounts. Deduct reserved amounts for demand outside this run. For reservations inside the run, match both sides once. Anticipated supply counts only on its usable date. |
| Net by period | Opening eligible balance plus firm receipts less gross demand gives the pre-proposal balance. Shortage is the positive part of target safety less that balance. Carry projected closing, including planned receipts, to the next period. |
| Size the lot | Apply minimum, order multiple and maximum per approved source. Split valid lots, record unavoidable excess and block impossible constraints. Keep purchase packs and stock quantities separately. |
| Expand | Accumulate demand across all parents before rounding shared subassemblies. Explode only the quantity to be made, with frozen requirements for released work. Offset each component by its operation need date. |
| Source and date | Select make, buy, transfer or outside service by permitted source, lead time and priority. Include handling, transit, quality and closure windows. If the release date is past, raise an expedite or shortage decision. |

### Prevent misleading promises

Show projected supply, available-to-promise from eligible firm facts and capacity-dependent promise estimates separately. Moving a proposed operation can invalidate its material dates. Repeat the affected checks until consistent, or stop with an unresolved exception.

> Every proposal carries quantity links to source demand. A second run over identical facts must reproduce the decisions without creating a second order.

*[Screen contract](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2478-L2503)    /    [Shared commercial promise](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/trading/TRADING_ACCEPTANCE.csv)    /    [Supply task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13)*

<a id="mp-section-9"></a>

## 9. A complete planning calculation

**Worked example** · MP10–18   /   One site   /   Synthetic data

**For delivery on Friday 19 March 2027, make 80 finished units, produce 100 intermediate units and buy 175 kg. The three numbers answer different questions.**

| Level | Demand and eligible supply | Result |
| --- | --- | --- |
| Finished | Gross demand 115. Of 50 on hand, eight are held and 12 committed outside this plan. A firm 25 will arrive in time. Keep ten as safety stock. | Eligible 30. Need 115 + 10 − 30 − 25 = 70. Round to 80 in lots of 20. Projected closing 20. |
| Intermediate | Each new finished unit requires two intermediate units. Gross 160. Use 30 on hand and 30 firm before the operation. No safety stock here. | Need 100. Make 100 in one run sized in multiples of 25. Closing zero. Existing finished supply is not exploded again. |
| Raw input | Each intermediate needs 1.8 kg net at 90% yield. Gross 200 kg. Use 45 kg eligible and a 15 kg receipt. Keep 20 kg safety. | Need 160 kg. Buy 175 kg in 25 kg packs. Projected closing 35 kg. |

### Date the work

Raw input must be usable before the shift on Tuesday 16 March. With two business days of lead time and no additional inspection delay, release on Friday 12 March. Manufacture the intermediate on Tuesday and Wednesday. Pack on Thursday 18 March, with release and delivery on Friday.

### What happens if a receipt slips?

Before firming, delay the 30 intermediate units beyond the packing requirement. The shortage becomes 130 and the proposed quantity becomes 150. Gross raw rises to 300 kg. Buy **275 kg**. Show the late 30 as future supply, plus the 20 of intermediate rounding excess. Recheck capacity before promising the date.

> After firming, protect existing orders. Explain the incremental requirement and show reschedule, expedite or additional supply for approval. Never silently replace an existing commitment.

*[Current O04 intent](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2478-L2503)    /    Worked data and independent calculations are included in the acceptance pack.*

<a id="mp-section-10"></a>

## 10. Can the promised date be met?

**Planning** · O04   /   MP19–20   /   Finite scheduling

**The material plan says what to supply. A finite schedule must also find a feasible time on each required machine, with the right people and tools.**

| Tuesday 16 March | Minutes | Interpretation |
| --- | --- | --- |
| Shift | 480 | One qualified line, one lane. |
| Unavailable | 120 | 30 break, 60 maintenance and 30 firm work. Intervals do not overlap here. |
| Available | 360 | Only usable intervals can be booked. |
| Required | 430 | 30 setup plus 100 units at four minutes each. |
| Shortfall | 70 | The original one-shift promise fails. |

### A valid scheduling decision

If the operation can pause and resume without another setup, use 360 minutes on Tuesday and 70 on Wednesday. Keep any partially processed unit in WIP. If interruption is allowed only at a whole unit, complete 82 on Tuesday in 358 minutes and the remaining 18 in 72 minutes on Wednesday.

If uninterrupted processing is mandatory, find a contiguous slot with enough capacity, an approved alternate or overtime. A total of free minutes spread across the week is insufficient.

### Planner controls

Schedule backward from need date, then forward from earliest availability when infeasible. Rank frozen work first, then approved priority, due date and stable ID. Require confirmation of any changed promise. Validate the resource, crew, tool, release batch and input availability together when a planner drags a job.

> Two planners booking the last lane concurrently must produce one winner and one visible conflict. A maintenance overlap must reduce availability only once.

*[Resource fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L28-L52)    /    [Planner contract](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2478-L2503)    /    [Workload review](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36)*

<a id="mp-section-11"></a>

## 11. From proposal to released work

**Planning** · O04 and O05   /   MP17–21   /   Stable commercial commitments

**A plan row may lead to several partial releases. A work order may cover shares of several demand lines. Row position cannot serve as the identity of either.**

| Action | State, validation and retained evidence |
| --- | --- |
| Review | Show proposal quantity, date, supplier or route, source demand, shortage, options and cost. Compare against the previous plan. A superseded or stale plan cannot be approved. |
| Approve | Record authorised quantity, approver, revision, date and exception. Lock the proposal share against concurrent use and recheck stock, demand, budget and firm receipts. |
| Firm | Create linked work order, requisition, transfer or subcontract request. Record issued, remaining and failed quantities. Use a stable release ID across retry, even after sorting or splitting rows. |
| Release | Resolve required warehouses, BOM and route. Freeze revision, demand links, allowed substitutions, operational quantities and rates. Gate release on shortages or a named authorised exception. |
| Run and stop | Record start, pause, reason, resume, hold and stop by operation and assignment. Allow cancellation before irreversible activity. After activity, preserve accepted facts and use explicit corrections. |
| Finish and settle | Separate physical completion from inspection release and financial settlement. Short-close with a reason, disposition of staged material and remaining demand, responsible approver and reconciliation. |

### Failure during creation

The [current generator](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing_service.dart#L68-L123) builds one draft per row. The [order](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L118-L130) requires inputs the [plan](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L167-L198) can omit. Test a valid first row, invalid second and valid third. Preflight all rows or report each independently committed result with its exact residual.

> Make two behaviours explicit. A reordered plan cannot create a second release. A new approved quantity can create additional supply even when the parent plan already has an order.

*[Existing workflow](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/workflows/hub_workflows.dart#L293-L324)    /    [O05](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2504-L2529)    /    [Generated operations](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="mp-section-12"></a>

## 12. Who owns staged material?

**Execution** · O05 and W03   /   MP22–23   /   Same-location reservation

**Reservation belongs to the order and component line. When material is staged inside its existing warehouse, that ownership must survive even if there is no physical transfer.**

| Event | Order rights and physical balance |
| --- | --- |
| Open | One eligible lot has 24 pieces. Order A owns a reservation for 14 and B owns ten. Unreserved quantity is zero. |
| Stage A | Convert A’s claim from reserved to staged. With the same location there is no synthetic issue or receipt. Physical stock remains 24 and A still controls 14. |
| B asks for 11 | Reject the extra unit. B has only ten and no free stock exists. The rejected request leaves both allocations intact. |
| A consumes eight | Physical stock becomes 16. A retains six and B retains ten. Free quantity remains zero. The eight consumed carry a cost link to A. |
| Move or return | If A moves its six to a different bin, move the claim with the lot. Returning them to unrestricted availability needs explicit release. No other order acquires them by a change of bin alone. |

### Minimum identity

Keep company, site, item variant, ownership, custody, status, warehouse, bin, lot or serial, original receipt, work order, operation and component occurrence. A reservation can split between lots. A serial can have one current position.

Derive physical, on-hold, reserved, staged, consumed, returned and released amounts from events. Staged and reserved are overlapping classifications if both views contain the same claim. Deduct it once. Revalidate expiry and inspection status at point of use.

> A22 is already a useful regression requirement. Prove it against simultaneous users, a stock count, a transfer, an offline retry and a restart. Store the exact allocation evidence.

*[A22 and A23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L824-L826)    /    [Reservation owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18)    /    [Movement owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19)    /    [Current order fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L134-L145)*

<a id="mp-section-13"></a>

## 13. What did this operation consume?

**Execution** · O05 and O06   /   MP24–29   /   Inputs and time

**Separate moving material to the line from actually consuming it. Backflush means automatically issuing the amount attributable to the output just confirmed.**

| Method | Posting rule |
| --- | --- |
| Measured input | Scan source lot, unit, quantity, order and operation. Record a scale or measurement ticket, timestamp and actor. Deduplicate the ticket. Where measured input is final, compare with standard and record variance without topping it up automatically. |
| Automatic issue | Determine cumulative eligible output and the corresponding component entitlement. Subtract previous effective issues against that exact line and operation. Post the positive residual only. A negative residual needs a reviewed correction. |
| Mixed method | Allow measured use followed by an automatic residual only under an explicit hybrid rule. Keep scans against different lots, substitutes and repeated component lines distinct. An approved substitution consumes the original requirement in equivalent units. |
| Time and labour | Record employee or crew, station, shift, job, start, pause, setup, run and stop. Reject incompatible overlaps and duplicate stops. Distinguish machine occupancy from labour. A 90-minute interval with 15 paused minutes yields 75 productive minutes. |

### Two different controls

**Staging.** Move 20 to the line, consume 12, return three. Five remain staged. Only the 12 consumed enter WIP under this policy.

**Hybrid issue.** Plan ten products using two components each. Report four good with five components already consumed. The entitlement is eight. Issue three more. For six more products, issue twelve. Total effective consumption is twenty.

> The [current helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing.dart#L65-L81) copies the original requirement regardless of earlier use. Treat the calculated quantities above as required test results, not current output from Atlas.

*[Job Card metadata](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/modules/manufacturing/manufacturing_module.dart#L147-L164)    /    [Operator tablet](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2530-L2555)    /    [Integration task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="mp-section-14"></a>

## 14. Report as finished, one event at a time

**Execution** · O06   /   MP29–33   /   Partial and intermediate output

**The operator should see what the server has accepted, what is still pending and how much can be reported next. A work order may have many legitimate output declarations.**

| Declaration | Expected result for a ten-unit order |
| --- | --- |
| D1 · Four units | Validate the assigned order, operation, revision and materials. Receive four into the approved stock or inspection status. Store actual components, output lot and an authoritative receipt. Six remain. |
| D1 · Lost reply | Reopen the original declaration after restart. Return its existing receipt without another issue or receipt. Changing the four to five under the same identity is a conflict. |
| D2 · Six units | Recheck remaining rights and concurrent events. Accept six more once. Display ten accepted as production events, with any unreleased inspection quantity shown separately. |
| D3 · Excess | Reject additional quantities outside tolerance. For an approved overrun, preserve original target, new entitlement, justification, reviewer and revised material need. |

### Semi-finished goods

At an intermediate stock point record a separately identified output with its own destination, unit, lot, inspection and carrying amount. The next order consumes that stock layer once. It must not issue its underlying raw material again. A non-stocked handoff transfers progress and cost inside WIP without a fictitious store receipt.

### Lot handling

An authorised operator may start a new lot or continue a permitted existing lot. Validate item, owner, dates, expiry rules and uniqueness. Distinguish physical manufacture date, actual event time and financial posting date. Preserve original readings on failure.

> Use an explicit correction for a wrong quantity or lot. Never fall back from zero actual output to the planned quantity. Loss-only reports require their own reason and authority.

*[Current completion helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/manufacturing/manufacturing.dart#L44-L82)    /    [Team tablet intent](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2530-L2555)    /    [Output controls in the adjacent project](https://github.com/KevinBusuttil/neuradix-manufacturing/blob/52f9612601d356496f742c8ccefe3d67500f4828/backend/crates/api/src/output_routes.rs#L1-L14)*

<a id="mp-section-15"></a>

## 15. Quality, loss, rework and recall

**Execution** · O08 and W10   /   MP34–37   /   Disposition and trace

**Reported, usable and saleable are different quantities. A lot awaiting inspection remains visible and traceable, while the system prevents unauthorised consumption or shipment.**

| Control | Evidence to retain | Required decision |
| --- | --- | --- |
| Inspection | Versioned plan, sampling basis, limits, units, readings, device, actor, time and original lot. | Inspect incoming, in-process and finished goods. Missing mandatory results block release. Define which population the sample controls. |
| Failure | Affected quantity, severity, nonconformance, containment, responsible person and due date. | Split hold and accepted shares only with evidence. Authorise release, concession, rework, supplier return or disposal independently. |
| Yield and loss | Record expected yield, actual good, recoverable material and losses in compatible equivalents. | Separate normal loss absorbed by good output, abnormal loss expensed under the example policy and scrap recovered once. |
| Rework | Link the defective share to a controlled child order with extra material and time. | Five defective units can become four recovered and one scrapped. Do not create another five saleable units. Prevent cycles. |
| Recall | Store input-to-output and output-to-shipment allocations across lots, splits, blends, returns and rework. | Walk both directions. Identify affected inventory, customers, supplier lots and unresolved exposure. Respect company rights and record release authority. |

### A check the supervisor can do

For 100 equivalent units entering the operation, reconcile 95 good, three normal loss and two abnormal loss. On a separate case hold an otherwise good lot. A hold changes availability without silently reducing the total quantity.

> Require cause analysis, a corrective action, owner and effectiveness review. Attribute rework cost and scrap recovery once in the cost of poor quality report.

*[Inspection screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2584-L2607)    /    [Stock traceability](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/CORE_STOCK_AND_WAREHOUSE.md#L348)    /    [Studio inspection test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/ATLAS_STUDIO.md#L128)*

<a id="mp-section-16"></a>

## 16. Who owns subcontracted material?

**Execution** · O07   /   MP38–39   /   Outside processing and customer goods

**Track legal ownership and physical custody independently. A supplier holding our material and a customer sending its own material to our site create different obligations.**

| Stage | We send material out | We process customer property |
| --- | --- | --- |
| Agreement | Freeze the process, approved outside BOM, supplier, service price, yield, expected losses, permitted material and return terms. | Agree customer and owner, expected receipts, service price, permitted additions, output, losses and handback terms. |
| Movement | Move owned stock to vendor custody. Record the original layers, shipment and outstanding components by supplier. | Receive into segregated custody. Show availability for this order only. Exclude customer-owned quantities from company inventory value. |
| Completion | Reduce the supplier’s stock by actual use. Receive accepted output once. Match the service bill to accepted work and clear the accrual. | Record consumption of customer material in custody. Record own materials and service costs separately. Return output and unused customer goods. |
| Exceptions | Distinguish supplier shortages, rejects, damaged goods, partial credits and unreturned balances. | Record ownership of recoveries, damage decisions, service credit or replacement. Never turn a custody shortage into an unapproved sale. |

### Two independent acceptance cases

**Outbound.** Send 100 at €2. The supplier consumes 80, returns ten and holds ten. Eight finished products absorb €160 input plus €40 service. Finished value €200 + returned stock €20 + supplier-held €20 equals original €200 plus €40 service.

**Inbound.** Receive 50 customer units. Consume 40, return ten unused and hand back eight finished units. Bill €60 for processing before tax. Customer custody closes to zero. No company-owned material asset derives from those 50 units.

> Qualify both directions in the product. A company with no subcontracting can leave the workflows off while preserving custody history.

*[F17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L213)    /    [O07](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2556-L2583)    /    [Procurement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13)    /    [Selected modules](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)*

<a id="mp-section-17"></a>

## 17. Make production cost explainable

**Cost and close** · O05 and F03   /   MP40–43   /   Required posting model

**The Rust stock engine can carry material value into finished goods. A factory also needs an accountable balance for unfinished work, absorbed labour and overhead, and the difference between expected and actual output cost.**

| Event | Debit in this profile | Credit in this profile |
| --- | --- | --- |
| Reserve or stage | No WIP cost yet. A location transfer may move inventory subaccounts. | No consumption from a mere reservation or same-location stage. |
| Consume own inputs | Order WIP by material, operation and cost dimension. | Raw or intermediate inventory at the actual issue layer. |
| Approve labour | Order WIP for eligible direct labour. | Labour clearing or absorption. Reconcile against payroll without charging twice. |
| Apply burden | Order WIP by approved machine or overhead element. | Absorption control. Reconcile separately to actual overhead. |
| Accept outside service | Order WIP or eligible output cost on the approved path. | Accrued services or payables once. Matching the bill clears any accrual. |
| Receive output | Finished or intermediate inventory at the approved provisional basis. | Order WIP. Separate each output, cost portion and status. |
| Recover or dispose | Recoverable stock or approved abnormal loss expense. | WIP at the allocated amount. Keep normal loss in eligible good output cost. |
| Final difference | For an adverse difference, inventory and sold cost under actual costing, or authorised variance under standard costing. | WIP residual. Reverse direction for favourable differences. Never apply both methods to one difference. |

> Resolve the example roles to balanced accounts and dimensions through the company and book profile. [27 decisions](production/PRODUCTION_POSTING.csv) cover economic effects, including events with no voucher.

*[Current Rust treatment](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2125-L2144)    /    [Posting catalogue](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L341)    /    [Production issue and receipt in W09](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/INITIAL_COMMON_POSTING_PROFILE.md#L36)*

<a id="mp-section-18"></a>

## 18. Close one order over two periods

**Worked example** · MP40–46   /   Ten products   /   All amounts in euro

**Four of ten units are finished at the first month-end. The remaining €32 is a real WIP balance. A financially correct solution can explain it before the order closes.**

| Order cost bridge | Period 1 | Period 2 | Total |
| --- | --- | --- | --- |
| Material issued | 12 × 6 = 72 | 8 × 6 = 48 | 120 |
| Direct labour | 18 | 15 | 33 |
| Overhead | 6 | 4 | 10 |
| Costs added | 96 | 67 | 163 |
| Output at 16 each | 4 × 16 = 64 | 6 × 16 = 96 | 160 |
| WIP before settlement | 0 + 96 − 64 = 32 | 32 + 67 − 96 = 3 | 3 residual |

### First cutoff

Sell three of the first four before the close. Retain one finished product worth €16, three sold costing €48 and WIP €32. These sum to the €96 incurred. The issued period-one statement stays reproducible after later settlement.

### Two policies on independent books

Sell one additional unit in period two. Before settlement there are six on hand, four sold and €3 remaining in WIP. The difference comes from actual labour of €33 against €30 planned.

**Actual cost.** Spread €3 over the ten identical outputs. Debit finished stock €1.80 and cost of sales €1.20, credit WIP €3. Final stock **€97.80**, cost of sales **€65.20**, WIP **zero**. Each unit carries €16.30.

**Standard cost.** Retain €16 per unit. Debit adverse variance €3 and credit WIP €3. Stock **€96**, cost of sales **€64**, variance **€3**. Both bridges explain €163.

> Run both examples on separate profiles. Require a named reason for every variance and a direct link to the original cost event. Repeat settlement and prove zero additional effect.

*[A21 financial outcome](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L824)    /    [Costing task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22)    /    [Close task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24)    /    [Financial profile decision](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/finance/FINANCE_ACCEPTANCE.csv)*

<a id="mp-section-19"></a>

## 19. Follow value after production

**Cost and close** · MP33 and MP42–46   /   Joint cost and subsequent events

**A supplier price correction can arrive after raw material has been consumed and some finished units sold. Trace the correction through the actual production chain, even if the original raw balance is zero.**

### Late invoice after the worked order

Under the actual-cost example, the supplier adds €10 attributable entirely to this order. The six remaining units receive €6. The four sold units receive €4. Inventory becomes **€103.80** and cost of sales **€69.20**. Together they explain €173. A rerun adds nothing. If all ten were sold, all €10 belongs to the sold portion.

| Exception | Required rule |
| --- | --- |
| Late charge | Store the original receipt, matched share, input layer, consuming job and output share. Apply a value-only delta in the authorised open period. Preserve original, previously issued and restated views. |
| Further conversion | Continue through intermediate layers and subsequent transformations to remaining stock, sold cost, returns or another eligible destination. Track unapplied differences explicitly. Stop on a broken or cyclic dependency. |
| Different outputs | For €230 joint cost, assign €20 recovery to the by-product once. Allocate the remaining €210 at approved 70% and 30% weights. The two co-products receive €147 and €63. Preserve the basis and residual rounding recipient. |
| Reversal | If unused, reverse original allocations and posting roles once. If sold, reworked, locked or consumed, show downstream dependencies. Reverse in a supported order or require authorised compensation in an open period. |

### Why the current rate is insufficient

The [Rust allocation](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2056-L2077) uses the total output quantity. That works for equivalent units. Adding litres of recoverable material to counts of finished cartons cannot establish how cost should be shared.

> Final order settlement requires reconciled WIP, approved time, loss and service cost. An open order may carry supported WIP through period close. A final settled order may not hide an unexplained residual.

*[Existing late-cost principle](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L435-L437)    /    [Invoice adjustments](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23)    /    [Cost close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24)*

<a id="mp-section-20"></a>

## 20. Give the server one posting decision

**Architecture** · MP29–31 and MP47–50   /   Native Flutter and Rust

**Keep the current interface and posting authority. Connect every authorised production entry point to the same decision in Rust and PostgreSQL, including a future execution-system adapter.**

| Boundary | Required implementation |
| --- | --- |
| Request | Include stable declaration ID, operation ID, company, book, plant, order, operation, expected revision, actual quantities and units, lots, timestamps and reason. Derive actor from the authenticated session. Reject hidden privileged defaults. |
| Validation | Resolve the issued versions and current rights. Validate dates, period, materials, capacity, outstanding entitlement, inspection, units, ownership, serial uniqueness and valuation. Recheck on submit even after a successful preview. |
| Concurrency | Lock the order, affected operation, rights, lot positions, cost layers and uniqueness keys in consistent order. Re-read state. The same operation and intent returns the original result. A new key cannot consume the same declaration or exceed the residual. |
| Commit | In one authoritative transaction persist accepted event, allocations, inventory, WIP and GL where applicable, audit, receipt and durable outgoing work. A failure before commit leaves no accepted business effect. |
| Recovery | After timeout, ask for the recorded result. Show pending, rejected, committed or reconciliation required. Keep input facts. Publish later integrations from the durable queue with duplicate protection. |

### Company and role controls

Require plant-scoped release, issue, output, quality release, correction and settlement rights. Keep operator quantities visible without salary rates or restricted margin. Revalidate offline work after reassignment. Never net material across legal entities without linked commercial supply.

> The [Team server](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25) knows Stock Entry. That is a useful posting mechanism. Add production-specific validation and ownership around it. The pack provides request examples, invariants and failure responses.

*[Team guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/team/team_posting_guard.dart#L44-L71)    /    [Posting service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/lib/team/team_posting_service.dart#L188-L237)    /    [Authority and replay](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8)    /    [Permissions](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9)*

<a id="mp-section-21"></a>

## 21. Shop-floor execution and ownership

**MP29–31 and MP49.** The native Flutter workflow must work on its own. A separate shop-floor application can present assigned work, record measurements and request a declaration. Team alone authorises the released operation and commits official stock and financial effects. Assign one execution owner per operation. Transfer ownership only after accounting for queued events and issuing a new assignment revision. Reject an obsolete owner with a reason and a recovery path.

Use a stable operation ID and declaration ID shared by all clients. Save the original device, operator, quantities, units, lots, timestamps and expected revision. A pending record remains visible until an authoritative receipt identifies accepted quantity, stock effects, financial effects and current revision. On reconnect, query the receipt before resending. Changed input under the same identity fails. A correction is a new authorised event linked to the original.

### Test a duplicate across two channels

Lose the reply to a four-unit declaration and present the same event through a second client. Return the original receipt once access is verified. The order and stock still show four. Reject a changed quantity. Revoke the first device, verify its next request is refused and recover the original receipt via an authorised supervisor. Repeat with the selected adapter if enabled. A standalone product demonstration cannot close MP49.

<a id="mp-section-22"></a>

## 22. What users must be able to verify

**Operations** · MP47–55   /   Native workspaces, reporting and migration

**Use the existing O03–O08 screen families. Give each user an actionable queue and an unbroken path from a displayed result to its inputs.**

| Role | Native Flutter workflow and evidence |
| --- | --- |
| Planner | Link demand and master schedule to time-phased materials and a resource timeline. Select a shortage to see affected customers, alternatives, firm supply and the cost of moving work. Compare plan revisions before release. |
| Supervisor | Show released, paused, short, overdue, held, completed and unsettled orders. Inspect bottlenecks, actual setup, yield, scrap and outstanding input. Preserve company, selected operation, draft and filters across panes. |
| Operator | Offer assigned jobs, large start, pause, scan and output actions. Show good, held, rejected and remaining quantities. Preserve failed scans and pending declarations. Never display local capture as a confirmed receipt. |
| Warehouse and quality | Trace lot and serial paths, reserved and staged material, supplier custody, samples, expiry, holds and release. Separate physical counts from ownership and financial value. |
| Finance and management | Show WIP ageing, material and time variance, actual versus standard, abnormal loss, recovered value and cost of poor quality. Drill to direct voucher and affected layer by cutoff. Export only authorised fields. |

### Performance example

For 360 planned production minutes, 300 running minutes, 90 total pieces, 81 good and an ideal three minutes per piece, availability is 83.33%, performance 90% and quality 90%. Using unrounded factors gives **67.5% overall equipment effectiveness**. Exclude planned downtime once and define zero-denominator behaviour.

### Cutover and recovery

Import released snapshots, actual use, pending declarations, staged lots, work completed, open custody and one WIP opening. Reconcile amounts by order. Resume only outstanding work. Restore around a lost reply and verify the external outcome before resending.

*[Screen catalogue](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/2e9ffcfdb72b76b0f4209a6dd8abed9bdfc14421/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2452-L2607)    /    [Reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26)    /    [Migration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)    /    [Recovery](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35)    /    [Performance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36)*

<a id="mp-section-23"></a>

## 23. Fit the work into the existing plan

**Delivery** · Required assignments   /   Two milestones and five workstreams

**[M3-T30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32) integrates manufacturing by 15 March. All five streams start their assigned work before integration. See the [complete task map](production/PRODUCTION_WORKSTREAMS.csv).**

| Existing owner | Required manufacturing responsibility |
| --- | --- |
| A · Finance and multi-company | [Scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6), [authority](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8), [profiles](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17), [reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). Freeze activation, commercial links, approval, WIP, overhead, variance and correction rules. Reconcile both cost policies where offered. |
| B · Inventory and costing | [Reservations](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [movement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21), [layers](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22), [charges](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23), [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). Deliver shared allocation identity, lots, measured issues, outputs and cost propagation. Keep basic W09 separate. |
| C · Trading and rebates | [Demand](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11), [purchasing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13), [production integration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). Own production business rules, MPS, MRP, outside processing and firm supply. Name a production lead within the stream. |
| D · Flutter and distribution | [Linked history](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25), [Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30), [native controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31), [performance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36). Prove planner timelines, keyboard entry, tablet operation, labels, accessible errors and restricted costs. |
| E · Migration and reconciliation | [Generated postings](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33), [open work](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34), [restore](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). Prove command identity, connectors, restart, imported WIP and reconciliation of real server receipts. |

### Required decision points

**By 15 January**, agree product scope and freeze sample books. **By 31 January**, demonstrate one official partial production declaration and a reproducible net plan. **By 15 February**, add repeated partials, dated finite scheduling and supplier processing. **By 28 February**, reconcile a populated cross-period order and recover interrupted work.

> Use these as feasibility checks. If the first official posting or the February cost bridge slips, reforecast the March and May targets. Keep the existing five workstreams and full pilot duration.

*[Delivery plan](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/main/docs/team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams)    /    [M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)    /    [M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)    /    Dates are existing targets or feasibility checks.*

<a id="gates"></a>

<a id="mp-section-24"></a>

## 24. When to accept manufacturing

**Decision** · MP56–60   /   Evidence required for approval

**Qualify the standard production path on a factory profile in M3. Keep the distribution-only profile operational. Specialist lean and process costing can remain deferred. Use M4 to prove sustained operation after the underlying controls work.**

| Existing decision | Required evidence on the same candidate |
| --- | --- |
| [M3-T35 · 24 March](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) | MP01–56. Resolve each of the 28 findings. Account for all 80 outcomes and 27 posting decisions. Pass every M3 requirement and record the M4 owners and pending operating evidence. Exercise the standard profile, declared variants, two companies with different policies and a fresh book. Preserve FC31, SW52, SP56, extension and Studio decisions. |
| [M3-T36 · 26 March](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) | MP57. Two real users on two physical devices contend for the last allocation and recover a lost response. Planner and production attest to dates and output. Warehouse, quality and Finance verify independently. Target 31 March 2027 for M3. |
| [M4 entry](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2) | MP58. Verify signed integration paths, provider limits, deployment, monitoring, restore and role revocation. Include enabled devices, scanners, printers and external execution where selected. |
| [M4-T07 · 30 April](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) | MP59. Keep the existing three-company pilot and P1–P10. Include genuine manufacturing use at one site, four full weeks and real month-end. Reconcile physical counts, quality, open WIP, value, group and member reports. Label rehearsals separately. |
| [M4-T11 · 14 May](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) | MP60. Retest changed paths, renew affected approvals and verify signed upgrades, instructions and operational support. Keep the 17 May 2027 readiness target conditional. Deployment approval remains independent. |

### Evidence rule

Record versions, profile, plant, book, role, device, inputs, expected and actual effects, time and cutoff, source links, exceptions and dated approvals. Keep private operational evidence outside public examples.

> No sign-off for missing core functionality, unexplained WIP, duplicate effects, unsafe recovery or an unresolved hold. Retain focused local checks and the planned manual CI round per milestone.

*[CI policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/main/docs/CI_POLICY.md)    /    [Pilot agreement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/main/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)    /    Retain the existing CI budget and pilot duration.*
