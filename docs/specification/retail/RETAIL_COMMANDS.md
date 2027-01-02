# Atlas Team · Retail technical contract

**2 January 2027 · Specification 1.18 and screen edition 1.16**  
Mandatory design and test basis for the standard profile. No deployed interface or milestone approval is implied. Read with [the retail contract](../CORE_POS_AND_RETAIL.md), [RT01–60](RETAIL_ACCEPTANCE.csv), [RV01–32](RETAIL_POSTING.csv) and [the issues](RETAIL_WORKSTREAMS.csv).

<a id="scope"></a>

## 1. Decisions and ownership

Preserve Team first, native Flutter and the Rust and PostgreSQL host. Keep one product codebase per edition. Use company settings for activation, mappings, risks, currency and tax. M3 requires the complete standard profile. Keep general posting online. Only the existing governed POS exception can issue eligible receipts disconnected. An offline draft or a queued payment instruction grants no general posting authority.

- Extend F21, BP09 and G17 to require the standard profile. Extend F03, F05, F06, F09–11, F13–15, F23–26 and F28 with the controls below. Use A08, A10, A15, A27–31, A33–38, A40 and A43. Extend FC32 and Q18. Retain O11, O12, REP26 and P3 and the existing qualified price publication workflow.
- Two unrelated synthetic profiles, a linked three-company case, a clean book and inactive trading must work on one recorded pair. A retailer can disable selected channels and payment methods. Shutdown blocks new work only after safe disposition of held work, external attempts, issued receipts, value balances and unresolved shifts. Keep returns and lawful history access available under a controlled wind-down.
- Separate a company, store, till, drawer, register session, operator, device, series and payment terminal. A store is an operating unit with time zone, cutoff and inventory assignments. It need not own a financial book. Use one legal issuer on a receipt. A deliberately enabled alternative company requires a new context and its own receipt. A store transfer inside one book can be a custody change. A different legal owner requires authorised linked commercial and accounting events.
- Use company-scoped permission rules everywhere. Retail permissions include quote, issue, no-sale drawer open, void, markdown, override limit, approve refund, see margin, receive return, transfer cash, blind count, approve variance, reconcile, close, reopen, print copy and manage enrolment. Validate store, shift, record, field, role and threshold together. Require independent approval for exceptions. Never trust a client-supplied role. Preserve actor and device separately.

<a id="records"></a>

## 2. Logical records and constraints

Logical names below describe behaviour. Reuse an existing record when it can meet the constraints. Scope foreign references by tenant and company, and financial effects by book. Use opaque IDs for events and rows, separate from display numbers. Persist original occurrence, effective business date, accounting date, recorded UTC and local offset. Version configurations, documents and approvals. Use decimal quantities, rates and amounts with declared precision. Do not use binary floating point for authoritative money. Keep transaction and base values with the rate and rounding rule.

| Record | Minimum data | Invariant |
| --- | --- | --- |
| Store, channel and register assignment | Issuer, operating unit, location, floor and returns positions, calendar and cutoff, terminal and merchant, currency, profile revision, device, effective interval | Resolve exactly one permitted active assignment. Neither first-list order nor a client-supplied account settles ownership. |
| Series grant | Issuer, series, generation, device, authorised counter interval, next counter, expiry, upper value, age, receipt count and risk policy | No overlapping valid intervals. Never reuse an issued number. Record unused, unknown, voided and retired positions. A replacement has a new valid range. |
| Drawer and shift | Custodian, permitted cashiers, store, operational date, opening balance by denomination and currency, count revision, status, sequence watermark | At most one active custody assignment per drawer. Lock handover, expected float and shift membership. Multiple operators require attributable subcounts. |
| Assortment and price publication | Variant, scan aliases, unit and pack factor, admissible locations, validity, price list, tax mode, offers, shelf revision, local acknowledgement | Reject ambiguous effective mappings, missing policy and inconsistent price changes. Keep historical resolution. |
| Basket and quote | Session, operator, customer where agreed, revision, line IDs, quote expiry, pricing inputs, rate and tax snapshots, promotions, totals, override and approvals | One accepted quote revision. Change of an economic input invalidates affected approvals and funding. Parked work has an exclusive recoverable claim. |
| Receipt and line | Receipt ID, operation, series, counter, signature or integrity evidence under the approved mechanism, original quote, items, quantity, UOM, owner, tracking, discount, tax and net | Unique issued identity per company and series generation. Immutable after issue. Preserve reference to prior sale or order at line and quantity level. |
| Method and payment attempt | Method, account mapping, amount requested, presented, change, accepted, status, processor, merchant, terminal, safe provider reference, capture and reversal links | Separate attempt IDs from receipt IDs. One provider economic effect per scoped external identity. No credentials in event, print, analytics or logs. |
| Stock and return allocation | Source line, exact position, book and layer IDs, quantity, cost, remaining eligible quantity, return classification, financial and refund share | Consume each share at most once. Control goods, price, tax, inventory and money separately. A credit does not imply a physical receipt. |
| Stored-value and incentive journals | Issuer, programme, masked instrument ID, unit or currency, funding, grant, reservation, application, expiry, transfer, reversal and source event | Available equals opening plus valid grants and restores less redeemed, expired and active reservations. Lock original and replacement instruments together. |
| Cash movement and deposit | Source and receiving custodian, drawer, safe, sealed bag, amount, counterparty, reason, authorisation, transfer and bank references | An amount is in one custody state. One acceptance or dispute per bag share. A collection for another channel retains its original source. |
| Shift manifest and approval | Cutoff, included receipts and issuer ranges, exceptions, raw and retained methods, expected and actual counts, discrepancy owner, decision and correction chain | One current final version per shift. A correction supersedes the earlier issue with traceable differences. No rewriting the original. |
| Statement coverage and clearing | Source system, merchant, batch, external record and revision, per-effect ownership, gross, returns, fees, payout, chargebacks and unallocated differences | Unique by originating economic share and effect across all feeds. Multiple feeds may provide evidence. Only one owner can post the effect. |
| Operation receipt and dispatch | Scope, request key, canonical content identity, revisions, final IDs, result, audit, attempts, acknowledgements and recovery state | Same authorised intent returns same result. Changed content is an exception. External delivery has a separate durable identity. |

Index register lookups by allowed outlet, effective code and unit. Index receipt drill-through by company, number, original line, customer where authorised, shift, external reference and event time. Index pending work by device, status and retry time. Keep a unique active claim on each park, drawer and original source allocation. Support partial amounts with a locked remaining balance or exact non-overlapping unit shares.

<a id="lifecycle"></a>

## 3. Lifecycle and authority

| Area | State path | Exceptional transition |
| --- | --- | --- |
| Assignment | Proposed → approved → active → suspended or retired | Block new issues when outside grant. Preserve previously issued evidence and route late work for authorised recovery. |
| Drawer | Closed → counted → open → sealed → reconciled → approved and closed | Outstanding range or difference goes to review. A new approved correction references the final version. A separate authorised drawer or shift may trade. |
| Basket | Editing ↔ parked → quoted → accepted → funding → issued | Cancel unissued work with reason and release of temporary claims. Reconcile any captured money first. A posted receipt cannot become an editable basket. |
| Money | Proposed → requested → authorised → captured → settled | Support declines, abandoned authorisations, unknown, reversal, partial refund and dispute. Unknown waits for status by original reference. |
| Receipt | Prepared → locally issued where permitted → awaiting confirmation → officially recorded | A refused issued event goes to a durable reconciliation queue. Preserve goods, tender and customer receipt identity. Unissued drafts remain reversible. |
| Output | Pending → sent → acknowledged | Unknown printer result requires operator review. Issue only recorded copies after uncertain delivery. Reprinting creates no financial operation. |
| Return | Requested → approved → reserved → physically accepted where due → credit recognised → paid or credited | Receipt of goods, tax correction and refund have separate statuses and can occur on different dates. Preserve unsettled liability. |
| Stored value | Authorised → funded → partly spent → exhausted | Suspend, replace, refund, expire or reverse through linked entries. Never silently revive used value. |

The financial host decides final ledgers. In the approved offline lane the till records the issued facts atomically in durable local storage and maintains provisional views. On acknowledgement replace or link those projections by stable event identity. Never sum provisional and official output for one event. Reports must label both sets explicitly.

<a id="commands"></a>

## 4. Operations and transaction boundaries

Each request carries authenticated tenant, company, store, device, active actor, grant, operational date, session, operation identity, expected revision, affected source references and permitted policy revision. Derive authorisation from active credentials and binding. A new transport attempt must retain the original economic identity. Require a reason and authorised supervisor decision for out-of-policy operations. Return actual versions, remaining balances and next action.

| Logical command | Required decision and result |
| --- | --- |
| BindRegister / AllocateSeries | Validate device, cashier eligibility, distinct register and exclusive range. Resolve the outlet inventory, price, tax, method, account and time policies. Return a bounded offline authorisation or deny. |
| OpenShift / TransferCustody | Lock the drawer, verify last close or approved handover and valid count, then persist custody and shift. Journal only an actual transfer. |
| PublishAssortment / PublishPrices | Validate non-overlap, tax mode, allowed substitutions, offer scope and label change. Stage a complete revision. Switch atomically and retain prior issued terms. Report acknowledgements per register. |
| QuoteBasket / DecideOverride | Resolve SKU, policy, source right, quantity and availability. Price, allocate discounts and tax, calculate tender basis and margin visibility. Return revision, line breakdown, expiry and reason codes. |
| ParkBasket / ClaimBasket | Store all sale-scoped fields. Claim by expected revision and lease. Persist successful restore before consuming the prior slip. Refuse silent merge or mismatched context. |
| StartTender / ResolveAttempt | Reserve the unpaid amount and store provider intent before external I/O. Use the same external reference for status lookup. Apply one capture or explicitly release/reverse before retry. |
| IssueReceipt / ConfirmReceipt | Recheck eligibility, quote, cash change, funding, source ownership, shift, numbering, approval and remaining rights. Commit authoritative sale, tender, stock, tax, exact cost, relevant obligations, audit, receipt and durable dispatch. Keep issued exception facts even where automatic posting fails. |
| RequestReturn / DecideReturn / CommitExchange | Lock original lines, payments and eligibility. Cap quantity, taxable entitlement and funds separately. Resolve disposition. Create a new current return and optional replacement with explicit net amount. Preserve any open refund. |
| ReserveValue / ApplyValue / RestoreValue | Check owner, expiry and balance under lock. Consume correlation once, release unused entitlement on void and trace liability. Link replaced credentials and retained residual. |
| TransferCash / ReceiveBag / RecordCount | Record both ends through distinct custody events, denominations, blind count, disputed or missing amounts and evidence. Reject duplicates, currency mismatch and invalid signs. |
| PreviewClose / SealShift / ApproveClose | Freeze new issues for that revision. Reconcile ranges, events, tenders, authorities, receipts and custody. Return missing work or one immutable final Z with its approved variance. Never post sale totals at close. |
| CorrectClose / MatchStatement / SettleClearing | Require approval, permitted period, prior revision and balances. Post only correction, unmatched valid provider effects or previously unowned statement effects. Keep original totals. |
| PrintReceipt / QueryStatus / ReconcileException | Check original output identity, current access and delivery status. Return printable fixed evidence or labelled copy. Resolve to original receipt, unresolved obligation or documented alternative. |
| StageRetailPackage / ReconcilePackage / ResumePackage | Keep import provenance, version, controls, dependencies and stable keys. Record rejected records and restart checkpoint. Historical execution cannot call live terminals or send receipts. |

### Atomic commit and replay

1. Authorise current access before returning an existing result. Check tenant, company, command key, event and canonical economic content. Replay the original result for the same intent even if its quote has since expired. A different command attempting the same source must still respect the source uniqueness constraint.
2. Lock affected register, shift, basket, receipt, source, balance, tender, stock and financial records in stable order. Re-read all remaining quantities, state, versions and restrictions. For late issued work evaluate the recorded grant at occurrence separately from present-day authority to admit it.
3. Enforce one committed effect for each original share, effect type, book and owner. Persist official event, signed applications, voucher when due, receipt, audit and outgoing work together. Roll back incomplete local units. Do not strand provider captures by treating a rollback as proof that no money moved.
4. Call an external processor, printer or messaging service outside the database transaction. Persist intent first. After timeout, query the original outcome or route to manual resolution. Never infer exactly-once physical delivery from an acknowledgement lost in transit.
5. Every reclassification or correction preserves the original and a reasoned link. Separate attempts, final payment, tax and stock. Cross-company work has separately balanced legs, correlation and visible incomplete status until both agree.
### Illustrative data

The following is a synthetic subset inside the authenticated command envelope. No route, schema or permission is being advertised as available. Money is in EUR cents for this example. The cash leg is computed from what was presented and returned. Canonicalise lines and methods by durable ID. Include all economic inputs in the comparison. Exclude retry counters and transport timestamps.

~~~json
{
  "command": "ConfirmReceipt",
  "company": "CO-A",
  "store": "NORTH",
  "book": "PRIMARY",
  "device": "DEVICE-A",
  "actor": "CASHIER-1",
  "shift": "SHIFT-07",
  "businessDate": "2027-02-11",
  "occurred": "2027-02-11T13:12:06+01:00",
  "seriesGrant": "N1-G2",
  "sequence": 41,
  "receipt": "N1-2-000041",
  "intent": "sale-41",
  "quoteRevision": 5,
  "policyRevision": 7,
  "currency": "EUR",
  "items": [
    {"line": "L1", "sku": "SKU-01", "position": "FLOOR-1", "quantity": "2", "unit": "each", "unitGross": 1180, "net": 2000, "tax": 360, "gross": 2360}
  ],
  "tenders": [
    {"id": "p1", "method": "cash", "presented": 1000, "change": 140},
    {"id": "p2", "method": "card", "captured": 1500, "reference": "SIM-C1"}
  ]
}
~~~

Re-derive totals and source rights. A positive external payment requires the corresponding confirmed evidence under the declared policy. A separate bounded deferred-payment case must remain visibly at risk until resolved. Reject an unknown method instead of falling back to Cash. The host resolves accounts from current authorised historical configuration and returns the official ID, paired event IDs, settlement or exception state, receipt version and original intent ID.

| Outcome | Operator and recovery behaviour |
| --- | --- |
| Missing assignment or expired grant | Block new issues. Show affected outlet, missing prerequisite and approved recovery owner. Keep older issued evidence. |
| Changed price, basket or approval | Show old and new totals and reasons. Requote and obtain fresh agreement. Reconcile authorised money before changing the payable amount. |
| Payment outcome unknown | Lock that amount. Show safe attempt reference and status query. Permit completion or approved unwind only after resolution. |
| Same number with changed economics | Quarantine as a conflict. Never replace the original or silently treat it as a successful retry. |
| Already issued during outage | Preserve the receipt. Confirm valid work and expose any shortfall to inventory control. For other exceptions route to supervised reconciliation with a dated decision. |
| Locked period or actor revoked | Protect rights and prior periods. Send evidence through an authorised recovery route. Do not silently change the sale date or restore an expired permission. |
| Receipt set incomplete | Allow local custody count and provisional handover. Hold authoritative close pending evidence, discrepancy approval or an explicit loss procedure. |
| Unknown dispatch | Show whether the financial event committed. Check delivery status. Allow audited reprint or resend, never a repeated sale. |

<a id="calculations"></a>

## 5. Calculation rules

### Commercial rules

- Resolve sellable assortment by trading date, outlet, channel and variant. Use effective UOM to convert quantity once. Preserve scale basis, weight, tare, price unit and original barcode. Repeated scans can merge only equivalent units, tracking, prices, tax, offer and ownership. Retain the component scan trail. Block ambiguous mappings.
- Resolve active list, customer entitlement and approved promotion priorities. Define mutually exclusive groups, stack order, qualifying quantity, maximum redemptions, return clawback, funding source and residual-cent rule. Test both a store-funded markdown and a supplier claim. Customer Rebates have independent eligibility, settlement and accounting.
- Apply discounts at declared precision, then allocate fixed basket shares by eligible value. Assign spare cents by largest fractional remainder with a stable original-line tie break. Group tax by policy and rate, including exempt and zero-rated codes separately. Allocate any grouping difference once to original shares. Inclusive tax is gross × rate ÷ (1 + rate) when the rate is expressed as a fraction. Exclusive tax is taxable base × rate. Keep contribution, gratuity, returnable deposit, rounding and gift value separately classified.
- Requested total equals accepted gross plus authorised non-goods charges and cash rounding less already applied, separately evidenced rights. Gift redemption can be a tender. Do not deduct it as both a price reduction and tender. A net-zero exchange still retains both sale and return legs. Ordinary POS is fully funded. Any permitted sale on account uses an explicit linked credit decision and receivable rather than invented tender.
- For a positive cash and card sale require cash presented ≥ change ≥ 0 and approved card ≤ amount still due before card. Net cash plus confirmed non-cash plus valid stored value must equal the payable total after authorised allocations. Prohibit change for non-cash alone. Require a separate supported flow for any cashback product. A refund checks the remaining refundable amount by original capture, not just receipt net.
- Gross profit equals net merchandise sales less the cost of the issued goods net of returned costs, adjusted for relevant revenue allocation. Show card fees, cash differences, operating expense and sponsored funding separately. Attribute late landed cost and closing adjustments back to the original receipt share with both original and revised views.

### Cash custody and financial close

- Drawer expectation equals counted opening plus retained cash sales, cash top-ups and separately evidenced collections, less cash refunds, authorised payouts and accepted dispatch from that drawer. Count amounts in transit independently. One movement appears in one custody location at a time. Difference is actual minus expected. A negative result is a shortage.
- Card clearing closes from opening plus captured gross minus completed refunds, net payouts and withheld fees, adjusted for chargebacks, reversals, reserves, provider credits and separate bank debits. Reconcile provider batch and bank per merchant and currency. Investigate rather than plug residuals.
- Statement rows contain per-effect coverage for merchandise revenue, tax, physical stock, cost, cash, payment, commission and stored-value effects. A detailed posted event cannot also post via statement. External summary-only sources may post the approved residual components once if independently supported. Coverage with no reliable lineage is an exception.
- Require an issued range reconciliation including valid receipts, authorised gaps, pending acknowledgements and disputed identities. An X report is a read. A provisional seal stops new work for that shift. Final Z requires a complete, authorised manifest, reconciled money and assigned exceptions. Provider payout may legitimately be pending in a controlled clearing account. A payment with unknown customer outcome cannot be presented as a matched capture.
- At close, review financial cutoffs, return obligations, gift balances, points, unused rights, sponsor recoverability, commission, cash transit, card settlement and group balances. Apply only the policy agreed for that company and reporting framework. The numerical examples illustrate selected controls, with no universal assumption about tax, expiry or accounting treatment.

<a id="queries"></a>

## 6. Flutter screens, inquiries and hardware

| Entry | Controls and behaviour | Required evidence |
| --- | --- | --- |
| O11 register | Persistent issuer, store, till, operator, date, connectivity, drawer and pending count. Scan-first focus, keyboard and touch, accessible alerts, basket and customer display, permission-gated override, parked work recovery. | Compare displayed due before tender to final snapshot. Demonstrate rapid repeated scans, invalid codes, scales, item variations and no state transferred to the next customer. |
| O11 payment and return | Separate presented, returned, retained, charged, refunded, remaining and unknown amounts. Show linked original transaction, remaining quantities, transferable rights and disposition. | Decline, interrupted payment, partial refund, voucher combination, printer failure and exact recovery. |
| O12 shift | Opening, handover, X, movements, blind count, sealed range, pending items, provider settlement, variance, manager approval, Z and correction history. | Prevent revealing the expectation before blind count. Print a dated copy without repeating the financial event. |
| Store operations | S05, W01–W13, S04, A01 and A05 for publication, replenishment, store transfer, counts, collection, devices and external reconciliation. | Trace shelf revision to transaction, purchase receipt, stock position, serial or lot and supplier. |
| REP26 and F08 | Registered sales, returns, gross and net tax, units sold, promotions, transaction count, average basket, gross margin, tender waterfall, actual cash, variances, stock and clearing exceptions. | Define denominator and exclusions, cutoffs, refund-only days, voids, local currency and group translation. Link to C04, M03, F04, W11 and W12. Preserve issued reports and corrected views. |
| A02, A03 and A07 | Studio layouts, signed extensions, device health, incident queue and audit. | Honour the original configuration for historical receipts. Report support actions without exposing credentials. |

Server-side paging, stable sort and indexed lookups are required for growing catalogues and history. Use an authorised local catalogue snapshot for scan-time lookup. Do not fetch every invoice separately at close. Maintain a transactional movement projection reconciled against receipt-level facts. Check scanner, keyboard, receipt printer, drawer trigger, terminal, customer display and supported scale combinations on actual hardware. Exercise low storage, restart and uncertain completion. Measure cold and warm runs with recorded build, machine, network, peak basket size, worst shift, wait time and error count.

<a id="continuity"></a>

## 7. Data adoption, release and recovery

1. Preserve original issuer, series, counter, receipt, shift, line, tender and merchant identities, including legacy references and original tax and prices. Keep the older representation as evidence. Never reclassify all historical single-account postings as cash. Compare receipt detail with drawer, settlement and bank. Reconcile missing method, uncertain change and ambiguous return lineage via a supervised bridge with separate adjustments.
2. Stage portable source records with independently prepared controls by company, outlet, operational day, currency and method. Group parent, line, allocation, effect and reversal by stable external identity and revision. Keep restricted extraction and maps out of development. Use only synthetic examples for product checks.
3. Opening-only carries permitted balances plus outstanding claims and rights without reproducing old economic postings. Full history processes events in dependency order through a declared cutoff. No double opening or overlapping event detail. Restart at a reconciled checkpoint. Quarantine differing intent under an existing source. Prove the same next action on both bases.
4. For historical receipts without sufficient line evidence explicitly limit refunds or require controlled manual proof. Keep historical and ongoing posting capabilities separately described. Protect all post-cutoff writes in rollback. Block live processor, printing and communication side effects during rehearsal or historical replay.
5. Freeze independent expectations by 15 January 2027. Preserve the existing sale and opening demonstrations. Add the retail job to the 12 February week. Provide reconciliations, timings or named gaps on 25 February for 26 February assessment. Keep the 28 February review. Measure unique newly reconciled headers per elapsed hour and UI times separately. HI07 is an objective, not a measured result.
6. Reconcile outstanding numbers, methods, close status, positions, balances and next operation after upgrade, lost reply, backend restore and device replacement. Agree allowable time and data loss. For a required zero-loss window, demonstrate independent durable evidence before issuance or block the risk. An unsynchronised event on a destroyed sole copy cannot be reconstructed reliably by the host.
7. Require RT01–56 and RV01–32 in #37, and RT57 with independent approvals in #38 on the same pair. In M4 prove RT58 before pilot, RT59 for four actual weeks through month-end and RT60 on signed builds. Preserve four-week, three-company scope, existing P3 and disconnected exercises, two timed isolated rehearsals and all existing suites. Do not add a new CI workflow.

### Public design references

The report contains pinned repository links. Additional context for defining controls includes the [GS1 retail implementation guideline](https://ref.gs1.org/guidelines/2d-in-retail/1.2.0/), [PCI SSC FAQ 1319](https://www.pcisecuritystandards.org/faqs/1319/), a [provider example of deferred forwarding](https://docs.stripe.com/terminal/features/operate-offline/overview.md?reader-type=internet), [IAS 2](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/) and [AASB 15, particularly B20–27 and B39–47](https://standards.aasb.gov.au/aasb-15-dec-2022). These are context for independent synthetic scenarios. Confirm the applicable policy, current approved equipment and jurisdiction before making any local claim.
