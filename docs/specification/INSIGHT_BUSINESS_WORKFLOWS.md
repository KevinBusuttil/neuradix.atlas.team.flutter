# Atlas Team · Customer Rebates and Insight business workflows

**Product specification 1.9 · 1 January 2027 · Required behaviour and acceptance criteria**

[Functional and technical specification](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#commercial-contract) · [Flutter workspaces](USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace) · [Worked examples](WORKED_ACCEPTANCE_CASES.md#q14) · [Task ownership and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#insight-evidence)

**Proposed Flutter views** · [Agreements](screens/wireframes/R01.svg) · [Claims and period review](screens/wireframes/R02.svg) · [Settlement runs](screens/wireframes/R03.svg) · [Free Text Invoice](screens/wireframes/S07.svg)

<a id="decision"></a>

## 1. Product decision

Open **Customer Rebates** for new agreements, claims, Finance review and settlement. The Customer Rebate Agreement (CRA) is the default authoring model. One entitlement has one calculation owner on any given posting date. Both the native editor and supported legacy terms use the same calculation, approval, accrual and settlement services. An independent agreement can earn on the same sale where the priority policy permits it.

| Selection | Atlas Team requirement |
| --- | --- |
| Common trading and Finance | Include commercial terms, credit decisions, free-text invoices and credits, settlement, controlled output, stock classification and the bounded conversion workflow. Use the existing Flutter application and Rust/PostgreSQL Team authority. |
| Distribution reference profile | Include Customer Rebates, Finance period review, previously issued credit matching, customer deduction and the selected payable settlement path. Keep [Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md), route documents, driver collections, returns and returnables. Qualify through month-end. |
| Required retail | Require [BP09 and J17](CORE_POS_AND_RETAIL.md#gates) through settlement, offline recovery and banking. Each company controls activation. |
| Enabled options | Qualify each selected worksheet, capture, AI, VAT approval, specialist agreement type and historical adapter. Preserve the existing product regression and upgrade guarantees even when a particular pilot omits a module. |
| Legacy Trade Incentive Agreements (TIA) | Preserve agreements, effective owners, historical claims and outstanding obligations. A separate TIA editor is conditional on a demonstrated active need. Support an equivalent rule through the shared engine or hold the affected activation. Never discard terms or pay twice to simplify conversion. |
| Specialist activity | Keep grant posting, loan principal and recovery, bespoke imports and country rules outside the default release. Record explicit approval and tests for each selected extension. A transfer to a supplier payable cannot silently discharge a loan. |

The [review record](SOURCE_BASELINE_AND_DECISIONS.md#insight-sources) distinguishes the two Insight revisions. This document adopts selected integration work as Atlas requirements. It establishes no production configuration, release, migration or test result.

**Core group scope.** Apply [multi-company commercial rules](MULTI_COMPANY.md#commercial) in a single company and across a group. Keep shared party and item identity separate from company ownership. Publish approved group prices and overrides. Support group exposure alongside company limits. Customer Rebate Agreements can use a local or group-wide basis. Pool eligible contributions once by approved scope, then allocate signed awards and corrections back to their owning companies. Keep a single owner per logical agreement and source event. Each ledger retains its own accrual, source VAT, credit, payable, payment and reversal.

The default group policy excludes internal turnover. Freeze any explicit exception. Qualify the [€60 pooled rebate example](MULTI_COMPANY.md#examples) in Q14. Match a prior credit only within the issuing company. Keep free-text charges, approvals, layouts, bank allocations and original outputs with their issuer. Reconcile each company's REP15/20 to [REP29](MULTI_COMPANY.md#reports) without repeating rebates or internal margin.

<a id="rebates"></a>

## 2. R01 · Contracts and agreements

1. Set company, calculation mode, activation date, import destination, calendar, permissions, limits, currency, rounding, recognition policy and required decisions. Distinguish disabled, comparison and authorised live earning. Missing or conflicting settings block activation. Neither an import preference nor a validated form enables posting.
2. Maintain a reusable **Rebate Contract** with stable reference, customer, type, validity, description and any permitted beneficiary. Multiple agreements can share it. Protect imported or used records from deletion or reassignment. Validate company, party, effective dates and scheme type. Version the scheme's expense, accrual, forfeiture, settlement, dimension and tax mappings.
3. Choose customer, rebate group or all customers. Choose item, rebate group, selected items or all items. Resolve membership at the applicable date and freeze the evaluated set. Apply explicit ordinary item and group exclusions and invoice-line exclusions separately. Keep grant exclusions independent. Show why each candidate applies, is skipped or is held.
4. Save dates including an open end, eligibility date basis, currency, unit, exact match or conversion, gross or net basis, amount or quantity breaks, minimums, priority group, accumulation period, payment method and required approvals. Bands have immutable line IDs, inclusive lower and exclusive upper bounds with a possible open final bound. Validate positive applicable minimums, continuous non-overlapping bands, compatible rate types and required conversions.
5. **Validate** the saved terms and retain who, when, version and sign-offs. **Remove Validation** requires a reason and stops new earning under that authority. Preserve the old version and its claims. Revalidate changed economic terms. If an authorised selection change applies to the next invoice, record its effective version and previous selection. Once used, edit notes only. Use **Copy and Revise** for new terms with explicit effective dates and supersession. Agreement validation cannot approve a claim.
6. Preview bulk expiry, copy, update, revalidation and customer cash-discount assignment or rate changes. Handle Never, Prompt and Always independently for assignment and percentage. An unset rule warns and changes nothing. Respect selection limits, show affected versions and permission reasons, confirm once and record per-record success, conflict or refusal. Never recalculate previous sales as a side effect.

<a id="claims"></a>

## 3. R02 · Calculation and claims

Use posted sales rows, eligible dates, units and return links. Freeze the calculation inputs, basis before and after discounts, contributing quantities, currency conversion, priority, band, rate, policy revision, precision and reason. A simulation uses the same evaluator on a declared snapshot and writes no claim or ledger entry. Operators can read the explanation. Restrict internal traces, account evidence, bulk export and sensitive customer detail by role.

| Decision | Expected behaviour |
| --- | --- |
| Eligibility | Resolve the one owner of each logical agreement on the posting date before applying the eligibility date test. Match customer, item, group, scope, exclusions, validity, currency and unit conversion. Hold ambiguous ownership, missing facts or multiple matching bands. Explain skipped and held rules. |
| Ordering | For the Insight profile evaluate out-of-priority terms first, then ascending priority with a stable tie key. Track gross and net separately per source row. Apply the header minimum on gross before a pending group reduction. Deduct prior in-priority awards from both bases on entering the next qualifying group. Keep peers on the same group base and reset for each row. Pin order, tie, rounding and minimum examples. |
| Award | Match the absolute amount or quantity to one band. For a percentage use signed eligible basis × rate ÷ 100. For per-unit use signed converted quantity × rate. For fixed amounts apply the sign of qualifying quantity. Round once under the scheme. Preserve signs and deterministic residual assignment. |
| Timing | For invoice terms hold calculated claims for approval or use an explicitly authorised automatic approval and accrual policy. Store weekly, monthly, annual, lifetime and custom contributions including qualifying zero awards. Record fiscal boundaries, week start and any carry-in. Accumulated claims always require approval. |
| Change | Compute entitlement for the full affected period less previously recognised entitlement including corrections. Record the signed difference once. Track previously paid amounts separately. On a return derive the share from the original terms, even after transfer. Hold ambiguous, partly paid then disposed or closed-period cases for authorised resolution. A reduction after payment creates a linked recoverable amount or offset. |

A hold has an owner, reason, underlying rows and a retry or review path. Do not silently drop a qualifying sale or manufacture a zero tax rate. Show estimated, calculated, approved, accrued, credited, payable, allocated, paid and outstanding amounts separately.

<a id="review"></a>

## 4. R02 · Finance period review

- Choose a complete accumulation period and a reasoned **historical omission** or **prospective change**. Identify omitted customers, items, rate bands or thresholds, bounded dates, affected versions, evidence and owner. Keep forecasts separate from earned amounts. Forbid backdating a prospective change and editing identity, account mappings or loan principal in this flow.
- Resolve the company history cutoff and lock status. Periods crossing takeover need an evidenced carry-in. Block reopening historical earnings. Apply revisions only to eligible facts inside the authorised range while rerating the full period, including unaffected sales, zeros, returns, competing tiers and prior adjustments.
- Show before, after and signed difference by source, customer, period, net and VAT. Bind the preview and statement to a reproducible fingerprint of source rows, terms, owners, previous movements, tax and rounding. An independent Finance approver accepts the exact revision. Invalidate stale approval on any material change, including a late return or settlement.
- Commit only the approved difference as a linked adjustment claim. A rerun with no difference has no financial effect. Keep statements, approval, accrual and disposal distinct. Review and simulation cannot issue a voucher or overwrite a prior claim. Apply normal period controls to a correction in the next permitted period.

<a id="settlement"></a>

## 5. R03 · Approval, accrual and settlement

**Accrual.** Preview eligible claims, posting date, accounts, signs, dimensions, VAT treatment and exclusions. Authorise approval separately from terms maintenance. Under the selected policy record expense or contra-revenue against the accrual control once. Preserve the journal and signed corrections. Display available entitlement after all active reservations and consumed shares.

**Run.** Select company, type, customer or group, claim references and processed date range within policy limits. Resolve a fixed posting date or date code independently of selection. Freeze claims, versions, exclusions, beneficiaries, payee links, remaining amount and reason. Preview totals by customer and voucher group. Refuse missing or ambiguous beneficiaries, stale or conflicted claims, unsupported net negatives and unsafe mixed signs. A turnover payment limit of zero pays zero. Separate an absent limit from an explicit zero.

**Execute.** Confirm the frozen set under current grants. Use one voucher per approved grouping, including accumulated customer grouping where selected. A new claim waits for the next run. Persist each result and resume only incomplete work. After *all* planned payments or credit creations succeed, perform the approved balance action. Carry forward, forfeit to the configured forfeiture account or cancel against expense with the applicable date and reason. A zero-payment plan still needs a deliberate balance decision. A failure leaves every undisposed balance visible. Never repeat a completed payment or disposal.

| Outcome | Accounting and reconciliation |
| --- | --- |
| Customer credit or deduction | Release the approved accrual once against the correct customer and tax accounts. Keep the document, open credit, allocation, refund and any undo individually traceable. No physical return follows from a rebate. |
| Selected payable | Validate recipient and party relation. Release the same entitlement to AP only once. Use evidenced source-line VAT where selected, retaining tax row, rate including explicit zero, account, taxable basis, rounding and signed tax. Hold missing, contradictory or unmapped evidence. Keep bank payment and any loan movement independent. |
| Previously issued manual credit | Apply the restricted matching rule below against the approved statement and account for only the remainder. Create no additional invoice, AR, tax, inventory or GL posting. |
| Reversal or recovery | Lock downstream payment and allocation links, obtain authority, unwind dependencies or record a linked current-period recovery. Restore only the released share. Retain the original record and affected statement. |

**Manual credit matching.** Require a posted standalone Sales Invoice return without stock, original-return linkage, POS, opening or prior engine identity. Require the approved company, customer, accounting date, company currency at rate one and unchanged statement. Map every credit row exactly once to a positive authorised claim share. Verify signed amount, accrual account, dimensions, receivable, original and credit VAT evidence, ledger and settlement effects. Reject discounts or unexplained rounding, excess, reuse, cancellation, a generic journal and a journal-backed free-text credit. Record adoption as a separate audited link with its own reversal. The remaining payable or credit cannot reuse that share. Recheck under lock even after preview.

<a id="billing"></a>

## 6. S07 · Free-text invoices and credit notes

Use a distinct **Free Text Invoice** or **Free Text Credit Note** mode for item-free customer charges. A user can issue a charge without an item, order, delivery or stock location. Retain the existing stock, service and recurring paths. The first free-text profile uses company currency at rate one and compatible ledger accounts. Qualify additional currencies explicitly.

| Step | Rule |
| --- | --- |
| Enter | Select company, customer, receivable, document, posting and due dates, optional external reference, cost centre and project. Enter description, permitted income account, positive quantity, rate, VAT code or permitted untaxed reason and optional dimension overrides per row. Distinguish zero-rated from untaxed. Permit controlled discount rows and require a positive document magnitude. |
| Calculate | Use fixed decimal arithmetic and half-up currency rounding for this profile. Round the line first. Exclusive pricing adds rounded VAT. Inclusive pricing keeps rounded gross and splits net and tax deterministically. Show both by row and code. Use the same calculator for draft, preview and submission. Recheck credit and period at posting. |
| Issue | Freeze internal number, historical customer address and VAT details, dimensions and print evidence. Produce one owned balanced voucher with customer debit and separate income and tax credits, reversing directions for a positive-valued credit. Give each document an independently settleable customer open item. Protect the voucher against direct financial edits or cancellation. No reservation, stock, COGS, route or ordinary item rebate arises. |
| Correct | Allow standalone or linked partial and full credits. Preserve original rates, VAT accounts, dimensions, source lines and reasons. Validate concurrent remaining net, tax and total limits across submitted credits. Do not copy the external number. Audit any permitted external reference correction without changing original output. |
| Settle | Show live due and unused credit. A source reference explains the credit. Only an explicit allocation settles it. Support split payments, allocation, undo, refunds, ageing, statements and approved small-balance write-off with threshold, reason, account, voucher and reversal. Block payment creation against zero due. |
| Cancel | Resolve dependent allocations, payments, write-offs and linked credits first. Reverse through the owning document in an open period and preserve replacement links. Distinguish draft, issued, partly paid, settled, unused credit, cancelled and amended output. |

Use [Q03](WORKED_ACCEPTANCE_CASES.md#q03) and [Q05](WORKED_ACCEPTANCE_CASES.md#q05) for actual ledger outcomes. Ledger inspection must distinguish a legitimate empty stock result from a denied or unavailable inquiry.

<a id="pricing"></a>

## 7. S01–S05 · Prices, discounts and defaults

- Default sales pool, sales group, delivery mode, Incoterm and shipping rule from the applicable customer or address. Show origin and deliberate overrides. Preserve them on revision, fulfilment and reporting. Treat linked item suggestions, approved commercial charges, deposits and physical container custody as separate decisions.
- Author dated revisions in a **Trade Agreement Journal** and customer/item matrix. Resolve company, currency, unit, quantity, dates, priority, stacking and conflicts. Simulate through the issuing evaluator. Show previous and proposed results and failed rows before independent approval. Publish a complete immutable version atomically or retain the previous version. Never expose a partially published matrix.
- Resolve line discounts first. Apply the end discount only to marked eligible remainders with per-line currency rounding. Preserve the published version, order commitments, original price, discounts, VAT and allocated residuals on credits. An explicit reprice needs renewed approval. Invoice pricing and later rebate earning have separate audit trails.
- In the standard POS profile, use the same published terms in the product grid, basket, checkout and returns. Pin offline quotes and receipts to the permitted price version. Reconnect under the existing offline till contract and resolve stale versions explicitly.

<a id="credit"></a>

## 8. S06 · Credit control

Compute exposure as of the decision, distinguishing invoiced debt, allocations, outstanding commitments and delivered unbilled amounts without counting a handoff twice. Display due date, critical date, per-invoice tolerance, exemption, rule revision, reason, excess, affected documents and release history. **Exclude from payment days** suppresses only that test. Retain the monetary limit and other holds.

Compare current and proposed policy on the same facts before enforcing the selected rules. Record observed and enforced decisions separately. Recheck on order commitment, release or dispatch, and billing, including a direct free-text charge. Replace any previously counted commitment with the actual amount. Bind a one-use release to company, customer, exact document revision, amount, stage, rule, expiry, reason and approver. Recheck changed exposure and consume atomically with the authorised action. An exact retry returns the prior outcome. Deny a different document, new revision, expired release or withdrawn grant. Show blockers in the [Load Planning Hub](TRANSPORT_PROCESS_AND_ROUTES.md#planning).

<a id="documents"></a>

## 9. C06, A03 and D01 · Issued output and collections

Resolve customer layout, company, destination, document type, language and template revision at issue. Block or split a combined invoice when source orders require incompatible layouts. Preserve original invoice references on credits. Store the exact issued PDF with its content fingerprint, data snapshot, revision, author and time. Authorise access to the original, record its delivery and produce clearly marked copies on reprint. Do not silently regenerate an original from current master data. Apply retention, access, recovery and redaction controls to print, email, export and history.

List outstanding pickups by order, address and visit across a customer's locations. Lock the selected outstanding share before creating a Collection Note. Prevent a second note for the same share. Show excluded or missing notes, reasons, responsible role and mandatory blockers in the route print pack. Keep pack revisions, expected documents, handover and returned-document checks linked to Route Feedback. Preserve independent direct delivery. Historical imported copies retain source, digest and provenance and remain distinguishable from Atlas-issued originals.

<a id="inventory"></a>

## 10. W01 and W08–W13 · Conversion and inventory history

- Preview the versioned conversion recipe, input and packaging stock, unit conversion, warehouse, lot, output, yield, shortage, costs and additional charge before authorisation. An amendment invalidates the preview. Commit inputs, outputs, charge and links atomically. Reject shortages under the selected policy. Preserve lot ancestry and trace the reversal through later issues.
- Qualify duty-free to duty-paid conversion with one approved addition. Convert back at current carrying value without automatically recovering duty. Qualify hamper assembly including packaging. Keep this bounded operation usable independently of advanced manufacturing. Use synthetic postings and approved mappings.
- Record the purpose of each stock event separately from its voucher type. Distinguish count, valuation correction, opening, original-cost adjustment, recalculation, close and reversal. Keep original voucher and line, effective date, execution time, before and after amounts, close run and reversed event. Protect imported classifications and allow filtering by purpose in history, exports and drill-through. Retain the existing valuation, recalculation and closing rules.

<a id="finance"></a>

## 11. F04, F05 and F08 · Finance and month-end

**Journal Entry Worksheet, if selected.** Stage bank-transfer CSV by company, file identity, external reference and row. Detect duplicates across files and prior entries. Review accounts, parties, amounts, VAT and dimensions row by row. Validate balanced output, reconcile totals, approve a frozen preview and link each posted voucher. Resume failed rows safely. Reverse through the owning worksheet with an audit trail. Statement reconciliation matches an existing transfer and cannot post it again.

**VAT classification control, if selected.** Finance approves an effective rule scoped to company, purchase or sale direction, group and tax code. Resolve it at the document date and invalidate approval on material changes. Hold missing, expired or overlapping mandatory rules. Preserve historical decisions. Keep specific source mappings in private adapters.

**Reporting.** From REP20 drill from contract, owner and period through every sale, exclusion, held line, adjustment, accrual, statement, issued credit, AP transfer and payment. Reconcile eligible and excluded bases to source turnover. Reconcile opening entitlement plus awards and signed changes less consumption and disposal to closing entitlement. Separately reconcile accrual control, AR/AP open amounts, bank and allocations. Explain unsettled and disputed amounts. REP15 uses earned rebates once and distinguishes pricing discounts, returns and cash settlement.

**History profile.** Preserve source invoice row ID, original posted cost, dated cost adjustments and as-of date. Distinguish imported cost, book cost and latest attributed cost in contribution. At month-end prepare a Finance pack by entity, currency and period with evidence for GL, customers, suppliers, stock quantity and value, VAT, cost of sales, contribution, rebates and selected loans. Reconcile each total to an independent control. Link every variance to affected documents, amount, reason, owner, decision and follow-up. Unresolved blocking differences prevent acceptance.

<a id="controls"></a>

## 12. P05 and A05 · Capture, proposals and scheduled work

Preserve local capture and manual processing. Where enabled, apply supplier rules, attachment identity and duplicate detection before routing a proposed purchase invoice, order or journal to review. Show confidence, extracted evidence and corrections. Duplicate detection must survive rescan, upload from another device and a retry. Proposals cannot incur transactions or bypass matching, permissions, approvals or credit review.

For AI-assisted capture or route planning, enforce company opt-in, permitted data and provider, shared usage accounting and cost caps on the server. Reserve budget before a request, reconcile actual usage once, avoid double charging on retry and record failures without retaining unnecessary sensitive payloads. Keep a manual route and capture path when offline, denied, over budget or unavailable. Human review and current server validation precede application. A provider response has no authority to post or dispatch.

<a id="migration"></a>

## 13. A04 · Compatibility and migration

1. Inventory source company, new-import preference, live calculation mode, active, unconverted and validated rules, contracts, grants, existing owners and authorisation dates. Reconcile spanning periods, claims, statements, credits, payables, pending runs and payments before changing anything.
2. Keep the stable source key on reimport. A new default applies only to new imports. No implicit owner switch, silent fallback or duplicate CRA on reimport. Distinguish authoring format from the live calculation owner. Record effective owner intervals without gaps or overlaps for active earning, with a unique mapping per logical agreement and posting date.
3. Preview conversions using invoices and returns on both sides of transfer. Check customer and item groups, selections, cash discounts, thresholds, bands, currency, units, effective dates, late authorisation and accounting. If a valid rule changes outcome, retain its supported legacy representation with explicit ownership or block the affected activation. Resolve validated unconverted source rules before enabling a CRA-only import and live takeover that requires conversion. Log sign-off and rollback evidence.
4. During transfer, close the prior ownership interval and open the next in one operation. Prevent overlapping jobs or duplicate source ingestion. A period spanning the transfer keeps all contributions and prior consumption. Route historical returns to the original claim. Compare both representations without issuing comparison vouchers.
5. Keep historical references read-only and excluded from fresh earning or settlement. Import unpaid obligations separately with verified original, previously settled and remaining amounts and reconciled opening controls. Carry forward only that balance. Retain historical invoice copies, claims, statements and links through upgrade, restore and rollback. Reconcile private source mappings outside product repositories.

<a id="authority"></a>

## 14. Technical controls and operations

Team uses native Flutter for user interaction. Rust is the financial and operational authority. PostgreSQL transactions protect each economic effect. Maintain the [existing desktop](DESKTOP_WORKFLOWS.md) and offline POS boundaries. Neither a cached session nor a detached pane grants posting authority. Do not require a live Insight installation. Preserve independent Solo behaviour and existing backup formats.

| Boundary | Required server behaviour |
| --- | --- |
| Commands | Carry authenticated actor, company, book, device, operation identity, expected revision, typed intent and linked source rows. Authorise reads, previews, approvals, exports, commits, bulk actions, replay and reversal separately. Persist reason and changed fields. Recheck effective permissions at execution. |
| Identity | Enforce logical agreement and effective owner uniqueness across representations. Key contributions by company, logical agreement, source event and row. Keep calculation revisions as history. Key period adjustments to prior result and approved input version. Reject duplicate consumption even under a different operation ID or settlement method. |
| Concurrency | Read and lock affected owners, periods, claims, source credits, open items and allocations in stable order. Recompute available balances and dependency revisions before commit. Use uniqueness constraints and bounded retry for competing writers. Enforce one active release, source-credit share and issued effect in its proper scope. |
| Recovery | Persist result, allocations, voucher and outbox atomically per child. A retry of identical intent returns that result. Refuse changed intent under the same key. Resolve unknown outcomes by status lookup. Resume pending children only. A partial failure cannot advance a dependent disposal, approval or close. |
| Inquiry | Provide role-filtered paginated queries, as-of totals and stable source links. Separate unavailable data, withheld values, no results and actual zeros. Scope bulk export to the same authorised snapshot. Protect originals, review evidence, private mappings and usage records on backup and restore. |
| Compatibility | Negotiate schema, command and capability versions across the supported client and backend pin. Reject unsupported writes explicitly. Preserve prior IDs, agreements, documents, outbox records and settlement history. Rehearse interrupted upgrades, rollback and restore with pending work. |

**Specification 1.13 · Trading acceptance.** The [trading contract](CORE_SALES_AND_PURCHASING.md) makes these commercial controls part of the same mandatory M3 sales and purchasing decision. Apply SP09–SP18 to approved terms and credit. Tie SP25 and SP28–SP31 to owned free-text postings, dated Customer Rebate entitlements, original output and signed corrections. Preserve the existing choice of settlement paths and legacy agreement ownership.

<a id="qualification"></a>

## 15. Qualification in the existing milestones

**M3 Team RC.** Declare profiles in T04. Integrate the commercial workflow in T09–T15, T19, T23–T29 and applicable options, migrations and recovery work. T27 owns Customer Rebates. T10 owns free-text billing. Run [Q03](WORKED_ACCEPTANCE_CASES.md#q03), [Q05](WORKED_ACCEPTANCE_CASES.md#q05), [Q11](WORKED_ACCEPTANCE_CASES.md#q11), [Q12](WORKED_ACCEPTANCE_CASES.md#q12), [Q13](WORKED_ACCEPTANCE_CASES.md#q13), [Q14](WORKED_ACCEPTANCE_CASES.md#q14), [Q15](WORKED_ACCEPTANCE_CASES.md#q15) and [Q16](WORKED_ACCEPTANCE_CASES.md#q16) alongside the existing gates. Use two synthetic companies, a fresh book and the exact native client/backend pair. Include two users and devices, lost replies, revoked access, concurrency, corrections after payment and interrupted restore.

**M4 Team 1.0.** Repeat applicable workflows in the existing four-week pilot through month-end. Reconcile the Finance pack, statements, customer balances, accounts, taxes, bank, fulfilment, payable and held amounts. Keep deliberate faults on controlled copies. Record live observations separately from controlled exercises. Require accountable business and Finance acceptance, retested changes and exact release pairing under P1–P10.

Use the [existing task register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#insight-evidence). Preserve 36 M3 and 11 M4 tasks. Run focused local checks as work changes. Follow the [manual CI policy](../CI_POLICY.md) with one coordinated hosted validation round per milestone candidate and existing exceptions only. No additional milestone, workflow trigger or hosted run for documentation.
