# Atlas Team · Fixed asset application contract

2 January 2027 · Companion to the [M3 requirements](../CORE_FIXED_ASSETS.md) and [sixty procedures](ASSET_ACCEPTANCE.csv). The names below describe required domain operations and storage responsibilities. None implies a deployed endpoint or a database migration. Apply the current Team authority, finance, Inventory Profiles, history and independent engineering decisions.

## 1. Scope and accounting ownership

Require a standard tangible fixed-asset profile to qualify the product in M3. Allow activation by company. Preserve a completely inactive company and a fresh book. Keep company, class, currencies, tax, thresholds, dimensions, limits, labels, numbering, calendars, recovery percentages and integration choices configurable. A company with no fixed assets must still be able to buy stock and services. No client names, account codes, third-party schemas, country schedules or supplier conventions belong in the domain.

The Flutter register and native field controls own drafts and observations. The Team host owns the authoritative decision and results. The fixed-asset subledger owns cost, depreciation and derecognition by asset. Purchasing owns supplier liabilities, matching, input tax and credits. Inventory owns quantity and layer relief. Sales owns the customer invoice and tax. Cash owns settlement. Finance owns the GL, calendars, close, revaluation accounts and consolidation. Carry a shared event ID and role-specific effects. Never let a generated journal re-enter the acquisition pipeline.

For each recognition path choose one approved accounting owner. A direct invoice may debit asset cost or CWIP. A receipt first may recognise cost against an accrual, followed by invoice matching. Imported vouchers own their historical effects. An item moved from stock can consume only its eligible unconsumed stock right. An asset record made against an already recognised direct acquisition attaches evidence without debiting cost again. Do not repair a missing charge by posting an independent balancing journal.

<a id="records"></a>

## 2. Record, key and query design

Use the repository's existing identifiers and exact-value rules. Give every child an explicit tenant and company key, cross-check referenced parents in the same scope and add book where monetary. Store source and transaction currency, rate direction, rate date and version, high-precision quantities, currency scale and final rounded values. Use decimal strings over the wire. Retain the operating date in the book time zone, recorded UTC time, server sequence, actor, device, approval and correlation for every fact. Preserve effective and recorded time separately.

| Record | Essential attributes | Write and read invariants |
| --- | --- | --- |
| Asset and identity history | Stable ID, owner company, class, parent, component, name, serial, tags, site, operational and lifecycle states, authority revision | Unique active tag per configured scope, valid parent, no cycles, no overlapping current owner or custodian, no reuse of terminal ID. Parent roll-ups never post for the same cost as children. |
| Policy and class | Version, effective interval, eligible types, threshold, low-value route, approval limits, book purposes, depreciation and tax rules, mapped roles, dimensions | No ambiguous effective interval. Validate permitted account class, active dates, detail level, currency, scope and non-conflicting debit and credit assignment. Overrides require an approved reason. |
| Component book | Component, book, effective window, posting target or memorandum, currencies, start and stop, conventions, method, life, residual, meter, cost, contra amounts, reserve | One current version per component and book. A primary posting book is required for owned corporate values. Never sum alternative books into corporate results. Derive a difference ledger explicitly if selected. |
| Entitlement and cost allocation | Common economic source ID, supporting receipt and bill line IDs, remaining quantity and amount, credit, owner path, currency, source layers, revisions, accepted component shares | Lock the common right. Receipt and invoice IDs alone are insufficient to prevent double recognition. Sum accepted and returned shares against the eligible total per currency. Supersede through signed corrections. |
| CWIP project | Approved scope, readiness evidence, planned components, accumulated eligible and rejected costs, allocation, carry-forward owner and review date | Open amount equals supported cost less activated, returned and abandoned portions. No negative work balance. Record approved readiness independently for each partial. |
| Schedule and occurrence | Book, component, rule version, effective range, period, opening basis, accumulated target, net amount, type, status, receipt and supersession | Unique active charge right by company, component, book, economic interval and charge kind. Prevent overlaps after splitting or replacing a period. A new plan version does not confer another base-charge right. |
| Asset event and journal links | Immutable event, operation, type, date, revision, components, signed movement, allocation shares, original event, reason, posting group, line IDs and status | Every monetary movement carries accountable journal shares or an explicit non-posting reason. No draft can mark a charge posted. Preserve reversal chains and the amount still reversible per leg. |
| Run and item | Scope, selection cutoff, policy snapshot, approval, ordered rights, counts, totals, exception, retry owner, result, external operation ID | Resume by stable item ID. Store a durable outcome per independent unit. Do not mark the run successful if a required occurrence remains unresolved. |
| Custody, count and service | From and to location and custodian, condition, evidence, effective period, acceptance, count snapshot, observations, meter, incident, repair and warranty | Separate possession from financial ownership. Deduplicate observations by device identity and observation ID. Keep conflicting movements for resolution. Preserve original evidence. |
| Valuation and impairment | Valuation date, unit or class, assessor, evidence, previous gross and contra amounts, approved change, reserve, comparison basis, new schedule | Reconcile aggregate assessment to accepted component shares. Retain no-impairment comparison schedule. Require review of exclusions, unsupported models and new estimates. |
| Retirement | Approved fractions, effective stop, historic amounts, outstanding consideration, fees, tax, proceeds clearing, customer invoice, cash, reversal and custody return | Lock remaining economic interest. Every consideration share consumed once. Full retirement removes active value and future rights. Retain all original values. |
| Operation receipt and projection | Request ID, canonical intent fingerprint, affected scopes, server revision, event and journal IDs, result, outbox records and projection watermark | Return the stored result after checking current access. An operation ID reused for changed business facts is a conflict. Rebuild projections from confirmed events only. |

Index register queries by company, book, status, class, site and stable component ID. Index searches for effective tag, serial and document. Index open charge rights by company, book, due date and stable ID. Index reconciliation by company, book, event, source line and journal share. Index history by effective date, sequence and component. Keep the query scope and snapshot in every cursor. Refuse cursor reuse with different filters or rights. Do not hydrate every asset's future schedule to display a total.

## 3. Lifecycle controls

Physical availability, possession, financial recognition, depreciation completion and approval are distinct states. A record can be fully depreciated, still in service and assigned to an operator. An item ready for release may still have an incomplete final invoice. Keep those conditions explicit.

| Intent | Conditions and transition | Expected effect or refusal |
| --- | --- | --- |
| Register | Draft with source and owner to reviewed record | No voucher for a draft. Deny a direct edit from draft to financially active. |
| Accumulate | Approved cost or pending installation to open project | Record entitled amount, recognised source, allocation and receipt. Preserve original or posted cost history. |
| Commission | Ready with permission, effective policy and eligible shares | Move only uncommissioned value, freeze component books and create the first schedule revision. Preserve remaining CWIP. |
| Transfer | In service to in transit to accepted or rejected | Version physical custody. Escalate an unaccepted move. Reclassify financial dimensions only on a separate approved order. |
| Post depreciation | Preview to approved to committed, stale, refused or partial run | Consume each interval once. A zero charge records a reason without creating a voucher. Retain fully depreciated units. |
| Adjust | Approved estimate, error, improvement, split, impairment or valuation | Choose the appropriate class of movement. Preserve past posts. Show exact before and after balances, dates and affected reports. |
| Replace | Approved, eligible prior component plus new source and readiness | Atomically retire the old right and activate its successor when simultaneous. If separated in time, hold the new amount in CWIP and retain distinct, linked effective dates. |
| Suspend use | Idle, maintenance, investigation or authorised sale classification | Apply the correct policy per book. A site fault or loss investigation alone does not remove cost or end time-based depreciation. |
| Retire | Authorised whole or partial share, valid quantity, open period and completed cutoff | Record sale, loss, scrap, return or other approved basis. Prevent future charges on retired shares. History and corrections survive. |
| Correct | Original event, remaining share, reason, approver, open-period or restatement decision | Recompute affected rights and dependencies. Reverse or compensate explicitly. Never delete or rewrite the original. |

Reject deactivation that would hide unresolved claims, pending movements, open work, booked assets, unprocessed charges, disputed counts or unsent events. Once resolved, disable new activation but retain authorised enquiry, legal retention and correction controls.

<a id="commands"></a>

## 4. Commands and transaction boundaries

Reuse Team authentication and session company. Clients send intent and expected versions, never authoritative roles, account totals or a local posted flag. Preview includes a policy version, source versions, due set, valid-until, debit and credit groups, tax and rounding, book differences, blockers and impact on other periods. Approval binds the precise intent and revised facts. Recompute amounts on the host.

| Operation | Inputs beyond the common envelope | Command-specific verification |
| --- | --- | --- |
| RegisterCost / AdjustCost | Receipt, bill, credit, material or work source, eligible quantity and approved distributions | Check title, unused share, duplicate billing, item use and original tax. Use approved allocation weights and stable residual order. |
| CommissionComponents | Readiness date, component definitions and basis shares, methods, books, location and master versions | Check threshold and class rules, non-overlap, approved sources, life, units, gross and residual. Retain resulting schedules, new book IDs and CWIP balance. |
| PreviewRun / ApproveRun / PostItem | Snapshot, calendar, company, book, through date, component set, occurrence and approval ID | Filter eligible rights at the pinned cutoff. Reject a changed source, policy or book lock. For grouped postings retain an exact share and receipt per event, never an opaque aggregate amount. |
| RecordMeter / ReviseEstimate | Original reading, reset event, evidence, rate, residual, approved future life and date | Detect overlap and reset. Freeze posted history. Reject a retrospective override delivered as an estimate. |
| Move / Accept / Verify / ResolveCount | Tag, site, custodian, condition, expected custody revision, count session, observation and evidence | Enforce allowed transitions and one holder. A financial loss requires its own approved decision. |
| RecordService / Replace / Split | Work reference, repair or improvement classification, old component and rights, new sources, measures and allocation | Reconcile old and new balances, rounding, reserve and remaining cost. Require unchanged owner and full allocation for a split. |
| Remeasure / ChangeClassification | Prior version, type, effective date, approved value, external assessment, class coverage and applicable caps | Recheck authorised basis and reserve. Rebuild future rows and preserve comparison schedules. |
| Retire / Reverse | Date, cause, share, disposal authority, invoice or receipt, proceeds, fees, tax and original event if reversing | Check later effects and use exact surviving allocations. Prove sale consideration clearing once, plus any share remaining. |
| Import / Reconcile / Close | Approved neutral package or close scope, checkpoint, expected control set and responsible reviewers | Allow only verified prior history or openings. Reconcile economic identities, stock, counterparty and GL measures at the same time. Freeze evidence before final lock. |

### Sample financial command

~~~json
{
  "operation": "PostItem",
  "operationId": "run-Feb-press-frame-01",
  "company": "owner-A",
  "book": "corporate",
  "component": "press-frame",
  "assetRevision": 4,
  "scheduleRevision": 1,
  "occurrence": "base-charge-2027-02",
  "fromInclusive": "2027-02-01",
  "untilExclusive": "2027-03-01",
  "effectiveOn": "2027-02-28",
  "approvedPreview": "preview-6",
  "approval": "review-11"
}
~~~

Illustrative first response after a valid commit follows. Amounts are returned by the host. A retry resolves to these same identities. A subsequent correction is a new event.

~~~json
{
  "status": "committed",
  "operationId": "run-Feb-press-frame-01",
  "event": "event-141",
  "receipt": "receipt-141",
  "book": "corporate",
  "journal": "voucher-141",
  "shares": [
    {"role":"depreciation expense","debit":"140.00","credit":"0.00"},
    {"role":"accumulated depreciation","debit":"0.00","credit":"140.00"}
  ],
  "carryingAfter": "8860.00",
  "revision": 5,
  "sequence": 812
}
~~~

### Locking and recovery sequence

1. Authenticate and resolve current actor, company, book, device, branch and scope. Authorise access to the prior receipt before disclosing it. Reject any other tenant or stale assignment. A self-approved restricted action fails even if the form is customised.
2. Resolve a stable operation ID to its stored canonical business intent. Exact replay returns that receipt after authorisation, even if the original command advanced the revision. Changed intent under the same ID is refused. Record successful results durably inside the transaction. An uncommitted attempt confers no right.
3. In the host transaction use the existing company lock and acquire affected source, component, book, interval, stock and financial rights in a deterministic order. Re-read all facts, approvals and cutoff rules. Enforce storage uniqueness or non-overlap for previously absent rights. Request identity alone is insufficient.
4. Calculate using server policy. Persist entitlement consumption, stock or CWIP effects, component history, financial movements, journal and dimension shares, updated position, receipt, audit and durable outgoing work under one commit. No schedule stamp, serial handover, official number or financial commitment survives a rolled-back required leg.
5. Where a supplier bill, customer invoice or payment already exists, consume its entitled link instead of recreating the document. For independent stages store the amount outstanding, clearing identity and owner. Intercompany operations commit under each local owner with durable correlation and explicit pending-companion status. Require resolution before clean confirmation.
6. On timeout, keep local intent pending and query the receipt by operation ID. On reconnection verify authority again. Regenerate projections if needed. Never post a new journal merely because a local receipt was lost. After restore compare the external and local checkpoint before releasing workers.
7. For multi-item runs persist pending, attempted, committed, already satisfied, blocked and failed counts with individual amounts. An interrupted worker can resume only unresolved units. Repair requires authorisation. An operator must be able to see the last success and all outstanding differences.

| Result | Operator recovery |
| --- | --- |
| Denied or company mismatch | Stop. Do not echo restricted amounts. Obtain the proper context before a new action. |
| Stale approval or changed schedule | Reload, explain affected amounts and obtain a new review. Acknowledge identical accepted outcomes without reissuing. |
| Source consumed or interval already charged | Display the permitted link to the original result. Never spend the same entitlement with a new request ID. |
| Locked period or later dependency | Return the permitted blocking event or date. Require approved reopening or an authorised adjustment. |
| Invalid amount, account, calendar, rate or tag | Retain draft and identify the field. No partial financial effect. |
| Pending or unknown outcome | Preserve the original operation and query its receipt. Escalate missing receipt versus journal differences before resuming. |

<a id="calculations"></a>

## 5. Calculation rules

### 5.1 Source, currency and tax

Store a positive amount and an explicit direction on each line. Reject ambiguous units, negative proceeds, invalid currency precision and non-finite quantities. Allocate cost after discounts. Include eligible duties and non-recoverable taxes under the approved profile. Separate recoverable tax, training, abnormal waste, financing, subsequent settlement and service charges according to approved roles. Use distinct evidence and contra roles for restoration estimates or qualifying borrowing costs. Record invoice rate and cost recognition rate separately. Preserve the historical-cost layer on a monetary FX settlement.

Use unrounded weights through allocation. At each monetary level round the approved total once, distribute whole minor units by floor, then give remaining units in descending fractional remainder order with stable IDs for ties. Reverse the stored shares rather than recomputing them. Apply credits within the original share and tax basis. If the remaining balance would be negative, stop for review. Where one line supplies several components, record amount and quantity rights independently. Quantity by itself cannot legitimise a second allocation of a cost-only charge.

For internal work record materials, eligible labour and overhead with source receipts. Choose work-to-asset or stock-to-asset. If already included in the output layer, do not add the upstream inputs again. A later charge follows the actual relieved shares to open CWIP, asset, amortised portion or retirement result under the signed accounting decision. Keep links to original values, period and reversal.

### 5.2 Dates and methods

Use a half-open date interval for each charge. The example uses calendar months, readiness on the first day and retirement before use on the first day. Recalculate start and last periods from approved calendar boundaries. Derive monthly anniversaries from the original anchor, so January 31, February 28 and March 31 in 2027 remain aligned. Allow an expressly approved daily or monthly convention, including a short first or final fiscal period. Do not mix days and equal months within an interval. Charge only the time between eligible readiness and the stop event. An idle asset is still on its approved policy. Recoverable charges may have zero amount in an approved units-of-use or residual-floor period.

For a new schedule revision let V be current carrying amount, R residual, B = max(0, V − R), W the sum of approved remaining weights. B and W belong to that revision. Reject negative R, a nonpositive W for a depreciating method, unsupported overprecision and incompatible dates. A non-depreciating class is explicit. Prevent accidental activation with invalid gross or a missing life.

- Straight line uses cumulative target T(k) = roundBook(B × sum(weights through k) / W). The current charge is T(k) − T(k−1). For a daily convention weights are the eligible days. For monthly proration the agreed amount is multiplied by eligible calendar days divided by calendar days in the month. Balance the final residual over the approved life.
- Diminishing balance uses the approved period-specific rate times opening carrying value, capped at max(0, opening carrying − residual). Specify the conversion of annual to period rates, authorised method switch and terminal true-up before activation. Do not silently use the annual rate in each month.
- Units of production use cumulative validated units consumed against remaining expected units, with the same target-difference and residual rules. A meter reset requires a dated link to last accepted reading and any corrected units. Reject unexplained negative deltas and require a review of overrun and useful life.
- An estimate change closes the old future projection at an approved boundary. Use remaining carrying amount, new residual and remaining weights. Paid or posted history is immutable. A discovered error follows an authorised correction, period reopening or separate restatement process. Keep original and restated cutoffs and an explicit difference.
- Snapshot the original asset policy for older schedules. If moving to a new policy would produce a negative residual adjustment, show a discrepancy for Finance. Never silently introduce a negative scheduled charge or a corrective voucher into a closed book.

### 5.3 Valuation, change and retirement

Carrying value at a cutoff equals active gross less accumulated depreciation and accumulated impairment after effective movements, including any revaluation or retirement of those balances. Never deduct cumulative impairments twice if a gross adjustment already relieved them. Show separate original cost, historical contra and pre-disposal carrying value. Fully depreciated assets remain on the physical register until removed. A fully disposed asset has zero remaining active amounts.

For an approved revaluation record the whole class population and chosen gross/contra method. Where accumulated depreciation is eliminated against gross, reduce both by the same amount before changing net basis. Track asset-specific reserve. Under the illustrated framework credit an increase to income only to reverse a prior eligible loss of the same asset, then to surplus through other comprehensive income. Use eligible surplus first for a reduction, then loss. Keep reserve transfers to retained earnings separate from gains on disposal. Require a reviewer for class omissions, tax effects and any policy the profile cannot handle.

For impairment retain the approved recoverable amount, assessment evidence, unit allocation and reversal ceiling. A cost-basis reduction is max(0, carrying − recoverable). The eligible recovery is max(0, min(recoverable, hypothetical unimpaired carrying) − actual carrying). For revalued assets assess the reserve and previous loss history before selecting roles. A group assessment requires approved allocation and specialist sign-off outside ordinary single-asset automation. Revise future charges on the new basis. Never automatically capitalise an insurance claim or net it against a replacement.

For an approved sale classification finish pre-classification charges, apply the applicable measurement, segregate carrying value and freeze the old schedule. On withdrawal require verified measurement, review of hypothetical depreciation and a new approved schedule. A pending listing or temporary operational hold is insufficient. Unsupported cases must stop with a named accounting owner.

At disposal calculate the approved portion of gross, accumulated depreciation, impairment and associated reserve. Exclude amounts already retired. Net result = consideration excluding recoverable or payable tax − qualifying disposal costs − retired carrying value. For a sale on credit use one linked consideration clearing right. Record proceeds through the invoice, gain or loss through retirement, payment through settlement. Deny multiple activations or disposal invoices for the same right. For retained scrap or traded-in equipment preserve separate consideration and inventory or new purchase rights. Confirm the amounts to the measured values approved by Finance. Check fair consideration policies separately for non-cash exchanges. Preserve the original bank and tax evidence.

## 6. Operational queries and independent controls

Provide register, component timeline, custody and movement history, source allocation, due-run preview, depreciation forecast, posting receipts, CWIP age, additions, replacements, revaluation, impairment, insurance, service, physical exception, disposal, group and close views. All views accept authorised company, site, book, effective-through date, server checkpoint, basis and currency. Show immutable as-issued and separate restated results. Handle price corrections and tax periods separately. Display forecast and confirmed movement totals in separate columns. Keep explicit differences for non-posting books.

Reconcile each control account to movement type, asset, component, book, currency, dimension and journal share. Return GL-only, asset-only, wrong-period, wrong-book, stale-projection, duplicate and allocation differences before net aggregation. For two offsetting €100 discrepancies return both details and the zero net difference. For each reversal keep original and opposite effects. Allow only an approved tagged adjustment to a controlled asset account. Exclude group consolidation entries from individual legal entity books. Keep supported CWIP and unprocessed items separately visible. Block signed close for unresolved mandatory differences. Tie final and next-opening balances by book and fiscal year.

Return a stable cursor, population count, control totals and read checkpoint on every page. Drill to relevant receipt and source within the same authority. A user with restricted fields cannot infer hidden costs through sorting, grouping, aggregate totals, search, labels, offline copies, file names, output templates, error bodies or print previews. A physical verification can use tag and location alone. Scan receipts capture device time and accepted server time. Deduplicate observations, preserve moves in transit at the frozen cutoff, require recounts where necessary and store independent release.

### Performance exercise for scope review

Proposed local benchmark for sizing, subject to owner agreement in the existing performance task. Use at least two active companies, 10,000 tagged assets in the larger company, 12 closed monthly movements per asset, one future due period, two books and five simultaneous readers. Measure the first 100 rows, search, drill-through, a 10,000-unit preview, posting versus recovery, export, storage and reconciliation on recorded hardware and network conditions. Start with provisional goals of 2 seconds for p95 register reads, 30 seconds for the preview and 15 minutes for a complete confirmed run on the declared host. Test cold and warm runs, a simultaneous custody change and a worker failure midway. Record measured values and revise these proposed budgets before sign-off. Accuracy, complete traversal and single financial ownership apply at every volume. No timings have been measured by this review.

<a id="recovery"></a>

## 7. Upgrade and reconciliation

1. Preserve an immutable inventory of existing records by company, asset, schedule row, linked journal, amount, current status, dated documents and disposal history. Identify records without company, cost source, book, useful life, verified readiness or intact prior receipt. Keep originals accessible.
2. Stage technical matches by exact identity, then mark candidates from weak references for independent review. An old manual posting may exist even though a schedule row was never stamped. Compare confirmed journal legs, cancelled and amended documents, estimates, fiscal dates and remaining cost. Approve an explicit resolution for each unmatched item. Do not silently resubmit.
3. For openings import one approved trial balance and matched detail. Preserve remaining rights and original gross, historic depreciation, impairment, reserve, disposal state and cumulative meter. For full history use immutable original vouchers and their existing effects. Keep source-specific reading and mapping separate from the portable Atlas contract.
4. Commit resumable units with stable import and observation keys. Repeat identical inputs without creating activity. Reject changed content under an existing accepted identity until reviewed. Disable original customer sends, repeat payments, re-recognition and automated depreciation on historical load.
5. On an isolated restore prove the next due period, linked retirement, price adjustment and outstanding settlement. Compare the synthetic case after March under both modes. Keep independently checked local and group results, explicit exceptions and a recovery owner.

## 8. Acceptance and references

Use [the finding register](ASSET_FINDINGS.csv), [the 28 posting decisions](ASSET_POSTING.csv), [the assigned owners](ASSET_WORKSTREAMS.csv) and [the operating checklist](README.md). These are independent Atlas examples. Require financial policy approval for each reporting basis. The reference frameworks below informed the control choices. A supported software workflow does not itself establish local statutory compliance.

- [IAS 16](https://www.ifrs.org/issued-standards/list-of-standards/ias-16-property-plant-and-equipment/) informs recognition, components, measurement and disposal. See paragraphs 7, 12–17, 29–43, 50–62 and 67–73.
- [IAS 8](https://www.ifrs.org/issued-standards/list-of-standards/ias-8-basis-of-preparation-of-financial-statements/) distinguishes prospective estimates and corrections.
- [IAS 36](https://www.ifrs.org/issued-standards/list-of-standards/ias-36-impairment-of-assets/) and [IFRS 5](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-5-non-current-assets-held-for-sale-and-discontinued-operations/) inform impairment and classification.
- [IAS 2](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/), [IAS 21](https://www.ifrs.org/issued-standards/list-of-standards/ias-21-the-effects-of-changes-in-foreign-exchange-rates/), [IAS 23](https://www.ifrs.org/issued-standards/list-of-standards/ias-23-borrowing-costs/) and [IFRS 10](https://www.ifrs.org/issued-standards/list-of-standards/ifrs-10-consolidated-financial-statements/) inform the integration examples.
