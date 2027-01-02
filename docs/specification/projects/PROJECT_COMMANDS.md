# Atlas Team · Project management and costing contract

**M3 · F27/G19.** [Native payroll](../CORE_HR_AND_PAYROLL.md) owns worker pay. PJ16 and PJ17 retain commercial billing and the approved cost shares. Pass a dated entitlement and prior cost reference, never a second claim. Require HP13, HP31 and HP36–37 with the [project variance and expense cases](../WORKED_ACCEPTANCE_CASES.md#hr-run).

2 January 2027 · Companion to [the project requirements](../CORE_PROJECT_MANAGEMENT_AND_COSTING.md), [procedures](PROJECT_ACCEPTANCE.csv), [posting decisions](PROJECT_POSTING.csv) and [ownership map](PROJECT_WORKSTREAMS.csv). Binding for specification 1.17 and user edition 1.15. Operation and record names describe observable contracts. They do not assert that a particular route, migration or user interface has shipped.

<a id="scope"></a>

## 1. Product decision and boundaries

Qualify an external time-and-materials assignment, a fixed-fee engagement with staged acceptance, an internal non-billable assignment and a self-built asset project. Demonstrate two company profiles, a new empty book and an inactive profile. A business without project management can buy, manufacture, service equipment and construct an asset directly. Existing history and account reconciliation must remain available when activation is withdrawn. Block withdrawal while obligations or automatic work are unresolved.

Apply F12, F20, F23, G12, BP10, O01, O09, REP23, REP24, A25, A30, A31, FC32 and their task references together. Require a worked project journey covering estimate through close. Carry the standard project share through quotation, Sales, Procurement, Warehouse, shop floor, asset construction, cash, Finance, Studio, exports, restore and import. Avoid changing unrelated optional modules. Keep a company’s policy decisions separate from product acceptance.

The standard profile includes the following previously deferred cases. The core needs to distinguish performance, claims, tax, receipts, retained shares, accruals and deferred balances. It needs one independently qualified simple point-in-time and one qualifying over-time example, one simple certification with capped retention and one direct asset transfer. Keep specialist public works, jurisdiction-specific certification, multi-funder waterfalls, complex investment elimination and industry-specific claim administration separately scoped. Reject unsupported modes before work is released. Record the approved alternative and any exclusion. Never infer a country, customer or account code from a project type.

<a id="records"></a>

## 2. Authoritative data and keys

The native Flutter client can keep a draft, unsent observations, a cached projection and a role-limited proposal. Rust owns trusted state transitions and PostgreSQL transactions. The financial, stock and party ledgers retain original authority. The project ledger records the assignment of cost and value and any linked project-originated effects. It cannot independently repeat them.

Every record carries tenant, owning legal company, immutable identity and revision. Monetary records also carry the authorised book, transaction and accounting currencies, currency precision, exchange basis, rate source and date, dimensions and posting layer. Unposted operational units are valid without a monetary effect. Use exact quantities and fixed precision money. Preserve work date, economic effective date, accounting date, recorded UTC time and server checkpoint separately. Keep actor, delegated identity, device, command, status, reason, attachment references, policy revision, correlation, original and reversal link. Validate composite foreign keys inside the same scope. Cross-company relationships use explicit, separately authorised counterpart IDs.

| Record | Essential attributes | Write and read controls |
| --- | --- | --- |
| Project and version | Owner, type, customer if needed, sponsor, responsible manager, sites, calendar, start, end, funding limits, stage and template origin | Company-local number unique in its series. One effective approved baseline per scope and time. Preserve original and latest approved versions. |
| Award, change and obligation | Quote and revision, award quantity, deliverable, transfer test, acceptance evidence, payer, standalone value, share, pricing, billing terms, ceiling and retention | Prevent repeat award. Version changes as prospective, cumulative or separate by reviewed policy. No retrospective edits of signed allocations. |
| Work breakdown and task | Stable phase, package and activity IDs, parent, budget owner, cost category, scheduled and actual dates, status, effort, remaining work, milestone and acceptance | One effective parent, same owner and project, no cycles, leaf-only costs. Retain historical rollups when a future change moves activity. |
| Dependency, calendar and capacity | Predecessor, successor, relation, lag, calendar, crew, skill, equipment, shift, location, holiday, leave, available minutes and reserved interval | Do not cross projects without approved sharing. Use one capacity owner for projects and manufacturing. External resource IDs do not imply access. |
| Estimate and budget | Baseline version, alternative, activity, period, units, labour, material, subcontract, burden, contingency, selling value, approved change, transfer and ceiling | Preserve estimate, authorised budget and forecast as separate measures. Conserve transferred amounts. Record hard stop, warning, override, reason and expiry. |
| Progress and exception | Deliverable, measured units, date, reported percent, remaining units, evidence, approval, issue severity, decision owner and due date | Signed acceptance and project health are distinct. A task marked done cannot release a fee by itself. |
| Rate and time | Resource or grade, cost and sale schedules, effective interval, work start and end, time zone and offset, breaks, overtime, approved minutes, unbillable reason and approval revision | No overlapping approved work for a person. Support crew allocation. Resolve missing and explicit zero independently. Keep payroll and commercial fields separately permissioned. |
| Commitment and receipt allocation | Request, award, order, receipt, accepted service, return, supplier invoice, credit and open quantities and values by line | Track successor links. A split can consume only the remaining eligible share. Match the receipt’s accrued value and post only price, rate or tax differences as appropriate. |
| Cost event and distribution | Source document, revision, line, economic role, quantity, unit, position, layer, gross, recoverable tax, eligible net, cost destination, project, activity, cost element and voucher allocation | Append only after official decision. Original plus corrections equals allocated plus outstanding. Keep commitment, expense, inventory, contract asset and construction roles separate. |
| Billing right, reservation and application | Exact source revision, unit range or money balance, payer, rate, billable date, accepted, held, consumed, waived, credited, reopened, expiry, proposal and invoice line | A billing right has a durable identity across changes of draft or batch. A posted invoice line and right can form many-to-many shares. No right can be consumed above its approved balance. |
| Accounting review | Contract group, obligation, transaction price, method, eligible actuals, total estimate, progress, evidence, historical earned, cumulative earned, period movement, retained rights, asset or liability and voucher | Freeze inputs and cutoff. Reject an unsupported measure. Preserve calculations, approval and every correction. No automatic transfer from operational percent complete. |
| Close and import anchor | Scope, checkpoint, totals, residual owner, exception decision, evidence, importer batch, source identity and status | One effective close receipt per approved revision. Keep both original and revised reports. Reject duplicate opening and history coverage. |

Use unique keys for a document effect within its owner, source revision, line, role and allocation identity. Use a distinct permanent right for the underlying economic quantity. A new revision cannot reset prior consumption. Index active activities by project, parent and state, appointments by resource and interval, available work by project, payer, cutoff and currency, distributions by source line and by project, book, effective date and recorded sequence. Index proposal expiry and unsent events. Use an exclusion or equivalent serialised capacity rule for single-capacity bookings. For pooled capacity lock the relevant schedule buckets in a consistent order, recompute all overlaps and reject any overbooking. Test with two users before approval.

<a id="planning"></a>

## 3. Lifecycle and planning

| Object | States and transitions | Stop conditions |
| --- | --- | --- |
| Project | Draft → Estimated → Approved → Active ↔ On hold → Operationally complete → Financially closed. A reviewed reopening creates a new revision. | Open may map to an existing active job only after review. Keep cancellation distinct from closure. Block new expenditure on hold except a specifically approved exception. Final billing and supplier matches may continue after work ends under policy. |
| Task and resource | Planned → Released → In progress → Submitted → Accepted or Returned. Bookings move from proposed to firm, used or released. | Block wrong company, closed task, unresolved mandatory predecessor, invalid competence, stale calendar or shortage. Remaining effort is independent of elapsed time. |
| Time and expense | Draft → Submitted → Approved or Returned → Cost assigned and, separately, eligible for billing → Corrected by linked successor. | Separate worker, reviewer and financial owner. A signed change invalidates affected drafts. A reversal cannot erase prior payroll or customer effects. |
| Proposal | Preview → Reserved → Approved → Committed. Rejection, withdrawal or expiry releases only held shares. | Revalidate after any change. An approval invalidated by a later event needs fresh approval. Posted allocations cannot expire or be edited as a draft. |
| Contract review | Proposed → Validated → Independently approved → Posted or Recorded without GL → Reversed or Replaced by a dated correction. | Require valid policy, period, supporting evidence and allocation. Do not recognise unsigned claims or uncertain funding automatically. |
| Close | Proposed → Exceptions → Reconciled → Signed → Reopened by controlled action only. | Unassigned cost, active expired holds, pending authority, negative remaining units, unresolved accruals or unexplained differences prevent sign-off. |

A schedule calculation uses the dependency graph as of its revision. Reject negative work duration and cycles before saving. For each task, calculate the earliest legal start in topological order using predecessor finish or start, lag, calendar and finish constraint. Work backward from the selected completion target for latest permissible dates. Retain total float, critical paths, negative float and the unlevelled finish. Compute a separate feasible plan with finite resource capacity. Use deterministic priorities, then due date and stable task identity. Preserve already started work and signed reservations unless an authorised user approves a move. Show blockers, alternative assignments and dates before publishing. A manager can adjust a proposal with a keyboard or a timeline. A change to a confirmed schedule must rerun dependencies, budget impact and authorisations.

For work performed by a crew, value each person’s time once. Require a reconciliation where approved hours also enter manufacturing, service jobs or payroll. Store minutes with a local day and offset. Split midnight and daylight changes by the actual elapsed interval, retain the original session ID and apply breaks once. Define caps on day, week and overtime by company policy. Rate resolution uses the frozen approved priority, for example specific agreement, activity, authorised resource grade then project default. Record the rule selected. An explicit waived zero is a value. A blank may inherit a value. An unresolved rate blocks financial release.

<a id="commands"></a>

## 4. Operations and transaction boundaries

The following operations define required application behaviour. They are implementation guidance for the existing Team command protocol. Credentials, roles, authoritative amounts and official numbers are never supplied as trusted client inputs.

| Operation | Input and authority | Result and invariant |
| --- | --- | --- |
| AcceptAward / ApproveChange | Signed quote or change revision, owner, deliverable shares, agreed rate and plan | Lock remaining award, create a versioned project and baseline, return evidence. Undo only the unused amount. |
| PublishPlan / ReserveCapacity | Graph revision, resources, calendars, shift quantities, firm intervals and expected changes | Recompute affected windows. Preserve current firm work on failure. Commit approved changes once with the plan revision. |
| ReserveFunds / RelieveFunds | Funding line, project, linked request or order share, amount, approval and prior revision | Replace predecessor exposure, check funds and post the exact residual. Reconcile partial receipt, cancellation, credit and return. |
| SubmitWork / DecideWork | Person, task, interval or receipt, notes, operational evidence and affected revision | Validate overlap, approval ownership and project status. Create independent cost and billable bases. Permit partial approval with reasons. |
| AssignCost / ReverseCost | Authoritative source allocation, destination, policy and original effect reference | Reference an existing effect, post an approved reclassification or create a missing authorised original effect. Never perform two of these for the same share. |
| PreviewBilling / ReserveBilling | Agreement revision, payer, currency, cutoff, eligible source shares and user selection | Return proposed lines, cap, tax preview, quantities skipped, expiry and version. Reserve only the selected balance under lock. A draft receives no final invoice number. |
| CommitBilling / ReleaseBilling | Approved proposal, reservation IDs, expected versions, command key and decision | On post return the official invoice, GL, tax, party, exact rights and receipt. On release free only unconsumed shares and record why. |
| ApplyCredit / ApplyAdvance | Original invoice and rights, reason, monetary amount, approved reopened units or deposit share | Separate discount, quantity restoration, settlement undo and refund. Reopened units require explicit approval. |
| RecordPerformance / PostRecognition | Obligation and basis, independent supporting figures, progress, previous cumulative decision and period | Produce a signed period delta, updated asset or liability and authorised voucher, or a zero-effect record. Preserve earlier snapshots. |
| Certify / ReleaseRetention | Certified cumulative value, contractual cap, eligible amount, release evidence and original invoice(s) | Require monotonic certification unless corrected. Allocate each held portion separately. Release cannot create a second earned amount. |
| CloseProject / ReopenProject | Scope, report checkpoint, balance detail, durable handoffs and approvals | Recompute before committing. Store immutable close identity. Keep explanations, transferred obligations and successor evidence. |

Example partial reservation request with invented identifiers and decimal strings

~~~json
{
  "operation": "ReserveBilling",
  "company": "C01",
  "book": "B01",
  "project": "P-0007",
  "agreement_revision": 4,
  "cutoff": "2027-03-31",
  "payer": "CUSTOMER-A",
  "currency": "EUR",
  "request_id": "proposal-178",
  "sources": [
    {"right": "WORK-18", "approval_revision": 3, "unit": "minute", "quantity": "360"},
    {"right": "EXP-61", "approval_revision": 1, "unit": "EUR", "quantity": "100.00"},
    {"right": "ISSUE-40", "approval_revision": 2, "unit": "piece", "quantity": "3"}
  ]
}
~~~

The example response reports €450 time, €100 expense and €150 materials, €700 net and €140 tax under the fixture policy. The remaining 120 approved minutes are free for another proposal. Approval binds the precise inputs, amount, tax distribution, expiry and revision. Official posting requires its own idempotency key and the signed proposal revision. The response includes receipt ID, official document version and number, committed checkpoint, every source application, accounting and tax links, remaining rights and delivery state.

### Concurrent commit

1. Authenticate from the Team session, require the correct company and module capability, then verify resource and field rights. An old receipt is never returned across a revoked scope.
2. Resolve a request key scoped to company, command and approved principal or integration. The same canonical request can recover its receipt. A changed payload reusing a key fails. A different key cannot bypass economic uniqueness.
3. Lock policy, open period, contract ceiling, affected budget lines, selected rights, holds and source revisions in one deterministic order. Re-read quantities and statuses inside the transaction. Include the relevant cap or cumulative total in the lock scope to prevent concurrent overuse through distinct source rows.
4. Calculate using trusted current data and compare the signed preview. Refuse stale versions and expired holds. Do not silently drop a disputed or unaffordable line. Return the new preview and reasons.
5. In one local financial transaction apply official invoice, allocation bridge, tax, AR, GL, project events, hold consumption, audit, response and durable outbound message. Preserve the existing Team numbering contract. Any failure rolls the entire transaction back. A draft prepared outside this transaction must remain recoverable.
6. Deliver external messages after commit with stable delivery identity and observable retry. If the receiver cannot guarantee idempotency, reconcile ambiguous acknowledgement before resending. For a cross-company job use separately authorised, balanced company transactions with a shared case ID and visible unmatched, compensated or complete status.
7. For batch work commit one declared independent economic unit at a time. Never split the invoice from its shares. Checkpoint each result, resume only undecided units and retain deterministic status for partial failure.

| Condition | Required response and recovery |
| --- | --- |
| Approval changed, rights revoked or company mismatch | Refuse, withhold restricted data and record a safe audit reference. Resolve using a newly authorised user. |
| Stale plan, expired reservation, closed period or used share | No write. Return authorised current balance or revised cutoff. Require new preview and decision. |
| Missing allocation, ambiguous rate, invalid unit or unbalanced distribution | Explain the affected line and policy. Permit correction before another approval. |
| Duplicate request with changed content | Refuse. Recover the authorised original receipt separately. A shortfall must never trigger implicit partial posting. |
| Response lost, deadlock or host restart | Query durable result, then retry the identical request with bounded backoff. No new command identity solely to bypass an unknown result. |
| Downstream delivery failed | Keep financial receipt and job status separate. Retry the permitted message alone. |

<a id="calculations"></a>

## 5. Calculation rules and exceptions

### Estimate, budget and cost

- Keep original estimate, approved budget, authorised change, commitment, accrued or posted actual and current forecast separately. Roll up cost and revenue from leaf amounts. Calculate percentages from the aggregated numerator and denominator. An empty denominator displays unavailable. Keep contract currency and company basis distinct.
- Open commitment equals authorised amount less portions accepted into cost or otherwise relieved and approved cancellations, plus valid reinstatements. Keep unaccepted work open even if the vendor sends an invoice. Separate invoice-first prepayments and unmatched bills for review. A receipt accrual remains payable evidence while its accepted amount already appears in actual cost. No second cost on matching.
- Funds available equal revised budget less comparable actual and open commitments. Apply thresholds to the resulting balance under lock. A genuine unavoidable actual should enter the ledger and trigger an exception under policy rather than disappear because budget was unavailable. Stops govern discretionary commitments.
- Forecast at completion equals cost to date plus remaining work. If the estimate of remaining work excludes existing commitments, add the unmatched remainder once. Record the forecast convention, as-of revision and any cost-to-date amounts excluded from forecasts. Compare with price, expected changes, funding limits, cash and promised dates.
- For optional earned-value analysis calculate planned value from the time-phased approved budget, earned value from approved physical completion at budgeted cost, and actual cost on the same perimeter. Show cost variance as earned less actual and schedule variance as earned less planned. These measures are operational. They never authorise financial revenue.
- Work cost equals approved minutes times dated cost per hour divided by 60, with controlled premiums and burdens. A €320 estimate followed by a €330 definitive payroll cost leaves €10 additional cost. If the payroll GL is already posted, link or reclassify the source distribution and clear the accrual. Do not book a second €330.
- For a shared line, allocate by explicit quantity, fixed amount or a reviewed driver. Assign cents by largest fractional remainder with a stable ID tie-break, after allocation at high precision. For €100 shared equally the amounts are €33.34, €33.33 and €33.33. Reverse the original rounded shares. Never recalculate from a later rate to generate a cancellation.
- Validate source ownership, eligible status, original units, stock position, reservations and per-book cost layers. Keep the proceeds, cost and recognition dates separate. Preserve the movement identity through a return or zero-quantity cost correction. Link a machine overhead charge once. A tool moved to a site does not become an expense automatically.
- Report task cost by original amount, later movement and amount at chosen cutoff. A late invoice or stock close is a separate event with impact on stock, WIP, expense, capital work, margin and recognition review as applicable. Preserve original close snapshots.

### Billing rights and recognition

- For each right, available equals approved quantity less current reservations, consumed quantity and approved waivers, plus explicitly reopened quantity. Reopening must reference the original consumption and cannot exceed its unreopened amount. Corrected approvals may not fall below active protected quantities. Reduce or reverse dependent holds first. A price-only credit cannot restore quantity.
- Enforce ceilings at each configured level using a common currency and an effective-dated rate. Reserve both funding and quantity. A draft held for one payer cannot be billed by another. Require authorised release, amendment or write-off for the remaining amount. Keep billable, commercially waived, disputed, contractually earned and collected independent.
- Identify each promised deliverable, approved price, change terms and payer. For more than one distinct obligation allocate consideration by the approved basis, ordinarily relative standalone prices under the chosen IFRS 15 example. €900 allocated on standalone values of €800 and €400 gives €600 and €300. Preserve the allocation through partial performance and modifications. Determine whether changes create a separate agreement, prospective revision or a cumulative adjustment. Keep constrained consideration and disputed claims out until approved.
- Require an explicit transfer basis for each obligation. For an over-time case store the reviewed justification, such as simultaneous receipt of benefits, control as the work progresses or an enforceable payment right for no-alternative-use work. Otherwise require point-in-time evidence. A milestone invoice does not itself document control transfer. Require separate evaluation before using a right-to-invoice method.
- For the approved cost-based example progress equals eligible performance cost incurred divided by current estimated eligible total. Freeze numerator, denominator and exclusions. Exclude waste that does not depict performance. Assess material purchased early, third-party pass-throughs and abnormal costs explicitly. Reject a zero denominator, unresolved overrun, invalid progress or unsupported estimate and route to Finance. Do not force 100% silently. Alternate output measures require evidenced accepted units.
- Cumulative revenue equals reviewed obligation consideration times approved progress in that example. The signed difference from cumulative postings is the period movement. Recognised profit equals earned revenue less project expense recognised on that basis. Provide a separate bridge for total incurred cost, eligible progress cost, capital, deferred cost, unallocated cost, tax, inventory and WIP. Never present cash or tax-inclusive invoice totals as income.
- Evaluate the contract position at the contract level under the approved framework. In the simple case with no deposits or other adjustments, compare earned consideration and amounts already billed or due, excluding tax. Distinguish a conditional right from an unconditional receivable. Separately account for prepayments, unapplied amounts and credits. Do not net unrelated contracts. Do not post a second sale when charging previously accrued income.
- For certification, current gross equals cumulative certified net-of-tax basis less previously certified value. Current retention is bounded by the remaining cap and eligible percentage. Under the illustrated non-replenishing lifetime cap, held-to-date equals prior deductions less prior releases. A released amount does not permit a second deduction. Show entitlement, withheld amount, release condition, receivable test and remaining obligations. A supplier hold belongs to its own payable process.
- Review whether special costs qualify under another standard before any contract-cost route. For the illustrated fulfilment model require a direct link to the agreement, resources for future performance and expected recovery. Expense ineligible cost. Amortise consistently with the related service and assess impairment. Forecast loss triggers assessment, including impairment before any required onerous-contract provision. Prevent recognising the same loss twice. The signed policy governs actual entries.

<a id="queries"></a>

## 6. Reconciliation, UI and scale

| View | Independent check | Required drill-through |
| --- | --- | --- |
| O09 plan and resource | Original versus approved versus current dates, capacity, deliverables, remaining effort and blockers | Baseline, dependency, assigned resource, progress evidence, risk, change and owner |
| O01 and REP24 | Budget plus revisions and transfers, less accepted actual and non-duplicated commitments, equals availability | Project, period, activity, expenditure category, request, order, receipt, refund and approval |
| REP23 profitability | Separate net billed, earned, expense, margin, forecast, unbilled and cash. Never combine currencies without a declared basis. | From each line to source, share, calculation, official voucher, invoice, credit and settlement or an explained non-GL link |
| Revenue and WIP | Opening plus authorised additions less releases, reclassifications and write-downs equals closing by cost destination and obligation | Recognition revision, contractual evidence, related source costs, retained rights and approving user |
| Operational and accounting exceptions | Negative rights, expiry, unapproved time, unmatched supply, unapplied deposits, missing labour, unexplained balances and forecasts at risk | Named resolution owner, ageing, due date, evidence, approval and remaining amount |

A project cost report reconciles (a) posted GL portions, (b) allocations that already belong to a financial source and (c) genuinely operational unposted quantities. The first two sets are mutually exclusive per source share. Report project incidence and ledger account on different axes. Check that the mapped amount plus residual agrees with each GL source, and that project-to-GL and GL-to-project navigation both work. Exclude intercompany effects only in the group layer. Preserve local currency, translation basis, matched pair and each original company receipt.

Apply the same company, book, project, date, activity, funding, field permissions and recorded high-water mark to data, totals, charts and export. Use effective date at or before the requested cutoff and a recorded checkpoint no later than the selected version. Correct by a new event. Preserve both the originally issued and later restated view. Redact aggregates that would disclose hidden costs. Deny access via search, shared links, cached views, exports, attachments, Studio and custom extensions under the same rules.

Serve page-stable results from a scoped query using a unique tie-breaker, server-side aggregates and a consistent snapshot. Avoid a fetch per project or task. Cancel stale filters, preserve selected activity on return and show pending work separately from server truth. Provide both a timeline and accessible dependency list in Flutter. Never trust a client total after a stand-alone edit. Audit column and role changes for sensitive reports.

Suggested local benchmark for #36, subject to the existing budget decision. Use two owners, 1,000 projects, 20,000 activities, 100,000 time entries and 25,000 cost allocations. Compare one and ten simultaneous users. Report warm and cold first-page p50 and p95, lock waits, pool use, memory, UI frame timings, export completion and failures with the hardware profile and query plan. Propose p95 under two seconds for a first 50-row page and under three seconds for a 200-right preview on the agreed local setup. Require exact totals, responsive cancellation and bounded queues. These are proposed measures, not measured performance or new CI jobs.

<a id="recovery"></a>

## 7. Upgrade, recovery and release

1. Preserve existing job, task, time, billable flags and invoice IDs. Extract a consistency report grouped by owner, source, invoice status and actual applied quantity. Reconcile paid and credited work separately. A draft remains a draft. Reconstruct only a demonstrable hold with a known owner and authorised expiry. Ambiguous manually adjusted or deleted lines require independent disposition. Do not infer identity from a matching amount or blanket-reset billing flags.
2. For opening-only intake load agreed prior cost and earnings measures, recognised opening balances, commitments, accrued receipts, approved time, remaining rights, retention, deposits, AR, AP, original links and baseline. Classify opening measures as non-posting when Finance already carries the balance. Validate opening date, original activity references and source counts.
3. For full history replay accepted source events in dependency order, preserving corrections and period evidence. Track stable source identity, revision and target receipt. Resume only missing shares. Quarantine altered or overlapping batches. Never combine the opening and full history for the same effect. Keep restricted readers, transformations and real records outside product work. Record independent expected results and provenance in the existing tasks.
4. Reconcile both modes before release. At 31 March the worked business must have seven units, €210 stock, €40 unmatched accrual, €160 commitment, €240 customer outstanding, €150 contract asset, two hours remaining, €750 recognised project cost and €850 earned. April must reach €96 cumulative profit, €412.80 AP, no further customer charge and no reopened quantity. Repeat after restoring a pending proposal, a committed response with lost acknowledgement and changed permissions. Keep outgoing integrations isolated during rehearsal.
5. For M3 require independent approvals for manual work, financial measurement and ledger accuracy. Keep the same pinned client, host, schema and controlled policy revisions across the prior gate suites. Document each input, expected effect, actual effect, refusal, evidence URL, reviewer and date. Missing evidence and unimplemented mandatory routes remain open. Local reference scripts do not qualify the ERP.
6. In M4 preserve the existing four-week pilot through actual month-end. Carry forward accepted scope, prove disabled automation stays disabled, rehearse upgrade and rollback, repeat affected tests against the corrected signed pair and approve the release separately from a company rollout.

<a id="migration"></a>

### Fit with the migration-first plan

Use the [current Team sequence](../../team/TEAM_FIRST_DELIVERY_PLAN.md#migration-priority) and [existing decision record](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#migration-evidence). Add the project example to the shared synthetic package. Retain the first linked sale and all three existing completion dependencies for #34.

- **January 2027** — Stage the original linked sale by 15 January. Agree the job data contract in parallel. Supply opening and restart examples by 29 January for the 31 January review. Keep #6, #19 and #24 as the completion dependencies of #34.
- **February** — Attach a partially billed job to the linked week by 12 February. Demonstrate the claim and recovery by 15 February. Exercise the month and next period with cost close by 24 February. Record each stream’s evidence or explicit gap under #34 and #37 on 25 February. Report the 26 February assessment independently from the 28 February technical review. A missed scenario stays unproven with an owner and retest date.
- **March** — Integrate restore in #35 by 15 March. Recheck HI07 in #36 by 19 March before the independent decisions on 24 and 26 March. Record unique newly reconciled voucher headers per elapsed hour. Exclude duplicate reruns. Capture distributions, source units, lines, stock effects, waits, human work, rework and recovery time separately. Distinguish end-to-end migration from rerunning a prepared package. The existing 10,000-header objective is unmeasured. Never count source assignments or time rows as new vouchers to inflate throughput.
- **M4** — Use two timed isolated rehearsals, including the final approved pair. Preserve authoritative work recorded after activation. Keep a real four-week pilot through month-end. Reforecast if the entry conditions or support decisions slip.

## Design references

The specification links pinned source fragments and the current Team tasks. The following public references inform the required engineering controls. Accounting treatments are illustrative and require independent approval for the company and applicable reporting framework.

- [IFRS 15](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-15-revenue-from-contracts-with-customers/) for performance and consideration. [Public AASB 15 text](https://standards.aasb.gov.au/aasb-15-dec-2022) for the corresponding examples of cost, presentation and progress controls, particularly paragraphs 95–108 and B14–B19.
- [IAS 2](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/) for inventory costs, [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/) for self-built assets and [IAS 21](https://www.ifrs.org/issued-standards/list-of-standards/ias-21-the-effects-of-changes-in-foreign-exchange-rates/) for exchange-rate decisions.
- [IAS 37](https://www.ifrs.org/issued-standards/list-of-standards/ias-37-provisions-contingent-liabilities-and-contingent-assets/) for distinguishing forecast loss from a provision decision.
- [GAO schedule assessment guide](https://www.gao.gov/assets/gao-16-89g.pdf#page=23) for schedule integrity, resources, critical path and baselines.
