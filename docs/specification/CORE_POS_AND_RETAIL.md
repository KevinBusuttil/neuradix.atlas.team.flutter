# Atlas Team · POS and retail management

**Specification 1.21 · Mandatory Team CRM.** Apply [CRM identity and contact controls](CORE_CRM.md#identity) at assisted checkout and channel import. A shared email, buyer name or loyalty card cannot activate credit or permission. Preserve offline POS authority. Reconcile actual sales and returns once under CR03, CR35, CR40 and CR42.

**Specification 1.18 · Screen edition 1.16 · 2 January 2027 · Team first · Application acceptance pending**

[60 checks](retail/RETAIL_ACCEPTANCE.csv) · [Findings](retail/RETAIL_FINDINGS.csv) · [Accounting decisions](retail/RETAIL_POSTING.csv) · [Technical design](retail/RETAIL_COMMANDS.md) · [Worked examples](retail/RETAIL_SCENARIOS.json) · [Task mapping](retail/RETAIL_WORKSTREAMS.csv) · [How to verify](retail/README.md)

<a id="gates"></a>

## Required retail outcomes

**Standard POS and retail management are mandatory for the M3 release candidate.** Product qualification covers the full store-to-bank journey and continuation after an interruption. Activation is a company decision. Use native Flutter and the Rust/PostgreSQL Team authority. Retain two milestones, the five workstreams and [minimal manual CI](../CI_POLICY.md). The functional controls, command rules, accounting decisions, procedures and task assignments in this contract are binding. References to reviewed behaviour, fixtures and earlier builds describe the starting point only. Specialist variants, integrations beyond the qualified set and local certification require independent approval.

| Decision | Evidence on the same recorded Flutter and backend pair |
| --- | --- |
| M3-T35 · 24 March | Pass RT01–56, resolve every M3 aspect of R01–28 with linked evidence and reconcile RV01–32, including refusals and events with no posting. Prove two unrelated profiles, linked companies, a clean book and inactive retail. Exercise opening-only and full-history continuity independently. |
| M3-T36 · 26 March | Pass RT57 with real operators and two physical tills, a full hour disconnected, recovery, concurrent claims and independent operating and accounting decisions. Core gaps block RC. |
| M4 · Entry, live operation and release | After M3 pass RT58 before pilot, RT59 through a real month-end in the three-company pilot and RT60 on the signed release pair. Preserve the separate P3 obligation. An inactive deployment cannot replace live outlet evidence. |

Apply [independent engineering](INDEPENDENT_ENGINEERING.md) to design, inputs, expected results and sign-off. Use synthetic, client-neutral cases. Keep customer records, account mappings, credentials and sensitive payment evidence outside the product and issue tracker. For ownership and prior obligations use the [single Team register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#retail-evidence), [Flutter journeys](USER_FUNCTIONAL_SPECIFICATION.md#retail-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#retail-authority) and [worked reconciliation](WORKED_ACCEPTANCE_CASES.md#retail-run).

## Contents

1. [POS and retail management](#rt-section-1)
2. [Scope at the 1.17 review](#rt-section-2)
3. [The amount shown before payment](#rt-section-3)
4. [Where did the card money go?](#rt-section-4)
5. [What a Z report must certify](#rt-section-5)
6. [Which register is this?](#rt-section-6)
7. [From shelf label to stock unit](#rt-section-7)
8. [Prices, promotions and parked baskets](#rt-section-8)
9. [What happens when the connection drops?](#rt-section-9)
10. [Can yesterday’s sale be returned today?](#rt-section-10)
11. [Gift value, points and coupons](#rt-section-11)
12. [Beyond the checkout counter](#rt-section-12)
13. [A cashier’s Flutter workspace](#rt-section-13)
14. [One shift, from opening to bank](#rt-section-14)
15. [Return one item the next day](#rt-section-15)
16. [From terminal to merchant payout](#rt-section-16)
17. [What survives an interruption?](#rt-section-17)
18. [The required host contract](#rt-section-18)
19. [Sales import without double posting](#rt-section-19)
20. [What Finance must sign](#rt-section-20)
21. [Deliver within the five workstreams](#rt-section-21)
22. [What would make retail ready?](#rt-section-22)

<a id="rt-section-1"></a>

## 1. POS and retail management

**Decision brief** · Atlas Team   /   2 January 2027

**Keep the native Flutter till and Rust posting service. Require the complete store-to-bank workflow before accepting M3. The current evidence does not establish a retail-ready product.**

Atlas has implemented meaningful retail functions. A cashier can build a basket, take a payment and issue a receipt. The system can reduce stock and later confirm an offline sale. The biggest risk is that the amount requested, money retained and accounts posted can disagree even when the journal balances.

| Decision | Required outcome |
| --- | --- |
| Correct the sale first | Use a single accepted price and tax calculation. Preserve cash presented, change given, net drawer cash and card clearing as separate facts. Retain the actual operator and assigned outlet. |
| Finish the shift | A manager must be able to reconcile receipt numbers, counts, movements, returns, unsettled transactions and variances. Rust must confirm the final close without repeating revenue. |
| Prove continuity | Restore a partially settled day and refund a prior purchase exactly once. Reconcile outlet, stock, card payout, liabilities and financial books. Preserve the existing one-hour offline exercise. |
| Control the scope | Require the standard profile in the product. Each company can keep retail inactive. Maintain the existing two milestones, five workstreams, migration priority and manual CI. |

### Read the evidence

Sections 2–5 show what exists and the first discrepancies to reproduce. Sections 6–13 cover operating controls. Sections 14–15 give a two-day numerical acceptance case. Sections 16–22 cover settlement, design, adoption and release.

> The review records 28 findings. Nine conflict with the required standard, ten are partially covered and nine lack sufficient proof. These counts describe the starting evidence. Completion depends on candidate results.

*[Team 8346de8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/8346de8843ba74c0c78aceed461847715235a09b)   /   [Rust 5f423bd](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/5f423bdcf9d2a3920990af2ed525a216316b74b5)   /   [Scope at review](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L95-L124)   /   [M3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)   /   [M4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)   /   Application qualification pending*

<a id="rt-section-2"></a>

## 2. Scope at the 1.17 review

**Evidence** · Specification 1.17   /   User edition 1.15

**The earlier scope left POS selectable. It also required a disconnected till exercise. Passing that exercise would still leave cash-up and other retail obligations open.**

| Evidence | What it establishes | What still needs proof |
| --- | --- | --- |
| [F21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L231), [G17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L393), [BP09](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/BUSINESS_WORKFLOW_PRIORITIES.csv#L10) | Sales, returns, tenders, loyalty, retail import, offline work and once-only posting are named. | A complete contract for who owns each event, how much remains and how exceptions are resolved. |
| [O11 and O12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2937-L2993), [REP26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L466) | Roles, intended interactions, tender and shift outcomes are described. | Register assignment, physical devices, authoritative close and financial evidence at working volume. |
| [Offline policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_POSTING_AUTHORITY.md#L97-L132) and [fixture 0010](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/fixtures/accounting_contract/0010-pos-and-delivery.json#L44-L78) | Real code and tests cover cash posting, tax, inventory and receipt confirmation. | Sale-to-bank allocation under split payment, returns, cash custody and customer liabilities. |
| [Task 32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32), [Q18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/WORKED_ACCEPTANCE_CASES.md#L495-L503) and [P3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#L161-L170) | Qualify enabled POS. Run at least an hour offline on the same candidate, separately if necessary. | Require a complete retail business case before M3 and prove actual month-end controls in M4. |

### Review method

The review checked the linked Team and backend revisions, the [client pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/tool/team_backend.pin), specifications, all 49 Team issues and representative tests. Backend source, SQL and test files match the [pinned revision](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa). Historical [app validation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/actions/runs/52948121844) and [backend checks](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/actions/runs/52948207457) concern earlier commits. The latter shows passing database and memory test jobs and a restore tool setup failure.

> This is static code review plus independent reference calculations. No Atlas executable, PostgreSQL instance, payment processor, live printer or physical till was operated. Test source and past runs cannot certify this candidate.

*Conflict means an observed path or release rule disagrees with the required outcome. Partial means working elements exist. Unproven means the complete outcome was not established.*

<a id="rt-section-3"></a>

## 3. The amount shown before payment

**Checkout risk 1** · RT13–14   /   Tax-inclusive pricing

**A cashier can be asked for more than the saved invoice total. Reproduce this before adding further promotion logic.**

Set a test profile to prices inclusive of tax. Load an item at €11.80 with an illustrative 18% rate, quantity two, no discounts, one tax code and no other charges. Use an ordinary cash sale. The rounding here follows the observed two-decimal calculation.

| Calculation | Amount | Source of the result |
| --- | --- | --- |
| Entered basket | €23.60 | Two units at €11.80 each. |
| Current preview path | €27.85 | The till passes €23.60 to the default exclusive calculation. Adding €4.25 produces the displayed amount due. |
| Saved inclusive path | €23.60 | The checkout carries the inclusive flag. The save calculation extracts €3.60 from €23.60, leaving net sales of €20. |
| Difference to resolve | €4.25 | An exact-card operation based on the first figure would request too much. A cash operation could leave change unexplained. |

### Why the paths diverge

The [preview](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L206-L213) calls the [tax engine](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/ledger/hub_tax_engine.dart#L27-L64) without its inclusive option. The [payment dialog](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L451-L464) uses that result. The [draft](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L366-L383) carries the option and the [save hook](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/ledger/hub_interceptors.dart#L171-L195) supplies it. The saved path also considers tax defaults which the simple screen calculation may not have used.

### Required correction

Generate a versioned quote that includes quantity, tax code source, line allocation, discount order, rounding and validity. Use it for display, tender, receipt and saved totals. Recompute on the host. A change before issue requires agreement again. Reconcile already issued work without changing a customer receipt.

> Also test two €10 exclusive units at the same rate. Both routes must request and issue €23.60. This prediction comes from code inspection. No actual charge was observed.

*[Tax result](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/ledger/hub_tax_engine.dart#L70-L89)   /   [Backend inclusive validation](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L965-L1069)   /   [Generic tax task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16)   /   [Flutter task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31)*

<a id="rt-section-4"></a>

## 4. Where did the card money go?

**Checkout risk 2** · RT18–20   /   RV03–04

**The till can collect cash and card in one payment. The posting path still debits the entire sale to one cash or bank account.**

Use a correctly quoted €23.60 basket for this separate test. Present €10 cash and capture €15 on card. Give the customer €1.40 change. Start with €100 in the till. Exclude all other movements until the next test.

| Measure | Correct amount | What the code review shows |
| --- | --- | --- |
| Notes presented | €10.00 | The screen creates a Cash tender for the amount entered. |
| Change paid | €1.40 | The dialog shows the difference. The checkout builder stores total tendered. No matching change write was identified in the inspected sale path. |
| Cash retained | €8.60 | This is the economic increase in the drawer. The shift service sums €10 from that row. |
| Card receivable | €15.00 | The Card row survives as data. The posting branches do not use it to create a clearing leg. |
| Receipt due | €23.60 | Both financial engines debit a single account. With Cash configured, that account is €15 too high and clearing €15 too low. |

### Two different errors

The raw tender report predicts €110 in the drawer. Counting the correct €108.60 would show a false €1.40 shortage. The separate €15 classification error survives a balanced trial balance. Never add those errors together.

The [shared fixture](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/fixtures/accounting_contract/0010-pos-and-delivery.json#L47-L62) uses mode_of_payment. The [builder](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/payments/pos_checkout.dart#L108-L123) writes tender_type. The [shift reader](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_shift_report.dart#L162-L166) defaults a missing tender type to Cash. Test an imported card explicitly.

> Use cash presented less change plus confirmed non-cash value. Store gross and net movements. Refuse an underpayment, a missing method or €25 solely on a card against this sale. Do not give change from an unearned card surplus.

*[Payment dialog](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L451-L536)   /   [Tender draft](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/payments/pos_checkout.dart#L69-L123)   /   [Flutter journal](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/ledger/ledger_derivation.dart#L353-L389)   /   [Rust journal](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L1193-L1221)   /   [Shift calculation](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_shift_report.dart#L74-L105)*

<a id="rt-section-5"></a>

## 5. What a Z report must certify

**Checkout risk 3** · RT36–40   /   Cash control

**An X report answers what has happened so far. A final Z must establish which receipts, operators and cash movements the store has accounted for.**

The existing report folds submitted sales, refunds, items, tax and tender totals. It supports opening cash, counted cash and an over or short figure. The till [requests a report and then closes](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L550-L565). The [service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_shift_report.dart#L129-L146) reads sales again before writing basic local session totals. The [Team pilot scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#L94) explicitly identifies the missing server close.

| Point of control | Required behaviour |
| --- | --- |
| Snapshot | Show an authorised read without posting. Label local, unconfirmed and fully reconciled amounts separately. Compare the receipt sum with the net tender and stock totals. |
| Seal | Stop new receipts for that shift revision. Establish the final sequence range and outstanding exceptions. A concurrent sale belongs exactly once to an authorised shift. |
| Count | Allow physical handover while disconnected. Count denominations blind. Distinguish invalid or missing input from an explicit zero. Capture recount, reason and independent approval where needed. |
| Reconcile | Account for change, refunds, paid-ins, paid-outs, bag transfers, pending captures and duplicated or absent numbers. A known payout receivable can carry forward. An unknown payment remains an exception. |
| Approve | Commit a final manifest, receipt links, differences, approvals and one Z identity. Post only authorised incremental effects. A retry yields the same result. Later corrections preserve the first close. |

> A supervisor who closes while another sale is arriving must either receive the updated manifest for review or see the second sale directed to another valid shift. Displayed and committed figures must match.

*[Current shift inputs](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_module.dart#L57-L72)   /   [Cash count](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L910-L950)   /   [Existing report tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/pos_shift_report_test.dart#L8-L64)   /   [Finance close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17)*

<a id="rt-section-6"></a>

## 6. Which register is this?

**Store operations** · RT01–05   /   Assignment and custody

**The cashier must see the actual company, outlet, register, drawer, business date and operator before taking money. Reordering the available profiles must never change where a sale posts.**

The [till context](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L81-L149) loads lists with a local System Manager role set, then takes the first company and first profile independently. It chooses the profile warehouse or the first available warehouse. The [checkout call](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L366-L385) passes some defaults but omits the explicit profile ID, currency and posting overrides exposed by the builder. This does not establish a failure in the server’s own permission checks.

| Decision | Required controls |
| --- | --- |
| Enrolment | Bind a physical device to an authorised store and active assignment. Version the permitted till, series, drawer, terminal, merchant, inventory position, price list, tax settings and account mappings. |
| Identity | Sign in the actual cashier. Persist who sold, approved, counted, reimbursed and accepted custody. One operator cannot supply both sides of their own exception. Keep cost and customer data permission-scoped. |
| Business date | Use a store calendar and explicit trading cutoff. Keep wall time, time zone, operational day, accounting date and recorded time. Test a shift crossing midnight and an offset change. |
| Handover | Lock the previous workspace. Count or seal the drawer and transfer custody. Attribute every movement. A shared physical drawer needs explicit accountability and authorised overlapping assignments. |
| Numbering | Grant each device a compatible range in advance. Reject overlapping grants. Preserve issued, skipped and retired numbers through replacement. Record the last confirmed and unconfirmed positions. |

> Test two shops with the same register label in different companies. Disable the first listed profile. Reverse the order of the lists and verify receipt identity, stock, currency, outlet, cashier and ledger without changing the sale.

*[Local roles](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L16)   /   [Profile fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_module.dart#L24-L54)   /   [Flutter guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_posting_guard.dart#L85-L93)   /   [PostgreSQL binding](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/store/pg.rs#L1636-L1655)   /   [Company task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7)*

<a id="rt-section-7"></a>

## 7. From shelf label to stock unit

**Merchandising** · RT06–11   /   Store assortment

**A retail sale starts with an item the outlet is authorised to sell, in a known pack and stock position, at a price the customer can recognise.**

Atlas already [resolves a barcode, item code or identity](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_till_logic.dart#L5-L23). A repeated scan [increments the first line for the same item](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L226-L245). That is useful for identical units. A pack, a different lot, a clearance sticker or a second pricing condition can change the decision.

| Retail need | Required standard |
| --- | --- |
| Store assortment | Version the active outlet and channel catalogue, effective dates, variants, sellable units, tax class and shelf labels. Block recalls, expired or restricted goods under policy. An inactive record remains available for historical inquiry. |
| Identity | Resolve a unique eligible scan. Preserve GTIN or internal alias, lot, serial, expiry and unit where present. Reject ambiguous mappings. Distinguish two labels read in one scanner event from two deliberate separate scans. |
| Units and packs | Scan one unit, a six-pack and one more unit. Eight base units should leave when this is a UOM conversion. For a pack already assembled and stocked independently, issue only that pack. |
| Weighted stock | Support a declared scale, variable label or validated manual path. Preserve gross, tare, net weight and price unit. For 1.250 kg at €8/kg the price is €10. Reject stale or negative readings. |
| Availability | Enforce owner, position, condition, reservation and tracking rules. Show back-room stock separately. Let an authorised replenishment process move that stock to the floor. |

> A price label revision and till price should be comparable by store and effective time. Record visible differences, who resolved them and the actual terms accepted. Never silently change the original sale during a return.

*[GS1 retail guidance](https://ref.gs1.org/guidelines/2d-in-retail/1.2.0/)   /   [Inventory Profiles](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/INVENTORY_PROFILES.md)   /   [Product and stock controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18)   /   [Existing conversion task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21)*

<a id="rt-section-8"></a>

## 8. Prices, promotions and parked baskets

**Merchandising** · RT12–17   /   Customer and price integrity

**A suspended sale should resume with its own customer, lines, discounts and tax assumptions. The following customer should start with a clean basket.**

The till uses a price list and supports line rate editing and a basket percentage. Shared pricing already has [discount logic](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/pricing/price_resolver.dart#L252-L292). The [commercial specification](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/INSIGHT_BUSINESS_WORKFLOWS.md#L108) requires published terms through checkout and return. Complete this by retaining the exact revision and explanation on every issued line.

| Scenario | Acceptance decision |
| --- | --- |
| Effective price | Compare store, channel and membership precedence. On an offer change, distinguish an expired quote from a valid issued receipt. Require a recorded decision and any new agreement before taking money. |
| Stacking | Apply 10% and then 5% to €100. The result is €85.50. Define precedence for bundles, thresholds, buy-one offers, exclusive coupons and supplier-funded promotions. |
| Penny allocation | Spread €1 across three equally eligible €10 lines as €0.34, €0.33 and €0.33 using stable IDs. Returning the first line restores its €9.66 consideration on this tax-free example. |
| Park | Keep the customer, activity, quantity, warehouse, tax, offer and approved override revision. Separate unissued work from funded attempts. Restore to an empty cart or require an explicit reviewed merge. |

### Why the parking path needs a regression

[Parking](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L250-L269) clears the cart and customer in that block, but leaves the header discount. [Resume](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L307-L318) appends lines and retains any existing customer. The [service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_parking.dart#L91-L116) deletes the slip after retrieval. The [success path](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L387-L395) clears the discount but leaves the customer selection in that block.

> Park customer A with 10% off. Sell at full price to B. Restore A from two devices, interrupt the winner and recover it. Neither customer should inherit the other’s identity, price or discount.

*[Sales and pricing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11)   /   [Current profile rates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L103-L112)   /   [Parked fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_parking.dart#L51-L78)   /   [Commercial task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)*

<a id="rt-section-9"></a>

## 9. What happens when the connection drops?

**Offline continuity** · RT21–25   /   P3 remains mandatory

**Retain Atlas’s deliberate offline till exception. Protect an issued sale differently from an unissued order. Make its remaining exposure visible to the store.**

There is substantive implementation here. The [guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_posting_guard.dart#L85-L93) requires a till series. [Sync](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_sync_runner.dart#L318-L365) finds submitted local sales awaiting an official number and retries confirmation. [Rust](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L340-L375) checks the offline context. The store binds a series and the [posting branch](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L487-L495) reports a shortage on a completed offline sale.

| Before disconnect | During operation | On reconnection |
| --- | --- | --- |
| Grant the device a range, current catalogue and explicit limits for age, amount, item, risk, count and payment method. | Persist an issued receipt, tender facts, stock effects, originating actor and outgoing request together before declaring success. | Compare the complete original intent. Confirm under the same receipt number. Replace provisional projections, then verify every device agrees. |
| Identify permitted disconnected operations and independent recovery copies. | Refuse an expired grant, uncertain value redemption or unsupported card route. Never turn other Team drafts into posted work. | Quarantine changed content and revoked or locked exceptions. Reconcile under current authority without erasing the original occurrence. |

### A shortage is a real operating decision

Give two tills the last three units. Let each legitimately sell two while disconnected. After confirmation there are four sales units, a deficit of one and one owner for resolution. Account for the new unit or approved correction and any cost difference. Do not lose either receipt.

> The [existing policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_POSTING_AUTHORITY.md#L117-L132) acknowledges loss of unconfirmed work if the only device disappears. A second durable copy or an explicit bounded loss decision is necessary. A retry mechanism alone cannot recover a destroyed sole copy.

*[Authority tests](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/tests/authority_guard.rs#L254-L295)   /   [Concurrent shortage](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/tests/authority_guard.rs#L328-L375)   /   [Multi-device test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/team_e2e/team_multi_device_e2e_test.dart#L265-L288)   /   [Restore test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/team_e2e/team_restore_e2e_test.dart#L347-L391)*

<a id="rt-section-10"></a>

## 10. Can yesterday’s sale be returned today?

**Returns** · RT27–32   /   Price, goods and money

**A return must preserve the terms of the original sale while recording who received the goods and paid the refund today.**

Atlas has a [Create Return action](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/selling/hub_conversion_actions.dart#L71-L78) and a [negative-quantity draft](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/selling/hub_document_conversion.dart#L208-L243). The conversion copies the former session and omits the current till series, tax-inclusion flag and tender allocations. The Team guard requires a series. A separate step would have to supply those missing facts. I did not establish a working end-to-end refund through the reviewed register.

| Independent limit | What must be consumed |
| --- | --- |
| Goods | Original receipt line, remaining quantity, unit, serial or lot and condition. Accept back to saleable, quarantine or inspection. A goodwill credit can have no stock movement. |
| Cost | Original book and cost shares, including applicable later adjustments. A sold item on two lines at costs €6 and €8 cannot be valued safely by taking the first item match. If the second attracted €0.50 later, explain the €8.50 return. |
| Price and tax | Use original discounts, tax basis, funder and receipt evidence. Keep a remaining charge and tax balance by line. Require approval and limits for an unreceipted return. |
| Refund | Reserve the remaining refundable amount per original method. Against €15 captured, an €11.80 refund leaves €3.20 on that card. Treat unapplied credit and payment as separate states. |

### Exchange and return cases

A €14.16 replacement against an €11.80 credit requires €2.36 more. Also test equal-value exchange, cash difference, damaged goods, return to another outlet, two tills racing for the same claim and an offline original awaiting confirmation.

> Keep pre-sale void, refund, credit without goods and post-issue correction distinct. A later refund belongs in the current authorised shift. Preserve the earlier receipt and signed close.

*[Series guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_posting_guard.dart#L85-L93)   /   [Return valuation lookup](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L2085-L2108)   /   [Credit and exchange task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14)   /   [Cost owner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22)*

<a id="rt-section-11"></a>

## 11. Gift value, points and coupons

**Customer obligations** · RT32–35   /   Separate balances

**Gift cards, refund credit, loyalty points and coupons represent different customer rights. An undifferentiated “Other” payment line cannot explain the outstanding balance.**

The [tender definition](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_module.dart#L145-L156) distinguishes Cash, Card and Other. The specifications name loyalty and coupons. I found no complete issuer and programme ledger connected to those sales in the reviewed implementation.

| Instrument | Minimum behaviour and independent check |
| --- | --- |
| Gift card or voucher | Issue €50 and spend €30. €20 remains. Reject a €25 claim, including a concurrent attempt elsewhere. Preserve issuer, partial use, lost-card replacement, refund, permitted expiry and any cross-company obligation. |
| Refund credit | Convert €12 payable into store credit. Spend €7 and prove €5 remains. Prevent a simultaneous payout or second grant. Keep customer-specific credit separate from a bearer voucher. |
| Loyalty | Record earn, vest, reserve, redeem, reverse, expire and adjust with independent points and financial balances. In one illustrative material-right policy allocate €100 between €90 goods and €10 deferred reward. Half satisfaction releases €5. |
| Coupon | Protect uniqueness, validity, usage and stacking. Allocate the discount to eligible lines. For a sponsor-funded offer trace the support claim through approval, settlement and any rejection. |
| Commission | For 5% of eligible €20 net, accrue €1. Returning half leaves €0.50. Define the treatment of returns after payment. Apply separate Customer Rebate eligibility and avoid duplicate rewards. |

Accept offline redemption only under an explicitly controlled spend allocation. The safe default for an unverified shared balance is to wait for confirmation. Never assume that unused or expired value automatically becomes income.

> Require Finance to select the tax point, performance obligation, breakage and refund treatment for each programme. These examples test the chosen policy and confer no local approval.

*[F21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#L231)   /   [O11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2949-L2961)   /   [Customer Rebates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29)   /   [AASB 15, B39–47](https://standards.aasb.gov.au/aasb-15-dec-2022)*

<a id="rt-section-12"></a>

## 12. Beyond the checkout counter

**Store operations** · RT09–11 and RT43–46   /   Retail inventory

**Use the existing inventory, purchasing, delivery and finance capabilities. The missing work is to prove that a register can hand a transaction to those processes without duplicating it.**

| Operating decision | Required acceptance case |
| --- | --- |
| Replenishment | With maximum 12, three usable and two firm inbound, suggest seven. Transfer seven and receive six. Keep the remaining unit in transit or dispute. Avoid counting incoming stock twice or generating a second order. |
| Stock accuracy | Count eight where ten are expected at €6. Reconcile any sale during count. A true two-unit loss reduces value by €12. A shelf markdown changes selling price. An inventory write-down requires its own authorised basis. |
| Pickup and ordering | Reserve online and pick in store. Compete with a delivery dispatch and a walk-in sale. Release one claim. Honour any prior invoice, payment or goods issue. An expired pickup must release only unconsumed shares. |
| Returnable deposits | Collect €6 for three containers. Return two for €4 at another register. Track two physical receipts and €2 still owed under this example. Do not inflate merchandise sales or accept more containers than the policy permits. |
| Other channels | For a route collection, assisted order, service or hospitality tab, identify who owns the invoice, inventory movement and charge. Settle existing obligations once. Keep specialist operating modes separately selectable. |
| Another company | If company B handles a return for issuer A, require a permitted agency arrangement or reject. Balance each member book, preserve tax ownership and reconcile the reciprocal positions before elimination. |

> Require a report from stock loss or later cost adjustment to original store, transaction, quantities and voucher. Make receipt-level contribution explainable after cost close as well as on the sale date.

*[Warehouse and stock](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/CORE_STOCK_AND_WAREHOUSE.md)   /   [Transfer task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20)   /   [Returnables](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28)   /   [Hospitality checkout](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/hospitality/tab_service.dart#L227-L242)   /   [Inventory cost](https://www.ifrs.org/issued-standards/list-of-standards/ias-2-inventories/)*

<a id="rt-section-13"></a>

## 13. A cashier’s Flutter workspace

**Native experience** · RT26, RT47–48 and RT54–55

**Keep the checkout fast and predictable for the cashier. Give the supervisor a separate view of money in dispute, pending receipts and drawer custody.**

| Surface | Interaction and evidence |
| --- | --- |
| O11 · Checkout | Keep store, till, operator, business day and connection visible. Preserve scanner focus, keyboard navigation, large touch controls and accessible text. Display basket, tax and total before requesting funds. Use a customer view without internal cost. |
| O11 · Payment | Show due, verified payments, cash presented, change, unknown attempts and remaining amount. A decline stays in the payment view. An uncertain outcome offers status lookup. Avoid a second charge. |
| O11 · Returns | Find original receipts by authorised lookup. Use side-by-side original and remaining quantities, price, tax, condition and refund capacity. Display the new shift and any independent approval. |
| O12 · Close | Use distinct panels for custody, blind count, missing receipts, method differences, authorised variance, Z and corrections. A cashier should never need to post a manual journal to finish a routine shift. |
| REP26 · Investigation | Open the original receipt from a difference. Follow tender, journal, stock, settlement and any exception with company scope and return navigation intact. |

### A printer error is a delivery problem

The [receipt formatter](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/modules/pos/pos_receipt.dart#L28-L79) builds 80 mm text, including an optional local identifier. The [till](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L322-L355) presents a dialog and clipboard action. Qualify actual printers, scanner, drawer, card terminal, display and any supported scale. Record issued, uncertain, printed and copied output separately.

> After a paper jam, keep the financial receipt. Show the uncertain output, search the original and issue a logged copy if appropriate. Retain the prior template and avoid exposing payment credentials or customer information.

*[O11 and O12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L2937-L2993)   /   [Output template controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/ATLAS_STUDIO.md)   /   [Extension boundary](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/EXTENSION_FRAMEWORK.md)   /   [Physical acceptance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38)*

<a id="rt-section-14"></a>

## 14. One shift, from opening to bank

**Worked ledger** · Day one   /   RT56   /   Synthetic EUR

**Start with €100 in the drawer, €50 in the safe and ten units worth €6 each. Opening assets and capital are €210. Use a single company and one book.**

The test sale is two units at €11.80 including an illustrative 18% tax. Take €10 cash and €15 card and give €1.40 change. For clarity all other movements below have no additional tax. Cards are confirmed and the outlet uses perpetual stock accounting.

| Event | Debit | Credit |
| --- | --- | --- |
| Sell two units | Drawer €8.60 and card clearing €15.00 | Sales €20.00 and output tax €3.60 |
| Issue inventory | Cost of goods sold €12.00 | Inventory €12.00 |
| Replenish float | Drawer €20.00 | Safe €20.00 |
| Remove sealed bag | Cash in transit €50.00 | Drawer €50.00 |
| Receive bag | Safe €50.00 | Cash in transit €50.00 |
| Approved paid-out | Operating expense €5.00 | Drawer €5.00 |
| Approve shortage | Cash shortage €0.60 | Drawer €0.60 |
| Match card payout | Bank €14.55 and fee €0.45 | Card clearing €15.00 |

### What the cashier and accountant should see

Before count, €100 + €8.60 + €20 − €50 − €5 = **€73.60**. The count is €73. Approval explains the €0.60 shortage. The safe is €80. Inventory is eight units worth €48. The €15 receivable can remain open at Z until the actual payout arrives.

Gross profit is €8. Deduct €5 expense, €0.60 shortage and €0.45 fee to obtain €1.95 in this deliberately small example. The Z does not create another sale.

> After payout, the unclosed trial balance is €233.60 on each side. Check every account. A balanced total alone cannot identify a card posted to the drawer.

*RV01–13   /   Synthetic acceptance data   /   [Posting profile](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10)   /   [Cash and bank](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15)   /   [Independent decision](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37)*

<a id="rt-section-15"></a>

## 15. Return one item the next day

**Worked ledger** · Day two   /   Compare history with opening-only

**Refund €11.80 to the original card in a new shift. Inspect one returned unit, put it back into saleable stock at €6 and keep the previous shift unchanged.**

| Event | Debit | Credit |
| --- | --- | --- |
| Accept credit | Sales €10 and output tax €1.80 | Customer refund payable €11.80 |
| Receive inventory | Inventory €6 | Cost of goods sold €6 |
| Confirm repayment | Refund payable €11.80 | Card clearing €11.80 |
| Match bank debit | Card clearing €11.80 | Bank €11.80 |

### Reconciled position in euros

| Balance | Day 1 Dr | Day 1 Cr | Day 2 Dr | Day 2 Cr |
| --- | --- | --- | --- | --- |
| Drawer and safe | 153.00 | — | 153.00 | — |
| Inventory | 48.00 | — | 54.00 | — |
| Bank | 14.55 | — | 2.75 | — |
| Cost of goods sold | 12.00 | — | 6.00 | — |
| Expense, shortage and fee | 6.05 | — | 6.05 | — |
| Capital | — | 210.00 | — | 210.00 |
| Net sales | — | 20.00 | — | 10.00 |
| Output tax | — | 3.60 | — | 1.80 |
| Trial balance | 233.60 | 233.60 | 221.80 | 221.80 |

Remaining stock is nine units. Gross profit is €4. After the other charges, the two days show a €2.05 loss. One item remains returnable, but only €3.20 remains on the original card. Any further refund must respect the retained cash and approved alternative route.

> Repeat from an opening captured after Z but before the payout. Carry €15 in clearing and the two sold units’ rights. Match the payout, process one return and obtain exactly the same closing balances.

*RV14–18 and RV31–32   /   Example before profit transfer, with returns netted against sales   /   [Migration task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)*

<a id="rt-section-16"></a>

## 16. From terminal to merchant payout

**Payments** · RT20, RT31 and RT41–42

**A card amount entered by a cashier is evidence of what was keyed. Settlement requires a traceable payment result, the provider’s batch and the bank movement.**

The reviewed [dialog](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/screens/pos_till_screen.dart#L451-L536) collects numbers. The backend has [invoice payment link and webhook work](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/pay.rs#L88-L125). That is useful adjacent infrastructure. The complete card-present sale, refund and settlement chain still needs qualification.

| State or event | What the system must do |
| --- | --- |
| Before collection | Create one scoped intent with amount, currency, terminal, merchant, receipt and safe reference. Persist it before contacting any external service. |
| Unknown result | Keep that amount on hold. Look up the original status. If it was captured, link it. If definitely declined, permit a new attempt. A later successful callback cannot create a second payment. |
| Split failure | If one leg succeeded, retry only the open amount or unwind the captured share with evidence. A failed checkout cannot erase the original payment obligation. |
| Offline card | Support only specifically qualified equipment and bounded acceptance rules. Keep stored or deferred payment distinct from confirmed funds. Route later declines to an assigned exception. Otherwise require online evidence or a permitted alternative. |
| Clearing | Match by merchant, currency, gross amount, refund, fees, reserves and net payout. Split settlements across bank lines. Isolate disputes and chargebacks from physical returns. |
| Data | Use provider-managed entry. Keep safe references only. Exclude card verification values and raw payment credentials from sales, offline queues, print, diagnostics, exports and recovery copies. |

> For a supported standalone terminal, require a recorded reference and independent batch reconciliation. The product should declare precisely which terminal, connectivity and settlement modes have been proved.

*[PCI SSC FAQ 1319](https://www.pcisecuritystandards.org/faqs/1319/)   /   [Example of deferred forwarding](https://docs.stripe.com/terminal/features/operate-offline/overview.md?reader-type=internet)   /   [Provider clearing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40)   /   [Release privacy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/44)*

<a id="rt-section-17"></a>

## 17. What survives an interruption?

**Recovery** · RT23–26, RT52–55   /   Two timelines

**A financial event may have committed even if the device has no reply. A receipt may have printed even if the software has no acknowledgement. Investigate these outcomes separately.**

| Interruption | Required next action |
| --- | --- |
| Before local issue | Recover a draft and any outstanding payment intent. A declined or abandoned draft consumes no financial receipt. An approved external charge requires confirmation or unwind. |
| After issue, before sync | Resume the same issued number from the durable journal. Protect pending evidence from normal cleanup, replacement and shift close. Refuse admission of new risk if storage is inadequate. |
| After host commit | Return the original result to an authorised replay. Compare company, receipt, revision, line and tender content. Hold a changed split even when the total has not changed. |
| During removal or lock | Stop new unauthorised work. Preserve legitimate issued evidence for an authorised recovery operator. Keep both original sale date and approved posting period. Do not silently backdate. |
| During device loss | Retire the old grant. Recover the independent copy if it exists. Reconcile series gaps, payment and stock evidence. If facts are lost, record the exposure. Do not invent missing lines. |
| After server restore | Identify the last consistent checkpoint and protect all later writes. Reconcile already confirmed and pending receipts, open shifts, bag custody, sequence counters and refunds before resuming. |

### Reuse existing recovery work

Atlas tests already cover [a pending till sale on restore](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/test/team_e2e/team_restore_e2e_test.dart#L347-L391). The [sync runner](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_sync_runner.dart#L346-L365) identifies attention items and records stock shortfalls. Convert those signals into persistent, role-owned cases with amount, oldest event, location and next action.

> Measure the oldest unconfirmed receipt, total exposure, backlog count, last independent backup and last processor match. Prove what survives an outage and what remains at risk if the entire till is lost.

*[Recovery design](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_history_recovery.dart#L309-L330)   /   [Server replay](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L311-L337)   /   [Upgrade and restore](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35)   /   [Operating controls](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/42)*

<a id="rt-section-18"></a>

## 18. The required host contract

**Technical design** · Flutter   /   Rust   /   PostgreSQL

**Retain the existing sale engine. Add the controls that prove the register’s authority, the customer’s payment, the original quantities and the final shift.**

| Operation | Required durable result |
| --- | --- |
| Assign and open | Effective company, outlet, operator, device, series, drawer, date, profile and authority. Lock one active custody assignment. Reject an incompatible second open. |
| Quote and reserve | A reproducible price and tax calculation. Record accepted revisions and affected rights. Any changed line requires a new decision. Hold only authorised value and release it on an unissued cancellation. |
| Confirm sale | One economic event with line shares, stock, cost, tender applications, tax, journal, receipt, audit and durable outgoing work. An acknowledged retry returns its original outcome. |
| Return or exchange | Lock original rights and remaining amounts by method. Preserve receipt and layer identities across split quantities. Track acceptance, credit, replacement, refund and physical inspection separately. |
| Seal and close | Freeze a range and reconcile the movement and payment evidence. Reject missing or contradictory data. Approve an immutable version, any permitted difference and the final report. |
| Settle and correct | Only unowned or approved difference amounts may post. Keep the prior statement, calculations, approvals and independent customer or bank references. |

Implement commands behind authorised service boundaries. Use decimal money, explicit currency precision and stable row identities. Keep external terminal, printing and communication attempts recoverable outside the database transaction. A reclassification never edits historical facts.

> The companion technical contract gives the record keys, state transitions, a synthetic request, calculation order, replay behaviour, failure handling, queries and hardware checks. Use these rules for implementation and verification.

*[Flutter command builder](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/lib/team/team_posting_service.dart#L51-L74)   /   [Rust host](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/posting/engine.rs#L399-L442)   /   [Store commit](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5f423bdcf9d2a3920990af2ed525a216316b74b5/src/store/pg.rs#L1465-L1478)   /   [Authority task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="rt-section-19"></a>

## 19. Sales import without double posting

**Migration** · RT40 and RT49–53   /   BP09

**A store can send sale lines, a shift statement and a merchant file for the same day. Decide exactly what each record owns before posting any of them.**

| Input | Permitted outcome |
| --- | --- |
| Native receipt | The confirmed receipt owns its sale, stock, cost, tax and tenders. A later statement checks coverage. Matching a payout clears an asset. Neither creates another sale. |
| External detail | Resolve original issuer, store, till, receipt, line, tender and revision. Validate master data and control totals. Use canonical posting once for the components selected by policy. Reject conflicting duplicates. |
| Statement only | Require an explicit external ownership mode. Post only supported effects outside existing coverage. Preserve drill-through references and reconciliation. Restrict any line-level refund capability that lacks reliable original evidence. |
| Opening only | Carry starting balances and open obligations. Preserve receipt numbers, remaining return quantities, gift and credit balances, card batches, bag custody, pending shifts and next valid counter. Do not repost opening history. |
| Full history | Process original events and corrections in dependency order. Keep timestamps, revisions, approvals and independent per-day controls. Checkpoint reconciled groups. Disable terminal, email and printer actions during replay. |

### Upgrade existing Atlas installations

Historical cash-account postings can contain card activity. Compare tenders, receipts, shifts and merchant records. Flag missing change, ambiguous method names and duplicate series. Require a reviewed adjustment or a documented limitation. Never assume a historical Cash debit proves cash custody.

> Use one synthetic linked week with a closed shift, an unsettled payout and a later partial refund. Replay twice. Restore before the payout. Verify the same next action in both modes. Keep original source readers, mappings, credentials and client records outside the product.

*[Historical import](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/HISTORICAL_IMPORT.md)   /   [Independent engineering](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/INDEPENDENT_ENGINEERING.md)   /   [Migration priority](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_FIRST_DELIVERY_PLAN.md#L3-L20)   /   [Migration task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34)*

<a id="rt-section-20"></a>

## 20. What Finance must sign

**Control and reporting** · RT41–46   /   REP26

**The accountant should be able to start with a bank deposit or an unexplained difference and identify the receipts, source lines, cashier and decisions behind it.**

| Question | Required report and reconciliation |
| --- | --- |
| What did we sell? | Gross and net turnover, discounts, returns, voids, tax, receipts and units. Define average basket using eligible completed sales. Show refund-only activity separately. Trace offers and approval history. |
| Who has the money? | Drawer, safe, sealed bags, bank, merchant clearing, disputed payments, outstanding refunds and authorised differences. Match counts and amounts by terminal, shift, issuer and currency. |
| What still belongs to customers? | Unused gift balances, credits, funded returns, points, deposits and any outstanding obligations. Reconcile opening, activity and closing amounts against each liability account. Maintain separate programme quantities. |
| Did stock agree? | Sold units, returns, transfer timing, counts, shrinkage and original cost by location, item, lot and layer. Preserve financial and physical dates, late value adjustments and shortage resolution. |
| Which stores are profitable? | Show net sales, merchandise cost and margin before fees and other expenses. Explain outlet profitability, sponsor income and commissions separately. Declare the treatment of stock differences and shared costs. |
| Can we close the group? | Specify member, local date, posting period, book, currency, exchange rate and elimination basis. Resolve intercompany returns and unmatched collection legs. Never merge unrelated outlets because receipt numbers match. |

### Protect the issued version

Use the business date for operational shifts and the approved financial period for books. Expose both cutoffs. Show original and latest attributed cost, with a bridge between them. Obtain a separate policy decision on expected returns, outstanding rights and inventory valuation.

> A balanced journal is necessary. A clean close additionally requires explained tender, tax, inventory, customer obligation and settlement differences, with an owner and due date for legitimate open items.

*[Existing report](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#L466)   /   [Finance requirements](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/specification/CORE_FINANCE.md)   /   [AASB 15, returns and customer options](https://standards.aasb.gov.au/aasb-15-dec-2022)   /   [Reporting task](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26)*

<a id="rt-section-21"></a>

## 21. Deliver within the five workstreams

**M3 requirements** · 31 March 2027 target   /   Evidence first

**Run one linked store scenario through the current workstreams. Keep the migration assessment early. Make the payment and cash discrepancies the first engineering priority.**

| Workstream | Existing owners and required evidence |
| --- | --- |
| A · Finance and multi-company | [Scope](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6), [posting](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [bank](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15), [tax](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16), [close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17), [reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26) and [RC](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37). Own issuer, payment allocation, liability, settlement, currency and financial decisions. |
| B · Inventory and costing | [Inventory](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [movement](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [transfer](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20) and [cost close](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). Prove pack conversion, store availability, count, replenishment, precise return cost and offline shortfall. |
| C · Trading and rebates | [Pricing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11), [sale](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12), [returns](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14) and [integration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). Lead the complete retail journey, including collection, incentive, gift and external source controls. |
| D · Flutter and distribution | [Inquiry](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25), [Studio](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30), [workspace](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31), [performance](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36) and [devices](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38). Deliver O11/O12, hardware, role-safe drill-through and physical acceptance. |
| E · Migration and reconciliation | [Commands](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33), [migration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) and [restore](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). Deliver close authority, replay, upgrade and protected opening and history, including lost responses. |

### Required handoffs within the existing dates

Freeze the profile by 15 January. Prove opening and restart on 29 January and show the corrected receipt by 31 January. Include a retail day in the 12 February week. Demonstrate the refund by 15 February. Exercise late cost by 24 February and submit results or gaps on 25 February for assessment on 26 February. Keep the 28 February review.

Integrate by 15 March and measure by 19 March. On 24 March require RT01–56, the M3 aspects of all findings and RV01–32. On 26 March require RT57 with two users, two physical tills and independent decisions on the identical pair.

> These are additions to the 44 open execution tasks. Preserve their current owners and statuses. The three closed tasks retain their bounded results.

*[M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)   /   [Existing dates](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_FIRST_DELIVERY_PLAN.md#L3-L20)   /   44 active task mappings   /   A missed dependency requires a new forecast*

<a id="rt-section-22"></a>

## 22. What would make retail ready?

**M4 requirements** · Four real weeks   /   Conditional 17 May 2027

**Keep the same two milestones. M3 must establish the complete standard product. Use M4 to demonstrate real retail operations and remedy defects before release.**

| Existing decision | Required evidence |
| --- | --- |
| RT58 · Before entry | Through [service integration](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41) and tasks 39–44, prove signed delivery, enabled payments, monitoring, revocation, terminal uncertainty, backup, restore and delayed replies. No repeat capture, refund, print or sale. |
| RT59 · Live pilot | Use the [existing three-company pilot](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) for four full weeks through genuine month-end. Include an active retail outlet, operating factory, asset owner and active project operator. One company can meet several profiles. Obtain signed store, stock, local and group financial decisions. |
| P3 · Disconnected operation | Preserve the one-hour disconnected till check, reconnection, receipt numbers and inventory convergence. If a target deployment has no POS, retain its separate disconnected draft test and qualify P3 in a POS-enabled setup. Do not enable a client's tills solely to satisfy the exercise. |
| RT60 · Final review | Through [findings](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46), [signed builds](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47), [support](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48) and [approval](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49), repeat affected tests. Verify upgrade with pending obligations, rollout boundaries and both timed isolated migration rehearsals including the signed pair. |

Target 30 April for operating evidence and 14 May for the readiness review. Keep 17 May 2027 conditional. A laboratory exercise cannot establish live trading. If no qualifying retailer is available, declare the missing evidence and reforecast.

> Retain Flutter and the existing manual CI budget. Prioritise local checks and one coordinated hosted validation round per milestone. Local fiscal approval, equipment acceptance and a particular company’s deployment each require their own evidence.

*[M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)   /   [Current P3 and P1–P10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md#L156-L178)   /   [CI policy](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/8346de8843ba74c0c78aceed461847715235a09b/docs/CI_POLICY.md)   /   All application results remain pending*
