# Trading commands and data contract

**Mandatory M3 · F04.** Use the [CRM operation rules](../crm/CRM_COMMANDS.md) alongside SP02 and SP04–08. Apply one authority to recipient-specific output, acceptance and share conversion. Enforce [the required absence of side effects](../crm/CRM_EFFECTS.csv) on all paths.

**M3 · SP30 and [HP30–31](../hr/HR_ACCEPTANCE.csv).** Use an authorised employee entitlement with the original commission share and version. Reverse the original share on return, even after a transfer. Exclude customer rebates and agency commission. Prevent an employee claim from being reimbursed again through AP or payroll.

**Mandatory Atlas Team contract 1.13 • 1 January 2027 • SP01–SP60**

Use alongside [the trading specification](../CORE_SALES_AND_PURCHASING.md), [findings](TRADING_FINDINGS.csv) and [procedure register](TRADING_ACCEPTANCE.csv). The behaviour is binding. Wire names and record names are illustrative. Actual routes, migrations and fields require implementation and verification. Keep the current Rust authority, PostgreSQL transaction, Flutter UI and explicit offline POS policy. Extend an existing command where it already owns the event. Do not start a parallel posting engine or a second set of official numbers.

<a id="data"></a>

## 1. Data that survives editing and recovery

Scope every local record and uniqueness constraint by tenant and company. Include book on all financial effects and issuing context. Shared identities and group decisions have separate explicit grants. Only approved local extensions can trade. A group operator can see authorised contributions without receiving authority in another book. Use immutable IDs unrelated to displayed codes, row order or mutable natural keys.

| Record | Key and minimum fields | Rules |
| --- | --- | --- |
| Party and site version | party, local role, site, effective interval, payer, tax context, delivery defaults, credit policy, account and payee versions | Intersect legal entity, party, site and channel grants. An override has origin, scope, revision, actor and reason. A later update never alters the original address or beneficiary. |
| Commercial revision | document, version, prior, kind, party roles, currency and rate direction, dated terms, shipping and tax context, evidence, approval fingerprint, lifecycle, time zone | A draft is editable with expected version. An issued revision is immutable. Append a successor, decision or correction. One active authority per scope. |
| Line and schedule | stable line, revision, schedule, parent or alternative set, item or service identity, quantity, unit, numerator and denominator to base, price unit, promised date, baseline date, site, owner, billability and source | Line ID survives sorting and permissible revisions. A split has its own ID and a conserved link to its parent. A posted share retains the source revision on which it relied. Never collapse equal SKUs. |
| Terms resolution | policy, matrix, eligibility group, candidate IDs, ordered rule decisions, input and output digests, list amount, promotions, line and end discounts, allocated charges, taxable bases, rounding residuals, override and reason | Keep original unit, document and base amounts separately. Bind approval to the accepted explanation. A manual zero and an unset rate are different states. |
| Commercial share | source kind, line, schedule, split, source version, target kind, line, operation, direction, signed quantity in both units, net, tax, gross, carrying amount, currency, dates, status, reversal link | Unique leg per source and target role within an operation. Reject overlapping consumption under any operation ID. Distinguish commitments, goods, possession, service, billing, cost, credit, settlement and refund. Reversals link exact originals. |
| Decision and reservation | decision kind, scope, source, party, target stage, requested and maximum amounts, evidence version, exposure snapshot, policy, approver, issued time, expiry, consumption and cancellation | No self-approval where prohibited. A preview is nonbinding. Reservation expiry releases only a valid unused claim. A post-reply timeout cannot release a committed decision. |
| Quote and award | demand share, RFQ revision, invite, supplier, offer revision, pack, minimum, validity, comparison date and rate, comparable cost, rank, decision reason, award share, order link | No vendor can read a competing offer. Freeze an award plan before commit. Multiple winners cannot exceed either total demand or supplier capacity. |
| Receiving and matching | original receipt or approved service certificate, accepted and eligible quantity or amount, original value, match lines, cumulative relief, variance components, provisional balance, tolerance decision, unresolved remainder | Posting a bill never invents receipt evidence. Preserve matched, disputed, credited and reversed amounts. Link consumed units even when the commercial invoice aggregates lines. |
| External bill registry | issuer company, canonical supplier identity, approved reference namespace, document family, normalised number, original reference, economic fingerprint, channel, first result, replacement root | A company-authorised reference series may include fiscal period only if the issuer genuinely reuses numbers that way. Never use import job, payment amount or arrival date to turn a duplicate into a new liability. |
| Service occurrence | contract, component, service interval start inclusive and end exclusive, version, evidence, occurrence ID, draft, posting, next period, correction | Prevent overlapping economic periods for the same component, including after a plan revision. A recurring draft and its official submit share one occurrence. |
| Official result | command identity and digest, aggregate version, event IDs, number, links, direct voucher, source allocations, updated open items, inventory links, audit, response and outbox | Commit all local effects together. A local projection is a rebuildable view. An authorised retry returns the saved result even when a later operation has changed the remaining capacity. |

Use exact decimals at the boundary, with strings on a versioned wire format and decimal or scaled-integer calculations inside. Validate finite range, unit precision, currency scale, sign, rate direction and rounding policy before mutation. Store effective business date and recorded timestamp separately. Preserve prior issue-time snapshots, current adjusted views and a recorded cutoff. Lock time and expiry use the server clock. Examples in this pack use two currency decimals and half-up rounding only as fixture settings.

## 2. Typed action examples

Use authenticated scope and server-resolved actor. The example requests two shares of the same invoice row. Eligibility, price, approval, taxes, carrying values, posting roles and remaining quantities are recalculated by the server.

~~~json
{
  "action": "MatchSupplierInvoice",
  "operation_id": "match-116",
  "company": "A",
  "book": "A-MAIN",
  "document": "PI-DRAFT-9",
  "expected_revision": 4,
  "posting_date": "2027-01-21",
  "policy_revision": "A-26",
  "supplier": "V-14",
  "reference": "  INV-009  ",
  "currency": "EUR",
  "preview_id": "PV-72",
  "lines": [
    {
      "line": "B1",
      "item": "ITEM-7",
      "unit": "each",
      "quantity": "7",
      "unit_price": "11.00",
      "matches": [
        {"schedule": "PO1-A", "receipt_line": "R1-A", "expected_version": 2, "quantity": "5"},
        {"schedule": "PO1-B", "receipt_line": "R2-B", "expected_version": 1, "quantity": "2"}
      ]
    }
  ]
}
~~~

SP42 assumes approved cost differences, no taxes and no intervening issue. The order and receipt evidence is six at 10 and four at 12. The response must include these independently inspectable effects, in addition to the real assigned identifiers.

~~~json
{
  "operation_id": "match-116",
  "outcome": "posted",
  "currency": "EUR",
  "shares": [
    {"source": "R1-A", "grni_debit": "50.00", "cost_delta": "5.00", "open_qty": "1", "open_grni": "10.00"},
    {"source": "R2-B", "grni_debit": "24.00", "cost_delta": "-2.00", "open_qty": "2", "open_grni": "24.00"}
  ],
  "inventory_value_delta": "3.00",
  "inventory_quantity_delta": "0",
  "payable_credit": "77.00",
  "open_grni": "34.00"
}
~~~

The example shows the net posting. Keep the +5 and −2 as separate source decisions. Either may require approval even when the sum falls within a header tolerance. A reversal restores only the approved affected shares and values. If an issue, settlement, close or later adjustment depends on the result, stop with the dependency or use the approved linked correction procedure.

~~~json
{
  "action": "ConvertAcceptedQuote",
  "operation_id": "convert-52",
  "company": "A",
  "book": "A-MAIN",
  "quote": "Q-21",
  "issued_revision": 3,
  "acceptance": "DEC-17",
  "expected_version": 6,
  "shares": [{"quote_line": "A", "schedule": "A-1", "quantity": "4", "unit": "each"}]
}
~~~

For SP08 the offer covered ten, six accepted. Return one linked order for four, two still accepted and unconverted, and four awaiting a decision. A new draft may reserve capacity under a time-limited claim. Confirmation converts that claim once. A discarded draft releases it, while an authorised repeat of a committed request reuses the saved result. Ownership, approval and exposure are rechecked on confirmation. No stock or money arises from the quotation itself.

<a id="commands"></a>

## 3. Decision points and atomic effects

| Command family | Re-read under lock | Result and reversal |
| --- | --- | --- |
| Qualify and prepare handover | Original enquiry and identity, current owner and purpose, approved scoped party decision, opportunity and stable handover ID | Keep one timeline. Retain a prospect without credit or atomically link an approved account and one requested draft. Qualification and acceptance do not imply a binding win. No financial or stock effect. |
| Publish terms | Effective scope, intersecting versions, date ranges, approval, eligibility and exchange basis | Atomically activate the complete validated set. Supersede by version. Restore history by reference, never by editing a used price. |
| Issue or decide quote | Current approval and issued digest, party, validity, requested shares, mutually exclusive alternatives, remaining response capacity | Store one outcome per accepted or refused portion. Reissue open scope only. Reject incompatible previous decisions and stale portal links. |
| Confirm or amend order | Demand source, customer or supplier role, grant, terms, approval threshold, contract cap, credit position, supply promise, released work, schedule | Consume a permitted agreement and reserve only the approved amount. Changes create a successor. Release affected, unfulfilled capacity once. Keep committed history and dependent alerts. |
| Release and deliver | Source shares, reservations, title, inspection, route assignment, credit stage, selected posting profile | Allocate a single issue owner. Link invoice and dispatch to that owner. Handle short work, refusal, cancellation and reallocation explicitly. |
| Bill or early bill | Source capacity across all routes, issuer group key, price and charge snapshot, credit, period, tax point, number and owner | Create one settlement target per document with due instalments. Relieve exact goods or service shares. Provisional early postings remain visible until delivery. Never issue or recognise cost twice. |
| Return, credit or refund | Original source quantity, tax, exact cost including adjustments, credit and return caps, disposition, unconsumed funds and prior settlements | Separate authorised movement, correction, application, payout and their reversals. Support price-only corrections. Do not reuse the original sale for a duplicate refund. |
| Earn or settle rebate | Effective owner, agreement and group revision, eligible shares, exclusions, corrections, claims, prior manual credits, reserved and consumed amounts | Record the delta only. Accrue once. Apply any matched prior credit before a new credit or AP action. Pause balance disposal until the approved execution plan is complete. |
| Approve request or award | Approved demand, active sourcing revision, supplier qualification, eligible offers, unit conversion, expiry, approval band, prior awards and budget | Reserve awards all-or-nothing. Create one order per compatible group with an origin link. On partial external failure retain the frozen plan and resume only outstanding actions. |
| Accept receipt or service | PO schedule, received and rejected balance, ownership, lot and position, tolerance or certification value, evidence and receiver | Recognise accepted shares only under the selected title policy. Preserve supplier custody. Reverse with exact source and current downstream constraints. |
| Register or match bill | Supplier identity registry, purchase price, certificate, receipt and provisional shares, discounts, charges, FX, tax, hold, prior match and period | Atomically post AP and exact relief, alternative expense or provisional amount. Keep the unpaid dispute visible without a second liability. |
| Approve payment or release hold | Open due shares, latest payee approval, disputes, reservations, expiry and provider status | Commit reservation and instruction identity before calling provider. Process acknowledged bank effect once. An unknown result is reconciled before resubmission. |
| Coordinate counterpart | Paired actors, member policies, previous counterpart, title, correlation, pending steps | Local commits only. Use durable acknowledgments, no circular creation, linked compensating decisions and explicit group exceptions. |

## 4. Invariants and decision tables

**Quantity.** Work in the confirmed base unit. Keep optional overage as its own approved addition. For a positive order line without replacements, confirmed plus approved additions equals gross fulfilled plus short-closed plus open. A reservation is a subset of open. A return does not silently reopen supply. Create a linked replacement authorisation where required. Track negative order legs separately instead of netting signed tasks before fulfilment.

**Billing.** For each source slice track goods-only, billed-only, both and neither. A direct combined posting fills both exactly once. For six delivered and four matched against an order of ten, the partition is 2, 0, 4 and 4. The open-to-bill quantity is six but only two are currently billable under a delivery-first policy. An early invoice on two otherwise unfulfilled units creates two billed-only and leaves two neither. Keep credits distinct from capacity restoration. Converted drafts must count all effective links regardless of route.

**Amounts.** Derive tax and discounts from frozen terms. Carry original and base amounts and explicit residuals. Use an approved fixed-discount allocation over eligible shares, with the final cent assigned to the final stable ID in the test. For a priced receipt with quantity Q, accrual A, previously matched q and new d, relief equals round(A × (q+d) / Q) minus round(A × q / Q) at the stored scale. Relief plus residual must equal original. Reversals unwind booked amounts exactly. To undo a non-final match, retain interval attribution, reopen its exact slice or unwind dependents first. Do not re-spread already issued cents.

**Credit.** Derive local and authorised group terms independently. Combine one open commitment, delivered-unbilled or customer balance contribution per share. Use the higher effective stage reached, with separately identified credits under the selected policy. For partially billed shares, replace only the matched value. A changed price contributes the incremental difference. A decision never suppresses unrelated holds. Reassess exposure changes while holding the relevant local and group locks.

**Tolerances.** Evaluate effective role and policy by company, supplier, item or category and contract. Publish a single precedence and conflict rule. Missing mandatory data blocks. Null means no configured threshold at that level. Zero means no permitted deviation. Apply quantity, price, freight, tax and rounding tests separately. The example uses the smaller active absolute and percentage cap, inclusive equality, with adverse and favourable directions separate. If the percentage denominator is zero, require an approved absolute rule or hold. Compare cumulative actual to cumulatively authorised evidence. Do not multiply a per-order allowance by the number of bills.

**Supplier identity.** Preserve original text and use the issuer-specific approved canonical rule. For this test use trimmed, case-insensitive text with interior punctuation and leading zeroes preserved. A source number reused under a different supplier is an independent identity. Reuse under one supplier with different economics is a review conflict. Missing identity goes to review unless an approved alternative exists. Retain the identity after cancellation. A correction requires a linked replacement grant, never a new file name. Import row, attachment digest and capture job have additional deduplication keys, not separate payable namespaces.

**Performance.** Freeze eligible schedule set, accepted baseline, due date, time zone, exclusion rules, periods and weight version. On-time-in-full counts complete accepted schedules on or before due. Quality is accepted units over assessed units. Invoice accuracy uses first-pass correct bills over assessed bills. Count a reopened document once per original. An authorised period amendment generates a new report version. For a key metric without observations, show unavailable and a reason. Do not automatically disqualify or improve the supplier.

## 5. Concurrency, recovery and UI feedback

1. Authorise the caller, company and target resources. Recognise an already committed operation only under current permission. Match scope, command and canonical digest. Return the prior result before stale-version tests for an exact retry. A digest conflict never changes the original.
2. Run the existing authority transaction with stable ordering for registry, party exposure, capacity, receipt, stock, posting and sequence records. Protect absent rows with unique business keys or guard records. Recheck all dependent versions and predicate totals. A race for a new key must not be resolved by a preceding read alone.
3. Re-evaluate the authoritative preview. Distinguish an invalid request from a pending exception. Do not allocate an official number, consume an approval, mutate inventory or silently create financial effects on denial. A controlled hold may commit only its own review record.
4. Commit related local effects, evidence and outgoing event together. Retry a rolled-back serialization conflict with bounded attempts and the same operation ID. Handle unknown external response by querying the durable request status and provider reference. Resuming must never replay successful children.
5. Native forms keep the original draft and selection. Return a reason code, field or source share, authorised remaining capacity, current revision, action and original result link if permitted. An offline device may queue an intent but cannot assert final credit, receipt or invoice acceptance. Preserve the existing separately protected offline till contract.

| Illustrative reason | Expected action |
| --- | --- |
| STALE_REVISION / TERMS_CHANGED | Display differences and request a new preview or approval. |
| CAPACITY_EXCEEDED / CLAIM_CONFLICT | Show consumed and available shares within scope. Re-select or resolve the other claim. |
| CREDIT_HELD / APPROVAL_STALE | Route to the permitted reviewer for this exact step. No other release is implied. |
| BILL_DUPLICATE / REFERENCE_CONFLICT | Open the existing payable if authorised or request a reviewed replacement. |
| UNACCEPTED_SERVICE / OUTSIDE_TOLERANCE | Send to receiving, buyer or amount approver with separate reasons and payment hold. |
| PERIOD_CLOSED / COUNTERPART_PENDING | Preserve local effects and route to authorised resolution. No silent redating. |
| RESPONSE_UNKNOWN | Recover status using the original operation and external identity before sending again. |

## 6. Cutover and operational proof

Choose opening-only or full-history authority by source stream and documented cutoff. Import immutable external keys before editable business numbers. Map opening supplier identity, unfulfilled schedules, holds, partial receipt and provisional layers, invoice allocations, acceptance certificates, credit notes, rebate ownership, issued evidence and pending outputs. Distinguish unavailable prior detail from an empty balance. A correction referring to absent history needs an approved continuation basis.

On isolated copies, replay overlapping chunks, change one row under a known key, interrupt reindexing, restore before a delivery reply and repeat on a replacement device. Compare source counts, share balances, value, journal, tax, group exposure, customer and supplier statements and exceptions. Every rejected row has a stable error and a resumption point. Record gross counts before any net comparison.

Use the five already-assigned streams. No client-specific constants belong in core. Run local deterministic, PostgreSQL race, native, upgrade and recovery tests relevant to the change before the planned milestone qualification. This supplement introduces no CI configuration or project milestone.

## 7. Required decisions before build

These are the qualification defaults where the existing design allows more than one implementation. Confirm business policy in M3-T04. A company can choose a supported alternative only with its own examples, permissions and reversal tests.

| Decision | Required default and boundary test |
| --- | --- |
| Customer quote visibility | Enumerate Draft, Pending approval, Approved, Issued, Partially accepted, Decided, Expired, Withdrawn and Superseded independently of generic draft/save status. The portal lists only released snapshots granted to that party. Support viewing historically decided output separately from actions. Check valid-through on both display and command. A prior acceptance and later conversion are separate recorded events. |
| Price precedence | Resolve eligible, approved exact agreement before local party, local party group, participating shared terms, then default list in this example. Within each scope apply item before variant group or item group, then explicit priority and best valid quantity break. Never use fetch order to break economic ties. Record nonmatching reasons. Missing rate, reversed unit factor or scope ambiguity must stop commitment. |
| Promotions | Declare benefit type, threshold base, excluded items, quota, priority and stacking group. In an exclusive group choose the published priority or hold a tie. Identify earned goods through separate zero-price lines, with inventory cost and policy tax treatment. A partially reversed qualifying sale re-evaluates the earned difference using original terms. Record any gift return or clawback separately. |
| Quote and order fulfilment | Every reassignment or conversion requests source quantities, including from imported and generated documents. Use a compare-and-set aggregate version and capacity reservation. If the order has no exact historical link, route it to mapping review instead of assigning the first remaining SKU. Do not silently restore a confirmed promise when goods or money are reversed. |
| Proposal grouping | Partition by local issuer, bill-to party, payer, currency and rate basis, pricing and tax commitment, due terms, layout and required customer reference. A governed override creates a new revision. Never override issuer or unauthorised party. Recalculate grouped tax at the approved rounding level and persist any residual. |
| Approval ladder | Evaluate both transaction change and resulting total in the approved comparison currency, including linked splits inside the decision window. Required approvals are cumulative by policy. Record delegated scope and validity, deny self-approval where required and expire unused decisions. An edit affecting obligations invalidates all dependent decisions. |
| Purchase requests and RFQs | A requisition can pass through draft, submitted, approved, partly sourced and closed or rejected. Supplier invites can be sent, withdrawn, superseded or closed. A valid offer must point to an eligible invitation revision, valid supplier and complete unit, rate, quantity and deadline facts. Record buyer-visible late and noncompliant offers separately. |
| Supplier bid calculation | Calculate extended price in quote units after approved discounts using actual release quantity. Include release charges, freight, non-recoverable costs and authorised handling once. Convert using the recorded rate direction at comparison date. Exclude recoverable tax from rank and include it in cash due. Rank feasible offers separately from unconstrained quotes. An irrevocable tie requires a recorded buyer decision. |
| Supplier order states | Draft, approved, sent, partly acknowledged, acknowledged and closed describe the commitment only. Keep independent receipt, inspection, match and payment progress. A late counteroffer creates a proposed amendment. A rejected supplier schedule releases or reassigns only the open commitment after a buyer decision. |
| Invoice matching policy | Three-way goods matching is the default for linked goods. Use approved PO, eligible receipt and bill. Services require PO or authorised direct request, acceptance and bill. Permit a named two-way non-stock profile with evidence and spend approval. Direct bills require an explicit account, category, budget treatment and authority. An early bill is a separate provisional policy. |
| Supplier and customer statements | Show as-issued versus latest adjustments separately. Derive open balances from signed targets and eligible allocations with both effective and recorded cutoffs. Do not use current outstanding for a historical report. Show unapplied amounts and disputes separately. Age each instalment from its chosen due date. Recheck balances before reminders or collection. |
| Sales attribution | Freeze responsible parties, territories, split weights and recognition trigger. Require a 100% allocation or an explicit unassigned residual. A return or credit negates the original eligible share, even if a salesperson moved. Keep commission recognition, approved payout and bank payment separate. Send only an explicitly approved employee share to F27. |
| Contribution | State whether the basis is issued, restated, adjusted-at-close or migrated legacy cost. Show invoice discounts, later credits, return cost, rebate earned, commission, freight and any unassigned cost separately. When comparing imported contribution, label original cost evidence and isolate it from the official Atlas book. Never subtract an allowance twice. |

<a id="races"></a>

## 8. Required concurrency and recovery demonstrations

Use disposable books on the pinned server. Capture both requests, their business keys, revisions, sequence state, authoritative result and resulting quantities. For concurrency tests, start two real sessions at a reproducible barrier.

| Race or interruption | First outcome | Competing or recovery outcome |
| --- | --- | --- |
| SP07 · Two decisions on the same issued offer | One accepted or refused decision is committed. | An identical retry sees the same decision. A contradictory decision conflicts and leaves the original audit intact. The UI refreshes to the same status on both devices. |
| SP16 / SP22 · Delivery and order paths bill the same three units | One invoice consumes the three units from the canonical share. | A different operation using the alternative source screen cannot consume them again. A new draft displays the remaining unbilled delivery only. |
| SP18 · Group credit with 50 of headroom | One of two simultaneous orders for 40 consumes 40. | The other receives a hold. Replacing the order contribution at dispatch and billing cannot consume another 40. |
| SP24 · Restart after the service draft exists | One invoice draft points to the exact service interval. | A second worker resumes that draft or recovers the official result. The following interval remains independently eligible. |
| SP27 / SP29 · Competing credit uses | Reserve a 20 refund out of 30, or commit a matched rebate settlement. | The simultaneous 20 allocation or second rebate route fails. No second cash movement. The unused customer credit remains ten. |
| SP35 · Two buyers split the same request | One award reserves the remaining 40. | The other buyer sees no remaining capacity. Cancelling an unsent order explicitly reopens authorised demand only. |
| SP40 · Supplier import and manual save | One official payable and one supplier reference identity. | Matching content recovers the existing result where authorised. A material difference goes to a protected exception. Two file formats confer no extra capacity. |
| SP50 · Grant revoked or period locked during preview | If the grant or period check fails at commit there is no posting, reservation consumption or official number. | After a proper new review the authorised command can proceed. Revocation after commit restricts subsequent access without erasing history. |
| SP52–SP53 · Cutover, restore or upgrade mid-process | Preserve the last committed source offsets, unresolved decisions and outgoing events. | Reconcile restored state against later external acknowledgments before resuming the queue. Show any unconfirmed externally visible result as requiring reconciliation. |

## 9. Minimum operator-facing enquiries

- **Sales backlog.** Filter by requested, promised and current delivery dates. Show original quantity, approved changes, held, committed, released, issued, delivered, returned, invoiced, credited and pending. Drill to the responsible route, customer decision or supply shortage.
- **Procurement.** Report authorised but uninvited demand, missing responses, unawarded shares, open supplier acknowledgments, order balance, expected receipts, rejected custody, unreceived replacements and paid-before-receipt amounts. Preserve who must act next.
- **Matching.** Separate GRNI, received stock, accepted services, ineligible inspection, invoiced-before-goods, unmatched charges, price differences and blocked cash. Show original and outstanding amounts by supplier, age, purchase order and receipt share.
- **Sales and purchase registers.** Include explicit non-item, service, direct, zero, free-text, charge and corrective rows. Allow a signed amount to drill to the original document, direct voucher, inventory, tax, settling instrument and linked correction. Show zero separately from denied, unavailable or pending.
- **Reproduction.** Every report records legal entity, book, currency, conversion basis, scope, effective cutoff, recorded cutoff and policy version. Header totals must equal the sum of unique economic shares even where a split joins several orders, deliveries, claims or receipts.

## 10. Native Atlas Studio and role separation

Use the [current Studio contract](../ATLAS_STUDIO.md#acceptance) and its existing M3 and M4 acceptance cases. SP54 adds trading evidence within that scope.

| Context | Evidence to collect |
| --- | --- |
| Developer or configurator | Open the authorised invoice draft from Customise this form. Select a writable overlay. Add credit review metadata, an approval reference, a Rust rule and its Flutter panel. Open the source, run local checks, review conflicts, return to the original draft with edits and focus intact. |
| Sales user | Show the working credit panel with no designer controls. Prove ordinary handling at 100.00 and a valid approved review above the threshold. Reject 100.01 with no approval, wrong book, changed amount or revoked authority in Flutter and via the Team command. After approval, observe one invoice, one posting and the expected receivable. |
| Purchasing user | Resolve the same permitted supplier in preview and import. Hide unrelated books and packages. Preview receipt, return and credit states without consuming reference identity, stock, approval, funds or an official number. |
| Warehouse user | Under the separate inspection overlay, refuse an invalid or unapproved lot without consuming reserved units. Issue two of five at four, verify three worth twelve and reverse once to five worth twenty. |
| Rebate reviewer | Preview a commercial condition without writing a claim, accrual, approval, settlement or customer communication. Compare historical terms, the unchanged core calculation and the separate installed application. |
| Operations and release | STU01–STU11 and XF01–XF11 at T35. STU12, XF12 and SW46 at T36 with two real users on two devices. STU13 before pilot entry, STU14 in the existing month-end pilot and STU15 after affected changes. Preserve independent vanilla, isolated tenants, signed application inventory and full recovery checks. |
