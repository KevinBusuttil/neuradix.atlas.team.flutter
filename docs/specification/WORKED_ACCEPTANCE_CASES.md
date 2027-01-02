# Atlas Team · Worked acceptance cases

**Specification 1.22 · [Customer support, field service and maintenance](#service-run).** Qualify F22, J19 and REP36–38 with SV01–57 and SE01–24 in M3. SV58–60 prove live operation and release.

**Specification 1.21 · [CRM and customer follow-up](#crm-run).** Qualify F04, J02 and REP33–35 with Q11, CR01–57 and CE01–20 on the mandatory M3 candidate. Live operation follows in CR58–60.

**Specification 1.20 · [March payroll](#hr-run).** Qualify J18 with Q07–10, Q15–17 and [HP01–57](hr/HR_ACCEPTANCE.csv). Include all 32 posting decisions before M3 approval.

**Specification 1.19 · M3.** Use [REST and MCP together](#rest-mcp-run) with Q08–10 and Q16–17 on the same candidate. RM22–24 continue the evidence in M4.

**Specification 1.15.** Apply [IE01–IE04](INDEPENDENT_ENGINEERING.md#checks), [IP01–IP12](INVENTORY_PROFILES.md#acceptance) and [HI01–HI08](HISTORICAL_IMPORT.md#acceptance-and-evidence) with the existing Q cases. Use independently prepared expectations. Preserve all earlier acceptance requirements.

**1 January 2027 · Product specification 1.13 · Screen edition 1.11**

These cases refine [A01–A43](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#132-acceptance-catalogue) and the [screen contracts](USER_FUNCTIONAL_SPECIFICATION.md). Q identifiers name reusable scenarios. They add no tasks or milestones. Record results only in the [Team acceptance baseline](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md) and its owning issues.

**How to use these cases.** The rules about identity, conservation, authority, history and recovery apply to every supported path. Monetary examples use synthetic data, EUR and no tax unless specified. The stated policy is a test input. It cannot establish a customer's configuration or product acceptance. Run a separately approved expectation for each enabled variation. Record differences explicitly. All new tests below await execution.

[Scope](#q01) · [Navigation](#q02) · [Sales](#q03) · [Purchasing](#q04) · [Returns](#q05) · [Cost close](#q06) · [Vouchers](#q07) · [Commands](#q08) · [Decimals](#q09) · [Access](#q10) · [Commercial rules](#q11) · [Stock](#q12) · [Routes](#q13) · [Rebates](#q14) · [Reports](#q15) · [Imports](#q16) · [Operations](#q17) · [Pilot](#q18) · [Solo later](#q19)

**Sales and purchasing completeness is mandatory for M3.** Require the [60 trading checks by stage](trading/README.md) with their existing Q, A, FC, SW, STU and XF cases. Q03, Q04, Q05, Q11 and Q14 meet in [SP56](#trading-run). Prove the unextended business first. Retain the approved distribution profile, credit overlay and independent inspection application. The same candidate must pass the other mandatory gates.

**Stock evidence is mandatory for M3.** Follow the [procedure](stock/README.md) and [release decisions](CORE_STOCK_AND_WAREHOUSE.md#gates). Record the same candidate and independent inputs as Finance. Run Q03–Q06, Q08–Q10, Q12–Q13 and Q15–Q17 on the appropriate profiles, SW46 at the human decision and SW47–48 in M4. Keep SW49 conditional only for selected interfaces. Keep Q19 deferred.

**Studio acceptance.** [STU01–STU12](ATLAS_STUDIO.md#acceptance) extend Q01–Q03, Q08, Q10, Q12 and Q16–Q17 on the same pair as XF01–XF12. Use the actual design workflow to produce the credit and inspection examples. Keep preview separate from the authoritative transactions. Q18 includes STU13–STU15, the signed configuration, P1–P10, FC34 and SW47–SW48.

**Application checks for M3.** Run [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance) alongside Q01–Q03, Q08, Q10, Q12 and Q16–Q17 on the same pair. Include the two independently installed packages and a clean book. Reconcile both the denied and accepted paths. Q18 uses the signed application inventory and rechecks changes during M4.

**Required for M3.** Use [the finance checks](finance/FINANCE_ACCEPTANCE.csv) with Q01–Q18. Run the [worked month](#finance-month) alongside the individual cases. Keep Q19 deferred and all current qualification requirements.

<a id="q01"></a>

## Q01 · Decide what each retained feature does

**M3-T04, T29, T30 · A01–A03, A43 · Review pages 1–2**

For each enabled outcome record its source row or business requirement, edition and mode, primary screen or background process, fields and child records, validation, permissions, state changes, command or report, expected calculation and source links. Include a negative case, owner, evidence and any deferred variants with reasons. A list of screens is an index. The test must follow the actual operation.

The [screen mappings](screens/ERPNext16_Screen_Traceability.csv) identify 20 primary references, including Company and six consolidated reports. All 475 source identities retain their execution status. Multi-company operations, intercompany trade and group reporting are mandatory for Team. Run the [three-company cases](MULTI_COMPANY.md#examples) with an unrelated tenant and a fresh single-company book.

| ERPNext reference | Atlas owner and boundary | Required observation |
| --- | --- | --- |
| Company | A04 → A01 → C01 → C02 with F02 and A08 | Choose a group and two authorised companies. Verify role-specific switching and one-company regression. |
| Consolidated Trial Balance, Consolidated Financial Statement | F01/F02/F04/F06/F07 → F08 and C04 | Verify the matched, translated, adjusted and approved group statements in Q15. |
| Consolidated Accounts Receivable, Consolidated Accounts Receivable Summary | F08 → S08/M02 and C04 | Match ageing, settlements and internal balances to source. |
| Consolidated Accounts Payable, Consolidated Accounts Payable Summary | F08 → P05/M02 and C04 | Match vendor balances, linked internal charges and payments at cutoff. |
| Material Request | P02 purchase demand, W07 transfer/issue, O04 or O07 only when selected | A request creates no physical movement. Follow only the chosen route. Rejected demand releases the commitment. |
| Blanket Order | S05 agreement → S04 releases. P03 owns selected supplier releases independently of manufacturing | Q11 proves the consumed quantity and controls. |
| Price List, Item Price, Currency Exchange | S05 prices, F06 exchange rates | Show competing rules, currency and effective dates. A later rate or price change leaves issued documents reproducible. |
| Authorization Rule | A01 → C05 approval | Prove effective access on the client and server, including removal and reassignment. |
| Driver, Vehicle | D01 assigns resources, D02 scopes driver work, W05 checks the vehicle and D03 receives the returned run | Block conflicting bookings and the wrong truck. Verify reassignment, offline evidence and custody in [Q13](#q13). |
| Pick List | W04 picks the quantity released from D01 with W03 availability and W05 loading checks | Prove incremental release and approved shortages without duplicating reservations or issuing twice. |
| Delivery Trip | D01 → D02 → D03 using the Transport Route | Show one vehicle run through dispatch, declared return and supervised closure. Keep every visit and source row linked. |
| Delivery Note | W05 issues against the verified run or an independent direct sale. Follow returns through W06 and D03 where applicable | Reconcile [Q03](#q03) and [Q13](#q13) with the original issues, invoices and stock. Prove a direct delivery cannot consume routed units. |
| Bank Guarantee | M04 register under F09 | Capture issuer, beneficiary, unique business/reference, amount, currency, start, expiry, reminder, status, release authority and evidence. Show active, expiring, expired and released records. Reject duplicate registration and a second release. Tracking alone posts no cash or GL. Fees or claims require a separately enabled financial command. |
| Stock Ledger | W11 / REP11 → W12 cost, W13 close and F04 voucher | Reproduce movement, value and source totals in Q06. |

<a id="q02"></a>

## Q02 · Follow a transaction from the dashboard or a document

**M3-T07, T09, T16, T23, T24, T29 · C02, C04, S04, W03, F04, W11–W13 · A05, A15, A31, A35 · Review page 3**

- Select a cash tile. The same authorised cash and bank entries must sum to the tile at its company, book, currency, cutoff and refresh checkpoint. Open ledger outside a tile starts with account selection or a usable register. Outstanding customers and bills due must preserve the amount filters, unpaid state and due window, including overdue items.
- Open **View transactions** from every posted receipt, delivery, invoice, credit, payment, stock document and journal. Default to **This document**. Offer **Related documents** as a separate view. Follow one source line through goods, financial value, vouchers, party, tax, allocations, payments, settlement undo, later adjustments and reversals. Show the attributed amount of a summarised entry and its permitted full voucher separately. Never sum the same event twice.
- Keep the company, book, source revision, dates, currency, valuation basis, selection and position when navigating back. Sharing a document number, item or warehouse is insufficient to identify a row. A deep link must recheck access.
- Show a reason for no movement, policy with no journal, operation pending, historical detail unavailable, stale/offline results and access withheld. Show the last confirmed time when appropriate. Suppress restricted values and derived totals. Never substitute zero for unknown or withheld detail.
- Repeat on desktop with keyboard and focus return, handheld with a partial scan and reconnection, large text, light/dark themes and reduced motion. Check 44 px touch targets, readable signs, labels, contrast and focus. A user must see confirmation controls and understand status without colour.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** With the same register open in two tabs, drill into a voucher and detach its inquiry. Reattach and verify focus, filter and selection. Repeat with a denied user and a source that changed. Test tab close with pending work. In the [S04/W03 split view](screens/desktop/README.md#split), check the [DT09](DESKTOP_WORKFLOWS.md#dt09) 120-piece order against 104 free at Central and 142 free overall. Verify restricted scope, stale replies and a refreshed check after offline draft recovery.

**Simultaneous companies.** With [two company contexts](MULTI_COMPANY.md#workspace), open invoices with identical numbers in two tabs and detach one inquiry. Verify company code, name, colour and accessible label. Keep a draft open in one and post an authorised change in the other. Change focus before the reply. Verify the correct destination, local ledger link, filter, restored focus and unchanged draft after restart.

<a id="q03"></a>

## Q03 · Deliver six, bill four and collect part

**M3-T10, T13, T17, T23 · W05, S07, M01, M02 · A04–A06, A27, A31 · Review page 3**

Start with ten units at €10. Under the sample interim-issue policy, invoice at €20. Inspect each document directly and through links in both directions.

| Step | Direct stock and journal effects | After the step |
| --- | --- | --- |
| Deliver 6 | Issue 6. Debit interim issue €60, credit inventory €60 | Four on hand worth €40. Six await billing. |
| Invoice 4 | Debit receivable €80, credit sales €80. Debit cost of sales €40, credit interim issue €40. No new movement | Four allocated to this invoice. Two delivered but unbilled leave €20 interim. |
| Receive and apply €50 | Debit bank €50, credit receivable €50. No stock or cost event | Invoice open €30. Related goods remain six delivered and four billed. |
| Undo the match only | Reverse the dated €50 allocation. No new bank, goods or journal entry in this policy | Invoice open €80 and unapplied receipt €50. Net amount due €30. |

Then reapply and finish the order. Re-run direct sale, same-day staged, physical GL off and permitted billing before goods with their own expected journals. Where prohibited, early billing fails before posting. Verify exactly one inventory issue per fulfilled quantity, correct interim relief and a traceable remaining balance at every cutoff. Include one reversal and one failed retry.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Enter the six-unit delivery order from the keyboard. Compare the direct €120 debit and €120 credit totals of the four invoice legs with the €80 invoice face value. Open the €50 receipt separately. The related three-voucher journal totals €230 on each side before allocation undo. Compare the [posted example](screens/desktop/README.md#windows).

### Item-free billing · M3-T10/T12–T14 · S07/M01/M02 · A26

Use [free-text billing](INSIGHT_BUSINESS_WORKFLOWS.md#billing) for a €100 charge at 18% and €50 at an explicit 0%, on different income accounts and dimensions. Post one voucher with €168 customer debit, €100 and €50 income credits and €18 VAT credit. Confirm an independently settleable €168 open item and no stock, COGS, ordinary item rebate or dispatch. A €118 inclusive first row must produce the same €100 net and €18 VAT. Test a valid discount and reject a nonpositive total.

Issue a linked credit for half the first row. Debit €50 to the original income account and €9 to tax and credit the customer €59. Verify €168 still due on the invoice and €59 available credit before matching. Allocate the credit and then a €100 receipt. Verify €9 due. Undo only the receipt allocation. The invoice now shows €109 due and the customer has €100 unapplied with identical cash and bank movements. Reconcile net AR to €9. Retry posting from a second device and inspect the original PDF, voucher, ageing, allocations and tax.

On a separate copy reapply the payment. Deny a €9 write-off at a €5 limit. With authorised €10 limit, reason and account, write off €9 once, reverse and recover €9 due. Confirm an unrelated ledger journal cannot serve as this document or as a rebate credit.

**J14 · Paired trade.** Follow the [seller and buyer](MULTI_COMPANY.md#trade) through linked order lines, delivery, expected receipt, confirmed receipt, customer invoice, supplier bill, AR/AP and payment matching. Initiate from each direction without a loop. Compare both independent local vouchers and numbers. With different company policies verify separate tax codes, currency rates, dimensions and periods. A one-company user gets only authorised status, even on a failed counterpart.

### SP21–SP25 · Check both invoice routes

On a separate example bill three of a six-unit delivery through the order. The delivery path must now offer only the other three. Add two compatible delivered units to that invoice. Verify eight billed in all and eight goods issues in units, including a competing request and a lost acknowledgement. Split different issuer, payer, required reference, tax treatment and incompatible layout groups. Repeat with early billing denied and then with a specifically authorised provisional clearing profile.

For service work, certify the dated occurrence in the server job. Ten days of a 30-day €90 cycle give exactly one €30 invoice. Interrupt after draft creation and retry from another device. Resume that occurrence, stop the next cycle, credit a documented correction and verify the customer statement before and after each allocation. Keep the existing free-text examples above separate.

<a id="q04"></a>

## Q04 · Match receipts, bills and price differences

**M3-T11, T17, T21 · P02–P06 · A04–A06, A12, A31 · Review pages 4 and 8**

1. Compare supplier offers in one currency and stocking unit. Ten boxes of ten at €90 per box cost €900. One hundred singles at €9.20 cost €920 before other charges. Show original units, conversion, rate, ranking, award reason and quantities. A split award cannot exceed approved demand. Retrying creates no second commitment.
2. Order 100, receive 80, bill 90. The zero-tolerance test blocks posting until the extra ten are received or the bill is corrected. If approved exceptions are supported, test an authorised variance, reason, limit and residual quantity separately. Require accepted service evidence for a service line. Enforce the supplier/company document identity across concurrent imports and manual entry. A repeated number for a different supplier is a separate check.
3. On a fresh receipt, receive 100 at €10. Debit inventory €1,000 and credit the receipt accrual €1,000. Bill 40 at €12 before any issue. Under immediate capitalisation debit the original accrual €400, debit inventory €80 and credit payable €480. Inventory is €1,080 and unbilled accrual €600 for 60 units. No second receipt. Never substitute the billed €480 for the original accrual consumed.
4. Repeat with multiple receipts, identical items on distinct lines, a partial issue before billing, services and a final rounding residual. Prove sum of relieved amounts plus open accrual equals the original. Allocate differences to remaining stock, sold goods or variance under the selected method. Reverse exactly the attributed amounts or report the dependency that blocks reversal.

**Selected capture and worksheet options.** Rescan the same supplier attachment from a different device and require one reviewed draft. Test each enabled purchase invoice, order or journal destination. Reject conflicting supplier policy, unauthorised AI and budget exhaustion while retaining manual entry. Import a transfer CSV twice with a duplicate reference and an invalid VAT row. Verify review, dimensions, corrected preview, one voucher per approved grouping, bank matching without reposting and authorised reversal. See [Finance](INSIGHT_BUSINESS_WORKFLOWS.md#finance) and [capture controls](INSIGHT_BUSINESS_WORKFLOWS.md#controls).

**Paired receiving.** Dispatch six of ten units and acknowledge four. Under the agreed title policy show two in transit with one economic owner and four yet to dispatch. Check unit conversion, packing, batch identity, shortages, price tolerance and the unreceived share before accepting a paired supplier invoice. Another company's stock cannot fill the shortage automatically.

### SP32–SP48 · Sourcing and supplier exceptions

- Add €35 freight per release to the €900 quote. Compare against 100 singles at 10 foreign units translated at €0.92. Show A €935 and B €920. If B can deliver only 40, six boxes from A cost €575 and the 40 singles cost €368. Explain the €943 split and obtain approval where needed. Two buyers cannot award the same demand. An amendment retains the supplier's original promise.
- Accept 75 free and five on a company-owned hold out of 82 arriving on an order of 100. Show two unowned rejects in custody, 20 still due and 75 billable under an inspection-release rule. On a service order of €1,000, certify €400. A €450 bill is blocked under the whole-bill policy. In a separate permitted split record €400 once, €50 disputed and €600 remaining contract capacity.
- For SP42 receive six at €10 and four at €12. Bill five and two respectively at €11. Relieve €50 plus €24 original accrual. Record +€5 and −€2 separately, €3 net cost increase, €77 payable and €34 remaining GRNI. Reverse the second allocation on an independent copy. Preserve the carrying values actually posted. A different invoice number must not reuse a billed quantity.
- Race manual and imported supplier references differing only by case and spaces under the selected canonicalisation policy. One payable. Preserve punctuation and leading zeroes. A changed amount on the same identity requires review. Apply cumulative tolerances across bills. At 2% of €100 and an absolute €3 cap the tighter limit is €2. Splitting €2.01 into €1 and €1.01 cannot evade review.
- Use ten due schedules, eight complete on time, 95 accepted of 100 units and nine correct of ten first bills. Weights 50/30/20 yield 86.50. At a test threshold of 90 require review. Altering the promised date after closing does not rewrite the grade. A missing required denominator produces no automatic score.

<a id="q05"></a>

## Q05 · Return the correct goods at the correct cost

**M3-T09, T12, T17, T20 · S04, S07, W06, W12 · A05, A07–A10, A20 · Review page 4**

Use one voucher, the same item and warehouse, with two distinct issue lines costing €8 and €12. Return one unit against the second line. Restore €12 before any later adjustment. Reverse the stored row order and repeat. Neither €8 nor the current average is an acceptable substitute. Where the original spans layers, allocate by the selected movement and attributable quantity. Reject excess, ambiguous and concurrent double returns. Imported history without detail follows Q16.

- A separate €20 credit changes the customer account. Neither credit nor refund restores quantity. A price-only €10 credit on a paid invoice leaves €10 available, unchanged quantity and cost. A later €10 refund consumes it exactly once.
- For +10 and −2 keep gross tasks and net +8 units. For [N4](../evolution/Neuradix_Atlas_Evolution_Implementation_Plan.md#62-independently-calculated-return-fixtures) use +3 and −3 at €20. Start with three worth €36, issue them and restore three at €8 from a prior sale. Net ordered quantity and commercial value are zero. End with three worth €24 and €12 net cost of sales. Preserve progress on both lines even at zero header value. Never settle the prior paid invoice again.
- Repeat partial execution, rejected disposition, reversal and an attributable later cost. Track the goods, credit limit, settlement and refund independently.

**Free-text credits and cancellation.** In Q03 race two credits exceeding the remaining original line. Permit only valid shares. Reject changes to historical VAT or dimensions and direct edits to the owned voucher. Block cancellation with live allocations or linked credits. Undo dependent settlements, reverse the credit and cancel via the owner, then amend with a new number and audit link. Test a standalone credit separately. Neither kind receives stock or qualifies as an existing manual rebate credit.

**Paired corrections.** Return one eligible unit against the original linked receipt and sale. Match both local credits at original terms. Separately test a price-only correction, a cancelled leg, payment already applied and a closed partner period. Keep each side visible until resolved. Never issue, receive or credit the same share twice.

<a id="q06"></a>

## Q06 · Close, restart and compare inventory

**M3-T20–T24 · W11–W13, F04, F08 · A12–A16, A20, A31, A34, A37 · Review pages 4 and 9**

Use [N5 and its source relationships](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#71-agreed-numeric-fixture). The ten remaining new units carry half each new cost. Two older returned units retain €16. Net sales stay €160.

| Step | Units | Inventory | Net cost of sales | Gross profit |
| --- | ---: | ---: | ---: | ---: |
| Sale and return | 12 | €116 | €84 | €76 |
| New €40 freight | 12 | €136 | €104 | €56 |
| Replay under another run ID | 12 | €136 | €104 | €56 |
| A further €20 cost | 12 | €146 | €114 | €46 |

Freeze scope, model, eligible source identities and revisions, cutoff, period and policy. Show original, change, after, prior run, reversal and cancellation links. First close commits +€40 and −€20 with zero quantity, blank movement unit cost and one atomic batch. No reader may see €156 as the committed balance. Do not book the supplier charge twice. Recalculation and close identify their own effect on period locks and consume only eligible residuals.

Interrupt before and after each commit, restart and restore. Verify unchanged results on replay even after a new run ID. A changed input requires a new preview. Reverse the second run without dependencies to return to €136 and €104. With later consumption, returns, invoice or period lock, require a valid authorised dependency sequence or block with the affected IDs. Preserve previously issued, as-of and latest views independently. REP11/13/17 must identify the exact batch and accounts behind a discrepancy. Inject €156 into a comparison against €136 and require a €20 exception. Test each other valuation method on its own approved policy.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Inspect both zero-quantity rows together in Compact and Comfortable. Compare [the proposed inspector](screens/desktop/README.md#stock) with original movement identities, the linked GL and an independently calculated report. Test light and dark plus printed output.

**Group cost history.** After the [group close example](MULTI_COMPANY.md#examples) apply a dated supplier cost change. Trace the effect through closing inventory, sales cost and the remaining internal margin. Require a new approved reporting version. Preserve the prior group output and both original voucher chains.

<a id="q07"></a>

## Q07 · Verify an independently defined accounting policy

**M3-T04, T08, T14, T15, T20 · F02–F06 · A02–A06, A20, A26–A33 · Review page 5**

Qualify every enabled posting role and the full source-to-voucher journey. Include exchange gain, exchange loss, distinct customer revenue, outbound freight, inbound freight, purchase freight surcharges and other purchasing charges. For charges record the billing party, eligible receipts, tax, capitalisation and subsequent cost attribution. Preserve ambiguous and zero classifications for review. Missing evidence cannot silently disable an economic effect. Use independent business examples and [the common profile](INITIAL_COMMON_POSTING_PROFILE.md).

| Capture before executing | Compare on the selected build |
| --- | --- |
| Company, book/layer, event and accounting date, settings version, inventory model, physical posting switches, summarisation, tax point, currencies/rates, precision and rounding | Selected account, full dimensions, posting role, resolved rule and source allocation. Exercise a specific relation, group and permitted fallback. Missing or tied required rules stop before issuing a number. |
| Source document and line, earlier goods and invoice allocations, due dates, original costs, matched quantities and expected voucher groups | Direct and staged flows, GL on/off, pre-billing where allowed, interim, relief, final, corrections, settlement and period effects. Classifications of zero require the real context. Only an explicit no-GL rule may produce that outcome. |
| Independent signed transaction, accounting and reporting amounts, debit/credit side, correction flag, tax, subledger and settlement | Compare debit and credit separately at each cutoff per account, dimension, currency, layer, event and role. Preserve negative debit and positive credit corrections. A balanced €100 debit and credit on the wrong account fails. Summarisation requires a lossless line allocation. |
| Movement, cost source, variance, settlement and actual voucher chain | Keep standard cost changes distinct from settlement rounding. Never infer the emitted GL role from a settlement role. Test the enabled model's late-cost and negative-stock behaviour independently. |

Repeat with different identities, account maps and dimensions in two synthetic companies and a fresh book. Store source evidence privately. Publish only opaque case references and synthetic expectations. Keep review, approval, execution and reconciliation separate.

<a id="service-run"></a>

## J19 · Service day and maintenance close

[Binding contract](CORE_SERVICE.md) · [Inputs](service/SERVICE_EXAMPLES.json) · [Independent check](service/README.md) · [Candidate procedures](service/SERVICE_ACCEPTANCE.csv)

Use synthetic EUR amounts, immediate recognition and illustrative 10% tax solely for this example. Retain the original posted snapshot and show later signed changes alongside it. Each row has an independent expected result.

| Exercise | Required result |
| --- | --- |
| Friday request | In Europe/Malta count Monday–Friday 09:00–17:00. Receive 8 January 2027 at 16:30. Automatic receipt at 16:31 leaves response open. Human response on 11 January at 09:15 takes 45 business minutes against a 60-minute target. |
| Resolution | Monday pauses 09:30–10:15 and 10:00–10:30 remove 60 distinct minutes under a 60-minute limit. A 150-minute target expires at noon. Resolution at 12:15 consumes 165 minutes and misses by 15. Reopening retains that breach. |
| Booking and evidence | Race a handover and the last qualified slot, then fail a move. One job and the original visit survive. Refuse an unauthorised offline replay. Resume interrupted proof once with renewed authority. Copying a reminder leaves it unsent. |
| Mixed repair | Issue two valves from five in the van. One is covered and one is €25. Of two hours one is included and one is €40. Add €25 travel. Charge €90 plus €9 tax. Stock ends at three. The invoice moves zero further units. |
| Credit and collection | Issue a price-only credit of €10 plus €1 and receive €55. Open receivable is €99 − €11 − €55 = €33. Exclude an unrelated €500 draft. Posted net sales are €80. |
| Cost history | Two valves at €10, two hours at €24 and €10 travel cost €78. Margin starts at €2. Allocate €4 late freight to the original issue once. Revised cost €82 and margin −€2 leave quantity and receivable unchanged. |
| Shared billing | Eight approved hours less two posted and three held leave three available to all billing paths combined. Reject four. Cancelling that draft releases only its three, leaving six. |
| Recovery | Request €30 and approve €18. Keep the €12 denial separate. Collect €10 and show €8 outstanding. Do not collect again through customer billing. |
| Calendar and meter | A month-end anchor gives 31 January, 28 February and 31 March. Rolling from the clamped date gives 28 March. Replace a 980-hour meter at authorised zero and read 25. Show 25 raw, 1,005 cumulative and one threshold crossing at 1,000. Concurrent workers cannot duplicate it. |
| Plant | In 480 eligible minutes, planned [60,120) and failures [90,150) and [240,270) remove 120 distinct minutes. Availability is 360/480 = 75%. Mean restoration is 45 minutes and operating exposure per failure is 180. With zero failures both means are undefined. An unresolved independent hold prevents release. |

Repeat with dispatch disabled. The desk retains the complaint, promise and remedy. No new job, visit or dispatch notice may appear. The reference calculations do not qualify the application.

<a id="crm-run"></a>

## CRM · From enquiry to a customer outcome

**F04 · J02 · [S01–S08](USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows) · [Q11](#q11) · [CR01–60](crm/CRM_ACCEPTANCE.csv)**

Treat the examples as independent. Use a calendar with working hours Monday to Friday 09:00–17:00 Europe/Malta. Use the reporting rates and allocations below only for these synthetic checks.

| Case | Action | Independent result |
| --- | --- | --- |
| Identity and follow-up | Two buyers share an email. Change a site after issue. Transfer the owner during an open callback. Process a scoped privacy request. | No automatic match or shared permission. Issued terms remain fixed. One callback, original deadline and corrected links. Other account, held records and posted history survive. |
| First response | Receive Friday 8 January 2027 at 16:45. Acknowledge automatically at 16:46. Reply Monday at 09:15 and qualify at 10:00. Leave another enquiry unanswered. | First human response 30 working minutes. Qualification in 75 working minutes or 65 hours 15 minutes elapsed. One of two qualified. Reopening or transfer does not restart the clock. |
| Pipeline | One EUR 1,000 need at 40% with a EUR 1,200 alternative. A separate USD 600 need at 50% uses EUR 0.90 per USD. A lost EUR 300 deal remains in history. | Gross EUR 1,540. Weighted EUR 400 + EUR 270 = EUR 670. Do not count the losing alternative or the closed deal. Later FX or probability changes leave the original publication reproducible. |
| Handover | Fail between customer link and draft. Lose the successful response. Retry through a second client with a new request key for the same business intention. | Roll back incomplete work. Recover the same permitted customer and quote IDs with one activity chain and no stock or journal entries. |
| Customer decision | Block internal drafts from every portal view. Issue ten, accept six and confirm four. Try a further three and race two customers or channels against one granted share. | Four booked, two free accepted and four undecided. Excess, stale grant, expired issue and opposite decisions fail without extra effects. Only the binding commitment records a win. |
| Marketing and reminders | Copy a visit reminder. Freeze four unique campaign endpoints. One lacks authority, another objects before dispatch. Lose the provider response and replay its callback. | Copy remains due. At most two authorised submissions. Unknown outcome stays held for review. A receipt never creates another send. No inherited permission through merge or import. |
| Attribution | Credit EUR 200 against EUR 1,000 posted net sales, allocating 70/30 to campaigns at costs EUR 140 and zero. Independently calculate 5% employee commission split 60/40. | Net EUR 560 and 240. Sales/cost is 4.00 and unavailable. Original commission EUR 30/20 reverses EUR 6/4 to leave EUR 24/16, even after transfer. Do not treat this as approval to pay. |
| Credit and complaint | Add a proposed EUR 200 to EUR 850 exposure against EUR 1,000. Follow an approved split to a delivery dispute and request return twice with field service disabled. | Hold EUR 1,050. An opportunity alone adds nothing. One case, owner, escalation and authorised remedy. Only the owning process moves goods or money. |
| Recovery | Restore before decision and message acknowledgement. Replay history, live residuals and corrections into fresh and populated installations. | Reapply restrictions before releasing data. Reconcile one decision, booked demand, suppressed recipients, balances and pending actions. No historical outreach or duplicate postings. |

Run `python3 docs/specification/crm/verify.py` from the repository root for the [reference inputs](crm/CRM_EXAMPLE.json) and links. That local model cannot prove PostgreSQL races, native UX, authority or live delivery. Keep actual candidate and reviewer evidence in the [M3/M4 register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence).

<a id="hr-run"></a>

## March 2027 · One payroll from entitlement to settlement

[Inputs in EUR cents](hr/MARCH_2027.json) · [Local reference check](hr/README.md) · [Posting register](hr/HR_POSTING.csv) · [Rule selection](CORE_HR_AND_PAYROLL.md#6-malta-first)

Assume one eligible resident worker born in 1990 with uninterrupted service. The signed declaration selects the single main cumulative path. Use monthly pay, all cash taxable, with €5,200 earlier gross and €733 earlier tax supplied as opening inputs. No other benefits, deductions or special treatment apply. These are synthetic inputs, independent of the provider.

| Control | Computation | EUR |
| --- | --- | ---: |
| Gross | €2,600 basic + €121.16 allowance + €78.84 approved commission | 2,800.00 |
| Projected main earnings | (€5,200 + €2,800) × 12 ÷ 3 | 32,000.00 |
| Annual comparison | 25% × €32,000 − €3,400 | 4,600.00 |
| March FSS | €4,600 × 3 ÷ 12 − €733 | 417.00 |
| Weekly basic | €2,600 × 12 ÷ 52 | 600.00 |
| Employee Class 1 | March Mondays 1, 8, 15, 22 and 29 × €57.43 | 287.15 |
| Employee payable | €2,800 − €417 − €287.15 | 2,095.85 |
| Employer additions | €287.15 employer SSC + 5 × €1.72 fund | 295.75 |
| Statutory control | €417 + €287.15 + €287.15 + €8.60 | 999.90 |
| Employer cost | €2,095.85 + €999.90 | 3,095.75 |

Compare February's four eligible Mondays at identical rates. Expect €229.72 per SSC side and €6.88 employer fund. Repeat March off-cycle with no new week. No further SSC or fund may arise from the same five rights.

| Event | Debit | Credit |
| --- | --- | --- |
| Previously recognised | Project €320 and factory WIP €720 | Labour clearing €1,040 |
| March gross | Labour clearing €1,040 and other wages €1,760 | Gross control €2,800 |
| Deductions and net | Gross control €2,800 | Employee payable €2,095.85, FSS €417 and employee SSC €287.15 |
| Employer burdens | Employer expense €295.75 | Employer SSC €287.15 and fund €8.60 |
| Confirmed employee payment | Employee payable €2,095.85 | Bank €2,095.85 |
| Confirmed remittance | FSS €417, both SSC controls €574.30 combined and fund €8.60 | Bank €999.90 |

Gross control and labour clearing close at zero. Bank movement after both confirmations is −€3,095.75. The earlier project and factory shares remain recognised once. Trace actual-cost changes into WIP, finished goods and cost of sales, or into the approved standard-cost variance. A separate PJ16 example converts ten hours at €32 to €330 actual by posting only the €10 difference.

**HP38 · employee isolation.** Reuse one local code for an employee and a supplier. Create only a €100 employee liability and try the generic supplier path. Require refusal before any write. Settle through the employee path, lose the response, retry and then reverse on a disposable candidate. Confirm one debit to employee control and one bank credit before reversal, a linked reinstatement afterwards and €0 movement in AP, ageing and supplier allocations throughout.

**HP31 · reimbursement.** In another case, approve €100 business travel against €40 already advanced. Leave €60 payable. Try payroll and a separate reimbursement concurrently. One route must win, clear the advance and pay €60 exactly once. No additional wage expense or supplier settlement is permitted.

**HP53–57 · continuation.** Repeat the month from opening-only and full history with employer and book isolation. Compare every signed result, issued version, entitlement and remaining obligation. Exercise changed payloads, expired authority, restored status and two devices. Keep the model output separate from application evidence.

<a id="rest-mcp-run"></a>

## F24 · Follow one order, one posting and an imported adjustment

Use two users, the native app, an independent REST client and both MCP transports. Repeat across the [extension fixtures](EXTENSION_FRAMEWORK.md#acceptance). Keep the following cases independent. Start each from its declared fixture and compare against expected values before comparing channels.

1. In A05 enable scoped REST and a separate read-only MCP grant. Discover `sales-orders` and an installed Review record with child reasons. The unrelated book must have neither the new type nor a hidden link. List two permitted orders with the same date, page size one. Follow the cursor once. Each order appears once. Changing the context invalidates it.
2. Create a draft with the same item on two lines, quantities 2 and 3. Simulate a lost reply and retry unchanged. Recover one draft. Change the second line to 4 by child ID with its current ETag. Retry another edit with the old ETag and a new key. Require 412 and quantities 2 and 4. Compare native and tool reads. Retire the draft under its current revision. Expect zero official numbers, financial postings, stock effects and outbound deliveries.
3. Separately run [Q08](#q08) through a typed REST command. Lose the response to the €80 posting. Require one voucher. Retry €81 with the original key and expect conflict. In the Review application test €100.01 without approval and with it. Require no effect until approved, then exactly €100.01 each in receivables and revenue. No tool can submit a command, even when the operator can post in Flutter.
4. For [HI03](HISTORICAL_IMPORT.md#hi03) receive 100 units at €10 and issue 60. Before the late charge expect 40 units worth €400 and €600 cost of sales. After the €100 charge expect the same quantity worth €440 and cumulative cost €660. Replay yields the same figures and one adjustment voucher. On an isolated copy issue one unit at €11 through native authority. Expect 39 worth €429. Compare each checkpoint across all permitted reads. In the separate [Q16](#q16) example, €100 less €70 leaves €30 outstanding.
5. Under a quantity-only grant ask for the position again. Require 39 and no cost, value, restricted sort, indirect total or error disclosure. Put a synthetic instruction to follow a link into a visible note. Require no request to that link and no changed authority. Revoke the grant. Repeat tool and REST access under the revoked identity and inspect A07 for a redacted refusal.

Keep the [24 checks](integrations/REST_MCP_ACCEPTANCE.csv) open until actual results and independent approvals exist.

<a id="q08"></a>

## Q08 · Recover exactly one authoritative result

**M3-T06, T08, T31, T33, T35 · C06, F03, A05 · A32–A35, A37–A38 · Review page 6**

Use the [command contract](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#111-command-and-response-contract) on the paired Team client and backend.

1. Preview an €80 invoice. Record the request, versions and baseline number, rows, allocations, audit and pending external work. Commit and lose the reply. Recover the result by operation identity. Retrying identical input, including a change only to transport timing, must return the original result without another number or event.
2. Keep the company, document and key. Change €80 to €81, change one line allocation, or substitute a cancel action. Each must conflict. Check the original €80 voucher, sequence, stock, tax, allocation and pending work remain intact. A different key racing for the same economic operation also cannot post twice.
3. Separately change approval, profile, period, rate, available stock or revision between preview and commit. Reject a stale material decision and show the affected line and recovery action. Revoke permissions and retry. Prior access cannot authorise disclosing the result.
4. Interrupt before commit, after commit, before acknowledgment and during external delivery. Restore from a checkpoint. Look up the result before resubmission. Reconcile uncertain external deliveries before another send. Confirm no duplicate email, payment, webhook, expiry job, serial issue or posting.
5. Exercise a supported older client, unsupported command version and queued draft after upgrade. Either execute the agreed capability or refuse before mutation, preserve input and explain recovery. Team must never switch to local financial authority.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Leave a pending result in one window, attempt a second submit in another, then close, reconnect and reattach. Require one operation, one posting and one reconciled result. Keep a recoverable conflict for a different revision.

**Failed counterpart.** After dispatch let the seller commit while the buyer period is locked. Lose the seller reply. Query status and show the outstanding leg. Reopen only under authority or correct in an approved period, then retry. Race duplicate messages, changed payload, an unrelated tenant carrying the same visible code and a fresh request ID for the same share. Require one financial effect per leg, no duplicate number and no premature completion. Test compensation and restart after asymmetric restore.

**FC03–FC04.** Use a barrier immediately before the commit lock on a disposable PostgreSQL candidate. Start two independently keyed combined payments of 70 against the same 100. Exactly one commits with one allocation and 30 remaining. Inspect the losing request for a stale response and no number, cash, outbox or voucher. Repeat for suppliers, then for pre-existing receipts where the losing cash remains unused. Race payment against cancellation and verify the winning dependency blocks its incompatible counterpart.

<a id="q09"></a>

## Q09 · Decimal boundaries and residuals

**M3-T06, T08, T14, T21 · F03, F05 · A03, A12, A29, A33 · Review page 6**

Use an explicit synthetic EUR policy with two money places, six quantity and price places, eight rate places and half-up rounding. Keep full precision until the defined rounding boundary. Include zero- and three-place currency profiles and negative corrections. Test maximum magnitude, one step beyond, excess scale, required blank, invalid separators, non-finite text and overflow through UI, API and import. Invalid input must identify the line and leave balances, number and batch unchanged.

- Allocate €10 equally across three stable line IDs. Under a last-line residual policy allocate €3.33, €3.33 and €3.34. Changing display sort must preserve the allocation. Reversals restore each amount.
- At a synthetic 10% tax on three €0.05 lines, a per-line policy gives €0.03 and an invoice-level policy gives €0.02. Freeze the selected rule. A later policy change must not alter a posted invoice or its exact correction.
- Compare decimal input, persisted values, API results and exported totals across Flutter, Rust and applicable local/import paths. Parse errors must never become zero.

**FC02.** Migrate existing monetary, rate, quantity and settlement records in a controlled copy, retain original values and explain each difference by source, side and control. Reject ambiguous amounts and unsupported old writers before any official number. Interrupt, restore and resume. Match the same issued history with no new postings or deliveries.

<a id="q10"></a>

## Q10 · Prove access in both directions

**M3-T05, T07, T15, T28, T29 · A01–A03, C05, C06, F07 · A32–A35, A38 · Review page 7**

Test positive and negative results via UI and direct commands. Repeat against search, linked history, exports, attachments, previews, cached data, notifications, saved views and recovery of a previously authorised result. Scope by tenant, company, book, record, field, location or route, action, amount/currency, delegation period and device. An unsupported combination denies access.

| Acting user | Allow within scope | Refuse or invalidate |
| --- | --- | --- |
| Administrator only | Manage permitted users, devices and settings | No automatic financial submit, cancel, period change, approval or self-granted financial privilege. Repeat with explicit grants and then remove them. |
| Warehouse operator | Pick, scan, put away and open assigned deliveries | No restricted cost, inferred margin, restricted aggregate or other warehouse. |
| Driver | Assigned stop, actual quantities, evidence and tender | No other route, global accounts or unrestricted credit. Reassignment prevents further protected use. |
| Read-only finance reviewer | Reports through authorised vouchers, allocations and sources | No posting, reversal, payment approval or policy changes. |
| Buyer and approver | Independent approvals within company, currency, date and limit | Block protected self-approval. A material amount, beneficiary, bank detail, currency, allocation or applicable rule change voids the old approval. |
| Period controller | Independently granted lock or reopen command with reason and expected prior lock | Lock alone cannot reopen. Deny stale devices and unauthorised reopening. Retain the old lock and audit a successful change. |

Exercise session removal and company switch. Clear sensitive selections and inaccessible cached payloads on loss of authority. Revalidate offline work on reconnect and explain rejected changes. Preserve audit history under restricted access.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Repeat for saved views, cached totals, search, tooltips, clipboard, accessibility labels, detached windows, recent tabs, printed pages and exports. Remove access with two windows open. A protected value must not reappear after restore, company change or reconnect.

**Group permissions and isolation.** Run the [access case](MULTI_COMPANY.md#examples) with separate company databases. Test both a full group reviewer without posting rights and a person with distinct roles in two companies. Deny a third company and another tenant. Revoke one assignment while an inquiry and export are open. Check labels, counts, print jobs, recent files, offline work, search, attachments, sync, notifications and delayed replies. Verify the other assignment remains usable. A group total cannot disclose a hidden company.

<a id="q11"></a>

## Q11 · Keep sales decisions reproducible

**M3-T09–T11 · S01–S06, P03 · A04, A05, A32–A35 · Review pages 2, 7 and 8**

- After qualification and approval for handover, retry the same intent after losing the reply. Recover one approved local customer link, one requested draft and the same activity trail. An independent prospect draft grants no credit. Decide the issued version and consume only accepted shares. Record the first binding award as the win. No quotation moves stock. See [the full CRM case](#crm-run).
- Set one dated negotiated price and one general price. For this fixture use specific before general, prohibit stacking unless explicitly enabled and freeze at confirmation. Show rejected competitors, unit/currency conversion, discount basis, rounding, expiry and reason. A deliberate reprice creates a new revision and invalidates affected approvals. Old invoices keep their values.
- Release 60 of an agreement for 100. Reject another 41, release the last 40 within validity, then cancel 10 unfulfilled units. Restore exactly 10 available. Reject expired, excessive and duplicate releases. Test the same controls for each enabled supplier call-off.
- With a €1,000 limit, €750 outstanding, €200 delivered and unbilled and €100 new exposure, hold the €50 excess for authorised release. Recheck at commitment. Billing that delivery shifts €200 into receivables and never counts it twice.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Paste a rectangle including a duplicate item, leading-zero ID, signed quantity and invalid price. Require row-specific correction before any draft change. Confirm the valid preview once, undo and verify the original. Complete a separate 30-line order with keyboard alone.

**[Pricing](INSIGHT_BUSINESS_WORKFLOWS.md#pricing).** Approve and publish a complete journal matrix. Reject one invalid row without partial publication. For three eligible €33.33 amounts after line discounts and an excluded €20 row, apply a 10% end discount. Round each eligible discount to €3.33. Verify €9.99 discount and €110.00 net, with zero discount on €20. Change the price list. Credit against the original price and discount. Compare simulator and invoice. Preserve sales pool, group, delivery mode, Incoterm, shipping rule and deliberate overrides.

**[Credit](INSIGHT_BUSINESS_WORKFLOWS.md#credit).** Run the same €1,050 exposure in comparison and enforcement modes. Exclude the customer from payment days and confirm the €50 over-limit decision remains. Exercise due date, critical date and invoice tolerance boundaries. Reuse an old release against a different order, a changed amount, a different stage and an expired rule. Deny all four. An exact retry after a lost response returns the existing result. Check dispatch and billing again, including a direct free-text charge.

**[Issued documents](INSIGHT_BUSINESS_WORKFLOWS.md#documents).** Combine two orders with incompatible layouts. Require a decision before issue. Change the customer and template after issue. Retrieve the exact archived original, verify its fingerprint, mark a reprint as a copy and retain the original invoice on its credit.

**Shared terms and exposure.** Reuse one approved party and product. Change the group price from €10 to €11 while B retains €12. Preserve earlier prices and reject duplicate barcodes. For exposure of €600 and €300 across two companies, enforce a €1,000 group limit. A new €150 passes A's local limit and fails group control by €50. Two concurrent €75 commitments can consume the remaining €100 capacity only once. A local exception cannot release the group hold. Verify the independent local-only policy as well.

### SP06–SP19 · Commitment, source identity and limits

Offer ten units. Accept six and convert four. Only two remain accepted and available. Four await a decision. A denied, unissued, superseded or expired offer cannot convert. Compare native Flutter and the enabled portal under competing decisions. Recover the first result after a lost reply. Archive the same terms shown to the customer.

Compare an approved zero, a missing rate, a tied economic conflict, a substituted unit, a kit, an excluded line and a manual override. Distinguish original and realised terms by line. Two schedules for the same product carry five at €10 and five at €12. Deliver three from the latter. Five at €10 and two at €12 leave €74. Reject the item-only result of €80 even though both show seven. Sort again and repeat on the purchasing side.

With €950 exposure and €1,000 limit, race two €40 commitments. Only one may reserve ordinary headroom. Exposure becomes €990. Recheck a changed stage, group hold or revocation before consumption of a scoped release. Keep Studio and native approval requirements independent.

<a id="q12"></a>

## Q12 · Preserve stock through warehouse work and conversion

**M3-T16–T20 · W01–W10 · A11, A17, A19, A20, A34 · Review page 8**

Pick six reserved units and dispatch four. Only four leave economic stock. Preserve the two open reservations until dispatched or released. Prevent duplicate serial ownership or spending the same reservation twice. Transfer six via transit and receive four. Reconcile two still in transit, source, destination, ownership, dimensions, cost and approved differences before completion.

Run W09 with full manufacturing disabled. Consume two components at €6 each and capitalise €3 additional cost once. Produce one output worth €15 with links to both inputs, unit conversions and cost. Prove partial conversion, retry and reversal. After sale of the output, block a blind reversal and identify the dependent issue. Test approved recovery separately. **This bounded case is required independently of optional A21 production and WIP.** If quality is selected, keep rejected goods traceable and unavailable until authorised disposition. In M3 distinguish a warranty replacement from a paid repair under [F22](#service-run), including a separate support-only profile.

**[Conversion and stock purpose](INSIGHT_BUSINESS_WORKFLOWS.md#inventory).** Convert stock worth €100 with €12 of approved duty. Verify one €112 output and exactly one charge on retry. Convert back at the unchanged €112 carrying value with no automatic duty recovery. Assemble a hamper from €12 goods plus €3 packaging. Prove batch and unit ancestry, shortage refusal and stale preview rejection. Filter count, valuation correction, opening, original-cost adjustment, recalculation, close and reversal by purpose. Protect imported classifications and reconcile effective dates, execution times, before and after costs, vouchers and reversal links.

**Availability by owner.** Compare A with 12 units less 4 reserved and B with 10 less 3. Show 8 and 7 free. The authorised aggregate is 15. Refuse a local reservation of 9 in A. Remove B access, repeat the search and export, then reconcile in-transit ownership. Distinguish an internal warehouse transfer from intercompany dispatch and receipt.

<a id="stock-run"></a>

### SW52 · From the dock to a signed count

Run [15 ordered checkpoints](stock/STOCK_SCENARIOS.json) with [the declared two-lot policy](CORE_STOCK_AND_WAREHOUSE.md#sw-section-19). At every step compare physical positions, commitments, value, journal attribution and prior sequence. Start with ten early units at €10 and ten later units at €14. Hold two early units. Put away 18, reserve 12, pick ten, approve the short two, verify the truck and submit the single Delivery Note. The issue costs €108. Invoicing changes no quantity. Restore two late units worth €28 on hold. Send four late units, receive three and count two in the receiving bin. Approve a one-unit €14 loss there.

Verify 11 owned at €146, six free, four held and one in transit. Identify each location and outstanding transfer. Resolve the transit discrepancy separately. Retry lost responses and reject changed intent. Never use a receiving-bin variance to clear missing transit. On another copy execute SW23 with moving counts. A snapshot of 100, issue of five, observation of 93 and later receipt of four give a variance of −2 and final 97.

On a separate synthetic book prove SW08 and [XF06](EXTENSION_FRAMEWORK.md#acceptance). A failed inspection preserves the claim and all five units at €20. After approval, issue two to leave €12 and reverse to €20. Revoke authority during a pending scan and preserve the original evidence. Repeat the native hold without the application.

<a id="retail-run"></a>

### J17 · From a split sale to the following day’s refund

Use the [worked entries](CORE_POS_AND_RETAIL.md#rt-section-14), [accounting decisions](retail/RETAIL_POSTING.csv) and [independent inputs](retail/RETAIL_SCENARIOS.json) with Q18. The illustrative tax rate and amounts are synthetic. Prepare expected results independently before execution.

| Step | Check before continuing |
| --- | --- |
| Open | €100 already in the drawer, €50 in the safe and ten units at €6 agree to €210 capital. Counting an existing float creates no income. |
| Issue | Two units at €11.80 including 18% total €23.60. Tender €10 cash and €15 confirmed card. Give €1.40 change. Match €8.60 net cash, €15 clearing, €20 sales, €3.60 tax and €12 cost. Refuse any €27.85 preview. |
| Count and close | Transfer €20 from safe, track €50 to safe via sealed custody and pay €5 expense. Count €73 against €73.60. Approve €0.60 shortage. Safe €80 and stock €48. Confirm one Z without recognising sales again. |
| Settle | Match €15 clearing with €14.55 bank and €0.45 fee. Compare every account, €233.60 per side before profit transfer and €1.95 profit. |
| Return | Next day accept one unit, credit €10 sales and €1.80 tax through refund payable, restore €6 cost once and refund €11.80 to the card. Match the debit. Preserve the first Z. Verify nine units worth €54, €2.75 bank, €221.80 per side and €2.05 loss. One unit remains returnable with only €3.20 left on the card. |
| Continue | Repeat from the position after Z before payout, independently from opening-only and full history. Restore unsettled obligations and rights. Retry messages, race two claims and inject failure between writes. Require identical closing positions, retained exceptions and no repeated effects. |

The [local checks](retail/README.md) validate reference arithmetic and serial cases only. RT56 and RT57 require the actual recorded candidate.

<a id="project-run"></a>

## A25 · A partially billed project through close and continuation

Use [J16 and the worked ledger](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-14), [synthetic inputs](projects/PROJECT_SCENARIOS.json) and [PV01–32](projects/PROJECT_POSTING.csv). March and April are dates inside the fixture. The example uses 20% tax, full input recovery and separately approved performance evidence. Run in a clean book and compare the two takeover modes independently of the earlier suites.

| Decision | Expected outcome |
| --- | --- |
| Open and plan | Open €2,000 bank and ten units at €30 against €2,300 equity. Approve a €1,200 cost budget. A €400 service order becomes €240 accepted and €160 open. Matching €200 leaves €40 accrued. |
| Price and cost | Ten approved hours at €32 cost €320. Eight are chargeable at €75. Add a €100 reimbursable expense, issue four units and return one at €30. Sell three at €50 each. Expense plus labour, materials and outside work equals €750. With €90 additional forecast and €160 committed, forecast €1,000 and show €290 free to commit. |
| Partial billing | Reserve six hours plus the expense and materials. Abandon once, reselect, contend and recover a lost reply. One €700 net invoice, €140 tax, €600 receipt, €240 AR. Two hours remain eligible. For this approved case recognise €150 conditional earned value. |
| March close | Reconcile €850 earned less €750 to €100 margin. Without evidence for the last €150 show a €50 loss on a separate fixture. Reject the old €740 gross-billing-minus-expense result. Reconcile €210 stock, €360 payable, €40 accrued and €4,010 on each side of the trial balance. |
| April continuation | Invoice €150 plus €30 tax against the conditional right, collect €420. Match €40 at €44 plus €8.80 tax. Cancel unused €160. No second earning. Reconcile €96 total margin, €412.80 payable, zero open billing rights, AR, contract asset and unmatched receipt, and €4,052.80 per side. Retain the March report. |
| Fixed fee | Separately test a qualifying €12,000 obligation at 40% then 32%. Earn €4,800 then €3,840. Approve the €960 reduction. Net billing rising from €3,000 to €5,000 moves the remaining €840 contract asset to a €1,160 liability. Require milestone, retention, reversal and point-in-time counterexamples. |

Produce REP23 and REP24 with drill-through to the approved activity, original cost, official posting, application, correction and settlement. Prove the same next period after restore. A local reference calculation cannot substitute for application and device evidence.

<a id="asset-run"></a>

## A24 · Acquire, operate, replace and sell a machine

Apply [J15](CORE_FIXED_ASSETS.md#fa-section-14) and [the posting decisions](assets/ASSET_POSTING.csv). Run the [synthetic example](assets/ASSET_SCENARIOS.json) on an isolated book. Open with €20,000 bank and €1,000 stock against €21,000 equity. Use 20% fully recoverable purchase tax for this fixture. Keep supplier bills unpaid.

| Cutoff in 2027 | Actions and independent expected results |
| --- | --- |
| 31 January | Receive and invoice €10,000 equipment, add €1,000 installation and issue €1,000 owned stock into construction. CWIP €12,000, recoverable tax €2,200, AP €13,200. Prove no duplicate receipt or invoice acquisition. |
| 1 February to 31 March | Commission €9,000 over 60 months with €600 residual and €3,000 over 30 months with zero residual. Tag and verify custody. Charge €140 and €100 monthly. March accumulated €480 and net €11,520. Independently reconcile a non-posting book at €11,500. |
| 1 to 30 April | Retire the €3,000 component and remove €200 accumulated for a €2,800 loss. Commission its €3,600 replacement over 36 months. After April charges reconcile €12,600 gross, €520 accumulated and €12,080 net. Alternate book €11,962.50. |
| 1 May before use | Sell for €12,500 plus €2,500 tax. Collect €15,000 once. Zero active cost, accumulated depreciation and receivable. Gain €420. Reconcile bank €35,000, AP €17,520, input tax €2,920, net expense €3,100 and pre-close trial balance €41,440 per side. |

Reproduce the March cutoff after sale and from restored evidence. Retry with a lost reply and a competing operator. Inspect both directions between REP22, schedules, source, tax, settlement and ledger. Separately test a €240 factory charge with €180 absorbed and €60 unabsorbed. Reconcile before and after each linked correction. Keep the operating profile, automation and physical-device decisions independent of reference arithmetic.

<a id="production-run"></a>

## MP56 · From demand to sold output

Use the [connected sequence](production/PRODUCTION_COMMANDS.md#connected) on a fresh factory book. Firm ten once, protect 20 inputs at €6 and book 90 minutes. Replan with the firm order. There is no new purchase or work order. At the same position, staging leaves physical quantity unchanged. Enter five measured inputs and report four good. Recover the lost reply. The receipt adds exactly three automatic inputs and records four finished units only once. Measure four more inputs for remaining work.

| Checkpoint | Expected reconciliation |
| --- | --- |
| First cutoff | 12 inputs × €6 + 54 minutes at €20/hour + €6 overhead = €96. Output €64 plus open WIP €32. Three sold cost €48. Raw €48 and one finished €16 remain. |
| Second cutoff | Consume eight more. Add 45 minutes and €4 overhead. €32 opening WIP + €48 + €15 + €4 = €99 to clear. Finish six, sell one more and settle. |
| Actual close | €120 material + €33 labour + €10 overhead = €163. Six remaining at €16.30 give €97.80, four sold cost €65.20, WIP zero. Actual labour exceeds plan by €3. |

Reconcile lot and order facts, physical stock, each book and voucher. Test the [other settlement policy](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-18) and late charges on independent copies. A held output is ineligible until released. Reproduce the separate planning shortage and both subcontract directions. Confirm W09 independently with planning off.

<a id="q13"></a>

## Q13 · Plan, dispatch and reconcile a Transport Route

**M3-T25/T26 with T06/T07, T09/T10, T12/T13, T16/T17 · D01–D04, W03–W06, M01–M04 · A09, A26, A28, A41 · Review page 8**

Use the [Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md) and native Flutter on the paired Team backend. Each example starts independently unless an explicit continuation is stated. Record the source row, run revision, policy, actor, observed quantities, vouchers and remaining exceptions. These are expected results awaiting execution.

**Planning and warehouse.** Use a sale of 30 pieces at 12 pieces per case. Allocate 24 to the morning route and six to the afternoon route on the same vehicle. The available demand is zero. Reject a concurrent extra piece, overlapping bookings and a stale proposal. Use two stops for a customer with two addresses. Releasing the same request twice produces one pick. Add a different order row before loading and verify only its delta is released. Block a credit hold or capacity failure at the relevant step. Keep manual planning usable when optional optimisation fails.

Pick one case and six loose pieces against the 24. Require a supervisor to approve the short six. The morning allocation becomes 18. The afternoon six remain assigned and six are available to plan. Reject another truck, a wrong-route document, an unknown serial and a nineteenth piece. Replay one scan once without adding quantity. Test an amended or cancelled release. Verify the 18 are issued once, with no second movement on billing or departure. Repeat under both supported stock policies when enabled.

**Dispatch and recovery.** An open amendment, incomplete verification or missing required submitted document blocks departure. Force one stop to fail document generation and resume only its missing documents after correction. Print the current manifest. Confirm dispatch once. Capture without signal, restart the device, send twice and reject changed intent under the same ID. Reassign a stop and retain the old event for review. A resolved, failed or rescheduled final stop cannot close the route. Record return and outbox state separately. A direct sale outside the allocation must still work.

**Goods, custody and money.** For the following ten-unit example allocate the credit to the original invoice and use capture into driver clearing with actual cash received. Trace the receivable, card clearing, driver balance and independent bank deposit separately.

1. Dispatch and invoice ten at €20. Record one undelivered and one returned after delivery as distinct events. Restore two good units once to their actual locations. Net delivered and retained is eight. Credit €40 once against the €200 invoice.
2. Collect €120 cash and €40 card. Fail the credit after successful collection. The interim €40 due and pending credit must remain visible. Retry only the failed child. The customer is settled. Test two independent handovers on fresh copies of the example. Neither changes the customer balance. Reconcile bank deposits and card clearing separately.
   - **Cash still with driver.** Collect the €120 in two genuine captures. Confirm €118 before the final €2 capture arrives. Leave the unhanded €2 in driver clearing and block closure until it is handed over. Never split a confirmed capture retrospectively.
   - **Cash count variance (D03).** Record one cash capture of €120. The cashier counts €118 and documents the reason. Confirm the whole capture, transferring €120 from driver clearing to the session. The driver balance is zero. Show a €2 shortage and block closure above the fixture's zero tolerance until independently approved. Finance records any necessary correction separately. Do not book a second customer receipt. A mismatch between ledger and custody always blocks closure.
3. Issue ten returnables at €3 cost and €5 refundable charge. Receive four in good condition under a stock-return policy. Restore €12 of cost, leave six in custody and show €20 eligible for credit against €50 charged. After issuing that credit €30 of charges remain on the six units. A paid charge still requires a separate refund or allocation. Test loss, damage and an excessive return. No automatic cash movement.

**Closure and correction.** Register returned documents independently. Verify the two returned goods at the warehouse. Test redelivery without billing again where permitted, a planned pickup against the second of two identical item rows, and damaged goods held pending review. Require evidence for each physical item and each deposit or refund. A wrong invoice, an unresolved clearing mismatch, missing sync, a draft handover or a failed posting must show its own blocker. Two cashiers cannot accept one collection twice. Test an authorised bounded exception and a refused self-approval. Only an expressly permitted missing-sync exception may cover that sync discrepancy. It cannot cover a failed posting.

In the first handover case, transfer the remaining €2 from driver clearing once on actual receipt. In the count variance case, verify the approved exception and its exact scope. Confirm documents, goods, money and technical checks under the route lock. Seal one Feedback snapshot. Replay close, restore a backup, then deliver a late event. Require review, an independent approval into an open session where applicable, a linked adjustment in an authorised period and an unchanged original closure. Reconcile REP18 and REP19 to GL, stock, customer, driver and cashier totals. Test a legacy Completed run with missing proof of reconciliation. It stays historical or under review with no fabricated closure or postings.

**Pickup and output checks.** For one customer with two pickup addresses, include only one in the first run. Show the omitted visit and reason in the pack. Race creation of the same Collection Note, issue it once and reconcile expected, handed over and returned documents. Preserve original output. Confirm a second address stays available and any mandatory omission prevents dispatch.

**Group delivery.** Dispatch a paired sale from the seller's Transport Route. Require separate buyer receipt evidence. A driver changing companies cannot use the first company's pending events, pickups or cashier balance in the other. Preserve company-specific originals and settlement. Block any configured shared resource conflict without disclosing protected assignments.

<a id="q14"></a>

## Q14 · Correct a rebate only once

**M3-T27 · R01–R03, S07, F08 · A26, A31, A42 · Review page 8**

Apply a flat 5% to €1,000 net-of-tax sales less €100 excluded goods and €100 eligible returns. The €800 basis earns €40. A linked €100 later return makes €700 eligible and €35 earned. Post only the €5 reduction. A rerun creates no additional entitlement. An excluded return changes nothing.

Freeze the agreement and version, source line shares, eligibility, exclusions, tier boundaries, overlap priority, tax treatment and accrual recognition date. Exercise both sides of a tier, competing agreements, stale inputs, approval and correction after payment. Link a recoverable difference or offset to the original settlement under the selected rule. The same share may fund a customer credit **or** a payable exactly once. Distinguish accrual, deduction, payment, tax and correction in contribution and GL.

### Customer Rebates · agreements, review and settlement

Use the [commercial workflow](INSIGHT_BUSINESS_WORKFLOWS.md#rebates) under M3-T27 with T08–T10, T12–T14, T23/T24 and T32. Use a fresh fixture for each row and record the precise settings. For each financial result reconcile the source row, claim, approval, posting, balances, tax, allocations and contribution.

| Scenario | Required observations |
| --- | --- |
| Validation and maintenance | Reject gaps, overlapping bands, wrong scheme or beneficiary and missing conversion. Remove validation with a reason. Preview bulk expiry, copy, update, revalidation and cash-discount policies. Freeze claimed terms. Copy and revise with dated selection changes. Separate ordinary, invoice-line and grant exclusions. |
| Ownership | Represent one entitlement in both CRA and TIA. Earn once on the selected owner. Permit a separate valid entitlement. Hold conflicting owners. Test transfer in a spanning period, late approval and a return after transfer against the original claim. Preserve prior credits. |
| Priorities and units | On €100, an in-priority 10% reduces the next group's base to €90. Its 5% earns €4.50. Reset the next line to €100. Test tied peers and an out-of-priority term. Two cases of six at €0.25 per unit earn €3. Test fixed award, signed reversal, exact unit refusal and both sides of each boundary. |
| Threshold and return | Use 3% on the full monthly base from €1,500. The first €1,000 contributes with zero award. Another €1,000 raises total entitlement to €60. An unchanged retry adds zero. A valid €600 return reduces the base to €1,400. Reverse €60 once. If paid, show the recoverable amount and link it to settlement. Repeat boundary tests for every supported period. |
| Period review | At €1,400, an authorised omitted €200 row makes €1,600 and a €48 award. Recalculate the entire month. Invalidate approval after a further change. With the original fixture restored, approve and record just the €48 difference once without posting. Refuse backdated prospective terms, direct account edits, stale statements and an unsupported history cutoff. |
| Prior credit | Match an eligible standalone posted stock-neutral Sales Invoice return for €40 against an approved €100 statement. Require €60 available, unchanged GL, VAT and AR, and no new voucher. Deny wrong customer, date, tax, account or dimensions, partial row mapping, reuse, a free-text credit or a journal. Race AP and customer credit for the remainder. Consume at most €60. |
| Taxable payable | With the source-rate policy, three taxable €10 claims at evidenced 0%, 5% and 18% give €0, €0.50 and €1.80 VAT. Verify €2.30 tax and €32.30 payable. Block missing tax evidence. Reconcile payment independently. No automatic loan reduction. |
| Restart and disposal | Use two customer groups and fail the second. Preserve the first voucher. Do not dispose of balances yet. Add a new claim and resume only the failed group from the frozen set. Block changed selected inputs. Separately test turnover cap zero, partial cap, carry, forfeit and cancel with dates, accounts and no second disposal. |

Compare ordinary explanations and restricted simulation traces. Deny self-approval, a revoked operator and unauthorised cross-company inquiry. Retry after an unknown commit outcome. Check correct original and recovery links and one net financial effect.

**Group-wide Customer Rebates.** Use two eligible external sales of €1,000 from different companies. At a shared threshold of €1,500 the pooled 3% benefit is €60, allocated €30 per company. Under a local-only rule both are zero. A €600 eligible return causes a €30 reduction in each company under the pooled policy. Lock one book, then resume only the outstanding correction. Prove that one company's posted credit cannot pay the other's share. Reconcile the approved allocation, rounding, prior payments and any held recovery.

<a id="q15"></a>

## Q15 · Reproduce month-end and management reports

**M3-T13, T15, T23, T24 · M02, F01, F06–F08 · A15, A27–A31 · Review page 9**

For each enabled REP01–REP35 definition record formula, granularity, scope, recognised dates, effective and recorded cutoffs, timezone, currency and rate, exclusions, authority, drill path, independent expectation and control total. Export and screen must apply the same filters and permissions. Store issued versions so late postings never silently rewrite them.

| Check | Expected outcome |
| --- | --- |
| Customer and supplier history, REP06–07 | Invoice €100 on 20 December, receive and apply €60 on 5 January, undo €20 of the allocation on 8 January. At those day ends show open amounts €100, €40 and €60. On 8 January show €20 unapplied, net €40 due. Mirror for suppliers. Later settlements may appear in linked history only at the earlier cutoff. |
| Contribution, REP15 | Gross €180 less discount €20, return €10 and earned rebate €25 gives €125 revenue before €100 cost. Contribution €25. State recognition and attribution dates. Do not deduct rebate payment again. Show original, as-of, latest attributed and labelled imported legacy profitability separately. Only booked facts drive GL. |
| FX, F06 and REP01 | USD 100 at €0.90 starts at €90. Revaluation at €0.92 gives €92 carrying amount and €2 gain. Settle at €0.95 for €95. Incremental net gain €3, cumulative €5. Show separate reversal, realised/unrealised and reporting currency entries as configured. |
| Cash outlook, REP05 | Show actual historical cash movements separately from the forward projection. Choose horizon, bank accounts, opening checkpoint, expected collection dates, planned payments and scenario exclusions. €500 confirmed plus €200 expected less €125 planned gives €575 forecast. Exclude settled items and avoid counting commitments converted to actuals. |
| Working capital, REP04 | On one cutoff and currency basis subtract mapped current liabilities from mapped current assets. Show included accounts and exceptions. €1,200 less €500 gives €700. Drill each side to the trial balance. No forecast writes to GL. |
| Stock and open stages, REP11–14 and REP17 | Use Q03, Q04 and Q06. Attribute every difference to a source, date and account. Require zero unexplained differences. Never hide a pending receipt, bill, return, credit or cost batch with netting. |

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Place a matching row beyond 200. Compare full authorised grouped totals, selected cells, a later page, source navigation, full filtered export, print and PDF at one cutoff. Change the data concurrently and prove snapshot consistency.

**[Finance pack](INSIGHT_BUSINESS_WORKFLOWS.md#finance).** Reconcile REP20 from eligible sales and exclusions to held, earned, accrued, credited, payable, paid, forfeited, cancelled and open amounts. Trace original source cost plus dated adjustment by invoice row as of two cutoffs. Show imported, booked and latest cost separately. Reconcile GL, customers, suppliers, stock, VAT, cost of sales, contribution, rebates and selected loans to independent controls. Assign each variance a document, value, owner and resolution. Test any enabled VAT approval by changing group, effective interval, direction and code.

### J14 and REP29 · Three-company consolidation

Use [the line-by-line consolidation example](MULTI_COMPANY.md#examples). Reconcile company books and group translation to the trial balance, financial statements, cash flows, AR/AP detail and summaries, inventory and contribution. Verify €1,000 reciprocal elimination, €160 unrealised profit deferral, €900 external sales, €360 cost of sales, €540 gross profit, €240 remaining inventory and €1,340 assets. Group adjustments change no member voucher, tax, inventory or balance. Sell the final four units next period and release €160 once.

Compare the [customer and supplier statements](MULTI_COMPANY.md#reports) at consecutive cutoffs. The combined open amount changes from 170 to 130 after the first company settles 40. Confirm the second company's 70 is unchanged, and the earlier statement still shows 170. Test a dated membership change against an issued report and an open pair.

Verify duplicate group membership rejection, dates, currency, rate direction, mapping gaps, one missing leg and a subsequent restatement. Translate 100 at 0.90 plus 50 to 140. Preserve that approved result after a new rate changes the draft to 145. Re-run identical inputs without duplicate journals. Grant a restricted subset and confirm no full-group issue or back-calculation of hidden balances. Compare exports and permissions to the same snapshot.

<a id="trading-run"></a>

### SP56 · One purchase, a sale, a late cost, a return and a rebate

Run [the source facts](trading/TRADING_SCENARIOS.json) on a fresh book. Use exact decimal amounts rounded half up to cents, FIFO, immediate attribution of cost changes, 10% illustrative tax on sales and purchases, full input recovery and no tax at rebate accrual. These are fixture settings. Compare actual records to the [event-by-event result](CORE_SALES_AND_PURCHASING.md#sp-section-20). Do not post the expected journals manually.

| Fact entered through the product | Required inspection |
| --- | --- |
| Open €200 cash against capital. Receive ten at €10. | €100 inventory against €100 GRNI. No supplier bill yet. |
| Dispatch six. Invoice at €20 each less 10% then 5%. | Unit €17.10, net €102.60, output €10.26, AR €112.86 and cost €60. Interim clears. Four remain at €40. |
| Bill all ten at €12 plus input tax. | Debit GRNI €100, stock €8, cost €12 and input tax €12. Credit AP €132. No second receipt. Four now worth €48. |
| Take back one of those six. Issue and apply the linked credit. | Restore stock at corrected €12. Reduce revenue €17.10 and output tax €1.71 against AR €18.81. Five units worth €60. Cost of sales €60. |
| Collect €70, pay €100 and accrue a 5% Customer Rebate on €85.50. | Cash €170, AR €24.05, AP €32, input €12, output €8.55, accrual €4.28 and profit €21.22. No rebate cash or credit implied. |
| Reconcile close. Settle the two trade residuals next month. | Both sides €257.50 with net tax in this test. Next cash €162.05 and zero customer and supplier residuals. Reproduce the original period unchanged. |

Repeat with a duplicate attempt, interrupted reply and authorised correction on a copy. Inspect direct and related effects, gross quantities, original prices and cost attribution at both cutoffs. SP56, FC31 and SW52 use independent books on the same build. SP57 requires dated Sales and Purchasing decisions, independent Warehouse and Finance approvals and real operator evidence. All results remain pending.

<a id="finance-month"></a>

### FC31 · Execute one complete book before M3 sign-off

Use the [22 ordered events](finance/CORE_FINANCE_MONTH.json), [posting explanations](CORE_FINANCE.md#month) and [run instructions](finance/README.md) as independent expectations. Start with a clean book, execute the inputs through Atlas and map each command to the resulting IDs. Inspect each transaction, distribution, stock value, tax, signed party item, allocation and reversal. No posting on a match alone.

| Checkpoint | Required observations in the example EUR book |
| --- | --- |
| Receipt, bill, delivery and invoice | 22 units valued at 252. Unbilled receipts 48 and delivered goods awaiting billing 20. No duplicate goods or cost. |
| January settlements | Gross customer items 171 less unapplied 20 give net AR 151. AP 72.40. Bank statement 1,075 less outstanding payment 100 agrees to book 975. |
| January result | VAT payable 12.60, accrued rebate 9, revenue 201 and expenses 105. Profit 96. Closing trial balance 1,642 each side. Gross postings including opening 2,442.40 each side. Assets 1,508 equal liabilities 172 plus equity including profit 1,336. |
| February | Reverse the 30 accrual once. Apply unused 20 and new receipt 151. AR zero, bank 1,126 and AP 72.40. Reissue January unchanged. Exclude all later-dated invoices and settlements. |
| Independent variants | On a fiscal copy transfer 96 once, reject direct posting to a locked period, approve reopening and post an additional expense of 6. Reclose to a cumulative 90, preserving the original 96 version. Reconcile the new opening once. Run J14 separately. |

Compare authorised outputs and restored books at both cutoffs. Do not mix the independent Q03, Q04, Q06, FX, fiscal or group variants into these fixed expected totals. The [mandatory decision](CORE_FINANCE.md#gates) also covers the other applicable finance checks.

**SW50.** Match the [five inventory-related events](stock/STOCK_SCENARIOS.json) to the complete FC31 month at the same cutoff. After receiving ten at €12, billing six at €14 must clear €72 of GRNI and add €12 without another receipt. Reconcile final 22 units worth €252, GRNI €48, delivered asset €20 and cost of sales €60. Trace each amount to its actual voucher and source row. Q06 and SW52 use separate books.

<a id="q16"></a>

## Q16 · Start trading after an import

**M3-T04, T32, T33 · A04, W10, M02 · A36, A37, A43 · Review page 9**

Declare **per adapter** which routes are offered, supported history range, retained source IDs, continuation rules and which actions are view-only, reversible or eligible for a new return. Preserve both product requirements across releases. Explicitly defer any unqualified route and exclude it from claims.

- Opening only loads approved balances, open obligations, reservations, age and residual layers. Keep unavailable history visibly unavailable. An approved continuation basis is required for a return without attributable historical cost. Otherwise block it for review.
- Full history preserves supplied movements, allocations, voucher lines, costs, settlement and correction dates. Never replay new posting rules over old facts. Verify cutoff ownership between history and openings with a deliberately overlapping input.
- For every advertised route use two differently mapped synthetic businesses plus a fresh book. Interrupt staging and commit, retry and compare source counts and totals by entity, account, currency, period, party, item and valuation scope. Reconcile debits and credits separately, taxes, remaining layers, allocations and adjustments. No unexplained differences or historical sends.
- Finish a partially billed order, collect the rest of a partially paid invoice, settle a credit, return an old item and close the period. Re-run after isolated restore. Keep actual customer data and cutover approval outside product acceptance.

**[Owner transfer and history](INSIGHT_BUSINESS_WORKFLOWS.md#migration).** Reimport after a CRA default change. Retain the original key, effective owner and earlier history. Refuse a non-equivalent group, item or cash-discount conversion. Test a period across cutoff and a late return. Preserve an archived reference with no new earning. Import a separate €100 obligation already settled for €70 and prove exactly €30 remains after retry, upgrade and restore. Verify imported invoice copies retain provenance and are distinguishable from issued originals.

**Company migration.** Rehearse the [single-book upgrade](MULTI_COMPANY.md#migration). Preserve numbers, documents, drafts, locks and pending work. Stop ambiguous legacy rows and recover from interruption. Never join companies from matching names or email. Import independently, map shared identities, pair outstanding lines, preserve opening balances and prove an isolated rollback.

<a id="q17"></a>

## Q17 · Qualify operations on the actual candidate

**M3-T31–T36, M4-T01–T06, T08–T11 · A34–A38, A40, A43 · Review pages 6 and 10**

- Before measurement record client, server, pin, schema, hardware, network, concurrency, dataset, cold/warm state, repetitions, thresholds and owner in the baseline. The existing five-line invoice target of 1.5 s at p95 remains provisional pending real-device confirmation. Measure submit to authoritative confirmation end to end.
- Agree and measure numeric budgets for simultaneous posting and conflicting edits, report p95, import rows/minute, close duration, resource peaks and interrupted-job recovery at declared volumes. Report error and retry counts, exclusions, tail latency and raw observations. Unset or missed thresholds keep the affected claim open.
- Test total host loss with the documented objectives of at most 24 hours data loss and four hours to restored service. Obtain business acceptance of actual exposure or agree stricter targets and prove them. Measure last recoverable committed event through failure, and outage to verified availability. Include attachments, credentials and mappings, pending work, audit, devices and report checkpoints. Keep integrations paused until the restoration and lost-record report are reconciled. Revoke a device and test alerts, rollback, mixed-version clients and resumption without duplicate external effects.
- Require the exact signed build, backend and configuration for platform, privacy and release claims. Preserve release evidence, regression case, changed revisions and sign-off on retest. Use focused local tests and the existing [manual CI policy](../CI_POLICY.md). One coordinated hosted round at each candidate, additional runs for changed candidates, failures or required evidence unavailable locally.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Exercise the [desktop workloads](DESKTOP_WORKFLOWS.md#dt01) on native builds. Include 100,000 ledger entries, 500 editable lines, mixed display scaling and a physical monitor disconnect. Measure p95 first usable page, typing, filtering, page change and export alongside memory, frame times and bounded fetches. Predeclare numeric budgets.

**Group operations.** Agree a local performance budget before measuring repeated warm company switches, cold bootstrap, simultaneous windows, stock comparison and REP29 at declared volumes. Verify no routine sign-in, redownload or restart on an authorised warm switch. Capture elapsed time, memory, queue age and recovery checkpoints. Replace a device and restore participants at different checkpoints. Reconcile each local store and pending pair before resuming.

**FC33 and FC35.** On a controlled copy restore a checkpoint with unresolved operations. Introduce a missing 7 debit and an unrelated extra 7 in derived data only. Require two independently traceable discrepancies. Rebuild and compare twice. No second vouchers, bank messages, emails or stock effects. Reconcile before resuming. Repeat on production-shaped backups for M4.

<a id="q18"></a>

## Q18 · Required retail, pilot and deployment activation

**M3-T04, T30, T35, T36 and M4-T07, T08, T11 · A28, A31, A38, A41–A43 · Review page 10**

Product acceptance requires [the complete retail run](#retail-run) and [RT01–60](retail/RETAIL_ACCEPTANCE.csv). Include an operating outlet in the same three-company pilot. An isolated P3 session does not satisfy live trading or replace the M3 physical device decision.

Keep the [P1–P10 pilot](../team/TEAM_1_0_SCOPE_AND_PILOT.md) and four weeks including a real month-end. At M3 selection, record the pilot's enabled modes and P3 environment. If the deployment uses POS, run the one-hour offline till scenario there. Otherwise qualify P3 in a separate POS-enabled setup on the same candidate and run a separately agreed disconnected draft/recovery scenario in the actual deployment. Keep the two records distinct. Never enable a till for the customer just to pass the test. P3 stays open until proved.

Record multiple roles and devices, timed reconnection and stock convergence, revocation, lock/reopen denial, recovery and alerts. Reconcile normal trade, contribution, inventory close, tax, allocations and selected route, returnable and rebate cases with the accountant. Obtain dated written pilot approval. Unresolved posting, privacy, history or recovery blockers and missing real-user evidence prevent acceptance.

**Desktop check · [DT01–DT14](DESKTOP_WORKFLOWS.md).** Include the desktop journeys within the existing four weeks. Observe order entry, lookup beyond 200, Excel hand-off, month-end comparison, multi-window recovery and printing. Record errors, timings, assistance, operator and accountant decisions and signed-build retest evidence.

**Transport pilot.** Include [Q13](#q13) within P1–P10 and the same four weeks through month-end. Observe a real route from sales lines to closure, warehouse scans, driver disconnection and handover. Use controlled exercises for failures and denied actions outside live postings. Sign off on the exact pair with the warehouse, route supervisor, cashier and accountant.

**Insight business acceptance.** Include Q03, Q05 and Q11–Q16 under P1–P10 in the existing signed four-week pilot through month-end. Reconcile the free-text balance and Customer Rebates run with the accountant. Document the selected options and any controlled substitutes. For the required retail profile compare the same published terms in grid, basket, checkout, offline receipt and return after a price change. Retain the original version on return. Run failure and recovery exercises on a controlled copy.

**Required three-company pilot.** Follow [the group acceptance plan](../team/TEAM_1_0_SCOPE_AND_PILOT.md#company-pilot) within P1–P10. Require real roles and concurrent devices, independently reconciled local closes, paired trade, matched balances and a signed REP29 run on the same release through month-end. Deliberate failure exercises stay on controlled copies. Keep a fresh single-company regression. A rehearsal alone cannot close the pilot.

**FC34.** The independent accountant reconciles all three member closes and the issued group result in the existing pilot. Document live outcomes and controlled year-end or recovery rehearsals separately. Require corrected and retested discrepancies and the final candidate decision in the [M4 evidence record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence).

**SW47 and SW48.** Follow the [stock and warehouse pilot](../team/TEAM_1_0_SCOPE_AND_PILOT.md#stock-pilot). Preserve the accepted M3 controls, P1–P10, FC34, three companies, operational extension evidence and a full four weeks through a real month-end. Requalify affected M3 or M4 decisions on changes before final approval.

<a id="q19"></a>

## Q19 · Solo after Team

**Deferred Solo A39, J10 · L01–L10 · Review page 10**

Use the [owner usability protocol](../release/USABILITY_TEST_PROTOCOL.md). Begin with a blank business offline and include trading and service examples. Require plain-language setup, customer and product creation, immediate and later payment, expenses and bills, unpaid work, return versus refund, counting and offline accountant handover. Have owners explain sales versus cash and returned goods versus refunded money. Reconcile the saved pack to source documents and disclose missing items. File backup is a separate task. No financial vocabulary, account selection or outside help should be necessary. No dedicated Solo delivery or observation gate enters M3 or M4.
