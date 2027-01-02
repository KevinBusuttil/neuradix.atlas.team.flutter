# Atlas Team · Project management and costing

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#settlement).** Apply PJ21 and PJ24 against one approved source balance across work, visits and projects. A draft holds only its share. Never post the same time, part, revenue or cost twice. Reconcile REP23 to REP37 before and after late adjustments.

**Specification 1.21 · Mandatory Team CRM.** A [binding project award](CORE_CRM.md#trading) shares the accepted quantity ledger with trading. CR18 and CR34 must prove one commitment, one win and no double use by a subsequent order.

**M3 · [HR and native payroll](CORE_HR_AND_PAYROLL.md#gates).** PJ16–17 require HP13, HP31, HP36–37 and HP51. Keep billing separate from payable time. Share the approved allocation and clear the estimate once. Check a [€10 true-up and €60 reimbursement](WORKED_ACCEPTANCE_CASES.md#hr-run) without exposing a worker’s salary or giving AP a second entitlement.

**Product specification 1.17 · User edition 1.15 · 2 January 2027**

Project management and costing are mandatory for the M3 Team release candidate. An individual company can keep the module inactive. Use the [native workflows](USER_FUNCTIONAL_SPECIFICATION.md#project-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#project-authority), [worked ledger](WORKED_ACCEPTANCE_CASES.md#project-run) and [release decisions](#gates). The requirements here supersede older optional treatment of the standard profile. All implementation and operating evidence remains pending.

Sections 2–5 record the reviewed 1.16 implementation and regression risks. Pinned links identify historical observations. Apply the required outcomes in those sections with sections 6–22 and the current [command contract](projects/PROJECT_COMMANDS.md). Use the [migration-first sequence](../team/TEAM_FIRST_DELIVERY_PLAN.md#migration-priority) and the [existing evidence register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#project-evidence).

[60 checks](projects/PROJECT_ACCEPTANCE.csv) · [Findings](projects/PROJECT_FINDINGS.csv) · [Accounting decisions](projects/PROJECT_POSTING.csv) · [Technical design](projects/PROJECT_COMMANDS.md) · [Worked examples](projects/PROJECT_SCENARIOS.json) · [Task mapping](projects/PROJECT_WORKSTREAMS.csv) · [How to verify](projects/README.md)

## Contents

1. [Mandatory project management and costing](#pj-section-1)
2. [What exists and what is qualified?](#pj-section-2)
3. [The quotation and task controls](#pj-section-3)
4. [A draft can consume the billable work](#pj-section-4)
5. [What the margin actually measures](#pj-section-5)
6. [Which projects belong in the core?](#pj-section-6)
7. [From estimate to a workable schedule](#pj-section-7)
8. [Keep commitments out of actual cost](#pj-section-8)
9. [Value the hours even when they are free](#pj-section-9)
10. [Follow the item, purchase and job](#pj-section-10)
11. [Invoice the same unit only once](#pj-section-11)
12. [Separate work, invoices and revenue](#pj-section-12)
13. [Where should the cost sit?](#pj-section-13)
14. [One job from purchase to part billing](#pj-section-14)
15. [Reconcile March and continue in April](#pj-section-15)
16. [Retention, exchange and group work](#pj-section-16)
17. [The project manager’s Flutter workspace](#pj-section-17)
18. [Team posting authority](#pj-section-18)
19. [Carry unfinished work through migration](#pj-section-19)
20. [What Finance must sign at close](#pj-section-20)
21. [M3 needs evidence from all five streams](#pj-section-21)
22. [M4 operating and release evidence](#pj-section-22)

<a id="pj-section-1"></a>

## 1. Mandatory project management and costing

Qualify an external time-and-materials assignment, a fixed-fee engagement with staged acceptance, an internal assignment and capital construction. Require an active customer project through estimate, plan, approval, use of resources, contract review, invoicing, settlement and close. A native screen, a draft invoice or an imported opening balance alone cannot qualify this workflow.

| Decision | Required outcome |
| --- | --- |
| M3 product | Qualify PJ01–56, resolve the M3 aspects of all 28 findings and prove PV01–32. On the same build require PJ57, operational and Finance decisions and controlled contention on two devices. |
| M4 operation | Qualify PJ58 before pilot entry, PJ59 over four real weeks through close and PJ60 on the signed release pair. Preserve every other mandatory decision. |
| Authority | Keep Flutter and Rust. Authenticate the actual operator and bind company, book and approval. Reserve reversibly, consume work on official posting, preserve typed corrections and reconcile allocations once. |
| Margin | On the worked fixture reconcile the old €740 result to €100 earned margin. Show net invoicing, recognised revenue, eligible and incurred costs, tax, commitments and cash as distinct amounts. |
| Scope | Enforce the standard profile and project budget controls. Keep general budgeting outside the project profile separately selectable. Preserve ordinary trade and direct asset acquisition without a project. |

The initial review recorded seven conflicts, ten partial areas and eleven unproven areas. These are engineering findings, with release decisions to be recorded against a candidate.

<a id="pj-section-2"></a>

## 2. What exists and what is qualified?

**Evidence** · Product 1.16   /   User edition 1.14   /   Source review

**The strongest evidence is a working design for simple service billing. The most important missing evidence is a reconciled project from approved estimate to final financial close.**

| Inspected source | What is present | Limit of that evidence |
| --- | --- | --- |
| [Workspace](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/workspaces/projects_workspace.dart#L7-L44) and [records](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/projects_module.dart#L17-L77) | Projects, tasks, time, expenses, dates, status and a default selling rate. | No complete project breakdown, resource plan, frozen budget, cost rate or close procedure in these definitions. |
| [Local tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/test/projects_test.dart#L104-L135) | The test expects €545 on a draft, two rows marked billed and no second bill on the next sequential call. | It does not establish approval, abandoned-draft recovery, concurrent billing or Team posting. |
| [Profit test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/test/projects_test.dart#L160-L179) | The test expects €345 invoiced, €45 expense, seven hours and €300 margin. | No labour value is deducted. A test passing that expectation cannot establish project profit. |
| [Rust authority](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25) | Sales, buying, stock, expense, journal, payment and deposit posting types already exist. | No project-specific claim or cost control was identified in the inspected server source and migrations. An invoice field can be present without enforcing rights. |
| [Specifications](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L227) and [tasks](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#L5730) | F20 and A25 cover selected basic operations. A25 maps to M3-T30. | O09 sets a direction. The detailed posting, lifecycle, evidence and release requirements remain incomplete. |

### Review method

Compared the native project paths, adjacent modules, tests, current specification, screen catalogue, Team baseline and all 49 issue records. Checked the app pin against backend main. Rust and SQL file identities match across those revisions.

> Partial means relevant code exists. Conflict means an inspected rule produces or permits a different result. Unproven means the inspected evidence is insufficient. None is a completion percentage.

*[Team pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/tool/team_backend.pin#L1-L7)   /   [Backend main 31d96c7](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/31d96c7771b40f75ffb075c92e1de96658bb5504)   /   [Local test setup](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/test/projects_test.dart#L22-L44)   /   No application or pilot run.*

<a id="pj-section-3"></a>

## 3. The quotation and task controls

**Project management** · Scope, authority and approvals

**A saved quotation, a valid contract and permission to start work are three separate decisions. The project needs to preserve which decision authorised each change.**

| Observed path | Evidence | Required result |
| --- | --- | --- |
| Quote conversion | The [action](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/hub_project_actions.dart#L17-L28) checks a saved, submitted quotation. The [status logic](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/selling/quotation_status.dart#L22-L42) separately knows about acceptance, rejection and expiry. | Check accepted revision and remaining awarded scope on the host. A declined or expired, unaccepted quote cannot release a customer job. Replaying a conversion returns the same award. |
| Company and role | The [conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/hub_project_actions.dart#L44-L59) supplies a manager role and does not explicitly copy the owner company. The [engine](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/platform/core/src/document_engine/document_engine.dart#L53-L67) can derive context from supplied roles. | Bind the signed-in actor, company, book and customer. Validate the project against the quote owner. Prove denial after a company switch. No data leak is presumed. |
| Task selection | The [task and time schema](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/projects_module.dart#L40-L77) links both project and task. A task may have no project. The entry shows a selling rate and billable flag. | Enforce an eligible leaf task of the same active project. Require a worker, time interval, reviewer and approved cost basis. Block duplicate or overlapping claims. |
| Project status | The [billing action](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/hub_project_actions.dart#L29-L38) needs an ID. The project offers Open, On Hold, Completed and Cancelled. | Define which activities remain legal at each transition. Permit controlled final billing after work ends. Do not silently allow new scope or new spend. |

### A decisive test

Take one submitted but rejected quote and one accepted award for two deliverables. Try a second conversion after a lost response. The first must refuse. The second must create only the approved shares, with an auditable remaining balance.

*[Quotation metadata](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/selling/selling_module.dart#L29-L38)   /   [Billing action](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/hub_project_actions.dart#L62-L78)   /   [Quotation task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11)   /   [Access control](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9)*

<a id="pj-section-4"></a>

## 4. A draft can consume the billable work

**Billing risk** · Trace from entry to official invoice

**The code saves an invoice draft and then changes the individual source rows. The user can reach invoice review after those rows already say billed.**

| Step | What the source does | Failure to test |
| --- | --- | --- |
| 1 · Select | [Preview](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L35-L66) reads billable time without an approval check. It requires submitted expenses. There is no work-through date argument. | A future or unapproved entry could enter today’s invoice. A newly approved expense can change the set after review. |
| 2 · Price | [Rate selection](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L156-L163) treats a zero rate as a request to use the project default. | An explicitly waived hour at a €75 default can become a €75 charge. A missing rate and a free hour need different meanings. |
| 3 · Save | [Invoice lines](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L104-L141) contain item, text, quantity and price. The draft carries a project link. | No durable source quantity per invoice line is evident here. Editing or removing a line can leave the source selection out of step. |
| 4 · Mark | [Source updates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L141-L153) save time rows and update submitted expense fields after saving the draft. | Stop between writes, abandon the draft or start two runs. Prove no stranded or double-billed shares. The existing test covers a sequential repeat only. |

### Required replacement

Reserve approved amounts against a versioned proposal with a visible owner and expiry. Reject a stale proposal after an edit. Post the invoice and consume exact reservations in one host decision. Release discarded shares and expose the remaining balance.

> A credit corrects a financial document. It restores billable work only if the authorised correction explicitly reopens that share. A commercial discount alone never does.

*[Billed-field permissions](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/buying/buying_module.dart#L159-L164)   /   [Draft assertion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/test/projects_test.dart#L118-L134)   /   [Current O09 promise](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2793-L2805)*

<a id="pj-section-5"></a>

## 5. What the margin actually measures

**Costing risk** · A reproducible comparison   /   Synthetic euros

**The report compares submitted invoice grand totals with submitted linked expense net amounts. It displays hours separately. It never multiplies hours by a labour cost rate in this calculation.**

| Calculation | Why it matters |
| --- | --- |
| [Invoice basis](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/aggregating_reports.dart#L613-L619) | The server verifies [grand total as total plus tax](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L970-L974). A €700 net invoice with €140 output tax contributes €840 to this column. Tax collected for the authority is not project revenue in this example. |
| [Cost basis](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/aggregating_reports.dart#L621-L627) | One €100 net Expense contributes €100. This loop does not gather payroll cost, stock consumption or an accrued subcontract receipt. The €740 difference is labelled margin. |
| [Time basis](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/aggregating_reports.dart#L629-L642) | Logged hours and the current value of unbilled time appear separately. The calculation does not establish approved cost, an as-of rate or remaining reimbursable expenses. |
| [Presentation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/report_summary.dart#L294-L314) | The summary totals the margin column. A clear label and reconciliation are needed before a manager can use it for pricing, forecasts or project closure. |

### Bridge to an earned result

Start at €740. Remove output tax of €140. Deduct labour €320, materials €90 and subcontract cost €240. Add €150 earned under the approved policy but awaiting the final invoice. The result is **€100**.

If that last €150 has not been earned, the same posted invoice and costs would give a **€50 loss** on a €700 recognised basis. An unbilled timesheet by itself cannot settle that accounting question.

> These results apply the inspected formula to invented document totals. They are independent calculations, not a screen capture or an observed customer discrepancy.

*[Profitability loop](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/aggregating_reports.dart#L644-L674)   /   [Report navigation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/screens/reports_screen.dart#L47-L48)   /   [REP23 target](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L443)   /   [Finance reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26)*

<a id="pj-section-6"></a>

## 6. Which projects belong in the core?

**Required scope** · Company configuration   /   Product qualification

**Support service companies, contractors, internal departments and manufacturers with one cost model. Make the ordinary workflows testable even when a particular company never activates them.**

| Profile | Minimum usable outcome |
| --- | --- |
| Time and materials | Bill approved hours, quantities, travel, expenses, materials and fees. Keep employee cost, customer price, caps, markups, discounts and write-offs separate. Use effective contract versions. |
| Fixed fee or milestone | Approve deliverables, evidence, billing percentages and completion dates. Compare accepted value, amounts invoiced, deposits, cash and revenue independently. Support completion-based and qualifying over-time examples. |
| Internal or non-billable | Permit work with no customer. Control budgets, actual cost, responsibilities, benefit owner and close. A free support task still consumes resources. No artificial customer invoice is required. |
| Own construction | Accumulate eligible costs against an asset under construction. Permit partial commissioning by component. Route training, maintenance or abnormal waste to the appropriate expense policy. |
| Job linked to production or service | Peg demand to a project, track outside work and precisely allocate a finished unit or service. Keep the existing manufacturing and service lifecycles intact. |

### What remains a separate decision

Keep complex concession contracts, public-sector encumbrances, industry-specific certification, multi-funder waterfalls, complex investment eliminations and national engines beyond F27 outside the standard profile. Preserve existing records and govern specialist features explicitly.

> Move basic unbilled and deferred balances, progress review and controlled retention into a bounded standard profile. This expands the former F20, G12 and A25. Specialist accounting still needs separate policy and evidence.

*[Existing exclusions](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L96-L97)   /   [BP10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/BUSINESS_WORKFLOW_PRIORITIES.csv#L11)   /   [F20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L227)   /   [G12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L374)   /   [A25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L880)*

<a id="pj-section-7"></a>

## 7. From estimate to a workable schedule

**Planning** · Work breakdown, capacity and progress

**Every posted hour, material issue and billing line must lead back to a budgeted piece of work. Managers must also see work that is late or over budget before invoicing.**

| Control | Required behaviour |
| --- | --- |
| Estimate and award | Version quantities, crew hours, cost and selling rates, burden, subcontract quotations, risk allowance, tax assumptions and target margin. Freeze the accepted quote and approved changes. A template creates new IDs, never historical postings. |
| Work breakdown | Use project → phase → work package → activity. Track accountable person, priority, calendar, planned effort, acceptance evidence and remaining work. Sum leaves once. Reject cycles, posted-node deletion and hidden reparenting of history. |
| Dependencies | Support finish-to-start, start-to-start and finish-to-finish with explicit lag, a working calendar and constraints. Compare a frozen baseline with current dates, float, critical path and bottlenecks. Preserve prior baselines. |
| Capacity | Book named people, skills, equipment and crews against working hours, leave, shifts and shared factory reservations. Distinguish a proposal from a firm booking. Show overload and test a change before moving confirmed work. |
| Progress | Record actual starts, time remaining, delivered units and signed acceptance. Keep issues, risks, change requests, evidence and actions with owner and due date. Closing a task cannot post revenue. |

### A small scheduling test

Design takes two days. Installation takes three and a parallel inspection takes one, both after design. Handover takes one after both. The earliest finish is workday six. Inspection has two days of float. Sharing one crew across the parallel work makes the earliest feasible finish day seven.

> Approve a one-day extension on the constrained plan. Preserve the six-day baseline, the reason, the approver and any agreed cost or customer change.

*[Current task fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/projects_module.dart#L40-L57)   /   [O09](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2781-L2805)   /   [Scheduling reference](https://www.gao.gov/assets/gao-16-89g.pdf#page=23)   /   [Integration task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)*

<a id="pj-section-8"></a>

## 8. Keep commitments out of actual cost

**Budget control** · Baseline, revised plan and forecast

**One purchase can appear as a request, order, receipt and invoice. Counting each stage as additional spend makes a project look more expensive every time the paperwork advances.**

| Budget control | Amount in the example |
| --- | --- |
| Approved budget | €1,200. Preserve the original and each approved revision by period, work package and cost category. Track transfers with both sides and separate scope changes from forecast revisions. |
| Order and receipt | A €400 order replaces its request. A €240 accepted service becomes an actual and leaves €160 outstanding. A €200 invoice clears €200 of the receipt accrual and leaves €40 accrued. It adds no further €200 cost. |
| Cost to date | Labour €320, consumed materials €90, reimbursable expense €100 and accepted subcontract work €240 total **€750**. |
| Available to commit | €1,200 budget less €750 actual and €160 open commitment leaves **€290**. Set warning and stop limits. An override must have an amount, expiry, reason and approver. |
| Forecast at completion | Remaining contractual work €160 plus €90 uncommitted effort gives €250 remaining. Forecast cost is **€1,000**. Budget headroom is **€200**. If the estimate already includes the order, never add it again. |

### Make the budget decision safe

Lock the affected funding lines in a deterministic order. Two buyers each request €200 from the €290 balance. At a hard limit only one can proceed. Show the other user €90 remaining and the route to a reviewed exception.

> A cost budget is different from the selling ceiling. Show expected final revenue, cost, cash timing and forecast margin together. Flag work without funding and a forecast loss for review.

*[F12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L192)   /   [Budget screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2547-L2570)   /   [FC32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/finance/FINANCE_ACCEPTANCE.csv#L33)   /   [Finance owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10)*

<a id="pj-section-9"></a>

## 9. Value the hours even when they are free

**Labour and expenses** · Resource cost   /   Approval   /   Payroll bridge

**An employee can cost €32 an hour, sell for €75 and spend part of the day on unbillable work. Time approval, internal cost and customer entitlement must each have their own result.**

| Control | Required decision |
| --- | --- |
| Who and when | Record person or authorised crew, project, task, work date, local zone, start, end, breaks and activity. Reject negative time and overlapping shifts. Split cross-midnight work. Separate overtime cost premium from selling entitlement. |
| Review | Submit a weekly sheet with line-level return, correction and resubmission. Separate worker from reviewer where required. Keep signed versions and notes. Exclude rejected hours. Reverse approved cost before replacing a posted entry. |
| Value | Resolve cost by person or grade, pay basis, activity, shift and effective date. Resolve price from the agreement independently. Distinguish a blank rate, an explicit zero and a missing required rate. Preserve the applied versions and precision. |
| Account | An operational record alone never creates financial cost. When existing payroll or a journal already owns expense, attach its exact share. Otherwise use an approved accrual with a clearing and true-up process. Restrict pay detail to authorised roles. |
| Travel and expenses | Retain receipt, currency, recoverable tax, mileage or per diem, employee advance, supplier link and reimbursement. Detect duplicate claims. A customer recharge can have a separate markup and tax decision. |

### Ten hours on the job

Approve eight chargeable and two internal hours at €32 cost per hour. Cost is €320. At €75 per billable hour customer entitlement is €600. Under a €330 final payroll allocation replace or clear the €320 estimate and recognise only the €10 difference.

> Do not expose a worker’s pay rate in a billing proposal. A project manager may see an approved aggregate cost even when individual pay evidence is restricted.

*[Timesheet schema](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/projects_module.dart#L60-L77)   /   [Existing expense fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/buying/buying_module.dart#L145-L166)   /   [Rate fallback](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L156-L163)   /   [Role check](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/platform/core/src/document_engine/document_engine.dart#L53-L67)*

<a id="pj-section-10"></a>

## 10. Follow the item, purchase and job

**Source ownership** · Inventory, subcontracting and production

**Every project cost must name the event that created the financial effect. Linking an existing purchase, issue or journal to a project must never create that effect again.**

| Source | Required control |
| --- | --- |
| Supply plan | Raise a request from a shortage against the authorised activity. Carry project, work package and cost category through order, partial receipt, invoice, credit and return. Split shared lines by exact quantity or value. Preserve unassigned residuals. |
| Service or subcontract | Accept a measurable quantity with inspection, evidence and remaining order value. Separate rejected work, disputed invoices and supplier retention. Accrue accepted work once and clear against matched bills. |
| Stock and sites | Reserve a selected quantity under its Inventory Profile. Moving a tool or material to the job site need not consume it. Issue the actual layer and return the exact eligible share. Separate customer-owned goods, scrap, damage and reusable equipment. |
| Late cost | A supplier price, landed charge or stock-close adjustment follows the original quantities. Show old and revised cost, the booking period and the earlier reported view without changing historical facts. |
| Manufactured output | Trace a bespoke production order to demand and actual output. Choose a finished issue or a controlled direct transfer. Do not charge both component consumption and finished output to the same customer project. |
| Field service | A technician can consume a part through a service job or the project. Set one owner for stock, labour and billing. Warranty work still has a cost. Block a second sale through the other route. |

### Test an exact return

Reserve six units, move four, issue four at €30 and return one. Net project material cost is €90. Release unused reservations and retain the original lot and cost references. A later €2 increase per consumed unit adds €6 without another physical issue.

*[Inventory authority](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/INVENTORY_PROFILES.md#authority)   /   [Field job invoices](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/field_service/job_service.dart#L124-L206)   /   [Factory cost](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/CORE_MANUFACTURING_AND_PLANNING.md#gates)   /   [Stock close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24)*

<a id="pj-section-11"></a>

## 11. Invoice the same unit only once

**Commercial controls** · Time, materials, fees, deposits and corrections

**Show the user exactly what is eligible, what another draft holds, what is already invoiced and which amounts need approval. Make that calculation reproducible for a past date.**

| Billing route | Required decision |
| --- | --- |
| Time and materials | Filter by customer, agreement, currency, cutoff and approved work. Allow a partial quantity, exclusions, negotiated price, minimum increment, expense markup and authorised write-off. A zero fee keeps its reason. |
| Fixed fee | Agree the event, deliverable and approver for each milestone. Enforce cumulative entitlement, including variations. Allow partial certification, disputed portions and a final residual. Forecasts alone cannot release invoices. |
| Funding and caps | Assign a payer and eligible share. Enforce line, period and total ceilings. Under an €800 ceiling on €850 eligible work, hold €50 for decision. Never discard work or silently increase the approved contract. |
| Advances | Record a €300 advance once. Against a €700 invoice before tax, apply €300 and leave €400 in this tax-free subcase. Cash received cannot generate a second €300 of income. Track unapplied amounts and refunds. |
| Corrections | A quantity error may reopen exactly the credited units after approval. A price concession reduces consideration without re-creating work. Link credits, settlement reversal, corrected tax, reissue and write-off to original lines. |

### Concurrency and expiry

Two users select the same eight approved hours. The first reserves six. The second may claim only two unless the first draft is released. Revoking that draft returns six. A print, export, retry or copied proposal cannot create a fresh entitlement.

> Use one Team command for each official effect. Revalidate contract revision, work approval, user permission and period immediately before commit. Show the official receipt after a lost reply.

*[Current billing path](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/projects/project_billing.dart#L88-L153)   /   [Sales link](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/selling/selling_module.dart#L110-L113)   /   [Required commercial controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/CORE_SALES_AND_PURCHASING.md#gates)   /   [Team authority](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/team/team_posting_service.dart#L26-L45)*

<a id="pj-section-12"></a>

## 12. Separate work, invoices and revenue

**Recognition** · One fixed fee   /   Two distinct decisions

**A status change, a progress percentage and an invoice each describe something different. Revenue needs a documented policy, a satisfied obligation and evidence for the period.**

| Step | Illustrative fixed-fee policy |
| --- | --- |
| Agree terms | One €12,000 obligation qualifies for recognition over time in this example. Finance has approved a cost-based progress measure. Identify promises and allocate consideration before applying the measure. A point-in-time contract follows a separate acceptance rule. |
| First review | Eligible cost is €3,200 against an €8,000 estimate. A €200 abnormal cost is expensed and excluded from progress. At 40% the cumulative earned amount is €4,800. Against €3,000 billed, the conditional right is €1,800. Actual expense is €3,400 and earned margin €1,400. |
| Estimate revision | A supported re-estimate raises eligible total cost to €10,000. At 32% cumulative revenue becomes €3,840. Record a €960 reduction in the authorised period. The remaining contract asset is €840 and cumulative margin €440. Preserve the earlier version. |
| Further billing | Bill €2,000 more without further performance. On this single contract, €5,000 billed exceeds €3,840 earned by €1,160. Clear the €840 asset and credit a €1,160 contract liability. Never recognise the entire second invoice again. |

### Exceptions need decisions

Require explicit reviews for variable fees, progress that cannot be measured reliably, pending claims, price revisions, changed scope and expected losses. Test an obligation recognised at handover with an invoice raised in advance. No performance is inferred from that invoice.

> The worked policy is illustrative. Finance must determine the reporting framework, enforceable rights, transfer pattern, measurement and loss treatment. Keep different contracts separate and distinguish unconditional receivables from conditional rights.

*[IFRS 15](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-15-revenue-from-contracts-with-customers/)   /   [IAS 37](https://www.ifrs.org/issued-standards/list-of-standards/ias-37-provisions-contingent-liabilities-and-contingent-assets/)   /   [Current G12 exclusion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L374)   /   [Financial close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17)*

<a id="pj-section-13"></a>

## 13. Where should the cost sit?

**Cost classification** · Expense, inventory, contract cost and capital work

**Use the project as the common reference for work and cost. Determine the financial destination for each approved share before moving any balance.**

| Destination | Required behaviour |
| --- | --- |
| Current expense | Completed service for the current period generally flows through the designated expense or cost-of-sales route under the approved policy. Use the posted value, including non-recoverable charges. Tag already posted amounts without another debit. |
| Inventory or factory WIP | An unfinished manufactured unit stays under production costing. Track project exposure separately. On transfer, consume the eligible amount once. Preserve labour, overhead, scrap, yield and later adjustment links. |
| Contract fulfilment cost | Capitalise only when the approved accounting criteria are met. Capture the connected future work and recoverability review. Release or impair through documented events. Do not equate any unbilled cost with an asset. |
| Asset construction | Link the accepted equipment, installation, issued stock and eligible own work to the fixed asset construction record. Commission by component when ready. Retain the cost history while removing it from available project balances. |
| Internal services | Allocate a controlled pool under an approved driver. If €1,000 is shared by 30 and 20 hours, allocate €600 and €400. If the pool already contains depreciation, exclude it from any second machine-rate charge. |

### Cross-module acceptance

Use FA12. Combine €10,000 equipment, €1,000 installation and €1,000 issued stock. Hold €12,000 in construction, exclude training and delay depreciation until readiness under the chosen policy. Transfer €9,000 then €3,000. At no stage can the same cost remain open in both ledgers.

> Keep a direct construction route when general project management is disabled. A company must be able to acquire an asset without first operating a customer project.

*[FA12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/assets/ASSET_ACCEPTANCE.csv#L13)   /   [Construction controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/CORE_FIXED_ASSETS.md#fa-section-7)   /   [IAS 2](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)   /   [IFRS 15](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-15-revenue-from-contracts-with-customers/)*

<a id="pj-section-14"></a>

## 14. One job from purchase to part billing

**Worked case** · March 2027   /   Synthetic EUR ledger

**Start with €2,000 in bank and ten owned units worth €300 against €2,300 equity. The job earns €850 from eight chargeable hours, one expense and three units. Two hours await billing.**

| March event | Actual cost | Earned | Invoiced net | Still eligible |
| --- | --- | --- | --- | --- |
| Eight billable hours × €75 | 256 | 600 | 450 | 150 |
| Two internal hours | 64 | 0 | 0 | 0 |
| Reimbursable expense | 100 | 100 | 100 | 0 |
| Three units × €50 sold | 90 | 150 | 150 | 0 |
| Accepted outside service | 240 | 0 | 0 | 0 |
| Total | 750 | 850 | 700 | 150 |

### How to reproduce it

Cost all ten hours at €32. Post €320 against labour clearing. Receive an expense for €100 plus €20 recoverable tax, unpaid. Issue four units at €30 and return one at its original cost. The remaining stock is seven units worth €210.

Accept €240 against an order for €400. Match €200 plus €40 recoverable tax. The open commitment is €160 and unmatched receipt accrual €40. Leave the supplier bills outstanding.

Bill six hours, the expense and three units for €700 plus €140 tax. Collect €600. Under this case’s assumed performance evidence, recognise the remaining €150 with a conditional contract asset. Customer receivable is €240. March margin is **€100**, or **11.76%** of earned revenue.

> Test deliberately withholding performance evidence. Keep the €150 visible as operational work for review. Without recognition the margin is negative €50. A commercial flag cannot decide this branch.

*[Current report basis](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/aggregating_reports.dart#L613-L659)   /   [Tax and totals](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L970-L974)   /   [Revenue policy reference](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-15-revenue-from-contracts-with-customers/)   /   Inputs and postings are in the pack.*

<a id="pj-section-15"></a>

## 15. Reconcile March and continue in April

**Worked case** · Before closing income and expense accounts

**The test must balance the book as well as the project. Supplier balances, stock and cash can move on dates different from the dates that change job margin.**

| Balance in euros | March Dr | March Cr | April Dr | April Cr |
| --- | --- | --- | --- | --- |
| Bank | 2,600 | — | 3,020 | — |
| Stock | 210 | — | 210 | — |
| Receivables | 240 | — | — | — |
| Contract asset | 150 | — | — | — |
| Recoverable tax | 60 | — | 68.80 | — |
| Project expense | 750 | — | 754 | — |
| Opening equity | — | 2,300 | — | 2,300 |
| Supplier balances | — | 360 | — | 412.80 |
| Receipt accrual | — | 40 | — | — |
| Labour clearing | — | 320 | — | 320 |
| Output tax | — | 140 | — | 170 |
| Earned revenue | — | 850 | — | 850 |
| Trial balance | 4,010 | 4,010 | 4,052.80 | 4,052.80 |

### April continuation

Invoice the remaining €150 plus €30 tax against the contract asset. Collect €420, covering the earlier €240 and new €180 receivables. Match the outstanding €40 accrued service at €44 plus €8.80 tax. Charge the €4 difference once. Cancel the unused €160 order balance with approval.

The final project margin is **€96**. The project is billed in full, the contract asset and open commitment are zero, and Finance retains responsibility for settling supplier and labour clearing balances.

> Restore the March snapshot and repeat April. Reproduce the original March report after the April activity. A second attempt must not generate another €150 of income or another €4 of cost.

*[Cutoff controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/CORE_FINANCE.md#L140)   /   [Original and later evidence](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/HISTORICAL_IMPORT.md#L59-L82)   /   Control totals are independent of the Atlas report.*

<a id="pj-section-16"></a>

## 16. Retention, exchange and group work

**Commercial boundaries** · Use independent cases for each policy

**A project can span a group while its cost, debt and revenue belong to specific legal entities. A single shared project code cannot authorise cross-company postings.**

| Scenario | Required proof |
| --- | --- |
| Retention | On a €10,000 contract certify 40% then 80% cumulatively. With 10% retention capped at €500 in total, hold €400 then €100. Invoice €3,600 then €3,900 under the example terms. Release €500 once when authorised. Cumulative certification remains €8,000. |
| Classification | Separate certification from earnings. Classify a retained amount according to remaining conditions and the enforceable right to payment. Withholding alone does not determine income. Supplier retention needs a separate payable and release process. |
| Foreign supplier | Recognise 1,000 currency units at €0.90. If the outstanding monetary liability is revalued at €0.93 then paid at €0.95, show €30 then €20 exchange loss. Keep the historical €900 project input distinct from the later FX analysis. |
| Group staffing | Company A supplies €300 of labour to B for €400. B earns €650 externally and has no other cost in this example. A earns €100, B earns €250. Eliminate the €400 internal sale and cost and reconcile €350 group profit. Match reciprocal debt separately. |

### Existing construction code

The [valuation helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/construction/valuation_service.dart#L43-L82) calculates cumulative deltas and retention. Its [invoice path](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/construction/valuation_service.dart#L90-L134) uses local submission before saving the valuation. The [Team guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/team/team_posting_guard.dart#L85-L103) rejects a local Sales Invoice submission while active. Exercise the same issue for retention release.

> Preserve the specialist module and its tests. Reuse its business examples only after proving server posting, approval, corrections, project allocation and one release on the signed pair.

*[Construction link](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/modules/construction/construction_module.dart#L26-L43)   /   [Release](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/construction/valuation_service.dart#L149-L189)   /   [Tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/test/valuation_service_test.dart#L78-L151)   /   [IAS 21](https://www.ifrs.org/issued-standards/list-of-standards/ias-21-the-effects-of-changes-in-foreign-exchange-rates/)   /   [Group policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/MULTI_COMPANY.md#trade)*

<a id="pj-section-17"></a>

## 17. The project manager’s Flutter workspace

**User experience** · O09, O01 and REP23   /   Native desktop and field entry

**Keep the project list beside the selected activity. Let a manager answer three questions without changing context. What is late? What will it cost to finish? What can be billed today?**

| Role | Primary view | What remains visible |
| --- | --- | --- |
| Project manager | Switch between work breakdown, calendar, dependencies and exceptions. Compare approved and current plans. Assign a resource or request a change. | Owner, baseline, remaining effort, forecast finish, workload conflicts, funding and open decisions. |
| Contributor | On desktop or mobile, start or enter time, attach receipts, record materials, submit the week and amend a rejected line. | Approved task, permitted date, work status, returned reason and pending sync. Hide private rates. |
| Buyer or storekeeper | Open a shortage beside an order, delivery, service acceptance or stock issue. Split one source across activities. | Budget available, commitment, source share, owner, quantity and trace. No additional issue merely for assigning cost. |
| Billing officer | Keep eligible work next to the proposal. Edit quantities, explain exclusions and inspect rounding, caps, retention, tax and advances. | Reserved by whom, expires when, approved value, invoice result, remaining work and blocked reason. |
| Controller | Drill from margin to source, task, posting, billing line, journal, payment and reversal. Return to the same filtered report. | Company, book, currency, cutoff, recorded version, basis and unresolved balances. |

### Use familiar Atlas controls

Support tabs, resizable split panes, persisted columns, keyboard entry, focus restoration, accessible text alternatives for Gantt bars and meaningful labels for status. Use server paging and totals under the same permissions. Keep timesheet entry usable offline, with a visible queue and conflict resolution on return.

> A configurable form can expose an approved field. It cannot grant cost access, replace a server calculation or turn an offline draft into an official posting.

*[Existing screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2781-L2805)   /   [Budget workspace](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2547-L2570)   /   [Atlas Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/ATLAS_STUDIO.md#decision)   /   [Native workflow task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31)*

<a id="pj-section-18"></a>

## 18. Team posting authority

**Technical design** · Rust authority   /   PostgreSQL transaction   /   Flutter client

**Use the existing posting transaction for the official document. Add the controlled project allocations to that same decision so a retry cannot create either an extra invoice or an orphaned charge.**

| Boundary | Required behaviour |
| --- | --- |
| Preview | Return exact source shares, source and approval versions, currency, rate, policy revision, expected postings, expiry and blockers. Preview has no official invoice number or financial effect. |
| Reserve | Lock the approved quantities and applicable cap in a stable order. Store the proposal, actor, company, book, expiry and remaining quantity. Handle cancellation and expiry by a recorded release. |
| Post | Authenticate the current principal. Recheck permissions, approvals, period, remaining rights and revisions. Commit the invoice, tax, allocations, claim consumption, audit, response and outgoing work together. Roll everything back on failure. |
| Replay | An identical authorised request returns the original receipt. Reject different content under that key. A new key must still fail if the same economic share has already been consumed. Never trust a client-side billed flag. |
| Correct | Retain original quantities, prices, cost and allocation decisions. Issue linked credits, reclassifications or adjustments. Reopen only the quantity explicitly authorised and keep prior reports reproducible. |

### Where to integrate

The [server transaction](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/store/pg.rs#L1453-L1494) already offers a useful starting point. Extend the documented input and output types, validation and storage. An agreement may generate several valid invoices. Uniqueness by project or by source document alone would wrongly block partial billing.

> Test two users reserving the last two hours, an injected failure after the invoice insert, a lost reply after commit and a revoked device requesting the original receipt. The approved ledger must contain one economic effect.

*[Posted types](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25)   /   [Posting task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)   /   [Concurrency](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8)   /   [Extension boundary](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/EXTENSION_FRAMEWORK.md#decision)*

<a id="pj-section-19"></a>

## 19. Carry unfinished work through migration

**Continuity** · Existing Atlas jobs and portable opening or history

**A trial balance can agree to the cent while the next project invoice is wrong. Take over the remaining rights and obligations as carefully as the posted amounts.**

| Mode | Required evidence |
| --- | --- |
| Existing Atlas upgrade | Inventory every timesheet and expense marked billed. Link to the actual invoice, status, line and remaining quantity. Distinguish posted, draft, cancelled, missing and ambiguous links. Quarantine uncertain work. Never clear every flag in bulk. |
| Opening only | Preserve project and task IDs, baselines, authorised changes, approved time, open purchase shares, costs to date, earned and billed measures, deposits, contract balances, retention and remaining billing rights. Link carried GL totals without posting them again. |
| Full history | Import original revisions, entries, applied shares, deferrals, corrections, closures and settlements in dependency order. Replay economic events once. Never mix a complete history with a second opening of the same balances. |
| Restart | Use stable source identity, target mapping, batch checkpoint and totals by company, book, project and period. Reject altered duplicates, resume unchanged work, retain an exception list and keep the live project unavailable until reconciled. |
| Restore | Recover an interrupted proposal with its expiry and posted receipt. Check next numbering, pending decisions, role changes and queued communications. Suppress uncontrolled outbound effects during isolated rehearsal. |

### Continuation test

Use the synthetic March position on page 15 for both import modes. The dates are inputs to an isolated test. Prove that exactly two hours remain available and €40 of accrual remains unmatched. Run April twice with the same operation identities. Compare all balances, posting counts, rights, documents and audit links.

> Keep authorised source readers and mappings in the separate migration project. Use original Atlas contracts and synthetic examples for product development. Record provenance, approved use and independent review.

*[Import rules](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/HISTORICAL_IMPORT.md#L59-L94)   /   [Engineering controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/INDEPENDENT_ENGINEERING.md)   /   [Migration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)   /   [Recovery](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35)*

<a id="pj-section-20"></a>

## 20. What Finance must sign at close

**Financial control** · REP23   /   Dates, balances and independent decisions

**A completed task, a fully invoiced job and a financially closed project are different states. Show the remaining obligation and its owner before allowing each transition.**

| Control | Close test |
| --- | --- |
| Operational completion | Confirm deliverables, cancel unused capacity and release unused stock. Resolve abandoned drafts and unapproved claims. Keep final billing open where authorised. Retain warranty or defect work separately. |
| Cost reconciliation | Bridge labour, expense, receipt accrual, stock consumption, subcontracting, overhead, reclassifications and corrections to the exact GL and non-posting allocations. Show missing, duplicate and unassigned shares. |
| Commercial settlement | Reconcile entitlement, proposals, approved write-offs, credits, invoiced net amount and remaining rights. Show deposits, retention, open AR and payments separately. A settled customer account need not imply completed work. |
| Financial close | Reconcile earned amounts, contract assets or liabilities, WIP and accruals. Resolve unowned balances. Preserve approved transfers to AR, AP or the asset register with an accountable owner. Enforce period locks. |
| Later correction | Require approval and reason before reopening. Post in a permitted period with a source link. Keep the original close, the later adjustment and any reissued report separately selectable. Re-test affected dependencies. |

### Minimum report set

REP23 must expose plan, actual, commitments, cost to complete, final forecast, cash and recognised margin. Add workload and milestones, earned versus billed, aged unbilled work, accruals, retention, WIP movements and project-to-GL exceptions. Drill through both ways.

> Use company, book, project, activity, customer, manager, category, currency, effective cutoff and recorded checkpoint. Reconcile exported totals under the same access rules. Suppress margin when the user lacks cost access.

*[REP23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L443)   /   [A31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L886)   /   [Current margin summary](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/lib/reports/report_summary.dart#L294-L314)   /   [Finance review](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17)*

<a id="gates"></a>

<a id="pj-section-21"></a>

## 21. M3 needs evidence from all five streams

**Delivery requirements** · Milestone handoffs

**Keep the existing 47 delivery tasks. Let the commercial stream coordinate one complete job. Finance owns the accounting decision and reviews it independently of the person who prepared the example.**

| Existing owner | Contribution and handoff |
| --- | --- |
| A · Finance and multi-company | [Scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6), [posting](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17) and [reporting](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). Freeze recognition, rates, budget controls, company authority and independent expected results by 15 January. |
| B · Inventory and costing | [Stock entitlement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [movement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [costing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22) and [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). Prove an issue, exact return and subsequent cost adjustment with no duplicate factory or service consumption. |
| C · Trading and rebates | [Quote](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11), [purchasing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13), [sales](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12) and [profile integration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). Assign a project owner. Show estimate through actual cost by 31 January. Preserve the existing factory and asset obligations. |
| D · Flutter and distribution | [Drill-through](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25), [Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30), [workspace](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31) and [performance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36). Prove planning, field capture, approval, billing selection, reporting and role-specific access. |
| E · Migration and reconciliation | [Commands](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33), [continuity](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) and [recovery](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). Deliver a partial invoice, abandonment, competing user and lost response by 15 February. Test the restored synthetic month by 28 February. |

### Fit the project into the migration run

Keep [#34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) first. Add one partially billed job to the linked week by 12 February and exercise close by 24 February. Submit results or explicit gaps on 25 February for the [26 February assessment](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#migration-evidence). Keep the 28 February review and all existing dependencies.

### Decision for 31 March 2027

Integrate by 15 March. Require PJ01–56, finding resolution and the posting matrix by 24 March in [M3-T35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37). On 26 March require PJ57 on the identical pair in [M3-T36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38), using two actual users on two physical devices with independent business and Finance decisions.

Require independent decisions for Project Management, contributors, Purchasing, Warehouse, Billing and Finance. Run a contested reservation and recovery of a lost reply. Missing or unsupported core behaviour, leakage of restricted rates, unowned costs, double billing, stranded entitlements, unresolved discrepancies and failed continuation block approval. Maintain the [same five workstreams](../team/TEAM_FIRST_DELIVERY_PLAN.md#project-delivery).

> Task #32 already coordinates manufacturing and fixed assets. Start the server transaction and cost reconciliation in parallel. Reforecast a missed demonstration instead of compressing evidence into the final week.

*[Migration priorities](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/team/TEAM_FIRST_DELIVERY_PLAN.md#L3-L20)   /   [M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)   /   [A25 ownership at review](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#L5730)   /   [Current ownership](projects/PROJECT_WORKSTREAMS.csv).*

<a id="pj-section-22"></a>

## 22. M4 operating and release evidence

**M4 decision** · Four actual weeks   /   Conditional 17 May 2027 target

**The first live project must prove the ordinary month-end routine. Controlled rehearsals can cover rare cases without creating false invoices, artificial project costs or sham progress in a live company.**

| Existing decision | Required evidence |
| --- | --- |
| PJ58 · M4-T01–06 | Before pilot entry prove scheduled work, secure delivery, connected payment and integration paths where enabled, monitoring, revoked access, backup and recovery. Trace a failed send back to one official invoice. |
| PJ59 · M4-T07 | Use the same three actual companies for four full weeks through genuine month-end. Include one active project operator alongside the required working factory and asset owner. One business can cover several roles. Target 30 April. Retain two timed isolated rehearsals, including the final signed pair. |
| PJ60 · M4-T08–11 | Fix material findings and repeat affected decisions on the signed pair. Check upgrade of open work, pending proposals, support procedures and operator training. Review evidence on 14 May. Keep 17 May conditional and deployment approval separate. |

### Required release scope

Apply F12, F20, F23, G12, G15, BP10, A25, A30, A31, FC32, O01, O09, REP23 and REP24 together. Preserve all earlier finance, trading, warehouse, factory, fixed asset, Studio, extension, engineering and continuity requirements. Requalify all affected tests after a fix.

Use one coordinated hosted validation round per milestone under the current policy. No additional workflow is needed. Retain Team first, native Flutter and the Rust host. A delayed pilot should change the forecast without shortening the observation period.

> The required checks touch 41 existing tasks. Local reference checks reconcile the examples and reject 52 altered inputs. Application, device, CI and pilot results remain pending.

*[M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)   /   [Existing pilot](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#L1-L18)   /   [Pilot owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45)   /   [Final approval](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49)   /   [Finance scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03/docs/specification/finance/FINANCE_ACCEPTANCE.csv#L33)*
