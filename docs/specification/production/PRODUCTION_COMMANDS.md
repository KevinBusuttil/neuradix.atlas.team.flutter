# Manufacturing records and command behaviour

**M3 · F27/G19.** [Native payroll](../CORE_HR_AND_PAYROLL.md) owns calculation. A job event references approved time and the cost share, never a second wage entitlement. MP41 requires HP13 and HP36–37, including prior labour clearing, signed late adjustments and the retained movement trail to WIP, finished goods, variance and cost of sales.

Atlas Team · Specification 1.15 · 2 January 2027 · Required for M3

The contract applies to the existing native Flutter, Rust and PostgreSQL stack. The names and request shapes are examples for implementation. No new endpoint is claimed. Use the existing posting authority, audit, retention, rights and recovery contracts. The [manufacturing contract](../CORE_MANUFACTURING_AND_PLANNING.md), [task mapping](PRODUCTION_WORKSTREAMS.csv), [acceptance cases](PRODUCTION_ACCEPTANCE.csv) and [examples](PRODUCTION_SCENARIOS.json) give the business context.

## 1. Scope and source identity

M3 qualification includes an enabled standard factory and a non-manufacturing business. Basic W09 stock transformation, original-value history, inspection holds and access control remain available independently. Keep specialist lean, detailed process costing, advanced optimisation, plant automation, live equipment protocols and other country-specific accounting separate. Basic recipes, lot quantities, usable yield, ordinary decoration or packing steps, multiple outputs, loss and rework are necessary without a specialist engine.

Every transaction has tenant, company, book where financial, site, stable ID, status, revision, effective timestamp, recorded timestamp, actor and source. Enforce company-specific references in storage. Shared items or templates cannot supply another company's stock, rights, dates or account roles. Cross-company work uses separately approved commercial legs and a correlation ID. A failure on the other side leaves an owned, visible exception. Customer and supplier names, limits, labels, rates and lot policies are data.

Use decimal strings in requests. Use declared quantity, currency, rate and factor precision. Store exact rational conversion numerator and denominator or a declared equivalent precision. Reject invalid, negative or nonfinite quantities outside a typed adjustment, invalid factors, overprecision that changes intent and incompatible units. Keep unrounded components through extension, then assign residual monetary units deterministically to an eligible share by largest fractional remainder and stable ID. A reversal uses stored rounded shares.

Apply [Inventory Profiles](../INVENTORY_PROFILES.md#authority) at every reservation, issue, receipt and correction. Store the physical position separately from each book's cost pool and actual layer allocations. Replace a broad claim by its selected shares atomically. Preserve the original protected quantity when physical source and work positions coincide. Rechecking after a version change must include inventory status, ownership and prior consumption.

For imports follow [portable history](../HISTORICAL_IMPORT.md). Reconcile opening work by order, operation, owner, quantity and value. Full history must preserve dated partials, costs, physical facts and prior corrections. Never replay imported work as new stock or revenue. Keep migration readers outside the product.

## 2. Minimum persistent records

| Record family | Mandatory identity and facts | Constraint |
| --- | --- | --- |
| Product method | Item and variant, site, source class, BOM, route, priority, validity, lot range, base UOM, owner, status, approval | One unambiguous method per requirement. Active date intervals are start inclusive and end exclusive. |
| BOM revision and occurrence | Version, parent, occurrence ID, input, basis and unit, factor, fixed plus variable requirement, loss model, preferred substitute, operation, issue mode and cost group | Do not merge identical products used at separate steps. No self-reference through any effective child path. |
| Joint output | Operation, product, role, yield basis, quantity bounds, valuation method, allocation weight, destination, lot and inspection policy | Require a main or explicitly approved joint set. Residual weights total one. A recovery cannot also take a joint share. |
| Route graph | Versioned nodes, predecessor edges, transfer quantity, queue, move, setup family, run basis, hold point, resource alternatives and receipt point | No cycle or unsupported overlap. Pin revision on release. |
| Capacity | Resource type, resource, required skills, calendar version, local zone, capacity units, eligible products, setup, outages, bookings, crew and tools | Validate all simultaneous demands in a single reservation. Lock calendar edits against firm work. |
| Demand and supply | Source type, document, line, schedule, revision, side, company, site, owner, item, due or usable date, base amount, open residual, certainty, protection and priority | Uniqueness by source share and current revision. Replacement retires the prior projection. |
| Run and plan row | Scenario, input cutoff and version vector, time fence, bucket, policy, balance before, shortage, proposed lot, source, release and due dates, unresolved reasons | Immutable input per run. Stable row identity independent of sort position. A rerun cannot promote superseded recommendations. |
| Peg and release | Demand share, supply share, quantity, bucket, reason, originating run, approval, stable release ID, order line, outcome and retry owner | Sum of active pegs within each balance. Deduct a released share from the proposal when the real order replaces it. |
| Work order and operation | Stable source lines, released snapshots, target, tolerance, warehouse roles, dispatch interval, material requirements, allowed transitions, cost method and progress revision | Separate operational, material, inspection, posting and settlement states. Keep originals after amendment. |
| Material claim and movement | Claim and split IDs, order, operation, component occurrence, position, receipt, lot or serial, original unit, stock quantity, owner and custody, movement and reversal | Transfer the claim alongside moved stock. Staged and reserved rights cannot be deducted twice. |
| Time and input | Job, device, operator, resource, assignment, measured ticket, input lot, substitute ratio, setup, run, stop and approval | Deduplicate each physical ticket. Pair starts and stops. Preserve approved corrections as separate events. |
| Declaration and output | Producer namespace, declaration ID, order, operation, released snapshot, output line, good, loss, rework, lot, serials, manufacture date, destination, inspection, receipt | One business outcome per scoped declaration even across transports. No uniqueness limit of one output per order. |
| Quality and trace | Sample plan revision, readings, disposition, quantities, authority, root cause, action, affected inputs and outputs, relationship and uncertainty | Trace backward and forward. For a blend with uncertain attribution, quarantine the defensible affected population and document uncertainty. |
| Outside processing | Processing order line, direction, owner, supplier or customer, shipment and accepted shares, service rate, open quantities, credits and custody | Company inventory excludes third-party title. A linked service charge is recognised once. |
| Cost and settlement | Order, operation, element, rate version, quantity and amount, source layer, receiver share, original voucher, effective and recorded date, method, period, correction, settlement run | Reconcile source, applied and unapplied amount by currency. Each cost event has a single posting owner. |
| Command receipt | Scope, action, key, normalised intent, submitted and validated versions, authenticated actor, decision, committed IDs, rejection reasons and durable outgoing work | Unique key per company/action. No duplicate committed effect for the same operational fact. Authorise access to results. |

<a id="planning"></a>

## 3. Decision order for planning

1. **Approve demand.** Extract remaining firm sales schedules, transfers and dependent requirements. Include actual orders explicitly. Consume forecast only for eligible independent orders in their pool. Apply a documented same-bucket, previous-window then next-window order, oldest eligible requirement and stable ID as tie-breaker. Reopen exact shares on cancellation. Do not mix units, customer partitions or make-to-order demand. Reduce a released blanket by signed call-offs and plan the eligible firm releases, never the whole agreement plus releases.
2. **Freeze the basis.** Record effective plant time zone, cutoffs, policy and current document revisions. Distinguish forecast demand from master-schedule production supply. Mark work firm, frozen or flexible. Use the approved method for each site and variant at its intended start. Stop with the missing choice on ties, unavailable conversion, inconsistent route or cycle.
3. **Order the levels.** Build a graph from finished lines through all effective BOM paths. Accumulate lower-level gross demand at the lowest applicable level after eligible parent supply is sized. Do not re-explode unrelated finished on-hand. Include only outstanding requirements on released work. A purchased subassembly ends its expansion unless the contract explicitly requires owner-supplied materials.
4. **Net in time order.** Opening stock excludes blocked, expired and foreign goods and reservations for external demand. Where a claim is linked to included demand, remove a matching pair of supply and demand or count both. Do not remove the same reservation twice. Sort receipts by usable time and firm status, then ID. Respect receipt clearance, shelf-life requirement, signed returns and lead time. A late receipt cannot cover an earlier requirement.
5. **Size and date.** For each planning area and bucket, pre-proposal = eligible opening + usable scheduled receipts − due gross need. Shortage = max(0, target safety − pre-proposal). If positive, choose the smallest valid total greater than or equal to shortage under minimum, multiples, fixed-lot and maximum constraints. If necessary split valid lots, record excess or reject infeasible constraints. Projected closing = pre-proposal + planned receipts. Carry it forward once. Separate a negative available balance from a feasible planned recovery.
6. **Expand quantity.** For a released requirement use its frozen basis. For a proposal scale each variable net amount by parent lot divided by BOM output basis. Divide by the single approved yield if that loss has not already been embedded. Add fixed loss per actual batch, convert to stock units, and round at the policy boundary. Record calculation steps. A line with zero remaining demand cannot produce an artificial batch.
7. **Offset and check.** Subtract purchase or outside-processing lead time, transit, inspection and internal operation times using their own calendars. Material is needed when its operation starts. Internal transfer creates one demand and one expected receipt. Reject circular or unavailable sourcing and display an owner for lead dates in the past.
8. **Load resources.** Book protected intervals first. Sequence by approved priority, due date and stable ID. For each eligible alternative, intersect local working time with simultaneous machine, tool, crew and material availability. Remove the union of breaks and outages. Calculate setup once per permitted campaign, run minutes by unit or ceiling of batches, queue and move separately. Use the last feasible backward slot. If none, propose the earliest forward completion with explicit lateness. A split has its own setup/resume policy and transfer-batch constraints.
9. **Iterate safely.** Recalculate affected pegging and capacity when dates move. Stop at a stable result or a named bounded exception, never an undisclosed overload. Simulation writes only its run and diagnostics. Revalidate approved quantities, demand revisions, supply and resource calendars at firming. Preserve orders inside the fence and obtain a new decision for material change.
10. **Firm once.** Lock each approved proposal and source right. Use an order creation reference unique to the released quantity share across retries. A multi-row request may commit independent lines with explicit per-line receipts. Revalidate failed portions before resuming. Never infer success from the existence of a draft. Procurement approvals and vendor terms still apply to requisitions.

### Example proposal release

~~~json
{
  "action": "FirmPlanShare",
  "company": "A", "book": "A-PRIMARY", "site": "S1",
  "operation_id": "OP-FIRM-12", "run": "RUN-3", "input_revision": 19,
  "proposal": "SFG-NEED-1", "release_share": "SFG-NEED-1-R1",
  "quantity": "100", "unit": "each", "method": "make",
  "required_by": "2027-03-18", "approval": "DEC-17"
}
~~~

Successful response links one draft or released work order, the committed source quantity, current remaining proposal, original approval and authoritative revision. This command creates no production receipt. Stale input returns changed demand or resource IDs, reason and a replan action.

<a id="commands"></a>

## 4. Production command boundaries

| Command | Guard and business effect | Failure visible to the user |
| --- | --- | --- |
| ApproveDefinition | Validate revision, graph, units, yield, applicability, resource and costing. Freeze approval and log successor. | Ambiguous method, cycle path, missing unit, invalid yield or unauthorised approver. |
| ReleaseOrder | Lock approved supply and eligibility. Store immutable order and route snapshots, capability checks, expected cost and exceptions. | Missing material or date, unauthorised shortage, stale revision, closed order. |
| ReserveOrStage | Claim remaining requirement against available lot or serial. Move only if location changes. Keep order ownership throughout. | Competing owner, held stock, insufficient balance, stale expiry, incompatible position. |
| RecordInput | Consume the measured amount and relieve staged claims. Post physical and authorised financial effect once. Return unused material by a linked movement. | Duplicate ticket or changed content, excess approval needed, wrong substitute, unit or source. |
| RecordJobTime | Start, pause, resume, stop or approve by operator, resource and operation. Persist elapsed and approved chargeable time separately. | Missing assignment, closed interval, overlap, revoked user, invalid rate revision. |
| DeclareOutput | Validate source and remaining operation entitlement, loss, lots, disposition, issue policy and costs. Commit effective inputs, outputs, progress, trace, postings and receipt together. | Unknown response requires receipt lookup. A refused operation preserves unposted facts. |
| DecideInspection | Store readings and scoped quantity decision. Move the hold, emit new availability once and record disposition or rework. | Incomplete sample, excessive split, wrong template, missing independent release. |
| ProcessOutsideWork | Allocate accepted processing to custody, original components and service shares. Match vendor or customer billing separately. | Ownership conflict, over-return, excess processing, prior service bill. |
| FinishOrder | Reconcile quantities, time, open allocations, inspection and remaining demand. Authorise any short close. | List unresolved facts and permitted corrective actions. No silent loss or release. |
| SettleOrder | Freeze calculation cutoff, lock unsettled job, reconcile accrued services and post only the approved residual using one method. | Unbalanced elements, incomplete layers, stale preview, closed period, unapplied amounts. |
| CorrectEvent | Lock original and remaining reversible shares. Reverse clean cases at original amounts or route blocking dependencies to reviewed compensation. | Identify affected sale, transfer, downstream job, settlement or financial lock. |

### Example partial-output request

~~~json
{
  "action": "DeclareOutput", "operation_id": "OP-401",
  "origin": "PLANT-A", "declaration_id": "D1",
  "company": "A", "book": "A-PRIMARY", "site": "S1",
  "order": "WO-10", "operation": "PACK", "expected_revision": 1,
  "snapshot": "B7-R2", "occurred_at": "2027-03-18T10:00:00Z",
  "posting_date": "2027-03-18",
  "outputs": [{"line": "MAIN", "item": "FG", "role": "main",
               "quantity": "4", "unit": "each", "lot": "L1", "destination": "QA"}],
  "prior_input_refs": ["USE-5"], "losses": [], "device": "TABLET-A"
}
~~~

In the hybrid fixture, the server resolves the released rate of two input units per good piece. With five previously consumed it issues only three more, puts four into the configured inspection state and returns an authoritative receipt. Quantity booked to stock and quantity permitted to ship are distinct.

~~~json
{
  "decision": "committed", "declaration_id": "D1", "order_revision": 2,
  "output_qty": "4", "remaining_to_report": "6", "incremental_issue": "3",
  "held_qty": "4", "released_qty": "0", "stock_documents": ["SE-41"],
  "voucher_refs": ["V-41"], "inspection": "QI-41", "receipt": "R-401"
}
~~~

The receipt example assumes a WIP posting profile, a new lot and immediate ownership. The operator never chooses the voucher, cost, posting accounts, grant or current status. Released output, unusable yield and authorised overproduction have independent rights. For a true measured-only line an under-use produces a variance, never an automatic top-up.

## 5. Concurrency, recovery and replay

1. Authenticate the user, device and scope. Authorise both new actions and retrieval of historic receipts. Resolve the original intent from the scoped operation and stable business declaration before checking whether the caller has the latest progress version. Return a committed exact repeat without touching cost or quantity. Reject changed content under an existing key. Distinguish transient failures from terminal refusals.
2. A second transport ID for the same physical declaration must resolve to the original outcome. Require a producer reference shared across channels. Time, product and quantity alone cannot distinguish legitimate identical outputs. A missing correlation enters an owned review queue.
3. Lock scope, order, operations, approved claim and declaration keys, positions, receipt or cost shares and account controls in consistent order. Re-read all remaining bounds. Uniqueness constraints must protect absent keys as well as existing rows. A concurrent distinct final declaration gets only the still-free right. A race cannot invent approval.
4. Derive and commit events, quantity effects, cost shares, ledger references, status, durable receipt, audit and outgoing messages together. Roll back on a failed required effect. Workflow completion is a result of a confirmed decision. A lost UI reply does not turn a committed effect into a draft and a local draft does not mean accepted.
5. After commit, publish downstream messages with the original identity. Deduplicate feedback. On unknown outcome query by declaration before retrying. Store pending work across restart with original company and actor. Recheck grants on reconnect. An expired session must never cause a local official production entry.
6. A trusted external production system can remain the posting owner for its own orders only. If Atlas owns the order, any station or connector must route the declaration to the Atlas service and wait for its receipt. Reconcile source and target quantity, lot, date, stock, status and reversal before release.
7. Retain transaction time and effective date for issued reports. On restore compare local, server and external receipts around the cutoff before allowing dispatch or processing to resume. Test pre-commit interruption, post-commit lost reply, restore, release upgrade, revocation and an altered request under a reused identity.

## 6. Cost and operational controls

At every cutoff, opening WIP + consumed material + eligible time + applied overhead + outside services + approved adjustments − independent output receipts − recovered value − expensed abnormal loss − settled residual = closing WIP. One event cannot be both staged stock and consumed material. Eliminate internal intermediate transfers when aggregating across the whole chain. Preserve positive and negative movements, source layer, operation and original rule.

Use the [27 posting decisions](PRODUCTION_POSTING.csv) to determine when to change quantity, value, custody or neither. Resolve both sides through company and book configuration. One event can satisfy multiple controls. Record the event, amounts, dimensions, offset, rounding, effect on each cost layer and original-effect reversal link. No posting arises solely from classifying an event.

For actual settlement, close the residual against eligible inventory, downstream WIP, sold cost and returns according to real layer shares. For the standard example keep the released standard and expense the difference to the authorised variance account. Split base-to-actual difference using a fixed bridge order, for example normalised actual volume, lot-size effect, substitutions, usage at standard rates, price or rate and remaining production variance. Sum of signed causes must equal one residual. No cumulative full-cost repost on retry.

An unused output may be reversed exactly once at original quantity, rate and allocations. After downstream activity, list dependencies, block blind reversal and either compensate in an authorised open period or reverse downstream first. A correction that changes only value must not restore quantity. Respect issued, as-of and latest-attributed report bases.

**Quality and trace.** Inspection policy selects population, sampling size, criteria, units, severity, re-test rules and permitted approver. Preserve failed readings and supersession. Each affected share is held, released, reworked, disposed or returned once. Link corrective action to the original quality record, accountable owner, due date and effectiveness evidence. Stock, work-order and commercial status stay distinct.

**Reporting.** Detail every aggregate by company, site, product, order, operation, shift, lot, policy and view date where appropriate. Display feasible quantity, late supply, shortage dates, load, confirmed versus promised output, usable yield, loss, first-pass quality, accepted pieces per scheduled labour hour, WIP and vendor ageing. For on-time schedules count accepted quantities against the original frozen dates and report revisions separately. For weighted absolute percentage error use sum of absolute error divided by sum of absolute actual demand. For OEE use operating time over planned production time, ideal time times total count over running time, and good count over total count. Suppress undefined ratios and flag implausible inputs for review. Avoid summing repeated output across operations as finished product.

**Migration and qualification.** Carry remaining entitlements, in-flight jobs, clocks, claims, genealogy, serials, rate and BOM snapshots, opening layers, unsettled production and external receipts. An opening WIP control amount must tie to per-order amounts without duplicate historical postings. Missing identity or attribution is an exception. Compare reports at both event and recording cutoffs. Preserve protected amounts across Studio changes, export and local caches. Use representative maximum component depth, horizon, line volume and concurrent stations. Freeze measurable latency and recovery criteria before the test.

<a id="connected"></a>

## 7. A connected acceptance sequence

For MP56, create a small make-to-order batch in a clean book. Use ten firm demand units and zero finished supply. Plan ten items at two inputs each from 20 available components at €6, with a one-hour setup plus 30 minutes at the released €20 hourly rate and €10 burden. Net raw purchase requirement is zero. Approve once, reserve all 20 and schedule the 90 minutes on an eligible resource. Replan without creating more commitments. If the stock is staged at the same position, its physical balance remains 20 until use.

Apply five measured inputs and record four pieces with the hybrid three-unit residual. Record four more measured components for the next operation share, for 12 consumed at period one. Release the inspected four and sell three. Approve 54 labour minutes and €6 overhead. Verify period-one WIP €32, 8 unused raw worth €48, one finished worth €16 and cost of sales €48. At period two finish six using only the remaining eight components, approve 45 further minutes and €4 overhead, and sell one more. Actual time 99 minutes differs from planned 90 by €3 labour. Settle under the actual example and compare €97.80 stock plus €65.20 sold with the €163 job cost. Run the independent standard and late-charge cases on separate copies.

Also execute MP13–20 on a separate planning scenario with incoming supply, MP25 on a separate hybrid sequence without the extra four measured components, and MP38–39 with both custody directions. Prove draft, retry, lost reply and competing-user behaviour on the real candidate. The scripts validate selected numerical expectations only.
