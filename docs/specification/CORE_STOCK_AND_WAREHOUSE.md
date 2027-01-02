# Atlas Team · Stock and warehouse management

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#settlement).** Trace kits, van transit, reservation, actual issue, unused return and serial exchange. Customer and loan custody require explicit ownership. A service invoice cannot reissue consumed parts. Apply late cost and its reversal to the original service issue.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** Apply [RT06–11, RT22, RT28 and RT43–44](retail/RETAIL_ACCEPTANCE.csv) to assortment and packs, reservations, replenishment, store transfer, count, issued shortages, returns at original cost, late charges, pickup and containers. Preserve separate inventory and financial dimensions.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10)** — Distinguish site staging, consumption, returns, customer property and equipment. Allocate original shares and late adjustments to the owning activity with exact quantity, layer and cutoff history.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-6)** — Claim exact owned stock shares, identity, serial, layers and cost once on conversion to own use. Preserve Inventory Profile controls, separate custody from free stock, and return only the authorised original share on reversal.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** W09 must still work without planning. Prove same-position claims, protected lots, partial use, returns, output genealogy, quality holds, custody and sold-layer corrections with the factory enabled.

**Product 1.14 · Required M3 addition.** [Inventory Profiles](INVENTORY_PROFILES.md) govern storage, traceability, availability, allocation and valuation. Apply IP01–IP12 with SW01–SW52. Test labelled handling units, partial allocations, independent rotation and costing, saved enquiry groupings and version changes. Use [historical import](HISTORICAL_IMPORT.md) for opening continuity, late costs and restart. Require IE01–IE04 at their [respective decisions](INDEPENDENT_ENGINEERING.md#checks).

**1 January 2027 · Product specification 1.11 · User edition 1.9 · Mandatory for M3 Team RC.** Implementation and application acceptance are pending.

[Product requirements](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#stock-authority) · [User journeys](USER_FUNCTIONAL_SPECIFICATION.md#stock-workflows) · [Command contracts](stock/STOCK_COMMANDS.md) · [Release decisions](#gates) · [Ownership and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence)

[52 acceptance checks](stock/STOCK_ACCEPTANCE.csv) · [115 reference outcomes](stock/STOCK_COVERAGE.csv) · [Worked examples](stock/STOCK_SCENARIOS.json) · [How to verify](stock/README.md)

## Contents

1. [Can Atlas account for every unit?](#sw-section-1)
2. [What is already in place?](#sw-section-2)
3. [Where ordinary transactions can go wrong](#sw-section-3)
4. [How far the specifications go](#sw-section-4)
5. [Items, units and warehouse positions](#sw-section-5)
6. [Receiving, putaway and quality holds](#sw-section-6)
7. [Reservations and replenishment](#sw-section-7)
8. [Picking, packing and dispatch](#sw-section-8)
9. [Returns, route closure and custody](#sw-section-9)
10. [Transfers, transit and ownership](#sw-section-10)
11. [Counts and adjustments](#sw-section-11)
12. [Traceability, recall and conversion](#sw-section-12)
13. [A transaction model that preserves history](#sw-section-13)
14. [Commands, scans and recovery](#sw-section-14)
15. [Valuation and negative inventory](#sw-section-15)
16. [Match goods to the right invoice](#sw-section-16)
17. [Freight, adjustments and cost close](#sw-section-17)
18. [What the stock ledger must explain](#sw-section-18)
19. [A warehouse run from dock to count](#sw-section-19)
20. [Migration, recovery and finance tie-out](#sw-section-20)
21. [Release decisions for M3 and M4](#sw-section-21)
22. [When to prove the stock controls](#sw-section-22)

<a id="sw-section-1"></a>

## 1. Can Atlas account for every unit?

**Decision summary** · Stock and warehouse management

**Atlas has code for stock movements and their accounting entries. M3 stays open until Warehouse can prove where each unit went and Finance can explain every change in its value.**

The review identified code and tests for purchases, deliveries, transfers, counting and issue costing. The larger gaps are control of stock between receipt and dispatch, exact source-line links and later changes in cost. These can produce a plausible total while the wrong lot, order or expense is recorded.

### Four decisions for M3

| Priority | Required outcome |
| --- | --- |
| 01   Identify the goods | Track the owner, site, location, status, lot, serial and exact source line. Prevent the same units being reserved, picked or returned twice. |
| 02   Control fulfilment | Carry one allocation through putaway, pick, loading and the authorised issue. Require warehouse confirmation of returned goods before releasing them. |
| 03   Reconcile value | Match bills to receipt costs. Preserve layer history through transfers, returns, conversions and adjustments. A freight close must change €116 to €136 with 12 units throughout. |
| 04   Sign off together | Warehouse and Finance must independently confirm quantities, custody, open work, costs and the general ledger on the same candidate. M4 then proves the process in live operation. |

### What to qualify

At adoption, the seven dedicated M3 tasks showed **six partial and one outstanding**. The companion files map **97 stock references and 18 related workflows** to expected evidence. They include 52 acceptance checks and worked examples. Application checks remain pending.

The [115 outcomes](stock/STOCK_COVERAGE.csv) refine the retained workflows. Qualify every core outcome and document the scope of each conditional variation. Do not waive stock integrity when a selected module is unavailable. Use the existing two milestones and five workstreams. No separate warehouse service, client or hosted pipeline is required.

*Sections 2–4 record static findings at the reviewed revisions. Sections 5–22 are requirements. Examples define synthetic expectations under the stated profiles.*

<a id="sw-section-2"></a>

## 2. What is already in place?

**Source review** · Evidence and limits

**The server controls official posting. The receipt-to-close chain still needs evidence on the actual Team build.**

Reviewed [Team 1a57c62](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/1a57c6264208bf9e6616bed08051c263617fce71) and [backend aeb3540](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/aeb35407eb36b91d42d9adb371cfcf7f24b03813). The [client pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/tool/team_backend.pin) is [3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa). All 72 backend paths checked against the pin match, covering source, migrations, tests, protocol and build inputs. The client and backend also share the same protocol and 16 accounting fixtures. Matching files establish the versions compared, without proving runtime outcomes.

| Source inspected | What it supports | Remaining limit |
| --- | --- | --- |
| [Flutter submission](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/team/team_posting_service.dart#L203-L260) and [guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/team/team_posting_guard.dart#L37-L79) | Official submit and cancel paths go to Team. Local interceptors guard posting. | Qualify each new warehouse command, import and offline path under the same authority. |
| [Rust posting](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L454-L494) and [stock rows](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L1665-L1773) | Stock document effects, service exclusion, costing, GL generation and negative checks. | No demonstrated ownership of each partial quantity across all stages. |
| [PostgreSQL commit](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/store/pg.rs#L1454-L1496), [stale check](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/store/pg.rs#L1565-L1585) and [balances](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/store/pg.rs#L1873-L1896) | Per-company lock, ledger-count check and transactional balance writes. | An item/warehouse balance cannot identify a reserved lot or a staging bin. |
| [Posting roles](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L144-L159) | Server roles restrict document submission. Purchasing can submit receipts and stock users can submit movements. | Prove warehouse scope and separate rights for holds, count approval, losses and close. |
| [Shared fixtures](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/tests/fixtures.rs#L548-L610), [cost tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/test/stock_costing_test.dart) and [count tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/test/stock_count_test.dart) | Cases exist for FIFO, negative stock, transfers, adjustments, unit conversion and selling. | No fresh device, warehouse or month-end result follows from test source. |

### Review boundary

The assessment covered the [evidence ledger](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#evidence-ledger), both milestone registers, all 47 task records, selected implementation paths, [core requirements](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md), W01–W13, [worked cases](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/WORKED_ACCEPTANCE_CASES.md) and [core finance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/CORE_FINANCE.md). Earlier runs retain their recorded scope and dates.

> This is a static review with independent example calculations. Flutter, Dart, Rust and PostgreSQL were unavailable for an application run. No production data was tested. “No path found” refers to the inspected sources.

*Source and issue links require repository access. Executable reference checks are included separately.*

<a id="sw-section-3"></a>

## 3. Where ordinary transactions can go wrong

**Source review** · Code findings and regression tests

**Test these cases first. Each exposes a concrete mismatch between the reviewed path and a required business result.**

| Code path | Observed design and consequence | Required proof |
| --- | --- | --- |
| [Order conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/modules/selling/hub_document_conversion.dart#L287-L340) | Fulfilled quantities are grouped by item and consumed in row order. Delivering three from the second of two five-unit lines can reduce the first line’s draft balance. | SW13. Leave five open on row one and two on row two. Reorder rows and repeat. |
| [Return cost](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L2083-L2107) | The search selects the first matching item and warehouse, then another rate or the current average. It has no exact issue-line argument. | SW27. Target the second issue costing €12. Restoring €8 understates inventory by €4. |
| [Purchase bill](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L2201-L2253) and [sale](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L2123-L2185) | The bill split uses stock-line amounts. The delivery path charges cost of sales immediately. Neither calculation proves the required staged profile. | SW32–33. Relieve €400 from a €480 bill. Defer the €20 cost of unbilled delivery. |
| [Stock fold](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/stock.rs#L9-L62) and [margin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/reports/aggregating_reports.dart#L304-L320) | Both derive value from quantity times rate. With no movement, later freight contributes zero to that calculation. | SW38. One close adds €20 net to inventory and €20 to expense. Show both adjustments. |
| [FIFO queue](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/stock.rs#L105-L128) and [sequence](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/store/pg.rs#L1306-L1324) | Replay follows insertion sequence. Positive reversals enter as new layers. Backdating and restored layer priority need explicit treatment. | SW31, SW36. After cancelling the oldest €8 issue, the next FIFO issue must follow the approved original priority. |
| [Units](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/values.rs#L65-L86) and [purposes](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L1723-L1746) | An unresolved unit can default to one. An unknown stock purpose falls through to Issue. Missing item rows can be skipped by the builder. | SW03, SW24. Validate the entire command before derivation. An invalid row rejects the whole submission. |

### What the count screen records

[Stock count](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/screens/stock_count_screen.dart#L58-L100) fills in book quantity and falls back to on-hand for an unreadable entry. A blank can look like an exact count. SW22 distinguishes unseen, zero and confirmed unchanged lines.

> These are findings from source inspection. The figures describe regression cases and should be reproduced on the pinned candidate before recording an application defect as confirmed.

*Priority owner tasks   /   #8, #10, #12–14, #18–24 and #26*

<a id="sw-section-4"></a>

## 4. How far the specifications go

**Source review** · Existing requirements and remaining work

**The current specifications already define the intended stock history, accounting stages and route process. The binding rules below supply the remaining decisions that a developer or tester needs.**

| Team task and status | Evidence today | Detail to add or prove |
| --- | --- | --- |
| [#18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18)   Partial | [Items and warehouses](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/modules/stock/stock_module.dart#L34-L142), barcode, reorder level and units. | Real bins, reservation conflicts, putaway, held stock, shelf life, recall and replenishment. |
| [#19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19)   Partial | [Receipt and delivery forms](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/modules/fulfilment/fulfilment_module.dart), stock rows and conversion helpers. | Persistent source portions, independent goods and financial balances, time and allocation links. |
| [#20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20)   Partial | [Count draft](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/modules/stock/stock_count.dart) and [transfer example](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/tests/fixtures/0008-transfer-value-neutral.json). | Blind and moving counts, custody, transit losses and interunit balancing. |
| [#21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21)   Partial | [Production and transfer costing](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/engine.rs#L1969-L2079). | Recipe revision, actual lots, charge ownership, output valuation and dependent reversal. |
| [#22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22)   Partial | [FIFO and moving average](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/stock.rs#L46-L126). | Decimal precision, independent negative policies, standard-cost returnables, backdating and restored layers. |
| [#23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23)   Partial | Receipt cost and bill reclassification. | Original interim relief, attributable price and freight differences, including sold goods. |
| [#24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24)   Outstanding | [Section 7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#7-cost-closing-and-beforeafter-reporting) and [Q06](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/WORKED_ACCEPTANCE_CASES.md#q06) specify close. | Commit and undo value-only batches. Rebuild historical, issued and current balances. |

### A screen reference is the start of acceptance

The [retention register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/ERPNext16_Feature_Retention_Register.csv) and [screen index](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/screens/ERPNext16_Screen_Traceability.csv) share 475 source identities. Of 97 stock entries, 90 have broad family coverage and seven have more specific mappings. The companion register assigns a lead screen and a distinct expected result to each of the 45 document types and 52 reports.

> Keep [Transport Process and Routes](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/docs/specification/TRANSPORT_PROCESS_AND_ROUTES.md) and [returnables](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28) in scope. Route operations are partial under [#27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27). Returnables are outstanding. These tasks sit outside the seven stock issues.

*Sections 5–20 define completion rules. Sections 21–22 map them to the two milestones.*

<a id="sw-section-5"></a>

## 5. Items, units and warehouse positions

**Required behaviour** · W01 · W02 · W10

**Give every stock position a stable identity. A worker should be able to scan one pack and see which item, location, owner and quantity the system understood.**

### Product and pack rules

A product master owns the code, description, variant attributes, group, brand and maker. Each company releases the variant with effective dates, stock/service/asset handling, base unit, tracking, warehouse defaults, costing, tax and account policy. Retire by date. Block a change to the stock unit or tracking basis while history or pending work would become ambiguous.

Resolve a scan against the authorised company, code type, variant, pack, unit and date. Preserve leading zeroes, the raw scan and parsed fields. Support item, location, lot, serial, package and vehicle identifiers. If codes embed quantity, weight or expiry, use an approved parser and reject inconsistent check digits, units and dates. Repeated scans have distinct event IDs. A network retry keeps the original ID.

| Rule | Example or failure |
| --- | --- |
| Entered quantity × approved factor = base quantity | Two cases of 12 at €120 per case add 24 pieces worth €240. Preserve both units, the exact conversion and the line amount. A missing conversion blocks posting. |
| One product may serve multiple companies | The same barcode may identify a shared variant. Stock rights, available units, cost, posting accounts and local prices stay with the enabled company. |
| Stable position key | Company, owner, variant, warehouse, location, status and enabled dimensions identify a physical position. Canonical IDs distinguish absent values from unknowns. Keep book and financial pool in a separate valuation key. |

### Storage hierarchy

Define site, warehouse, zone, aisle and leaf bin as needed. A simple warehouse may use a default leaf. Only eligible leaves accept stock. Validate type, effective dates, parent cycles, capacity, temperature or mixing rules where used, and restrictions on receipt, issue, counts and transfers. Block closure with live inventory, open work or reservations.

> The [current Bin](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/src/posting/model.rs#L126-L141) is an aggregate. A physical shelf needs its own ID. Keep the [legacy collision guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/ledger/bin_identity.dart#L3-L27) during migration and reconcile both local and server keys.

*Checks SW01–05, SW44, SW51   /   Team #7, #8, #10, #18*

<a id="sw-section-6"></a>

## 6. Receiving, putaway and quality holds

**Required behaviour** · P04 · W04 · W10

**At the dock distinguish what arrived, what the company owns, what is waiting for inspection and what can be picked.**

### Inbound work

| Step | Operator action and server rule |
| --- | --- |
| Expect and register | Select supplier, PO line, expected balance, site and receipt date. Scan pack, quantity and trace. Capture damage, arrival evidence and over/under reason. Registration alone creates no owned value. |
| Accept or reject | Split accepted free, accepted on hold and rejected in supplier custody. Confirm title and the single authorised receipt. Revalidate tolerance and remaining PO quantity. Require a separately approved excess or short closure. |
| Inspect | For each sample store plan version, parameter group, units, limits, readings, attachments, inspector and decision. Missing mandatory results block release. Allow partial release, rework, supplier return or approved disposal. |
| Direct putaway | Filter out restricted, incompatible, blocked and full bins. Rank by rule priority, consolidation, distance and stable location ID. Reserve capacity and split residuals. Scan source, goods and destination at confirmation. |
| Finish or redirect | Revalidate capacity, expiry and status under lock. Refuse an incorrect destination. A supervisor records any permitted override. Unplaced units remain on the dock worklist. Cross-dock only accepted units against exact demand. |

### Two practical checks

Order 100. If 82 arrive and two remain supplier-owned rejects, own 80 and leave 20 open. Show a separate custody obligation of two. At zero tolerance, block billing 90 before another acceptance. If two of the 80 owned units are on hold, at most 78 can become free after putaway.

Place eight units into bins with space for five and three. If another worker takes the last slot first, replan the affected quantity or leave it pending. Moving from dock to shelf changes location without another acquisition. A service line follows acceptance evidence without stock.

> Basic inspection, hold, release and rejection belong in the core. Keep elaborate sampling plans and external quality integrations subject to the existing selection policy. A quality failure must still stop dispatch when those options are off.

*Checks SW05–08, SW32, SW49, SW52   /   Team #13, #18, #32*

<a id="sw-section-7"></a>

## 7. Reservations and replenishment

**Required behaviour** · W03 · W04 · P02 · S04

**Answer two questions separately. What can this company issue now, and when can it promise the rest?**

### Measures at a specified checkpoint

| Measure | Computation and use |
| --- | --- |
| Owned | Sum signed quantities for this owner across locations, including its holds, staging and transit. Show third-party custody outside that total. |
| Free now | Start with eligible pickable stock. Deduct active claims still in that stock once. Units moved to non-pickable staging are excluded there and retain their order link. Show any permitted deficit separately. |
| Projected by date | Start with free now. Add confirmed eligible inbound due through the date. Subtract remaining unreserved demand due through the date. Show tentative supply, expected returns and late quantities separately. |
| Available to promise | For each date, test the proposed promise against all affected later periods through the published horizon after existing commitments and safety cover. Offer a partial date or alternatives when a later shortage would result. |

### Claim, consume and release

Maintain order-row demand and stock claims separately. A route assignment may exist before the lot is selected. Lock eligible positions and current entitlements in a stable order. Select by priority and promise date, then approved stock rotation. Freeze the unit conversion. Allow full, partial or backordered quantities only under the declared policy.

A reservation moves through open, claimed, picked, staged and consumed or released shares. Releasing a pick request cannot create a second claim. Expiry frees only unstaged outstanding quantities. Unpick and verify physical location before releasing staged goods. Amendments, cancellations and owner changes must unwind dependent work first.

### Replenish the correct place

With six free, four confirmed inbound and seven unreserved due, projected quantity is three. At or below a trigger of five, restore a target of 15 in multiples of six. Propose 12 once. Check pick-face replenishment from bulk before raising transfer or purchase demand. Derive dates from supplier terms, lead times and the site calendar. Record approval and any override.

> The desktop may show 104 free locally and 142 across permitted sites. For 120 pieces the local shortage is 16. A separate authorised transfer or split is needed to use remote units. Other legal owners require paired trade.

*Checks SW10–14, SW42, SW44   /   Team #11, #13, #18–20, #31*

<a id="sw-section-8"></a>

## 8. Picking, packing and dispatch

**Required behaviour** · D01 · W04 · W05 · D02

**Use the Insight Transport Process and Routes. A Transport Plan organises demand. A Transport Route owns a run, its stops and its verification history. Direct delivery remains available.**

| Stage | Controls and result |
| --- | --- |
| Plan | Use the Load Planning Hub. Select company, warehouse, date and open signed order lines. Check customer, credit, address, available stock, capacity, time, driver, crew and vehicle conflicts. Keep manual planning available. |
| Release | Allocate exact line portions to stops. Maintain a revision. Issue a Pick List only for newly released quantities. Group picks by zone, wave or tote where useful. Retain the destination row for every unit. |
| Pick and pack | Claim work. Scan location, goods, pack or loose pieces and mandatory tracking. Verify shelf life and serial. Record short, substitute or unpick with reason and rights. Seal packages with contents, tare, weight and size. |
| Verify loading | Scan the actual truck and bay, route revision, package or goods and documents. Count one serial once. Reject another truck, excess, duplicate contents or an invalidated seal. Document presence alone cannot confirm goods. |
| Generate and submit | Group compatible customer, address, terms and stop shares. In the reference policy a submitted Delivery Note issues once and its Sales Invoice bills only. An enabled invoice-owned policy has one distinct issue and return path. |
| Dispatch | Check current approvals, manifest, scans and required submitted documents. Resume only missing children after failure. Confirm departure once and open Route Feedback. Picking, printing, departure and proof add no second issue. |

### Example with two runs

Assign 24 of 30 pieces to the morning route and six to the afternoon. Pick one case of 12 and six loose. An approved shortage reduces the morning run to 18. Leave six on the afternoon run and six available to plan. Refuse a nineteenth piece. Preserve the exact relationship between the short allocation and any remaining customer reservation.

> Generate Collection Notes for the applicable pickup visits and addresses. Keep returned documents linked to their issue. They do not prove a stock receipt. Block direct fulfilment of already assigned shares.

*Checks SW13–17   /   [Route contract](TRANSPORT_PROCESS_AND_ROUTES.md) and [Q13](WORKED_ACCEPTANCE_CASES.md#q13)   /   Team #12, #18, #27*

<a id="sw-section-9"></a>

## 9. Returns, route closure and custody

**Required behaviour** · W06 · D02 · D03 · D04

**The driver records what happened. Warehouse staff verify what came back. A supervisor closes the run only when the goods, documents, money and pending operations agree.**

The current [route service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/deliveries/delivery_route_service.dart#L8-L18) mirrors status and audit events. [Proof capture](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/deliveries/pod_capture.dart#L66-L75) marks a route Completed once every stop is terminal. Preserve old proofs and IDs. Treat that state as stop resolution pending reconciliation until evidence establishes closure.

### Keep independent quantities and amounts

| Event | Required handling |
| --- | --- |
| Failed delivery or pickup | Identify undelivered, delivered then returned, refused, damaged, missing and rescheduled shares separately. Require original issue, visit, reason and evidence. A scan on the road alone cannot restore free stock. |
| Warehouse receipt | Check actual unit, lot, serial, package and location. Restore eligible goods once at attributed issue cost. Retain damaged units on hold. Separate an unreferenced return under authorised exception rules. |
| Price and credit | Track independent invoice, credit, refund and replacement limits. For a €20 item, one undelivered and one returned out of ten leave eight retained. A €40 credit against €200 leaves €160. No second stock effect. |
| Collections | €120 cash and €40 card settle €160. A €118 count against one €120 capture creates a €2 session shortage after full handover. A separate €2 capture still with the driver remains in driver clearing. |
| Returnables | Issue ten at €3 cost with a €5 refundable charge. Four good returns restore €12 under the return policy. Six remain in custody. A €20 credit leaves €30 charged. Cash refund requires its own authority. |

### Seal and correct

D03 verifies returned paperwork, goods, custody, cashier sessions, pending sync, child postings and exceptions. Require independent approval for permitted variances. A failed posting always blocks closure. Lock and seal one Feedback version. Send late evidence to review. Post an authorised linked correction in an open period and preserve the original.

> A paid price-only credit, Customer Rebate or free-text invoice has no warehouse effect. A replacement needs its own authorised issue. Keep genuine redelivery against existing billing traceable.

*Checks SW17–18, SW27–30   /   Team #14, #15, #27–29*

<a id="sw-section-10"></a>

## 10. Transfers, transit and ownership

**Required behaviour** · W07 · P04 · F04 · F08

**Transfer six units at €10 each and receive four. The remaining two must be identifiable, valued at €20 and assigned to one economic owner.**

### Follow each leg to completion

| Movement | Quantity and accounting contract |
| --- | --- |
| Internal relocation | Scan source and destination. Move the same owner, item, lot, serial, quantity and layer age together. Where cost pool, account and balancing dimensions are unchanged, the company’s total value and journal stay unchanged. |
| Direct transfer | Commit a paired source reduction and destination increase under one operation. Use explicit leg IDs for repeated items and differing source costs. Reject one-sided moves, incompatible units and disallowed destinations. |
| Transit | On dispatch reduce source six and increase transit six. On receipt reduce transit four and increase destination four. Carry original cost and trace. Replay cannot receive the same share twice. |
| Damage or loss | Quarantine damaged receipts. Keep missing units in accountable transit until located, returned or written off with evidence and approval. Resolve carrier claims separately. Never silently close a short shipment. |
| Different accounts | For €60, debit transit and credit source. On partial arrival debit destination €40 and credit transit €40. For balancing units add paired due-to and due-from lines under the selected account profile. |

### Intercompany trade

Use the [multi-company contract](MULTI_COMPANY.md). Link seller order and buyer purchase by a shared trade reference with separate local lines, quantities, units, prices, tax, roles, periods and journals. Enforce one title event per portion. If title passes on dispatch, the buyer owns goods in transit. Under destination terms the seller retains title until acceptance. Neither owner can make a second claim on the same quantity.

Record each authorised side independently with durable acknowledgement and retry. A delayed or closed partner side remains visible and blocks unsupported settlement or group sign-off. Correct through the paired references. Keep counterpart access limited to permitted fields.

> In a same-currency example, stock sold internally for €15 at a group cost of €10 leaves €20 unrealised profit on four retained units. Eliminate it only in the group version. Release the proportion on external sale and trace later cost corrections.

*Checks SW19–21, SW41   /   Team #7, #13, #17, #20, #26*

<a id="sw-section-11"></a>

## 11. Counts and adjustments

**Required behaviour** · W08 · W07 · W13

**A count is an observation at a known time. Using the wrong baseline can convert normal warehouse activity into a fictitious loss.**

[The current screen](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/screens/stock_count_screen.dart#L19-L97) starts from on-hand, parses an invalid or blank entry back to that quantity and saves a [difference draft](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/modules/stock/stock_count.dart). Retain quick draft entry where appropriate. Add explicit observations, coverage, independent approval and a locked comparison before official posting.

### Count lifecycle

Define full, cyclic or spot scope by owner, site, bin, variant, status and tracking. Freeze a roster and ledger checkpoint. Issue non-overlapping sheets with assignee, revision, due time and device. Include unexpected goods, empty locations, held and third-party stock in their own categories. Conceal book quantities and earlier observations in blind mode.

A blank is uncounted. A confirmed zero is an observation. Reject malformed or duplicate entries. Each quantity needs base units, actual scan or manual reason, operator and time. Require independent recount above the configured quantity or value threshold. Keep both observations and the deciding approval.

| Moving count example | Units |
| --- | --- |
| Starting snapshot | 100 |
| Five issued before observation | 95 expected |
| Actual count of 93 | −2 variance |
| Four received after observation | 99 on book before posting |
| Apply the approved −2 once | 97 final |

### Competing work

Frozen mode blocks overlapping moves until completion or controlled abandonment. In moving mode use the authoritative sequence up to observation. If a late scan, backdate or missing device queue makes ordering uncertain, pause and rebase or recount. Recheck approvals, scope versions and locks at commit. A zero-difference sheet closes with evidence and no journal.

> For a separate frozen count of 98 against 100 at €10, debit count loss €20 and credit inventory €20. Keep count, sample issue, scrap, gain, opening, manual value change and cost close distinct. A hold alone has no expense effect.

*Checks SW22–24, SW40, SW52   /   Team #8, #9, #20, #24*

<a id="sw-section-12"></a>

## 12. Traceability, recall and conversion

**Required behaviour** · W09 · W10 · W12

**From a returned serial, find its original receipt and any conversion. From a suspect input lot, find stock still on hand, work in progress and affected customers.**

### Preserve lot and serial history

Track supplier and internal lot references, manufacture and expiry, inspection status, original receipt, source lines, serial identities and every custody change. Each serial has at most one current position in the ownership chain. Validate both serial and lot where enabled. A transfer or return continues that chain. A new component or output links by a typed transformation.

For dated stock use first-expiry-first-out (FEFO) on eligible lots after shelf-life, hold and customer rules. Break ties by receipt time and stable ID. Require a recorded exception for any permitted rotation override. Recheck at reservation, pick and load. A physical selection rule and a financial costing method may differ.

### Convert stock without enabling a factory

| Decision | Contract |
| --- | --- |
| Preview | Freeze recipe, version, unit factors, actual components, output, waste, missing stock, charges, locations and lots. Reject cycles, stale previews and unsupported yields. |
| Commit | One transaction consumes inputs and posts outputs, packaging, loss and authorised cost additions. Assign explicit shares to each output. Input carrying value plus capitalised additions equals output value plus separately recognised losses. |
| Duty and repack | Convert €100 with €12 approved duty to one €112 output. Reverse-direction conversion carries €112 without automatic duty recovery. A hamper consumes €12 of goods plus €3 of packaging. |
| Virtual bundle | Two A and one B per kit with seven A and four B allow three kits. A virtual kit consumes parts on sale. A built hamper consumes components at assembly and uses its finished item on sale. |
| Correction | Undo only after checking downstream dependencies. A later sale, use or adjustment requires the authorised correction order. Preserve genealogy and original charges. |

### Recall

Start a case from the source or a complaint. Traverse typed links both ways, deduplicate movement shares, block remaining lots and active tasks, identify shipments and authorised recipients, then log contact, return, destruction and unresolved quantities. Reconcile converted quantities in comparable units. Require independent release or case closure.

*Checks SW05, SW08–09, SW25–26, SW49, SW51   /   [Insight conversion](INSIGHT_BUSINESS_WORKFLOWS.md#inventory)   /   Team #18, #21, #32*

<a id="sw-section-13"></a>

[Command semantics, permissions and wire example](stock/STOCK_COMMANDS.md) · [Stock authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#stock-authority)

## 13. A transaction model that preserves history

**Required behaviour** · Rust · PostgreSQL · Flutter

**The essential change is to store quantity and value independently, then link each change to the precise part of a business line that caused it.**

Extend the existing [posting schema](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/migrations/0002_postings.sql#L68-L102). The following are logical records. Reuse compatible tables and keep Rust as the authority. Each key and foreign key includes the tenant or equivalent isolation boundary and company. A book applies to financial facts. Additional books must never duplicate physical units.

| Record | Minimum stored facts and constraints |
| --- | --- |
| Origin and portion | Stable document, revision, line, parent portion, direction, gross quantity, pack, exact factor, base unit, order date and party. A linked allocation cannot exceed its unreversed source. |
| Position and status | Owner, custodian, item, site, leaf, status, lot, serial, dimensions and version. Unique active serial ownership. Rebuildable balances by canonical key. Keep posting batch separate from product lot. |
| Claim and work | Order share, position, reserved quantity, state shares, expiry, task revision, picker, package, vehicle, stop and approvals. Unique source plus action plus released portion. |
| Quantity event | Immutable event, operation, purpose, original line, from/to position legs, signed base quantity, goods time, recorded sequence, actor and correction link. Enforce paired legs for internal moves. |
| Value event | Book, pool, economic movement, original or adjusting component, signed amount, currency, rate source, accounting date, recorded sequence, allocation and batch. Value-only events have quantity zero and a null movement rate. |
| Layer and allocation | Source receipt, issue, bill, return, charge, conversion or reversal ID. Quantity, exact amount, original age, recognised share, remaining amount and method revision. Constrain total applied at commit. |
| Posting and audit | Operation ID, intent fingerprint, verdict, source revisions, before and after checkpoint, GL voucher and line shares, outbox records and evidence. Retain prior entries and link corrections. |

> Index exact source and reversal, position plus sequence, lot or serial history, open work by state and due date, and pool by effective time and sequence. A posting batch can have several lines. Never identify a return from display number, item or list order alone.

*Checks SW04, SW13, SW27, SW36–39, SW51   /   Team #8, #18, #19, #22–25*

<a id="sw-section-14"></a>

## 14. Commands, scans and recovery

**Required behaviour** · Team authority · desktop and handheld

**Two operators can see the same last six units. Only one can obtain an all-or-nothing reservation when eight are free.**

### Request and response

Use typed Team commands for receive, hold, release, reserve, claim, move, pick, load, dispatch, return, transfer, count, convert, allocate cost, close and reverse. Include operation and device IDs, company, book if relevant, actor session, effective dates, source portions, task and position revisions, dimensions, quantities, units, reason, policy and any approval or preview reference. Resolve rights from the server session.

Return accepted or rejected status, event and voucher IDs, committed sequence, actual and remaining quantities, outstanding work, warnings and allowed next steps. Return a specific stale, shortage, trace, period, permission or dependency reason with a safe refresh target. Do not reveal protected quantities or counterparties.

### Server transaction

| Order | Invariants |
| --- | --- |
| 1. Authorise | Check current membership and company, warehouse, action, field and override rights. Compare canonical payload and idempotency key. Identical retries return the authorised original result. Changed intent conflicts. |
| 2. Revalidate | Retain the company transaction lock. Lock affected sources, claims, positions, serials, layers and cost shares in a deterministic order. Re-read approvals, periods, setup versions and outstanding quantities. Different keys still compete for the same right. |
| 3. Commit | Derive exact movements and amounts. Validate conservation, required accounts, balanced vouchers and all child links. Persist events, positions, allocations, approval usage, audit, operation result and sync outbox together. On failure expose none of the effects. |
| 4. Recover | After a lost reply look up the operation. Resume only missing effects with their original IDs. Keep long-running jobs restartable at visible batch boundaries. Notify through the committed outbox. |

### Client behaviour

Keep native Flutter split views, keyboard flow, scanner focus, large text, audible or visible confirmation and controlled reprints. Queue disconnected drafts and evidence by company, user and device. Show freshness and a pending badge. A reassigned task, revoked role or changed policy needs review at reconnect. Clear protected caches and reject replies bound to another workspace.

> An already issued offline fiscal receipt follows the established till exception. Confirm once with a visible shortfall and follow-up. A disconnected warehouse scan cannot promise stock or authorise a negative issue.

*Checks SW03, SW11, SW17, SW34, SW42, SW44–45   /   Team #7–9, #30, #31, #33*

<a id="sw-section-15"></a>

## 15. Valuation and negative inventory

**Required behaviour** · W12 · W13 · F04

**Track the physical location and the financial cost pool separately. A picking rule controls which goods leave. A valuation rule controls the expense assigned to them.**

### Exact arithmetic first

The [current table](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/aeb35407eb36b91d42d9adb371cfcf7f24b03813/migrations/0002_postings.sql#L68-L102) uses double precision. Use canonical decimal strings, checked Rust decimal arithmetic, exact PostgreSQL numeric columns and a lossless Flutter codec. Freeze currency precision, item scale, exchange precision, bounds and rounding. The example uses at least six places for unit quantities and prices and eight for exchange rates. Reject excess scale or overflow before mutation.

| Method or policy | Required behaviour and discriminating example |
| --- | --- |
| FIFO | Consume the oldest eligible open cost shares in the approved effective sequence. Preserve links through transfers, returns and corrections. Receive €8 then €12, issue and cancel the first. Restore its priority. The next ordinary issue costs €8. |
| Moving average | Use exact carrying amount divided by accountable quantity. One unit at €10 and two at €11 total €32. Displaying €10.67 is fine. Issuing all three at that rounded rate would leave −€0.01. Consume the full €32. |
| Standard cost | Ten at actual €3.20 with standard €3 add €30 of inventory and €2 purchase variance. Revising standard to €3.10 with six remaining adds €0.60 and the opposite standard-change variance. Track rounding separately. |
| Other elected methods | Require an explicit algorithm and approved examples for each. LIFO consumes newest eligible layers first. A periodic weighted model must define its pool, period costs, provisional issues and true-up. Block unknown methods. |

### Negative policy and backdating

Check physical eligibility independently of financially recognised quantity per item, pool and book. Test all four permission combinations. Unbilled receipts can pass the physical test and fail the financial one. Require an approved provisional cost and settlement queue for permitted shortfalls. Later receipting clears each deficit once and allocates its difference. No invented lot, duplicate serial or release of restricted goods.

> Receive one at €12 on day two and issue on day three. Later enter €8 effective day one. Under effective FIFO, reduce issue cost by €4 and increase remaining value by €4 relative to insertion order. Use linked adjustments in an authorised period. Preserve the issued version.

*Checks SW31, SW34–36   /   [Common posting profile](INITIAL_COMMON_POSTING_PROFILE.md)   /   Team #10, #22, #28*

<a id="sw-section-16"></a>

## 16. Match goods to the right invoice

**Required behaviour** · P04–P06 · W05–W06 · W12

**Use a separate balance for the quantity delivered, the amount billed, the cost recognised and the money settled. Match repeated items by exact line and portion.**

### Worked purchases and sales

These examples are separate, in EUR without tax. GRNI means goods received but not invoiced. The selected sales profile defers cost to billing.

| Event | Journal | Remaining position |
| --- | --- | --- |
| Receive 100 at €10 | Debit inventory €1,000. Credit GRNI €1,000. | 100 units worth €1,000. |
| Bill 40 at €12 | Debit GRNI €400 and inventory €80. Credit payables €480. | 100 worth €1,080. Unbilled 60 and GRNI €600. |
| New example. Deliver six from ten at €10 | Debit delivered goods €60. Credit inventory €60. | Four worth €40. Six delivered and unbilled. |
| Invoice four at €20 | Debit receivables €80, credit sales €80. Debit cost of sales €40, credit delivered goods €40. | Two unbilled worth €20. No second stock issue. |
| Collect €50 | Debit bank €50. Credit receivables €50. Record the allocation. | €30 still due. Goods and cost do not change. |

### Apply the correct policy

For each matched portion release its original interim amount, giving the last share its exact residual. Allocate the difference by method and downstream use. Before receipt or delivery, reject early billing unless explicitly enabled. Then retain an unmatched financial obligation and clear it against later goods without a second invoice. Proof of service carries no physical stock.

Qualify direct purchase or sale, immediate cost, staged recognition and physical journal disabled separately. With physical posting off, preserve physical movements and the documented bridge to later financial recognition. Resolve eligible charges, recoverable tax, FX and variances under [Finance](CORE_FINANCE.md). Do not apply a supplier’s price to the customer return.

> Two supplier-return units at €12 remove €24 once. With a €22 supplier credit the sample policy leaves a €2 loss. For a customer return costing €12 on the second of two identical lines, use that specific issue even if returned elsewhere. Block ambiguous or excessive claims.

*Checks SW13, SW27–33, SW50   /   [Q03](WORKED_ACCEPTANCE_CASES.md#q03), [Q04](WORKED_ACCEPTANCE_CASES.md#q04), [Q05](WORKED_ACCEPTANCE_CASES.md#q05)   /   Team #12–14, #19, #23*

<a id="sw-section-17"></a>

## 17. Freight, adjustments and cost close

**Required behaviour** · W11–W13 · F04 · F08

**The closing entry must be visible in the ordinary stock ledger. Its quantity stays at zero and the movement rate is blank.**

### The agreed example

Receive 20 at €10. Issue ten and receive two returns from an earlier sale costing €8 each. Sell and credit at €20, leaving net sales of €160. New freight applies only to the 20-unit receipt. It was already billed to freight awaiting allocation.

| Checkpoint | Units | Stock | COGS | Profit |
| --- | --- | --- | --- | --- |
| Before close | 12 | €116 | €84 | €76 |
| Allocate €40 freight | 12 | €136 | €104 | €56 |
| Retry under a new run ID | 12 | €136 | €104 | €56 |
| Allocate a further €20 | 12 | €146 | €114 | €46 |
| Reverse only the second allocation | 12 | €136 | €104 | €56 |

The first close debits inventory €40 and credits freight awaiting allocation €40. In the same commit, debit cost of goods sold (COGS) €20 and credit inventory €20. Readers must never see €156 as a committed balance. Preserve the original +€200, −€100 and +€16. The attributed amounts become +€240, −€120 and +€16.

### Procedure and controls

Freeze company, book, model, eligible source shares, basis, cutoff, data sequence and approval. Preview remaining charges and exceptions. Allocate by approved quantity, value, weight, volume or explicit proportions. Refuse an empty denominator. Split €10 equally as €3.33, €3.33 and €3.34 in stable order. Follow issues, returns, conversions, transfers and fully sold quantities. Never duplicate the supplier bill.

Claim each remaining source amount under lock across recalculation, close and prior immediate allocations. A new run ID cannot restore eligibility. Publish complete linked batches only. Recalculation changes no period lock. A final close can advance the authorised costing cutoff after reconciliation. Financial period locking remains a separate decision.

> A no-change run writes only its outcome. Reversal restores exact source entitlement once. List blocking downstream entries and closed periods. Use approved compensations or unwind in dependency order. A write-down is separately authorised, with its own remaining amount and reversal cap.

*Checks SW37–41   /   [Q06](WORKED_ACCEPTANCE_CASES.md#q06)   /   Team #17, #22–26*

<a id="sw-section-18"></a>

## 18. What the stock ledger must explain

**Required behaviour** · W03 · W11–W13 · F04 · F08

**The warehouse needs a reliable free quantity. Finance needs an independently reproducible amount at the same cutoff. Both need a route back to the original document.**

The [current Flutter reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/1a57c6264208bf9e6616bed08051c263617fce71/lib/reports/aggregating_reports.dart#L380-L453) aggregate Bin values and compare them with stock accounts. Keep the current overview. Add comparisons by book, account and dimension so that a €20 overstatement cannot hide a €20 understatement elsewhere.

| View | Minimum acceptance evidence |
| --- | --- |
| Availability | Owned, physically present, third-party, held, reserved, picked, staged, loaded, in transit, free, expected and projected. Explain overlapping classifications. Expose open tasks, shortages, blocked stock, capacity and pending scans. |
| REP11 stock ledger | For every movement or cost change show source line, dates, purpose, dimensions, signed quantity, unit, value, before and after, voucher, run and reversal. Movement-only filters disclose any value omitted. |
| W12 and REP17 | Compare original goods cost, financial cost and subsequent adjustments. Show the prior close, approved delta and resulting value. Keep simulated amounts visibly separate from committed amounts. |
| REP13 stock to GL | Opening amount plus signed value events equals closing amount. Tie eligible layers to inventory control accounts after documented scope and timing differences. Reconcile GRNI, delivered goods, pending charges, transit and variances separately. |
| Operational exceptions | List expired or near-expiry stock, serial conflicts, negative lots, ageing, stuck transfers, unbilled deliveries, unreceived bills and unallocated cost. Show first failing event, responsible role and resolution action. |

### Retrieval contract

A query supplies company, authorised warehouses, owner, book, effective cutoff, recorded-through sequence, unit, currency, basis and page cursor. Sort by effective time, approved tie-break sequence and immutable ID. Keep the same checkpoint for every page, drill-down, total and export. Start with **This document**. Offer **Related documents** without double counting.

> Keep original issued, historical as-of and latest attributed cost distinct. Show imported original cost separately for historical contribution. Denied prices or margins remain hidden in totals, charts, prints, exports and caches. Unknown is never displayed as zero.

*Checks SW41–44, SW51   /   [Report definitions](USER_FUNCTIONAL_SPECIFICATION.md)   /   Team #9, #25, #26, #31*

<a id="sw-section-19"></a>

## 19. A warehouse run from dock to count

**Worked acceptance** · SW52 · synthetic EUR example

**Twenty received units finish as eleven owned units. Only six are free. The other five are four on hold and one still in transit.**

This test uses one owner and two independently costed lots. Earlier-expiring E costs €10 each. L costs €14. Use the Delivery Note as the sole issue. The selected lots and their accounting costs match in this example. The committed column includes staged and loaded quantities once.

| Event | Owned | Free | Held | Committed | Transit | Value |
| --- | --- | --- | --- | --- | --- | --- |
| Receive 10 E and 10 L at dock | 20 | 0 | 0 | 0 | 0 | €240 |
| Hold 2 E, put away 8 E and 10 L | 20 | 18 | 2 | 0 | 0 | €240 |
| Reserve 8 E and 4 L | 20 | 6 | 2 | 12 | 0 | €240 |
| Pick 8 E and 2 L | 20 | 6 | 2 | 12 | 0 | €240 |
| Approve short 2 L and load 10 | 20 | 8 | 2 | 10 | 0 | €240 |
| Issue 10, then invoice | 10 | 8 | 2 | 0 | 0 | €132 |
| Receive 2 L back on hold | 12 | 8 | 4 | 0 | 0 | €160 |
| Transfer 4 L from A | 12 | 4 | 4 | 0 | 4 | €160 |
| Receive 3 L at B | 12 | 7 | 4 | 0 | 1 | €160 |
| Count 2 at B and approve loss | 11 | 6 | 4 | 0 | 1 | €146 |

### Reconstruct the balance independently

The issue is 8 × €10 plus 2 × €14, or €108. Restoring two L adds €28. The approved shortage removes €14. Ending inventory is €240 − €108 + €28 − €14 = **€146**. The invoice, loading and internal transfer do not add another issue.

Count two held E, two held L, four free L at A, two free L at B and one L in transit. Resolve that missing transfer unit separately. Never use a receiving-bin count to close a carrier shortage.

> [The worked JSON](stock/STOCK_SCENARIOS.json) separates the run into 15 checkpoints. Recheck a lost response after picking, issue, return, transfer receipt and count. Capture actual IDs, values and positions from Atlas. The fixture supplies expected results only.

*Checks SW03, SW05, SW08, SW11, SW16, SW19, SW22, SW52   /   Team #18–20, #27, #37*

<a id="sw-section-20"></a>

## 20. Migration, recovery and finance tie-out

**Required behaviour** · A04 · W11 · W12 · F08

**Prove that the business can continue trading after the import or restore. A correct opening total alone cannot identify the next eligible return, pick or cost adjustment.**

### Bring forward unfinished work

| Route | Records and acceptance |
| --- | --- |
| Opening only | Bring stock by owner, location, status and tracking with residual layers, units, age, claims, pending orders, transit, unbilled goods, deposits and remaining cost sources. Expose missing history and require an authorised basis for a return without original cost. |
| Full history | Preserve source identifiers, effective and recorded dates where available, original valuations, allocation and reversal links, locks, purpose and voucher references. Keep historical facts unchanged. Split opening and activity at a documented boundary. Deliberately test an overlap. |
| Existing installation | Version the sync protocol, local storage and backend together. Convert legacy numbers in a shadow copy. Reconcile proposed decimals to original controls. Quarantine ambiguous keys, units, layer gaps and balances needing owner assignment. |
| Restore | Restore to an isolated environment. Rebuild positions and reports from committed facts at a known sequence. Verify pending scans, route state, layer ages, issued outputs and retry records before enabling writes. |

### Import controls

Use a stable source namespace, company, object type, row ID and source revision. Fingerprint content, reconcile source and accepted totals per period and restart from durable checkpoints. Reject a changed replay for review. Do not mix opening quantities with the same historical receipt. Test two distinct mappings, a clean book and rollback before activation.

### Verify the existing finance example

[FC31](finance/CORE_FINANCE_MONTH.json) starts with 20 units at €10. Receive ten at €12. Bill six at €14. The €12 increase affects stock value only. Dispatch eight from the original layer and invoice six of those. Reconcile 20 + 10 − 8 = 22 units and €200 + €120 + €12 − €80 = **€252**.

> The same ledger must show a €48 receipt accrual, €20 delivered asset and €60 cost of sales. Run all 22 finance events separately to prove the complete month. Keep the freight and warehouse examples on independent copies.

*Checks SW43–45, SW50   /   [Q16](WORKED_ACCEPTANCE_CASES.md#q16), [Q17](WORKED_ACCEPTANCE_CASES.md#q17)   /   Team #34–37*

**Specification 1.13 · Trading acceptance.** Qualify [sales and purchasing](CORE_SALES_AND_PURCHASING.md#gates) with this warehouse candidate. SP16, SP21–SP22, SP26, SP38–SP46 and SP56 require the same source, operation and cost links as SW13, SW27–SW33 and SW50–SW52. Relieve exact original value. A goods return alone cannot create a commercial refund or reopen demand. Retain independent SP57 and SW46 decisions.

<a id="gates"></a>
<a id="sw-section-21"></a>

## 21. Release decisions for M3 and M4

**Release requirements** · Two milestones · one acceptance record

**M3 requires stock and warehouse completeness, financial completeness and the Rust and Flutter extension framework on one pinned candidate. All three decisions must pass.** Retain the other existing release checks and the [canonical acceptance record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence).

| Decision | Required evidence | Blocking result |
| --- | --- | --- |
| M3-T35 · #37 | Execute SW01–SW45, SW50–SW52 and the M3 portion of SW49 for selected interfaces. Record each of the 115 outcome decisions, the complete finance checks and XF01–XF11 against the same native Flutter build, exact backend pin, PostgreSQL schema, protocol, policies and package digests. | A missing mandatory path, sample-only result, unresolved difference, unauthorised change, duplicate effect, unsafe restore or lost history keeps M3 open. |
| M3-T36 · #38 | Finish SW46 and XF12 after T35. Require real users on two devices, a signed independent warehouse reconciliation and Finance approval. Include a lost reply, denial, recovery, source drill and operational sign-off on the exact pair. | No self-approval. A failed review or missing human proof blocks admission to the pilot. |
| M4-T01–T07 · #39–45 | Confirm the accepted profile, integrations, access, recovery and signed applications. Complete SW47 and live SW49 where selected, P1–P10 and FC34 over four actual weeks through month-end with three companies. | Unresolved physical, custody, security or monetary differences block acceptance. Retain the full duration if dates slip. |
| M4-T08–T11 · #46–49 | Complete SW48. Repeat all affected tests, recovery, upgrades and business reviews on the release pair before approval. | Reopen invalidated M3 or pilot evidence. Do not inherit a pass for changed behaviour. |

An explained open transfer or pending receipt is a valid business balance with an accountable owner, age and next action. An unexplained difference is a blocker. Warehouse sign-off covers locations, serials, holds, outstanding commitments, third-party custody and movement evidence. Finance signs layer value, interim accounts, close, general ledger and elimination results, including the mapping between the two views.

**Core and private applications.** Qualify the unextended book first. In the [separate XF06 inspection case](EXTENSION_FRAMEWORK.md#acceptance), denial preserves all five units, €20 and the original reservation. Approve two at €4. Three worth €12 remain. Reverse once to €20. Inspect the resulting journals and cost links. A package can impose an additional rule through the host. It cannot grant an entitlement, waive a native hold, directly post stock or make core warehouse work depend on a private installation.

### M3 priorities across five workstreams

| Existing Team work | Deliver and verify |
| --- | --- |
| [#8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8), [#10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [#19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [#25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25) | Start with exact decimals, position and source-line identity, separate quantity and value, protected allocation and View transactions. Preserve the existing posting authority. |
| [#12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12)–[#14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14), [#18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [#20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20), [#27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27) | Prove one inbound-to-outbound flow, reservations, holds, pickup, split transport, partial billing, corrected return, short transfer and count on two users and two devices. |
| [#21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21)–[#24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24), [#26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26), [#28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28) | Prove conversion, costing methods, deposits, adjustment close, reversal and dated stock-to-GL and group reporting. Cross-check [Finance](finance/FINANCE_ACCEPTANCE.csv) and [Customer Rebates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29). |
| [#31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31), [#34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)–[#38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) | Run enabled workflows, migration, access, recovery, load and native tests on the exact candidate. Measure scan acknowledgement, reserve conflicts, history lookup and close at agreed volumes. Require warehouse and finance sign-off. |

### M4 operational proof

Retain [the existing pilot](../team/TEAM_1_0_SCOPE_AND_PILOT.md), three companies, four weeks including real month-end and P1–P10. Observe route return, count, lot trace, transfer discrepancy, correction and stock close. Run the required one-hour offline till case in the required POS test environment. Where the deployment has no till, use a separate POS-enabled setup on the same candidate plus a disconnected draft exercise in the deployment.

Keep dangerous fault injection on isolated copies. Rehearse restore and role revocation. Record actual quantities, financial controls, build IDs, exceptions, retests and dated local and group approvals in [#45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45)–[#49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49). Unexplained balances, duplicate movements, lost history, unsafe access or missing core evidence block approval.

> Keep [minimal CI](../CI_POLICY.md). Use focused local checks, then full candidate qualification and one planned coordinated manual hosted round per milestone. Repeat only for changes, failures or required missing evidence. These documents add no workflows.

*[M3 register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)   /   [M4 register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)   /   52 required checks by stage   /   All application results pending*

<a id="sw-section-22"></a>

## 22. When to prove the stock controls

**Integration calendar** · Five parallel workstreams · 2027

**The most useful early decision is the 28 February review. If the team cannot reconcile a populated month and explain each cost change by then, reassess the release forecast.**

The [Team calendar](../team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams) and [backend plan](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/main/docs/evolution/SPECIFICATION_IMPLEMENTATION.md) assign B to inventory and costing. A owns Finance and multi-company. C owns trading and rebates. D owns Flutter and distribution. E owns migration and reconciliation. The checks below follow those existing targets.

| Review window | Joint evidence to bring |
| --- | --- |
| 15–31 January | Agree units, exact amounts, position and source keys with A–E. B reviews [#18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18) on 27 January and [#19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19) on 31 January. Demonstrate two identical order rows, owner restrictions and a prior receipt layer. |
| 10–17 February | Test valuation [#22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22), transit and counting [#20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20), and charge allocation [#23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23). Join purchases and sales to GL, group trade and the historical opening. Record a competing claim and a safe retry. |
| 24–28 February | Review close [#24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24) on 24 February. Run SW38–39 with a crash and restoration. Reconcile SW50 to FC31. Explain the next period, cost adjustment, reversal and unresolved items at the feasibility review. |
| 10–19 March | D demonstrates the full route [#27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27). B verifies conversion [#21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21) and containers [#28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28). C traces credits and rebates. A and E independently reconcile the warehouse run, history and group results. |
| 24–31 March | Review [#37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) on 24 March and [#38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) on 26 March. Target M3 by 31 March. Finish commercial prerequisites in dependency order before pilot entry. |
| 1–30 April | Use the actual three-company pilot and month-end for SW47. Preserve independent local approvals, group results and unresolved findings. |
| 1–17 May | Retest fixes and qualify distribution and support. Review [#49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) on 14 May. Team 1.0 readiness is targeted for 17 May subject to the evidence. |

### How to use the acceptance files

Filter [workstream assignments](stock/STOCK_WORKSTREAMS.csv) by lead and review date. Open the linked [SW checks](stock/STOCK_ACCEPTANCE.csv). Verify each relevant [retained outcome](stock/STOCK_COVERAGE.csv) and keep the evidence for the exact build.

> Dates are planning targets. An unresolved control keeps the relevant task open. Keep individual deployment approvals and private migration decisions separate from product acceptance.

*Record decisions in the existing task issues and acceptance baseline. The workstream index is a cross-reference.*
