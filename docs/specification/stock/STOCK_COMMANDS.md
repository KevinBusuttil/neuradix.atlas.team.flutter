# Warehouse command contracts

**Binding behaviour for the existing Team authority · Specification 1.11 · 1 January 2027.** Apply with [the stock contract](../CORE_STOCK_AND_WAREHOUSE.md), especially sections 13–17. The names below describe behaviour for implementation. They do not assert that a particular API, table or wire version already exists. Reuse an existing submit or cancellation command where it owns the effect. Do not introduce a second path to write stock.

## 1. Operator actions and permissions

Grant actions separately by company, site and warehouse. A role name alone never determines access to costs, exceptions or another company. A user with several roles still cannot approve their own restricted decision. Protect raw data, projections, exports and deep links identically. Record acting user, grant, device, server time and any delegated authority for each decision.

| Actor | May request within scope | Independently controlled |
| --- | --- | --- |
| Planner | Allocate demand to a stop, release the eligible delta and request replenishment | Credit hold release, unsafe substitution and loaded-route amendment |
| Receiver | Scan receipt, record condition and hand goods into a location | Excess tolerance and release of failed inspections |
| Warehouse operator | Claim, pick, stage, transfer, scan loading and submit observations | Variance approval, unverified shortage, loss and write-off |
| Driver | See assigned visits, capture evidence and declare returns | Official return acceptance, clearing, journal and Feedback closure |
| Warehouse supervisor | Reassign, resolve short work, inspect returned units and approve independent count differences | Own counts or exceptions, protected value changes and closed periods |
| Cashier | Accept evidenced custody, reconcile the session | Self-approval of material variance or a second capture of the same handover |
| Inventory accountant | Preview costs and mappings, reconcile, propose close and reversal | Warehouse observations, approval of own sensitive adjustment and granting own privileges |
| Finance approver | Approve the specific preview, lock decision and member-book sign-off | Changes to an approved preview require a fresh decision |
| Auditor | Read permitted source, history, versions and exception evidence | No mutation through reports or corrections to generated vouchers |

## 2. Wire example for SW11

Use a typed action within the authenticated Team request. The actor comes from the session. Version fields belong to the objects read during preview. The example uses abbreviated IDs and exact decimal strings. The wire names are illustrative. Version the contract through the shared protocol before implementing it.

~~~json
{
  "operation_id": "op-104",
  "action": "reserve",
  "company_id": "A",
  "device_id": "handheld-2",
  "effective_at": "2026-03-01T08:30:00+01:00",
  "policy_revision": "stock-7",
  "demand": {"document_id": "order-9", "line_id": "line-B", "revision": 4},
  "position": {"id": "position-42", "revision": 31},
  "item_id": "variant-X",
  "quantity": "6.000000",
  "unit": "piece",
  "allow_partial": false
}
~~~

At free quantity eight, successful reservation returns the following candidate response. A competing writer with a different operation ID and the same expected revision must refresh. If it then requests six against the two remaining, refuse the full request. When the original user retries with the original ID, replay the authorised historical result and mark it as a replay. Return fresh availability separately.

~~~json
{
  "operation_id": "op-104",
  "outcome": "accepted",
  "claim_id": "claim-88",
  "committed_sequence": 5029,
  "position_revision": 32,
  "claimed_base": "6.000000",
  "free_after": "2.000000",
  "movement_ids": [],
  "journal_ids": []
}
~~~

Reject missing identity, nonpositive action quantity, invalid unit, conflict in scan or source, stale lock, insufficient grant, expired approval and mismatched revision before commit. For a count, measured zero is an explicit valid input. A user cannot send a free-form debit, overwrite a movement or choose a cost for a tracked original. Require a separate authorised purpose for exceptions.

## 3. Quantities under contention

Keep immutable allocation events and a rebuildable remaining balance per source and purpose. A share may be split. Persist parent ID, child ID, transition and base quantity. Validate conservation under the same company lock as the underlying posting. The same allocation may have one current physical state and one distinct accounting state.

| Command | Lock and revalidate | Accept and persist | Denial or remedy |
| --- | --- | --- | --- |
| Receive | PO share, accepted tolerance, owner, unit version, serial and destination capacity | Accepted free or held share, custody for unowned rejects, receipt and provisional basis | Hold a mismatch for authorised resolution. A failed line aborts its whole command. |
| Put away or replenish | Current task owner, source stock, lot, source and destination positions and capacity | Paired position changes with original layer and resolved residual work | Release expired capacity claims and replan only unplaced units |
| Reserve or change | Demand revision, route shares, current eligible positions, competing claims and shelf-life cutoff | A single claim with explicitly requested partial or full result | Return current permitted shortage. Changing warehouses creates a new scoped claim. |
| Release pick | Route revision and unissued allocation less existing open and completed releases | One task per delta under the current line, stop and release ID | Block stale amendment and duplicate release under another key |
| Pick or unpick | Current operator, source, serial, open assignment, tote, status, unit and destination | Transition a share to picked or back to verified origin. Do not reduce company quantity. | Scan a compatible alternative or obtain recorded short approval |
| Load or unload | Vehicle, route, package revision and seal, item and unverified portion | Current package and goods evidence. Undo invalidates dependent manifest approval. | Reverify changed contents. Require intervention after issue. |
| Issue | Explicit stock owner document, remaining source, confirmed loads for routed goods and eligible layers | One economic issue plus cost and GL attribution. Update consumed commitments atomically. | If one stop fails, retain other committed stops and block departure pending repair |
| Return | Exact issue, returned-to-date, gross right, current serial custody and inspection destination | Linked plus quantity for accepted returns and original cost shares. Preserve credit entitlement separately. | Resolve missing history by explicit approved exception or reject. Reject duplicate acceptance. |
| Ship transfer | Owner, both endpoints, supply, pack, layer and tracking | Paired direct receipt or identified transit share at source cost | Reject a foreign company destination on an internal transfer |
| Accept transfer | Dispatch share minus prior accepted, returned or approved loss quantities | Move accepted transit to destination. Hold damage and leave unexplained quantity open. | Reject over-receipt or wrong dispatch. Resolve carrier claim independently. |
| Post count | Sheet roster, observed checkpoints, late events, decisions, sealed scope and current claims | Record zero variance evidence or one signed adjustment per affected position and account | Recount ambiguous timing. Resolve any invalidated allocations before release. |
| Convert | Recipe revision, input holds, all components, output IDs, charge claims, yields and waste | Commit input issues, output receipts, transformation edges and assigned value together | No partial command. Record partial production as separately approved output portions. |
| Revalue or close | Book, period and cost locks, preview hash, pool, remaining charge, downstream consumption | Append exact signed value events and their GL distributions in a visible atomic batch | Changed input invalidates preview. Previously consumed shares cannot be reused. |
| Reverse | Original event, unused reverse right, effective policy, open dates and dependent operations | Append exact inverse shares with correction links. Rebuild projections and residuals. | Show affected IDs in permitted scope. Never silently erase a later sale, credit or close. |

### Deterministic calculations

- Assign one immutable internal ID to each business line. Keep display order and external references separately. A parent order has positive sale rows and negative return rows with independent gross obligations. Reorder, partial conversion and net-zero headers cannot combine these rights.
- For a positive order line, available to plan equals ordered less cancelled quantity, already issued portions and active unissued route portions. A direct claim checks non-route commitments too. When a short pick releases route demand, recompute its stock reservation independently. An already picked quantity remains unavailable pending verified unpick or issue.
- At a location, free equals eligible physical quantity less open allocations still represented inside that eligible quantity. Staged and loaded units outside the eligible population are unavailable once. Outstanding demand equals the open fulfilment requirement less quantities already allocated to it. Do not subtract picked or route quantities from demand a second time.
- For each due-date bucket, carry projected balance forward by adding confirmed incoming residuals and subtracting unallocated outgoing residuals. Promisable quantity at date d is the nonnegative minimum of projected balance less safety cover from d to the visible horizon. Show the horizon. For pack multiple m, propose m times the ceiling of the positive target gap divided by m when the trigger is reached. Deduplicate live proposals by planning run scope, requirement and due bucket.
- A claim has immutable creation quantity. Live reserved plus picked plus staged plus verified-loaded plus issued plus released shares must equal that quantity. Count each share in exactly one of these states. Keep its separate route and financial status links. A return links to the issue and cannot resurrect the original order by implication.
- Receipt entitlement equals accepted quantity less reversed or pre-bill returned portions. Match each invoice against its residual in stock units. With an approved gross-bill-and-credit policy keep the credited portion separate. Customer returnable quantity equals effective issued quantity less prior effective receipts against the issue, allowing for their authorised reversals.
- For an allowed count in motion, compare the physical observation with the same position reconstructed through its observation sequence. The signed difference applies once to the current balance. For location moves that straddle two observations, reconcile both ledger legs with physical custody or suspend both sheets. Count one serial once across the scope. Unknown offline order requires review.

### Error and queue behaviour

Return a typed refusal and an authorised refresh reference. A stale revision or expired approval requires a new preview. A conflicting operation ID needs investigation. A physical shortage needs release, partial fulfilment, an approved alternative or backorder. A missing original or closed accounting period must never silently select an alternative rate or date. Record the disposition of every refused scan without creating stock.

Keep queued evidence bound to tenant, company, user, device, task, release and revision. Recheck live authority after reconnect. Quarantine evidence for a reassigned or superseded task. A posted fiscal till document follows its dedicated confirmation and shortfall contract. Ordinary offline warehouse evidence stays pending until the server confirms the operation.

### Extension boundary

Apply [the Rust and Flutter host contract](../EXTENSION_FRAMEWORK.md#rust) to UI, API, imports that execute commands, integration retries and background jobs. The server validates mandatory native rules and active package rules against the same locked facts. A required unavailable inspection rule fails closed. On refusal or hook failure preserve allocations and write no official stock, cost, GL or outbox effects. On replay never rerun a successful mutation. On reversal restore the exact attributable shares and preserve approval provenance. Imported read-only facts retain their original semantics.

## 4. Cost and recovery obligations

For a priced receipt with quantity Q, accrual A, and financial matches with cumulative quantities q1 through qn, calculate cumulative recognised accrual by rounding A times the cumulative quantity divided by Q at the account currency scale. A partial release is the difference of adjacent cumulative amounts. The last share consumes the remaining exact A. Reverse stored allocations using their original amounts. Keep transaction currency and company-book amounts and their exchange basis separately.

When allocating a new eligible amount to weighted destinations, use approved nonnegative weights in a stable order. Round each share except the final one under the selected residual rule. Assign the exact remainder to the declared eligible destination. For a large split that would produce a sign reversal on the residual, use the approved largest-remainder variant or reject preview. Store recipients, weights and final amounts. No zero denominator or unassigned cent passes. If a cost has already been billed, debit eligible destinations and clear the pending source once. Reversing the distribution returns the share to pending and leaves the supplier obligation intact.

For a sold portion subsequently returned, allocate its later cost to the return using the linked fraction of the original issue. Example under the receipt allocation policy, receive ten at €10, issue six and reaccept two from that issue. A subsequent €20 freight charge adds €20 to the receipt, removes €12 through the original issue and restores €4 through the linked return. Ending six units move from €60 to €72. Net cost of sales moves from €40 to €48. The total new cost is €12 remaining plus €8 sold. An unrelated older return receives none of that charge.

For a price difference after partial sale, receive ten at €10, issue four and match all ten at €12. Under immediate FIFO capitalisation clear the original €100 accrual, increase remaining inventory €12 and cost of sales €8, and credit payable €120. For an elected moving-average profile, specify separately how much is absorbed by on-hand quantity at financial recognition and how any remainder reaches the price-difference account. Under standard cost, keep the standard layer and post the configured variance. Do not infer this setting from a product name.

### Persistence and restart

1. Authorise and canonicalise the request. Uniquely bind company, operation ID and request identity. Lock the company and affected rows in stable type and ID order. Resolve missing rows by an equivalent serialised creation path. Check live balances and permissions again inside the protected transaction.
2. Enforce uniqueness for the current serial position, external event identity, selected issue owner per fulfilled portion, charge share, and effective reversal of a specific remaining quantity. Use separate cumulative guards across different valid operation IDs. A new run ID cannot bypass these guards.
3. Save immutable business events with the stock, value, journal, outbox, projection version and durable outcome in the same commit. A successful replay reads the existing outcome subject to current permissions. A refused attempt retains safe audit detail and leaves economic state unchanged.
4. For large close or import batches compute in isolated staging. Bind source sequence and policy, verify totals and recheck all source revisions under lock. Publish a complete coherent version. Readers see either the previous complete version or the new one. Record any separately committed batch already visible after interruption. Never republish its effects.
5. On recovery verify an isolated backup, restore authoritative tables, rebuild projections in sequence, compare by owner and cost pool, reconcile to the journal and reapply only outstanding outbox deliveries by stable ID. Require signed discrepancies or a clean rerun before activation. Measure time, restore point, scan backlog and duplicate attempts against the approved operating targets.

## 5. Evidence an operator must be able to retrieve

Attach the configuration revision, client and server commits, schema, profile, workflow mode, effective date, recorded-through checkpoint, role, source and result IDs, command outcomes and independent comparisons to each acceptance result. Store production evidence only in the authorised private record. Failure examples must demonstrate unchanged balances, source rights, allocations and audit continuity. A generic message or screenshot cannot establish transaction integrity.

The [acceptance register](STOCK_ACCEPTANCE.csv) includes negative and competing operations. The [coverage register](STOCK_COVERAGE.csv) adds an individual outcome for each retained item. Results stay pending until the relevant application evidence exists.
