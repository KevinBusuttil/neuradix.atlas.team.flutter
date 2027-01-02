# Atlas Team · Fixed asset management

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#plans).** Keep serviceable units separate from asset books. Link the right component and effective custodian. Reconcile FA26 and FA33 to routine expense, separately approved improvement, depreciation start, component replacement and existing holds.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-13)** — Reconcile FA11–13 to eligible project distributions and phased readiness. Preserve direct construction when project management is disabled. A transfer to a component removes that share from open capital work.

**Product specification 1.16 · User edition 1.14 · 2 January 2027**

The standard fixed asset lifecycle is mandatory for the M3 Team release candidate. Company activation is configurable. Sections 2–4 describe the reviewed 1.15 implementation baseline and supply regression cases. All links to earlier commits identify evidence at review time. Follow the [current functional requirements](USER_FUNCTIONAL_SPECIFICATION.md#asset-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#asset-authority) and [release decisions](#gates). The requirements below supersede any earlier treatment of the standard profile as optional. All application results remain pending.

[60 checks](assets/ASSET_ACCEPTANCE.csv) · [Findings](assets/ASSET_FINDINGS.csv) · [Accounting decisions](assets/ASSET_POSTING.csv) · [Technical design](assets/ASSET_COMMANDS.md) · [Worked examples](assets/ASSET_SCENARIOS.json) · [Task mapping](assets/ASSET_WORKSTREAMS.csv) · [How to verify](assets/README.md)

## Contents

1. [Fixed asset release requirement](#fa-section-1)
2. [What the current evidence supports](#fa-section-2)
3. [Why a local test can pass and Team can refuse](#fa-section-3)
4. [Four small examples expose the gaps](#fa-section-4)
5. [Define the asset before defining a schedule](#fa-section-5)
6. [Which document owns the purchase cost?](#fa-section-6)
7. [Capital work in progress and commissioning](#fa-section-7)
8. [How much depreciation is due?](#fa-section-8)
9. [Make every due charge recoverable](#fa-section-9)
10. [Replace a component without losing history](#fa-section-10)
11. [Who has the asset and where is it?](#fa-section-11)
12. [Keep measurement decisions separate](#fa-section-12)
13. [Sell, scrap or reverse an asset](#fa-section-13)
14. [One machine, two books, one final gain](#fa-section-14)
15. [Link the asset to factory and group accounts](#fa-section-15)
16. [What Finance must reconcile at close](#fa-section-16)
17. [Take on an existing register safely](#fa-section-17)
18. [Give the server one posting decision](#fa-section-18)
19. [Native Flutter workspace](#fa-section-19)
20. [Who owns each decision?](#fa-section-20)
21. [Mandatory M3 acceptance](#fa-section-21)
22. [What must happen before commercial release?](#fa-section-22)

<a id="fa-section-1"></a>

## 1. Fixed asset release requirement

**Decision** · Neuradix Atlas Team   /   2 January 2027

**Require a complete purchase, commissioning, recurring depreciation, physical verification, replacement, disposal and close in the same Team books.** Retain the current protection against unauthorised local posting. A local register and journal helper cannot qualify the server workflow.

| Decision | What it means for Atlas |
| --- | --- |
| Keep the foundation | Reuse native Flutter, categories, schedules, the Rust journal authority and the existing purchase, inventory and reporting workflows. Preserve old asset and journal identities. |
| Fix first | The depreciation and disposal helpers submit locally. Team refuses that route. Posting the draft manually leaves the asset update unproved. One authorised command must link both effects. |
| Require for M3 | Qualify a standard asset-owning company, a second company with different book settings and a fresh book. Preserve the ability to run another business without the asset module. |
| Prove in M4 | Use the existing four-week, three-company pilot. Include genuine asset ownership, a live month-end, operational checks and an independently reconciled close. |

### Why this changes the decision

The previous selection rule allowed the manufacturing decision to omit a machine’s contribution. Trace that machine’s depreciation from the register to its authorised charge, factory allocation and general ledger. Require proof that every amount is absorbed or expensed exactly once.

The review identifies **six conflicting behaviours, twelve partial areas and ten unproven areas** across 28 controls. These are engineering findings of different severity. They do not measure a completion percentage.

> Keep [the existing five streams and two milestones](../team/TEAM_FIRST_DELIVERY_PLAN.md#asset-delivery). Use one controlled evidence copy for each candidate. The [technical contract](assets/ASSET_COMMANDS.md) and [worked journey](WORKED_ACCEPTANCE_CASES.md#asset-run) apply alongside all existing finance, commercial, inventory, manufacturing, Studio, extension and history requirements.

*[Product scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L91-L95)   /   [Asset screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2507-L2531)   /   [Current module decision](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)   /   [Automation task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="fa-section-2"></a>

## 2. What the current evidence supports

**Review basis** · Specification 1.15   /   User edition 1.13

**F19, G13 and A24 establish useful business outcomes. A developer still has to decide who owns an invoice share, when an asset starts depreciating and how to recover a partially completed run.**

| Evidence inspected | What it establishes | What still needs proof |
| --- | --- | --- |
| [Flutter register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/assets/assets_module.dart#L18-L62) | Category defaults, one schedule per record, gross, residual, dates and disposal references. | Components, multiple books, custody history, approved changes and dated register balances. |
| [Service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L63-L104) and [tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/test/asset_service_test.dart#L108-L236) | Straight-line arithmetic, pinned accounts, local journals and proceeds examples. | Official acquisition, depreciation, cancellation, disposal and recovery on the pinned pair. |
| [Rust authority](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25) | Ten official document types include journals, invoices and stock. The store has a transaction boundary. | An asset command that owns a source share, a schedule occurrence, a book event and the voucher together. |
| [O02](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2517-L2531) and [REP22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L422) | User roles, core actions, the intended report and a reconciliation expectation. | Operational screens, report equations, permission tests and independent book-level proof. |
| [Finance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_FINANCE.md#L313-L315) and [FC32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/finance/FINANCE_ACCEPTANCE.csv#L33) | Asset books must reconcile if selected. [Task 32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32) currently leaves selection open. | A release decision with an integrated example, failed-run evidence and acceptance owners. |

### Scope and confidence

I inspected the current Team implementation, specification, both trackers and task bodies. The pinned server and backend main have identical Rust source and migration files in their Git trees. Code conclusions refer to the inspected paths. “Conflict” identifies a specific mismatch. “Partial” means usable work exists. “Unproven” requires further evidence.

*[Team b37f9ca](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31)   /   [Backend pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/tool/team_backend.pin#L1-L8)   /   [Pinned 3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa)   /   [Backend main b9c074e](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/b9c074efec9dc1074b72ce27a206ebee6a4b3f86)   /   Static review*

<a id="fa-section-3"></a>

## 3. Why a local test can pass and Team can refuse

**First blocker** · FA20–24, FA51   /   Official posting

**The existing tests exercise genuine local accounting. The production Team application installs additional controls that change the outcome.**

| Step | What the code does | Consequence |
| --- | --- | --- |
| 1 · Run | The [register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/screens/assets_screen.dart#L55-L75) asks the asset service to post due depreciation. The [helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L135-L157) saves a draft journal and calls the local engine’s submit operation. | The same local submit appears in [disposal](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L201-L228). No official receipt is obtained through either call. |
| 2 · Guard | [Production startup](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/main.dart#L24-L42) installs both guards. [Journal Entry](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/ledger/ledger_derivation.dart#L40-L49) is protected. The [Team guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/team/team_posting_guard.dart#L82-L99) refuses local submission. The [edition guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/edition/edition_posting_guard.dart#L13-L35) also protects an unconnected Team executable. | Keep both guards. Changing UI permissions or removing a guard would leave the economic event without a single owner. |
| 3 · Record | [The service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L118-L131) stamps each schedule row after submit, then saves the asset after the loop. Disposal changes the register after the journal is posted. | A refusal can leave a draft. A manual form submission does not demonstrate schedule linkage. A failure between effects can leave conflicting states. |

### What the tests actually prove

The [service setup](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/test/asset_service_test.dart#L40-L65) uses in-memory SQLite with the journal balance interceptor. Its five tests cover calculation, defaults, sequential rerun and two disposal outcomes. The [two widget tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/test/assets_screen_test.dart#L40-L67) inject register data. They check display and button state. Neither setup proves a connected user can post from O02.

> For the first demonstration, commission one asset, post one due charge, lose the reply, retry from a second device and reconcile both screens to a single server voucher.

*[Document submit](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/platform/core/src/document_engine/document_engine.dart#L699-L730)   /   [Current pilot limitation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#L70-L74)   /   [Existing official form route](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/team/team_posting_service.dart#L207-L238)*

<a id="fa-section-4"></a>

## 4. Four small examples expose the gaps

**Diagnostics** · FA15, FA35, FA42, FA54   /   Calculated examples

**These counterexamples follow from the source and independent arithmetic. They are test inputs for the next build. No customer data or live postings were used.**

| Test | Current path | Required result |
| --- | --- | --- |
| €1 over 60 months | [The helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L41-L58) rounds €1 ÷ 60 to €0.02 and repeats it 59 times. That sums to €1.18, leaving **−€0.18** for month 60. | Use cumulative rounded targets. The schedule must contain 100 cents in total, no negative charge and no invented zero-value journal. |
| Sell after three charges | A €1,200 asset with €300 posted depreciation has €900 remaining. [The value helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L159-L169) still computes €900 after a full disposal. [The row](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/screens/assets_screen.dart#L116-L142) shows that number as book value. | Show €900 immediately before disposal, zero active value after, €500 proceeds and €400 loss. Preserve both time views. |
| Backdated sale | [Disposal](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L184-L200) reads every posted row before considering the sale date. If April is posted, a sale effective after March can absorb an extra month. | Stop for a later posting. Correct dependencies or use an authorised adjustment. Calculate carrying value at the approved boundary. |
| Missing acquisition | [Capitalise](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L83-L104) saves an in-use record and schedule. The [test setup](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/test/asset_service_test.dart#L96-L106) creates a register record without a supplier or acquisition voucher. | Require a linked opening, purchase, inventory or approved construction source. The credit on disposal must relieve a cost that actually reached the ledger. |

### Why the last example matters

A journal can balance exactly while an asset account is wrong. The disposal test checks the journal legs. The required test checks opening cost, every movement and the remaining asset control account as well.

*[Current loss example](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/test/asset_service_test.dart#L182-L220)   /   [Two-place rounding](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/ledger/ledger_values.dart#L72-L75)   /   [A24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L852)*

<a id="fa-section-5"></a>

## 5. Define the asset before defining a schedule

**Business policy** · FA01–04   /   Identity and books

**Give the machine one stable identity. Let its components, custodians, locations, book values and accounting rules change through dated events.**

| Record | Required minimum behaviour |
| --- | --- |
| Asset and owner | Company, site, stable ID, category, parent, component, serial or tag, owner, operating status and source. Prevent overlapping active tag assignments. Preserve retired IDs, original references and tag changes. |
| Category and policy | Effective dates, recognition threshold, low-value treatment, life, residual, method, calendar, account roles, dimensions and approval limits. Freeze the adopted version. A policy edit must show the assets affected. |
| Component | Give a significant replaceable part its own cost, readiness, useful life and disposal history. A parent used as a summary must never double the component balances. |
| Book | Keep purpose, currency, precision, period calendar, method, reserve history and posting destination. A reporting-only book holds an alternative calculation. A posting book reconciles to its own ledger. |
| Operational links | Relate a property, rental unit or maintenance record to the correct asset. A customer’s serviced machine stays outside owned cost. Preserve employee, site and custodian history with effective dates. |

### Product boundary

Require ordinary tangible property, plant and equipment, land and improvements, vehicles, machinery, computers, components, physical verification and controlled value changes. Keep local tax calculations, a full lease engine, investment-property valuation, complex valuation models and specialist maintenance beyond the mandatory F22 standard separately scoped.

> Approve the rule set per reporting framework before use. The examples demonstrate product controls. Rates, recovery percentages and lives are illustrative, with no jurisdictional conclusion.

*[Category defaults](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/assets/assets_module.dart#L18-L30)   /   [Property](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/property/property_module.dart#L30-L35)   /   [Customer equipment](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/equipment/equipment_module.dart#L3-L13)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)*

<a id="fa-section-6"></a>

## 6. Which document owns the purchase cost?

**Acquisition** · FA05–09, FA40   /   Purchasing and tax

**One delivery can generate a receipt, a supplier invoice, several asset records and a payment. The system needs one right to use each cost share.**

| Decision | Required rule and proof |
| --- | --- |
| Request and order | Distinguish capital investment, stock for sale, repair, controlled low-value property and consumables. Keep authorised budgets and commitments separate from cost recognition. Record expected quantity, site and class. |
| Receipt first | On approved recognition of €10,000, debit construction in progress and credit unbilled receipts. Match the bill by debiting that accrual €10,000 and recoverable tax €2,000, crediting payables €12,000. The linked asset basis remains €10,000. |
| Direct invoice | For a €1,000 purchase with €200 illustrative tax, 75% recoverable, debit eligible cost €1,050 and recoverable tax €150. Credit payables €1,200. Do not debit equipment again when the tag is issued. |
| Split or bundle | Split €1,000 across three equal units by largest remainder with stable IDs. Allocate €333.34, €333.33 and €333.33. Two units in use consume €666.67. Return the third against its original €333.33. |
| Corrections | Apply credits and returns to their original share. Before readiness adjust open construction. After readiness classify the adjustment, approval, applicable effective date, accumulated difference and future schedule. Preserve reported snapshots. |

### What to inspect at approval

Show cost before and after the proposed allocation, remaining quantity and value, invoice tax, receipt ownership, currency and clearing. Refuse a reused share even when it arrives under a new request ID. A paid bill alone cannot prove readiness.

*[Purchase path](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L1170-L1192)   /   [Current F19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L223)   /   [Purchase controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_FINANCE.md#L107-L128)   /   [IAS 16 cost basis](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)*

<a id="fa-section-7"></a>

## 7. Capital work in progress and commissioning

**Construction** · FA10–13   /   From work to use

**Capital work in progress (CWIP) holds eligible cost while an asset is being readied. Atlas needs to show what is in the balance, what is ready and who can authorise the transfer.**

| Source or action | Required control |
| --- | --- |
| Open a project | Identify the business owner, location, planned components, approvals, expected readiness, eligible costs and outstanding commitments. Allow a small direct asset without creating a full project. |
| Capture eligible costs | Link approved equipment, directly attributable installation, services, testing and internal work. Preserve source, quantity, tax, currency, dates and cost allocation. Review restoration obligations and qualifying borrowing costs separately. |
| Withdraw stock | Relieve the approved stock position and original cost layer. Link the serial to the asset. A concurrent sale must lose its right to that unit. An authorised reversal restores the precise layer when dependencies permit. |
| Build internally | Choose one route from approved work or completed stock. For €600 materials, €300 labour and €100 eligible overhead, transfer €1,000. Exclude duplicated labour, internal margin, training and abnormal waste. |
| Commission in parts | For €12,000 accumulated, approve €7,500 as ready and leave €4,500 open. Retain the component allocation, inspection, readiness date and authoriser. Only eligible ready components enter depreciation. |

### Exceptions at month-end

Show project age, blocked work, unallocated cost, disputed bills, unbilled receipts and ready items still awaiting activation. Allow supported open CWIP to carry. Require an approved loss, return or reassignment when work is abandoned. Do not depreciate unfinished work merely because an invoice has arrived.

> Separate pre-use sales and their costs from the capital basis. Treat equipment taken from inventory as an asset conversion with one linked issue and one receiving cost, never two purchases.

*[Stock identity](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/INVENTORY_PROFILES.md#authority)   /   [Production cost](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-17)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)   /   [IAS 23](https://www.ifrs.org/issued-standards/list-of-standards/ias-23-borrowing-costs/)*

<a id="fa-section-8"></a>

## 8. How much depreciation is due?

**Calculation** · FA14–18, FA25, FA55   /   Book policy

**Record recognition, availability for use, depreciation start, first charge date and retirement separately. Store the applicable calendar and convention with each revision.**

| Policy | Deterministic example or rule |
| --- | --- |
| Straight line | For €9,000 cost less €600 residual over 60 equal periods, charge €140 per period. At period k, round the total depreciable basis multiplied by elapsed weight divided by total weight. Subtract the preceding rounded target. |
| Proration | For a €310 calendar-month amount and availability on 17 January, 15 of 31 days gives €150 under the illustrated inclusive convention. Allocate €90 and €60 at 60/40. Use the actual book calendar for short years and leap dates. |
| Diminishing balance | Use the approved period rate on opening carrying value, capped by the residual floor. At 20% annually on €1,000, charge €200 then €160. Define any switch or final catch-up explicitly. |
| Units of production | Use a validated cumulative meter against expected lifetime units. For 120 of 1,000 units on €900 depreciable value, charge €108. Approve resets, reject unexplained decreases and cap the lifetime amount. |
| Land and residuals | Support non-depreciating classes. Separate land and finite-life improvements. A residual that reaches carrying value can reduce the charge to zero. Retain the asset for verification and future review. |

### Revisions are dated

At each reporting review capture method, life, residual, utilisation evidence and the decision maker. A revised estimate of €9,000 carrying value, €1,800 residual and 36 months remaining gives €200 per month going forward. A misrecorded original cost takes the error-correction route instead.

> Use precise decimal inputs and book-specific rounding. Preserve the old schedule and posted occurrences. Do not rewrite accepted history to introduce a new algorithm.

*[Current helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L20-L60)   /   [IAS 16 paragraphs 43–62](https://www.ifrs.org/content/dam/ifrs/publications/pdf-standards/english/2022/issued/part-a/ias-16-property-plant-and-equipment.pdf?bypass=on#page=14)   /   [Changes in estimates and errors](https://www.ifrs.org/issued-standards/list-of-standards/ias-8-basis-of-preparation-of-financial-statements/)*

<a id="fa-section-9"></a>

## 9. Make every due charge recoverable

**Execution** · FA19–24, FA51   /   One economic effect

**The unit of posting is the authorised component, book and charge interval. A batch groups those units for review. A second batch must not earn a second right to charge the same interval.**

| Stage | Required behaviour |
| --- | --- |
| Preview | Freeze company, book, cutoff, policy, selected assets, revisions, due rights, amounts, dimensions and exceptions. Show missing periods and proposed journal totals. Allocate no official journal number. |
| Approve | Separate preparer and approver according to policy. Sign the proposed effects. Mark a preview stale if a retirement, price adjustment, period close, entitlement or policy change affects its contents. |
| Commit | Recheck permissions, open dates, versions and overlapping occurrences under lock. Write the book event, charge, GL shares, updated position, receipt, audit and outgoing work together. A financial event cannot exist only on a device. |
| Recover | Use the operation identity to query an unknown result. Return the original receipt to an authorised caller on identical retry. Reject different intent under the same ID. Refuse an independent duplicate even with another key. |
| Correct | Lock the original and remaining reversible shares. Deny direct edits to posted rows. Create a linked reversal and, if approved, a replacement occurrence. A reversed run cannot quietly cause an automatic rerun. |

### Run a three-unit interruption test

Three independent €100 charges are due. Block the second for a policy exception. The run must report two accepted receipts worth €200 and one failed item. Correct the exception and resume. Final posted total must be €300 with three receipts. A second operator must see the same result.

> A multi-leg transaction such as a replacement is indivisible. Partial completion is allowed only across independent business units with explicit per-unit outcomes.

*[Current save order](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L109-L131)   /   [PostgreSQL commit](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/store/pg.rs#L1453-L1494)   /   [Finance command rules](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_FINANCE.md#L77-L83)   /   [Task 33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="fa-section-10"></a>

## 10. Replace a component without losing history

**Capital changes** · FA25–28   /   Servicing versus improvement

**A machine can stay in production while a significant part is retired and replaced. Its tag can stay the same even though the cost and remaining life have changed.**

| Action | Expected commercial and financial result |
| --- | --- |
| Ordinary repair | Link the work request, supplier or parts issue, labour, downtime, warranty and authorisation. An €80 routine repair is expensed once under this example. No increase to the scheduled basis. |
| Major improvement | Require an approved eligibility decision, own cost, readiness and useful life. Explain whether it increases capacity, replaces an identified component or represents a separately recognised inspection. |
| Replace a part | Retire the old €3,000 cost and €200 accumulated depreciation. With no proceeds, recognise a €2,800 loss. Recognise €3,600 for the replacement when ready. Keep the old history and identify the new component’s first charge. |
| Prior part not identified | Obtain a documented allocation or approved estimate for the retired component. Preserve source and reviewer. Block unexplained overlap so old and replacement cost cannot silently coexist. |
| Split and regroup | Split €1,000 gross, €200 accumulated and €50 impairment at 30/70. The resulting carrying values are €225 and €525. Preserve class, reserve, dates and future schedules. Regrouping creates no new economic value. |

### Avoid an unintended change to a past close

Show the component timeline before and after the proposal. Block a split that would duplicate a disposed share, remove a closed-period amount, break a warranty link or cross owners. Keep original IDs searchable. A group header sums active children only.

> Repairs, upgrades and estimates need different approvals. The label on a supplier bill cannot determine the accounting treatment by itself.

*[Asset document](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/assets/assets_module.dart#L32-L62)   /   [Maintenance workflow](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2735-L2760)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)   /   [IAS 8](https://www.ifrs.org/issued-standards/list-of-standards/ias-8-basis-of-preparation-of-financial-statements/)*

<a id="fa-section-11"></a>

## 11. Who has the asset and where is it?

**Operations** · FA26, FA31–33   /   Verification and custody

**The custodian must be able to account for a machine or vehicle without seeing its cost. Finance must be able to verify location without creating another acquisition.**

| Workflow | Required evidence and outcome |
| --- | --- |
| Issue and transfer | Record tag, serial, condition, owner, previous and proposed custodian, location, effective time and acceptance. Show items in transit. Resolve rejection or partial handover without overlapping responsibility. |
| Physical verification | Freeze the expected population by site and time. Assign a counter and a separate reviewer. Support blind count, barcode or QR scan, manual exception, offline capture and deferred synchronisation. |
| Count discrepancies | Separate missing assets, unknown tags, duplicates, wrong site, wrong custodian and moves after cutoff. Preserve first observations and recounts. An approved disposition is needed before financial change. |
| Maintenance | Record meter, service interval, inspection due, warranty, downtime, parts, provider, work cost and return to use. Tie production resource availability to authorised downtime without assuming depreciation stops. |
| Loss and insurance | Isolate a missing or damaged item. Record investigation, evaluation, approval and write-off if justified. Keep any insurer recovery, cash receipt and replacement separate. Preserve the closed asset and claim trail. |

### Test a contested handover

One user dispatches an asset while another scans it at the receiving site. A second scan is uploaded after a disconnected period. Reconcile the observations to one accepted move. The earlier location remains available at its cutoff. The asset cannot appear in both sites’ closing counts.

> The stock-count user experience can be reused. A physical asset count changes neither merchandise availability nor book value on its own.

*[O02 roles and fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2517-L2525)   /   [Current equipment scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/equipment/equipment_module.dart#L3-L13)   /   [Position controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/INVENTORY_PROFILES.md#authority)*

<a id="fa-section-12"></a>

## 12. Keep measurement decisions separate

**Valuation** · FA29–30, FA34   /   Controlled adjustments

**Revaluation, impairment, changes in estimates and sale classification have different evidence and different effects. One editable “new value” field is inadequate.**

| Decision | Independent policy example |
| --- | --- |
| Revaluation | For an eligible class, freeze the valuation date, full population, assessor and prior balances. A rise from €8,000 to €10,000 with no previous loss produces €2,000 surplus in the illustration. A subsequent fall to €7,000 first uses that €2,000, then records €1,000 loss. |
| Impairment | Record triggers, recoverable amount, evidence and affected assets. A reduction from €8,000 to €6,000 gives a €2,000 loss under the cost model. Recalculate future depreciation. Distinguish an asset-specific test from a group assessment. |
| Recovery | If carrying value is later €5,400, recoverable value €8,200 and the amount without impairment would have been €7,200, limit recovery to €1,800. Store the comparison schedule and the reason. |
| Idle versus sale | Operational inactivity alone does not stop time-based charges. Under an applicable held-for-sale policy, an approved €9,000 balance measured against €8,500 fair value less selling costs gives a €500 reduction. Change presentation and stop ordinary depreciation at the authorised date. |

### Required approvals

Capture the reporting basis, assessor, evidence date, valuation method, gross and accumulated movement, related reserve by asset, reason, reviewer and future schedule. A withdrawal from sale or subsequent increase requires a new decision with applicable limits. Keep automated valuation models and complicated disposal groups outside the standard calculator.

> Support controlled entry of independently determined amounts. Require the accountable accountant to approve each reporting policy before use. This design does not certify local tax or statutory compliance.

*[G13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L363)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)   /   [IAS 36 impairment and recovery](https://www.ifrs.org/issued-standards/list-of-standards/ias-36-impairment-of-assets/)   /   [IFRS 5 classification](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-5-non-current-assets-held-for-sale-and-discontinued-operations/)*

<a id="fa-section-13"></a>

## 13. Sell, scrap or reverse an asset

**Disposal** · FA35–38, FA54   /   Signed retirement

**Calculate carrying value on the effective disposal date. Record the consideration once and remove only the authorised asset or component share.**

| Check | Required outcome |
| --- | --- |
| Before disposal | Confirm title, authority, effective date, remaining share, readiness and required charges. Resolve a later posted charge, linked transfer, existing sale, missing approval or lock. Show proceeds, costs, tax and expected gain or loss. |
| Credit sale | For €12,500 net proceeds and €2,500 illustrative tax, debit customer receivables €15,000 and credit proceeds clearing €12,500 and output tax €2,500. The linked invoice must not generate a second ordinary sale. |
| Retire the cost | Debit accumulated depreciation €520 and proceeds clearing €12,500. Credit equipment €12,600 and gain €420. Require a zero active balance and no remaining charge rights. Historical cost and pre-disposal value remain visible. |
| Receive cash | Debit bank €15,000 and credit receivables €15,000. Match to the invoice. Do not book the proceeds a second time when the cash arrives. |
| Reverse | Trace receipts, credits, tax, cleared periods and later asset events. Undo supported dependencies in order or require an approved dated correction. Restore only authorised amounts and remaining rights. |

### Two smaller tests

For a separate asset, retire 30% of €1,000 gross and €200 accumulated. Proceeds of €270 give a €30 gain. Scrap the remainder for zero and record a €560 loss. Keep separate event IDs. Reject negative proceeds and model legitimate fees explicitly.

The [disposal helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L201-L223) uses a voucher label absent from the [configured options](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/modules/accounting/accounting_module.dart#L63-L70). Align the label and verify validation, display and printing. That mismatch alone does not establish a runtime rejection.

*[Existing disposal arithmetic](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/assets/asset_service.dart#L177-L228)   /   [Customer invoicing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_SALES_AND_PURCHASING.md)   /   [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/)*

<a id="fa-section-14"></a>

## 14. One machine, two books, one final gain

**Worked example** · FA56   /   Reproducible five-month fixture

**Start with €20,000 in bank, a €1,000 stock component and €21,000 opening equity. The corporate book posts. A second analysis book uses 48 months, zero residual and no corporate postings.**

### January through May 2027

January collects €10,000 equipment, €1,000 installation and €1,000 stock into construction. Supplier tax is 20% and fully recoverable in this fixture. On 1 February commission €9,000 over 60 months with €600 residual and €3,000 over 30 months with no residual. Monthly charges are €140 and €100.

| Corporate book | CWIP | Gross active | Accumulated | Active net |
| --- | --- | --- | --- | --- |
| 31 January | 12,000 | 0 | 0 | 0 |
| 28 February | 0 | 12,000 | 240 | 11,760 |
| 31 March | 0 | 12,000 | 480 | 11,520 |
| 30 April | 0 | 12,600 | 520 | 12,080 |
| 1 May after sale | 0 | 0 | 0 | 0 |

On 1 April retire the second part with a €2,800 loss. Buy its replacement for €3,600 plus €720 tax and commission it over 36 months. After April, accumulated depreciation is €480 less €200 removed plus €240 charged. The second book shows €11,500 at March and €11,962.50 at April.

### Final independent controls

Sell before May use for €12,500 net, collect €15,000 and leave supplier bills unpaid. The corporate gain is **€420**. Total charges €720 plus €2,800 loss less €420 gain leave €3,100 net expense. The bank is €35,000, input tax €2,920, output tax €2,500 and payables €17,520.

> Before closing income and expense accounts, debits and credits each total €41,440. With tax netted for this diagnostic only, €35,420 equals €17,520 liabilities plus €17,900 equity after result. No second book is added.

*[Book reconciliation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_FINANCE.md#L313-L315)   /   [Control case A24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L852)   /   The companion examples use the same synthetic figures.*

<a id="fa-section-15"></a>

## 15. Link the asset to factory and group accounts

**Integration** · FA39–41   /   Separate sources of value

**Two reconciliation risks deserve early tests. A machine charge can enter factory cost twice, and an intercompany sale can overstate the group’s asset value.**

| Case | Independent result |
| --- | --- |
| Production absorption | Charge the asset €240 once. If €180 is eligible for production, debit work in progress and credit overhead recovery €180. Unabsorbed expense is €60. Reconcile cost distributed to orders, finished stock and cost of sales. Prevent a second charge through machine rates. |
| Intercompany transfer | Company A sells an asset carried at €800 to company B for €1,000. A records €200 gain. B records €1,000 local cost. Pair both legs without giving A rights to B’s ledger. Require an owner and exception report for an unmatched leg. |
| Consolidation | With ten equal periods left and no residual, B charges €200 in two periods. The group basis would charge €160. Eliminate the €200 gain and reverse €40 excess depreciation. B’s local value is €800 and the group value is €640. Keep consolidation entries outside both local books. |
| Currency | Acquire for 1,000 foreign units at €0.90. Historical cost is €900. Pay at €0.95 and record €50 total exchange loss on the liability. If €30 was already recognised at the intervening €0.93 close, the remaining increment is €20. |

### Operating controls

Require distinct roles for physical relocation, cost-centre transfer and legal sale. A move between depots of the same owner ordinarily changes custody and future allocation. An ownership change requires paired documents, dates and approvals. If scope includes foreign subsidiaries, retain original local currency, translation basis, adjustments and elimination revisions.

> These are independent simplified cases. The group example isolates the equipment value and ignores tax, external costs, translation and any impairment.

*[Factory cost](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_MANUFACTURING_AND_PLANNING.md#mp-section-17)   /   [Group controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/MULTI_COMPANY.md#authority)   /   [IAS 2](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/)   /   [IAS 21](https://www.ifrs.org/issued-standards/list-of-standards/ias-21-the-effects-of-changes-in-foreign-exchange-rates/)   /   [IFRS 10](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-10-consolidated-financial-statements/)*

<a id="fa-section-16"></a>

## 16. What Finance must reconcile at close

**Reports** · FA42–44, FA55   /   REP22 and the general ledger

**A balanced trial balance is necessary. It cannot reveal whether the wrong machine received the charge. Compare individual source events and book movements before aggregating.**

| View | Required reconciliation at one cutoff |
| --- | --- |
| Register movement | Opening gross + additions + capitalised changes + transfers in − transfers out − retired gross ± measurement changes = closing gross. Present gross removals and any revaluation elimination separately. |
| Contra accounts | Opening accumulated depreciation + posted charges ± corrections and reclassifications − amounts removed = closing accumulated. Show impairment and eligible reversals separately. Net carrying value equals gross less those closing contra balances. |
| Construction | Opening CWIP + eligible inputs − commissioned shares − abandoned or returned amounts ± adjustments = closing CWIP. Show unbilled receipts, age, owner, unallocated cost and approved carry-forward. |
| Income and equity | Bridge expense, factory recovery, gain or loss, proceeds clearing, impairment and revaluation reserves. Reconcile the supported treatment on sale. Tie receivables and payables to the relevant party, tax and cash events. |
| Exceptions | Show a missing or duplicate charge, direct control-account journal, stale receipt, unapplied difference, negative basis or unmatched retirement by amount and source. Block unexplained differences even if two errors cancel in aggregate. |

### Reporting contract

REP22 must offer as-of asset cards, movements, posted versus forecast depreciation, acquisition and retirement registers, age, fully depreciated assets still in service, disposals, gains, custody, count differences and maintenance due. Drill from balance sheet to book, asset, event, voucher, original line and correction, and back.

> Freeze effective cutoff and recorded checkpoint. Reopening retains the issued version and creates a separate corrected view. Export only the authorised population and label subsets. Keep trial balance and asset book on the same currency basis.

*[REP22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L422)   /   [Existing GL view](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/reports/aggregating_reports.dart#L461-L488)   /   [Close rules](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/CORE_FINANCE.md#L224-L248)   /   [Reporting task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26)*

<a id="fa-section-17"></a>

## 17. Take on an existing register safely

**Continuity** · FA45–47, FA52   /   Opening and full history

**Prove both supported import modes by continuing the same machine after 31 March. Opening balances alone cannot tell Atlas which part will be replaced in April.**

| Stage | Minimum information and result |
| --- | --- |
| Opening only | Import original gross €12,000 and accumulated €480 linked to the already balanced opening. Record the €9,000 component with €280 accumulated and €3,000 with €200. Keep residuals, remaining lives, dates, status, custodian, prior IDs and next due rights. |
| Full history | Preserve original purchases, stock transfer, commissioning, monthly movements, voucher identity and reversals. The historic voucher owns its original accounting. Link details without posting a second time. |
| Exceptions | Quarantine missing basis, unmatched voucher, duplicate tag, unexplained negative value, unknown cutoff, overlapping schedules or orphaned prior journals. Preserve submitted facts. Require named resolution before activating affected records. |
| Continue | Both imports must support identical April replacement, €12,080 closing corporate carrying value, €420 May gain and zero active value after sale. Run a second case for unfinished construction. |
| Restore | Interrupt an import and restore before and after commitment. Compare receipt identities, remaining cost rights and versions before resuming. Verify an old draft manually posted from its form cannot become a duplicate charge. |

### Existing Atlas users

Reconcile the current local register before enabling the new posting path. Match durable journal references first. Where only text or a possible date and amount match exists, send it for independent review. Publish a repair preview and retain previous links and decisions. Never infer that every old “posted” flag has a matching Team voucher.

> Use synthetic fixtures and the portable import contract. Keep customer records, source-specific readers and data mappings in a separately authorised project. No production migration is part of this review.

*[Opening and history](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/HISTORICAL_IMPORT.md#L35-L45)   /   [Continuation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/HISTORICAL_IMPORT.md#L57-L84)   /   [Independent engineering](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/INDEPENDENT_ENGINEERING.md)   /   [Task 34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)*

<a id="fa-section-18"></a>

## 18. Give the server one posting decision

**Technical design** · Rust and PostgreSQL   /   Native Flutter

**The server can reuse its official journal infrastructure. It still needs an asset-specific decision that validates the source, computes the charge and returns the book movement with the voucher.**

| Boundary | Required design |
| --- | --- |
| Physical identity | Keep tenant, company, asset and component IDs immutable. Version tags, owner, location, custody, readiness and approvals. A company move cannot change the legal owner in place. |
| Source rights | Persist each eligible receipt, invoice, issue, work share, opening or adjustment with original amount, currency, quantity, allocation, remaining right and source revision. Bind related purchase legs to one entitlement. |
| Book and schedule | Key balances and policies by asset component and book. Store effective policy versions and immutable approved schedules. Preserve the active interval right across plan revisions. Track zero charges without issuing zero-value vouchers. |
| Commit | Resolve actor and grants, re-read versions after locks, reject overlaps, recheck period and consume the permitted share. Persist journal, subledger, receipt, audit and outgoing messages together. Return the committed IDs, server sequence and actual differences. |
| Reports | Use indexed projections for due work, as-of balances, custody and movement reports. Rebuild from confirmed events. Compare projections and GL by source and amount before replacement. |

### Why two kinds of duplicate check are needed

A retry with the same operation ID must return the original result. A new ID from another device may claim the same period. An independent business constraint has to stop it. A changed schedule version must not reopen an already posted interval.

> The [technical contract](assets/ASSET_COMMANDS.md#commands) governs records, transitions, transactions, error handling and recovery. Implementations may choose equivalent names while preserving every observable effect and control.

*[Existing server transactions](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/store/pg.rs#L1453-L1494)   /   [Journal validation](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2378-L2432)   /   [Current backend specification](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/b9c074efec9dc1074b72ce27a206ebee6a4b3f86/docs/evolution/SPECIFICATION_IMPLEMENTATION.md#L176-L180)*

<a id="fa-section-19"></a>

## 19. Native Flutter workspace

**Operator experience** · O02   /   FA19, FA31–32, FA48–53

**Keep one asset workspace. Give Finance, Purchasing and the custodian different actions and evidence on the same asset. Use existing Team navigation, side-by-side panes and transaction history.**

| User | Primary action and evidence |
| --- | --- |
| Buyer | From the receipt or bill, open eligible cost lines. Show allocations, residual, returns and matching state. Drill to project, tag and commissioning. Do not offer a second acquisition from a linked document. |
| Asset accountant | Filter by company, site, class, book, date and status. Keep the register beside tabs for components, sources, schedule, movements, custody and history. Preview and approve changes through separate permissions. |
| Custodian | Scan a tag, inspect condition, accept a move, record meter or incident and request service. Hide values, supplier costs, totals and export fields unless authorised. Preserve offline observations as pending. |
| Controller | Compare due and posted amounts, exceptions and control accounts. Drill to voucher and receipt. Resolve differences with a linked correction. Require a second approver for disposals or value changes above policy limits. |
| Administrator | Configure book rules, tag policy, threshold, role assignments, calendars, integrations and approvals. Test a Studio inspection field and rollback. Extensions must use the official command. |

### Required screen changes

The [provider](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/screens/assets_screen.dart#L20-L40) fetches each asset after listing the register. The [screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/screens/assets_screen.dart#L89-L114) presents a due action. Move totals, permissions and pagination to a bounded server query. Add commissioning and retirement actions, schedule preview, a persistent exceptions list and a receipt drill-down. Preserve keyboard focus, filters, selected book and pending edits across resizing.

> The [current screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/screens/assets_screen.dart#L9-L27) uses fixed System Manager roles. Test actual identity, revocation and company switching in the service, reports, exports, cached views and any extensions. This review establishes no data breach.

*[Current O02](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2507-L2531)   /   [Team role metadata](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/lib/experience/team/team_access.dart#L19-L50)   /   [Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/ATLAS_STUDIO.md)   /   [Task 31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31)*

<a id="fa-section-20"></a>

## 20. Who owns each decision?

**Delivery** · Five current workstreams   /   No additional milestone

**Keep the current delivery structure. Give Finance responsibility for book correctness. Use the existing module integration task to coordinate the cross-functional journey.**

| Current stream | Responsibility in the existing tasks |
| --- | --- |
| A · Finance and multi-company | [Scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6), [posting policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17), [reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). Own recognition, tax, measurement, books, depreciation, financial statement links, reconciliation and group elimination. |
| B · Inventory and costing | [Stock entitlement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [movement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [cost layers](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22), [adjustments](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23). Prove serial handover, owned use, exact returned cost and the factory allocation bridge. |
| C · Trading and rebates | [Purchasing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13), [sales](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12), [module integration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). Deliver acquisition, supplier credits, commissioning, operation, repair, replacement, retirement and disposal invoicing. Assign an asset product owner inside this stream. |
| D · Flutter and distribution | [Drill-through](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25), [Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30), [native screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31), [performance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36). Prove operator roles, physical verification, dual panes, keyboard entry, labelled exceptions and accessible work queues. |
| E · Migration and reconciliation | [Generated postings](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33), [portable imports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34), [restore](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). Deliver authoritative commands, queue recovery, upgrade, original transaction ownership and independent reconstruction. |

### Required progress reviews

Use existing reviews in 2027. On **15 January** freeze the asset profile and independent calculations. By **31 January** show a source-linked purchase and a single official charge with retry. By **15 February** demonstrate replacement and sale. By **28 February** reconcile an existing register through the next close. Integrate the complete journey by **15 March**.

> The module integration task also owns manufacturing. Start posting and close work in parallel. Reforecast a missed demonstration at once. Do not waive a control or move unfinished product scope into M4.

*[Current delivery calendar](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams)   /   [Task baseline](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md)   /   The current map assigns work to 37 existing issues.*

<a id="gates"></a>

<a id="fa-section-21"></a>

## 21. Mandatory M3 acceptance

**Acceptance** · Mandatory gate   /   31 March 2027 RC target

**M3 requires a qualified standard profile. An individual company can keep it inactive while retaining authorised history and ordinary trading.**

| Existing review | Evidence needed for a positive decision |
| --- | --- |
| Before integration | Apply F19, J15, G13, A24, O02, REP22, FC32 and BP10 together. Freeze recognition, attribution, alternative book, approval and import rules. Document specialist exclusions. No exclusion can remove a required check. |
| [M3-T35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) · 24 March | Run FA01–56 on the same pinned client, Rust host and schema. Resolve the 28 findings for M3 and trace the 28 accounting decisions. Include two distinct company profiles and a fresh book. Keep operating evidence for M4 open. |
| [M3-T36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) · 26 March | FA57 requires two actual users on two physical devices. Submit competing charges, lose a response and recover the original receipt. Require independent Finance, Purchasing, Custody, Warehouse and Operations decisions. |
| Existing gates | Preserve finance, trading, warehouse, multi-company, manufacturing, Studio, extensions, Inventory Profiles, independent engineering and continuity decisions. Run each domain’s worked example on a separate fixture with the same application pair. |

Track the same named pair in the [Team evidence register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#asset-evidence). The review identifies defects to resolve, without asserting a deployed fix. Retain the approved accounting basis, independently calculated results and review decisions. Use [Inventory Profiles](INVENTORY_PROFILES.md#authority) for stock rights and [portable history](HISTORICAL_IMPORT.md) for opening and movement evidence. Record provenance and independent review for every change. Keep restricted readers, source exports and customer mappings outside Atlas.

### Conditions that keep M3 open

An unsupported core route, manually maintained journal link, duplicate acquisition, unapproved late charge, hidden cross-company amount, unexplained balance, missing history or failed recovery must remain open. Obtain signed evidence of the actual book and transaction effects. A mockup or a passing calculation alone is insufficient.

> For each run retain revisions, policy, environment, company, site, book, dates, roles, devices, action IDs, expected and actual effects, voucher references, exceptions, reviewer and decision date. Store sensitive operational material separately.

*[M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)   /   [Existing mandatory gates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#production-evidence)   /   [A24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L852)   /   [FC32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/specification/finance/FINANCE_ACCEPTANCE.csv#L33)*

<a id="fa-section-22"></a>

## 22. What must happen before commercial release?

**Operating evidence** · M4   /   Conditional 17 May 2027 readiness

**Use the existing pilot to verify that the same accounting model survives ordinary work, interruptions, close and upgrade. No extra milestone or hosted workflow is needed.**

| Existing decision | Required evidence |
| --- | --- |
| [M4-T01–06](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41) · FA58 | Before pilot entry, prove enabled jobs, integrations, delivery, role revocation, provider clearing if used, monitoring and restore. Repeat a lost reply. Verify there is still one journal and one accepted asset event. |
| [M4-T07](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) · FA59 | Run the existing three companies for four full weeks through genuine month-end. Include one asset-owning operation, preferably the operating factory. Observe a real depreciation run, custody evidence, open work and closing balances. Tie each posting book to Finance and reconcile the group. |
| [M4-T08–10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46) | Retest affected dates, assets, schedules, vouchers, permissions, exports and recovery on the corrected pair. Prove upgrade of pending work, signed native packages, user guidance and escalation ownership. |
| [M4-T11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) · FA60 | Review the signed evidence by 14 May. Keep the 17 May target conditional. A late start moves the forecast. Preserve the full pilot and real close. Separate product approval from individual deployment authority. |

### How to use the companion pack

Start with the findings and the required command design. Use the acceptance register to record actual outcomes. The posting register defines independent examples. The workstream map assigns checks inside the existing 47 tasks. Keep original tests and historical evidence intact.

> The local reference scripts validate the registers, worked amounts and event examples, and reject 36 deliberately altered inputs. No Flutter, Rust, database, device, CI or pilot acceptance was executed. Use focused local tests and the existing manual round per milestone.

*[M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)   /   [Pilot terms](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#production-pilot)   /   [Release packaging](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47)   /   [Support](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48)   /   [CI policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31/docs/CI_POLICY.md#L18-L28)*
