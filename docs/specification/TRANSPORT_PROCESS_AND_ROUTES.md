# Atlas Team · Transport Process and Routes

**Decision adopted 1 January 2027 · Product specification 1.9 · Screen edition 1.7 · Implementation and acceptance pending**

[Product contract](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#route-contract) · [User journeys](USER_FUNCTIONAL_SPECIFICATION.md#transport-workspace) · [Worked examples](WORKED_ACCEPTANCE_CASES.md#q13) · [M3/M4 ownership and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#transport-evidence)

**Proposed Flutter screens** · [Load Planning Hub](screens/wireframes/D01.svg) · [Route Reconciliation Hub](screens/wireframes/D03.svg)

**Mandatory stock acceptance.** Apply [SW14–SW18](stock/STOCK_ACCEPTANCE.csv) and [SW52](WORKED_ACCEPTANCE_CASES.md#stock-run). Reconcile released shares, approvals, verified vehicle, exact issue owner, held returns, custody and stock value. D03 closure requires independently verified evidence. Core routes remain usable without optional optimisation or carrier services.

<a id="decision"></a>

## 1. Decision and scope

Adopt the **Insight Transport Process and Routes** for outbound distribution. The **Transport Route** is the operational record for one vehicle run. It owns stops and the quantities allocated to that run. **Do not implement an AX warehouse load, wave or work hierarchy as the distribution controller.** “Load” means the goods on a route, the loading check or a Transport Load Line. A Pick List is warehouse work under the route. No additional load header, competing release workflow, separate trip close or automatic AX load posting is required.

Keep normal Atlas sales, stock, price, cost, credit, tax, journal and settlement rules. AX-derived accounting and valuation evidence can still qualify the resulting transactions. Preserve original source identifiers for imported history privately. Businesses without route operations retain direct delivery, direct invoicing, counter collection and internal warehouse work. A routed line cannot bypass route checks through those paths. Enable the route workflow in the Team distribution reference profile for M3 and M4. Keep optional planning assistance independently selectable. Preserve the existing Solo scope and offline POS contract.

Retain native **Flutter** for desktop, warehouse devices and driver capture. **Rust and PostgreSQL** control official Team state, permissions, documents and postings. Local storage holds permitted drafts, snapshots and pending evidence. Reuse the process through Atlas domain commands. No dependency on an Insight installation, ERPNext, Frappe, AX, Vue or a hosted optimiser.

**Reference boundary.** Behaviour reviewed at Insight revision `46f0e5deeffbd3b8e4cf968c9b8cd5a592176258`. The functional sources are the transport user guide, posting matrix and mobile contract under `docs/transport/`. Implementation references under `insight/transport_management/` include the hub, reconciliation, mobile and planning APIs, the allocation, readiness, picking, loading, fulfilment, feedback, cashier, closure and state services, and the flow, reconciliation and end-to-end tests. These identify the process to reproduce with generic product names and synthetic fixtures. Configuration and live customer data remain private. Insight tests are reference scenarios only.

<a id="records"></a>

## 2. Record ownership and quantities

| Record | Identity and responsibility |
| --- | --- |
| Transport Plan | Company, operating date and source warehouse scope. Create with the first route as needed. Group the day's runs and show their derived progress. Never post at plan level. |
| Transport Route | Persistent run ID, plan, run label, source warehouse, vehicle, driver, assistant and helpers, schedule, capacity, revision, timestamps and separate operational and reconciliation states. Allow multiple non-overlapping runs for one vehicle per day. Prevent conflicting crew and vehicle bookings. |
| Transport Stop | Persistent stop ID, visit, customer, ship-to address snapshot, time window and sequence. One customer at two addresses has two stops. Preserve repeated visits. Reordering cannot reassign proof, items or money. A stop may have many source lines and documents. |
| Transport Load Line | Immutable line ID linked to route, stop, order and exact order row. Store item, dimensions, warehouse, entered and stock units, conversion snapshot, allocated, released, picked, approved short, loaded, fulfilled, returned and released-back quantities. Retain any redelivery and collection origins. |
| Warehouse and document links | Link release revision to pick rows, tracking dimensions, actual scans, amendments, document rows, signed source shares, stock movements and vouchers. Support many releases and grouped documents without losing line provenance. |
| Transport Route Feedback | One active reconciliation record per run, with per-stop evidence, returned documents, goods and empties counts, receipts, cashier handovers, child outcomes, differences and decisions. Create or resume at dispatch. Refresh by identity. Seal once on authorised closure. |
| Control records | Persist resource bookings, proposals, approvals, scan attempts, mobile events, outbox acknowledgements, custody transfers, review decisions, exceptions, policy versions, correction links and audit events independently. |

Use exact decimal stock quantities and explicit unit factors. For each original order row compute **available to plan** as the greater of zero and the ordered quantity less net delivered, held returns and open allocations across all active runs. Each open allocation is the positive remainder of its current allocated quantity less fulfilled quantity. Release approved shortages and cancellations exactly once. Exclude the edited line's current share when validating a replacement. A returned quantity awaiting disposition cannot silently re-enter demand. Reconcile redelivery against its original document independently.

Show remaining demand, other route allocations, reservations, pickable stock and on-hand separately. An allocation alone creates no stock, revenue or receivable. Validate remaining demand again against concurrent edits. Scans may never exceed the authorised pick or shipment. Preserve original and amended quantities separately.

<a id="planning"></a>

## 3. Load Planning Hub · D01

Use one Flutter workspace with the filtered Sales Lines grid beside the selected run, stops, quantities, vehicle, crew, capacity and readiness. Support keyboard allocation, selected rows versus all matching, adjustable panes, drill-through and return. Keep server scope and selection on refresh. Show role-specific next action, responsible role, stage, blocking reasons, warnings and items needed at a later step. The stage reflects actual quantities and documents.

1. Choose company, date and warehouse. Filter outstanding order lines by requested date, overdue status, customer, territory, locality and item. Show repeated order rows separately. Allocate a whole or partial line across runs, entering packs and loose units. Group by ship-to and visit. Attach authorised planned collections to stops, including the exact original invoice row where known. Print collection notes with the stop documents when applicable.
2. Run readiness at release, document generation and dispatch using the acting user's authority. Check customer and credit holds, terms, address, location, stock, existing allocations, reservations, pick limits, units, dimensions, weights, capacity, schedule, vehicle, crew and required accounts at their relevant stage. Unknown weight or capacity stays unknown. A failed check is never a pass. Group issues by route, customer, order, item and severity. Recheck after changes.
3. **Optional AI Plan** proposes a reviewable arrangement using the eligible rows, instructions, service windows, travel estimates, capacity and resource constraints. Show excluded lines, reasons, feasibility, input version and unplanned demand. An authorised planner explicitly applies a current proposal once, can adjust it by hand and can continue manually if the service fails. A proposal cannot release, reserve, post or dispatch. Keep integration data within the approved scope.
4. Release only eligible, unreleased quantities. Later additions before loading create incremental pick work. Once released, use an amendment with preview, reason, revision and any required approval for changes. Preserve completed picks, reverse affected scans or reservations explicitly and prevent the same units being assigned to two vehicles. Once loading starts, resolve additions through controlled replanning. Block dispatch during an open amendment.

<a id="warehouse"></a>

## 4. Picking, vehicle verification and dispatch · W03–W05

- **Picking Hub and handheld picking.** Claim an assigned list. Scan location, item, pack or loose unit and required lot, expiry, status or serial. Support warehouse pick sheets, outstanding work and approved manual counts. A serial identifies one unit. Scanning an already counted unit cannot add it twice. A supervisor approves a short pick with a reason and the exact units retained. Reduce the route to actuals and return only the remainder to planning. Never invent completion.
- **Verify Loading.** Select or scan the actual vehicle at the bay. Check route, eligible pick, document, item, dimensions and remaining quantity. Record accepted and refused scans. Reject another truck, another route's document, unknown or duplicate identifiers, and excess goods. A deliberate second case scan has its own ID. Replaying a lost reply preserves the first outcome. A document scan alone proves document presence unless a qualified policy explicitly links the goods.
- **Generate Documents.** Require verified loading for stock lines, with an explicit applicable rule for non-stock work. Group eligible lines by compatible customer, addresses and commercial terms. Retain stop and order-row links. Respect create/submit rights and any configured draft stage. A draft cannot stand in for a required submitted document. Keep successful documents when another stop fails, then resume only the missing effects. Generate a manifest and authorised print pack from the current revision. Reprints have no posting effect.
- **Confirm Dispatch.** Require current readiness, correct resources, complete picking and loading, matching documents and no blocking amendment or missing lines. The dispatcher confirms vehicle departure. Stamp actor, timestamp, policy version, route revision, manifest and returnable custody. Prepare Route Feedback once. Starting a driver's day cannot bypass this check.

**Stock policy.** The reference path uses one Delivery Note for the applicable stock issue and a linked Sales Invoice with no second issue. A separately enabled invoice-moves-stock policy issues once on the invoice with its matching stock-return credit path. Use the approved posting date and policy. Picking, truck verification, printing, departure, proof and route closure cannot repeat an issue, revenue, cost of sales or tax. Preserve direct sales and the existing J02 partial goods/billing cases. Reconcile to Atlas stock history, original costs, later adjustments and ledger allocations.

<a id="driver"></a>

## 5. Driver and return · D02

Show only authenticated assigned runs and permitted stop data. At each visit preserve dispatched, delivered, refused, short, damaged and returned quantities by source row, reasons and evidence. Record timestamped proof, signature or photo as permitted, planned pickups, unplanned goods, empties, cash, cheque, card and other authorised tenders. Permit partial and multiple invoice allocations. A container pickup can occur without a sale or payment.

Write each permitted offline event to a durable device outbox before acknowledging local capture. Show pending, rejected, confirmed and review states. Use a stable event identity across retries. The server verifies assignment, revision, quantities, tender classification and current access again. Quarantine evidence from a reassigned, cancelled or closed run for authorised review, preserving the audit trail without automatic effects. Remove unrelated cached details. A device preference must never grant route access.

**Last stop resolved** records progress only. The driver declares return when the vehicle is back, with last sync and outbox state. Keep missing or uncertain sync visible. Driver return moves the run to **Returned**. A separate supervisor action is required to close it.

<a id="reconcile"></a>

## 6. Route Reconciliation Hub · D03 and D04

Use the same run and Feedback record across desk and mobile. Show expected, recorded, physically verified, posted, allocated, outstanding and disputed quantities or amounts separately. Provide source drill-through and a visible owner for each issue.

| Work area | Rules before closure |
| --- | --- |
| Documents | Register returned delivery notes, invoices and collection evidence against the manifest. Reject a wrong-route document. Require a reason for changes. Registration has no monetary effect. |
| Goods and empties | Verify counts independently at warehouse receipt. Separate refusals, later returns, collection requests, redelivery, quarantine, damaged or unidentified goods, returnable custody and deposits. Link actual warehouse, batch and serial to the original source. Leave unresolved goods on hold. |
| Money and cashier | Separate tender mode, payer, invoice allocations, credit application, driver custody, handover, cashier session and bank clearance. Prepare a handover, count denominations, verify cheque instruments and explain each variance. Prevent two cashiers taking the same capture. Print receipts, review interim totals and reconcile the session before drawer closure. |
| Technical and sync | Resolve unacknowledged, conflicting, rejected, failed or under-review events and posting children. Check the device outbox and actual ledger agreement. Preserve the result of each completed action while retrying the failed one. |

For a verified return under the Delivery Note policy, return goods against the exact issue once. Credit the original priced invoice share separately when authorised, including discount, charge, tax and rounding residuals. Redelivery against an existing bill cannot create another invoice. Under invoice-moves-stock use the qualified combined return and credit exactly once. Refuse an unsupported disposition. Unknown goods need identification or the authorised quarantine process before credit. Container quantity, refundable charge, goods credit, payment and refund each have their own history.

Declare and version the receipt policy. For capture into driver clearing, a confirmed handover transfers custody and exactly the recorded value of the included captures, net of applicable cash refunds. Lock each capture and its handover link in the same transaction. Compare the route clearing balance with posted receipts still held by the driver. Record an independent counted shortage or surplus. Require a reason and authorised exception above tolerance. Finance handles any write-off separately. For receipt on cashier acceptance, physical capture remains pending until accepted. For authorised direct posting, handover records custody only. Keep cards and bank receipts outside the physical cash count. Track cheque instruments and maturity separately. Never issue a second customer receipt to balance a drawer. In [Q13](WORKED_ACCEPTANCE_CASES.md#q13) distinguish receipts still with the driver from a confirmed count variance. A ledger mismatch always blocks closure. Bank settlement is separate.

**Review and close.** Require Returned plus passing Documents, Goods, Money and Technical checks. Show every discrepancy independently. Only a separate authorised approver can grant a permitted, bounded exception on a specific discrepancy with reason, amount or quantity and audit. Re-evaluate the exact scope at close and require explicit acceptance of relied-on exceptions. A failed posting, unclassified tender, unresolved review, draft handover or unexplained ledger mismatch cannot be waived. A permitted missing-sync exception leaves a trace for late events. Lock and store the immutable closure snapshot, including checks, policies, documents, counts, custody, amounts, approvals and audit. Late receipts, refunds or corrections require linked adjustments, independent review, a valid session where applicable and period checks. A late cash receipt goes to the receiving session directly. It cannot enter a completed handover or accumulate in driver clearing. Never rewrite a closed run.

<a id="authority"></a>

## 7. Technical contract

| Stage | Authorised transitions and invariants |
| --- | --- |
| Outbound | Planning → Released → Picking → Picked → Loading → Loaded → Dispatched. Generate and verify documents while Loaded. Derive progress from facts, including authorised short, additional and non-stock work. |
| Amendments | Only approved pre-departure changes may return a run to an earlier eligible stage. Cancel with reason and reconcile reservations, scans and documents. Preserve posted history through ordinary linked reversals. |
| Return | Dispatched → Returned → Closed. Keep Not started, Awaiting registration, Registration complete, Ready to close and Closed as a separate reconciliation progression. A completed stop, printed manifest or posted payment never implies closure. |

- Use typed server queries for eligible sales lines, route detail, readiness, picking, scans, manifest, assigned stops, Feedback, discrepancies and reports. Reuse the [desktop query and disclosure rules](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#desktop-technical). Preserve a consistent cutoff and pagination across filtered totals and output.
- Require explicit commands for planning and amendments, release, scans, short approval, document generation, dispatch, stop capture, return, registration, verification, posting, handover, exception decision, close and adjustment. Derive caller, business, ledger book, assignment and grants from authenticated scope. Separate planner, picker, loader, dispatcher, driver, receiver, cashier, finance and supervisor powers. Do not rely on a local role label.
- Bind command identity to company, book, route, expected revision, immutable line and event references, policy version and canonical request. Check a prior outcome before treating its original revision as stale. Return the authorised original result on exact replay. Reject changed intent under a reused identity. Offer status lookup after timeouts. Reject stale new work with an actionable diff.
- Lock affected resources, original order lines, allocations, route, custody and posting records in a deterministic order. Validate over-allocation, race conditions, booking conflicts and close eligibility under the transaction. Uniquely bind each effect to its source and operation. Commit each authoritative child and its durable outcome together. Return child IDs, receipts, remaining quantity, state and revision. Reconcile pending work after restart or restore before retrying.
- **Upgrade existing Delivery Routes safely.** Inventory the present Delivery Note stops, event sequence and proofs. Preserve original IDs and history, assign stable route/stop/line identities with a reversible mapping and flag ambiguous links. A legacy Completed run has no implicit warehouse, cashier or closure evidence. Preserve it as history or place an active unresolved run in review. Do not generate picks, stock, invoices or receipts by migration. Verify old clients cannot skip the new controls. Keep the existing backend pin until a compatible implementation is qualified.
- **Reports.** REP19 covers planned and remaining quantities, readiness, allocation, pick/load variances, route/stop documents, delivered/returned goods, returnables, tender and custody by driver, cashier readings, closure and adjustments. Reconcile REP18 and REP19 to the approved sources, stock and financial entries. Keep restricted amounts out of all views, printouts and exports.

**Commercial workflow links.** Apply the current [credit release checks](INSIGHT_BUSINESS_WORKFLOWS.md#credit) at order, dispatch and billing. Use [address-specific pickup and original PDF controls](INSIGHT_BUSINESS_WORKFLOWS.md#documents) in the manifest and Route Feedback. Recheck [company AI policy](INSIGHT_BUSINESS_WORKFLOWS.md#controls) for optional proposals. A completed route cannot approve a rebate. Item-free invoices require no route.

**Company ownership.** Apply the [paired trade contract](MULTI_COMPANY.md#trade) to intercompany deliveries. A route, its stock issues, originals, child operations, assignments, collections, custody and Feedback remain in the originating company. The partner's expected receipt cannot become an accepted receipt solely because a driver completed a stop. Prevent conflicting use of a shared vehicle without exposing another company's protected work. A driver changing context cannot replay a queued event against the new company. Reconcile partial and rejected quantities to the original pair. Keep the existing route closure checks.

**Specification 1.13 · Trading acceptance.** Apply [SP17–SP23 and SP26–SP27](trading/TRADING_ACCEPTANCE.csv) alongside Q13. A schedule, direct invoice and assigned route must see the same authorised source shares and credit decision. Reconcile dispatch, undelivered units, commercial credits, empties and collections without duplicate issues or cash. Retain Insight Transport Process and Routes as the operating model.

<a id="qualification"></a>

## 8. Acceptance within the existing milestones

**M3 Team RC.** M3-T25 owns the end-to-end workflow with T09/T10, T12/T13, T16/T17 and T26. T06/T07, T23/T24 and T28/T29 provide authority, inquiry, reports and accessible screens. Use [Q13](WORKED_ACCEPTANCE_CASES.md#q13) with Q03, Q05, Q08, Q10, Q12, Q17 and Q18. T35/T36 require the exact native client/backend pair, two users and two devices, controlled retries, independent reconciliation and a direct-delivery regression.

**M4 Team 1.0.** Rehearse restore and role changes. Pilot the signed distribution profile through the existing four weeks including month-end. Reconcile a real working route with warehouse, driver, cashier, supervisor and accountant evidence. Record exception resolution, controlled corrections and user acceptance. Preserve P1–P10, the other commercial gates, support instructions and sign-off.

Use only the [existing issue and evidence register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#transport-evidence). Keep private deployment records out of the product. Run focused local checks first and follow the [manual CI policy](../CI_POLICY.md). One coordinated hosted round is planned per milestone candidate. No route-specific workflow, new milestone or automatic trigger.
