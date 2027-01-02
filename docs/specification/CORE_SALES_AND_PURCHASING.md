# Atlas Team · Sales and purchasing

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#cover).** Keep the accepted estimate revision, payer, cap, work authorisation and variation separate. Match external repair to accepted scope, preserve vendor recovery and link actual service billing to remaining rights after other holds and credits.

**Specification 1.21 · CRM completeness is mandatory for M3.** [F04 and J02](CORE_CRM.md#gates) extend SP02 and SP04–08. Use all [24 CRM outcomes and 35 selling interfaces](crm/CRM_COVERAGE.csv), [the effect table](crm/CRM_EFFECTS.csv) and [the same offer controls](crm/CRM_COMMANDS.md) for Flutter, portal, REST, projects and retail.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** Use F21, BP09 and SP55 for published quotes, assisted checkout, offers, payment and return rights, order collection, retail import and terminal reconciliation. Preserve independent goods, billing, refund and settlement decisions.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11)** — Bind accepted quote shares to project change orders. Relieve procurement commitments once and preserve accepted accruals. Reserve partial work until official billing. Reopen only authorised credited units.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-6)** — Share the approved source line across matched receipts, direct purchases, credits and acquisition. For disposal use the authorised sale, output tax, proceeds and settlement once. Trace every adjusted share back to the component.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** Feed dated demand, eligible receipts and amendments into the plan. Prove both subcontract directions, supplier cost changes, customer-owned inputs and service billing. Keep blanket releases separate from production orders.

**Specification 1.13 · User edition 1.11 · 1 January 2027 · Mandatory for M3 Team RC.** Implementation and independent application acceptance remain pending.

[User journeys](USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows) · [Technical requirements](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#trading-authority) · [Commands](trading/TRADING_COMMANDS.md) · [M3 and M4 decisions](#gates) · [Evidence baseline](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence)

[28 findings](trading/TRADING_FINDINGS.csv) · [60 checks](trading/TRADING_ACCEPTANCE.csv) · [145 outcomes](trading/TRADING_COVERAGE.csv) · [Worked examples](trading/TRADING_SCENARIOS.json) · [How to verify](trading/README.md)

Sections 1–4 preserve the source review at adoption. Sections 5–22 and the command contract specify required behaviour. Names such as SP01 identify acceptance procedures within existing issues. Test thresholds, tax rates, currencies, account labels and example data are synthetic. Store effective policy by company and book. Never hard-code a deployment, a party or a universal tax rule. Do not waive a core control by disabling an optional variation.

## Contents

1. [Can Atlas complete a sale or a purchase?](#sp-section-1)
2. [What the evidence supports](#sp-section-2)
3. [Where an ordinary transaction can fail](#sp-section-3)
4. [What is already specified?](#sp-section-4)
5. [From prospect to approved trading party](#sp-section-5)
6. [Which quotation can a customer accept?](#sp-section-6)
7. [A price the operator can explain](#sp-section-7)
8. [Order changes without losing the promise](#sp-section-8)
9. [Credit decisions at the right moment](#sp-section-9)
10. [From delivery to invoice and cash](#sp-section-10)
11. [Service, corrections and customer rebates](#sp-section-11)
12. [From demand to a supplier decision](#sp-section-12)
13. [Compare offers and commit the right amount](#sp-section-13)
14. [Receive goods and accept services](#sp-section-14)
15. [Match a bill to the right receipts](#sp-section-15)
16. [Exceptions, supplier credits and performance](#sp-section-16)
17. [One order chain across multiple companies](#sp-section-17)
18. [What the developer should implement first](#sp-section-18)
19. [The desktop and the month-end queues](#sp-section-19)
20. [One transaction chain that must balance](#sp-section-20)
21. [Who delivers what, and when?](#sp-section-21)
22. [When to accept sales and purchasing](#sp-section-22)

<a id="sp-section-1"></a>

## 1. Can Atlas complete a sale or a purchase?

**Decision** · Core trading review  •  Team first  •  1 January 2027

**Atlas can already post important trading documents. Keep M3 open until operators prove which order line, goods, invoice, money and correction belong together.**

The strongest parts of the design are the financial and stock examples. The largest remaining gaps are commercial commitments before posting and the way the server applies later transactions to those commitments. A balanced journal alone cannot tell a buyer which units on a receipt remain unbilled.

| Decision | What to do |
| --- | --- |
| Keep the working parts | Retain native Flutter, the Rust authority, PostgreSQL and the existing invoice, delivery, receipt and payment foundation. Use the same screens and five workstreams. |
| Fix first | Replace item-based fulfilment with exact source allocations, align quotation states, make credit and pricing decisions authoritative, and clear each receipt at its own carrying amount. |
| Complete the design | Specify supplier selection, purchase commitments, variations, service acceptance, duplicate bills, price tolerances and disputes with the same precision as month-end finance. |
| Prove before pilot | Run the end-to-end example in section 20 and the existing finance and warehouse examples on the same build. Require independent Sales, Purchasing, Warehouse and Finance review. |

### What the review found

Across 28 workflow areas, seven have specific conflicts between code paths or with an expected rule, 13 have partial implementation evidence and eight have no end-to-end implementation established at the 1.12 review. Separately, 13 areas required more design detail at adoption. These counts describe coverage.

### How to use this specification

Use [the finding register](trading/TRADING_FINDINGS.csv) for the original implementation gaps. Start with [source identity and transaction control](#sp-section-18). Implement the sales and buying requirements in sections 5–16 before the [combined check](#sp-section-20).

> M3 requires sales and purchasing completeness on the same native Flutter and pinned Rust/PostgreSQL candidate as finance, stock and warehouse, multi-company, Atlas Studio and the extension framework. M4 proves these processes in sustained use. See [the release rule](#gates).

*[M3 Team RC](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)    /    [M4 Team 1.0](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)    /    [Current evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#evidence-ledger)    /    All new application results pending*

<a id="sp-section-2"></a>

## 2. What the evidence supports

**Source review** · Inspection boundary  •  Product 1.12  /  User edition 1.10

**The source review covered the Team client, the server it pins, the latest backend, the 49 Team issues and selected Insight rules. The two backend revisions have the same runtime and test files.**

| Evidence | Finding and limit |
| --- | --- |
| [Team 51f3816](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/51f3816f2ca926334f3b59d1a5153488be8f4594) and [pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/tool/team_backend.pin) | The client contains documents, workflows, pricing, conversions and an official posting path. The review covered relevant source and test files by static inspection. A screen definition is evidence of design only. |
| [Pinned 3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa) and [main f03d7fe](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/f03d7feef2b5f69798bd75b7097b2e743aa472ae) | The Git file identities differ only for documentation, repository guidance and the CI file. Qualify against the exact recorded pin. The [server list](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs#L12-L25) covers ten posting types. Orders and quotations use a different path. |
| [Insight commercial reference](INSIGHT_BUSINESS_WORKFLOWS.md) | Selected commercial terms, credit decisions, free-text accounting and rebate ownership inform the requirements. Keep client settings, customer names, imports and legacy selection rules outside the core. |
| [Scope](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md) and [screens](USER_FUNCTIONAL_SPECIFICATION.md) | Read F04–F08, S01–S08, P01–P06 and linked stock, Finance, multi-company, distribution and extension requirements. The 145 reference outcomes include all 35 Selling, 20 Buying and 24 CRM entries, plus 66 related document and report entries from the pinned Atlas inventory. |
| [Task evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#evidence-ledger) | Earlier validation, device and recovery evidence is bounded to its recorded revisions. Existing tests show intended behaviour. There was no new Atlas installation, native run, database posting or pilot in this review. |

### Interpretation

**Implementation evidence.** “Conflict” means a specific path differs from an expected rule or another path. “Partial” means code supports part of the process. “Unproven” means the reviewed paths did not establish the central operation.

**Specification depth.** “Detailed” means the current design gives an actionable central rule or worked result. “Add detail” marks a decision at review time, now covered by the required contract. Example thresholds are synthetic.

> The reference checker validates the mapping of 60 procedures and calculates selected reference outcomes. It rejected 30 injected errors. These checks do not qualify the application.

*[Acceptance cases Q01–Q19](WORKED_ACCEPTANCE_CASES.md)    /    [Pinned source inventory](screens/ERPNext16_Screen_Traceability.csv)    /    [Atlas Studio](ATLAS_STUDIO.md#acceptance)    /    [Commercial scope](INSIGHT_BUSINESS_WORKFLOWS.md)*

<a id="sp-section-3"></a>

## 3. Where an ordinary transaction can fail

**Priority findings** · Static findings  •  Reproduce on the pinned candidate

**These seven examples can expose costly differences before migration. The predicted results follow from code inspection and need to be reproduced on the candidate.**

| Finding | Current evidence | Required result |
| --- | --- | --- |
| 1 · Order lines | [Conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_document_conversion.dart#L291-L335) pools by item. A [test](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/test/hub_document_conversion_test.dart#L168-L186) expects greedy consumption. Two lines of five, three shipped from line B, can leave A2 and B5. | Leave A5 and B2. Preserve distinct prices, releases and costs. Conversion of a delivery or receipt must exclude shares billed through any route. |
| 2 · Receipt value | The [invoice split](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2201-L2253) sums stock bill lines. On the €480 linked bill that would debit €480 to GRNI given the stated fixture. | Clear €400 of goods received not invoiced (GRNI), capitalise €80 and leave €600 open. The bill must not create another receipt. |
| 3 · Zero price | The [resolver](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/pricing/price_resolver.dart#L174-L216) treats zero like an unset rate. | Preserve approved free lines and default only blank rates. |
| 4 · Discount | The [discount pass](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/pricing/price_resolver.dart#L242-L304) spreads document discounts across positive bases. | Three eligible €33.33 lines plus excluded €20 must net €110.00 after the 10% end discount. |
| 5 · Quotes | The [portal list](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/portal.rs#L278-L290) uses status 0. [Flutter](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/quotation_status.dart#L36-L45) calls that Draft. [Conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_conversion_actions.dart#L47-L89) requires submitted status. | Expose only an issued revision. Display the same decision everywhere and consume an accepted quantity once. |

### Two more differences in the posting path

**6 · Delivery cost.** The [delivery cost code](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2134-L2168) selects cost of sales directly. Q03 requires an interim account with a separate release on billing under its sample policy.

**7 · Return cost.** The [return lookup](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2083-L2108) can select the first item and warehouse match. If two identical rows cost €10 and €12, returning the second must restore its own €12, including the applicable later adjustment.

> One further risk needs proof. The [supplier bill check](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/ledger/hub_interceptors.dart#L705-L736) reads saved bills and skips blanks. The inspected posting path did not establish an equivalent durable supplier reference check. Two devices and an import submitting one bill must create just one payable.

*[Sales #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11)    /    [Billing #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12)    /    [Procurement #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13)    /    [Source progress #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19)    /    [Cost adjustments #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23)*

<a id="sp-section-4"></a>

## 4. What is already specified?

**Coverage map** · Read across the rows  •  Existing rules and mandatory additions

**The existing specifications are detailed enough to preserve. Fill the missing decisions in the same contracts so Sales, Purchasing and Finance cannot implement incompatible versions.**

| Area | In the product or current design | Add or prove |
| --- | --- | --- |
| Customers and CRM | [CRM records](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/crm/crm_module.dart), customer conversion and pipeline requirements exist. | Duplicate identities, address validity, handover, forecast history, campaigns and loss analysis. |
| Quotation and pricing | [Sales records](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/selling_module.dart), quotation states and price helpers exist. [Q11](WORKED_ACCEPTANCE_CASES.md#q11) specifies pricing and exposure examples. | One lifecycle across portals and Flutter. Resolve ties, explicit free rates, promotions and approval boundaries on the server. |
| Orders and billing | Helpers and [posting](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L399-L504) exist. [Stock](CORE_STOCK_AND_WAREHOUSE.md) requires exact shares. Q03 gives interim amounts. | Persist schedules, revisions and allocations. Consolidate only compatible shares. Reconcile price changes, credits and cash. |
| Sourcing and purchasing | [Buying](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/buying/buying_module.dart) defines supplier quotation, order, invoice and expense. P02 and Q04 cover comparison and splits. | Request, invitation, sealed offers where selected, normalisation, scorecards, award, supplier acknowledgment and change control. |
| Receipt and payable | Server receipt, bill, tax and settlement paths exist. [Finance](CORE_FINANCE.md) defines matching and source accounting. | Enforce accepted shares, service amounts, duplicate identity, cumulative variances, suspense handling and payment holds. |
| Returns and rebates | Return drafts exist. Q05 and [Q14](WORKED_ACCEPTANCE_CASES.md#q14) include detailed economics. [Rebates #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29) is outstanding. | Independent physical, commercial and cash limits. Prove agreement through accrual, correction and settlement. |
| Operational handover | [Reports](USER_FUNCTIONAL_SPECIFICATION.md), permissions, extensions, migration and the pilot have assigned owners. | Use the same transactions for operator queues, accountable month-end, cutover and recovery. |

The findings register links all 28 review areas to evidence, required behaviour and tests. Fifteen areas already have detailed rules or worked results. A detailed rule may still conflict with current code.

*The [baseline](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md) records #11–#14 as partial. No current end-to-end trading sign-off was found.*

<a id="sp-section-5"></a>

## 5. From prospect to approved trading party

**Sales  /  01** · SP01–SP05  •  S01, S02, P01, C05

**Converting a lead should preserve the enquiry, the person responsible and the promise made to the customer, without silently opening a credit account.**

### One identity, separate company decisions

Retain [shared masters](MULTI_COMPANY.md) with effective local customer and supplier roles. Give each address, tax identity, contact and account a stable ID, purpose, validity interval and revision. Select the bill-to, payer, delivery site and receiving contact separately. Validate the combination on confirmation and recheck blocked parties before each release. Snapshot agreed terms on issued documents.

| Operator action | What the system must preserve |
| --- | --- |
| Create or import | Match an approved external identifier first. Similar name, registration, tax number or email gives a review suggestion. Never merge by name alone. An authorised link records both originals, evidence and surviving ID. Keep old documents and local exposures unchanged. |
| Change defaults | Resolve local site, local party then group defaults under an explicit precedence table. Show the source of each value. Distinguish inherit, deliberately clear and override. Changing an address must not rewrite a signed quote or issued invoice. |
| Qualify a lead | Assign owner, source, opportunity, stage, probability, expected close, value and next activity. Keep stage changes and reasons effective-dated. A reminder must survive staff reassignment. Forecast open opportunities once, in the chosen currency, using the dated probability. |
| Convert or lose | Check linked party and previous conversion under lock. Create or connect the approved customer and one requested quotation, preserving activities. A lost opportunity needs a reason, date and competitor where known. Reopening retains the original loss. |
| Record a win | A qualified handover may prepare a quotation. A quotation can be accepted without being ordered. Only a confirmed order or an authorised binding award records a win for its share. Deduct releases against a prior award once. Track remaining needs, invoices and cash separately. |
| Manage campaigns | Track audience, suppression, consent status, contact outcome, cost and attribution rule. Track appointments and conflicts. Keep SMS or email transport behind the selected connector and access policy. |

Use the [CRM workflow](CORE_CRM.md#identity) for contact rights, queue ownership, first response, campaign history and relationship changes. A prospect can have its own draft without automatically granting a local customer role or opening a credit account. In SP04 use the approved local customer route. Test the prospect-only path separately.

> Fixture. After a lost reply, retry a conversion on another device. Expect one party link, one quotation and the same timeline. A €1,000 opportunity at 40% contributes €400 to forecast and zero to revenue, stock and receivables.

*[Existing lead conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_document_conversion.dart#L251-L284)    /    [Trading identity #7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7)    /    [CRM and pricing #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11)*

<a id="sp-section-6"></a>

## 6. Which quotation can a customer accept?

**Sales  /  02** · SP06–SP08  •  S02–S04, C06

**Every channel must display the same offer. An approval, customer response or conversion must identify exactly which terms and quantities the customer saw.**

The [portal action](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/portal.rs#L452-L507) checks the party and opposing decision, and recognises an earlier identical response. The inspected path does not establish an immutable issued revision with an expiry check. Flutter has separate [status](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/quotation_status.dart#L29-L60), [action](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_quotation_actions.dart#L17-L32) and conversion rules.

| State or transition | Required authority rule |
| --- | --- |
| Draft → approved | Only internal users see a draft. Freeze offered lines, alternatives, validity, currency, conversion, pack, tax, charges, delivery windows, terms and approval scope. Require a second approver for selected deviations. |
| Approved → issued | Allocate one offer revision. Store the exact rendered content and recipient, effective business zone and inclusive valid-through date. Expire at the next local midnight. Record send attempts separately from issue. |
| Issued → decided | Permit accept, selected-line accept where allowed, reject or withdraw against this revision. A late or superseded customer response has no effect. Serialise competing accept and decline. Record actor, source, time and decision. |
| Accepted → order | Require a valid accepted share or documented internal exception. Create only the remaining accepted quantity by quote line. Recheck customer, availability, spending limits and terms. Record agreement release on confirmation. |
| Revision and loss | A revision carries forward only open, uncommitted scope. Supersede the old offer and release obsolete approvals. Keep the original customer response, lost reason and consumed lines visible. |

### Example

Offer ten units. Accept six, convert four and leave two accepted for later. Four undecided units cannot be converted. Superseding the offer leaves the four committed units intact. Repeat the conversion request and return the original order number.

> An estimate, pro forma, quote, order confirmation and order copy must be visibly distinct from a posted invoice. None may produce revenue, receivables, tax or stock solely by printing.

*[Quotation conversion](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_document_conversion.dart#L25-L43)    /    [Portal tests](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/tests/portal.rs)    /    [Integration #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="sp-section-7"></a>

## 7. A price the operator can explain

**Sales  /  03** · SP09–SP13  •  S03, S05, F05

**Keep the Trade Agreement Journal and Customer Rebates separate. The first sets what the customer is billed. The second determines what the customer earns later.**

Use the [Insight resolver](INSIGHT_BUSINESS_WORKFLOWS.md#pricing) as a behavioural reference. The [Flutter list resolver](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/pricing/price_resolver.dart#L89-L139) is a useful starting point. Make the Rust result authoritative on all committing routes, including imports and mandatory standard POS.

| Step | Required deterministic evaluation |
| --- | --- |
| 1 · Choose facts | Freeze company, party and groups, item or variant, ship-to, channel, sales pool, date, agreement, currency, pack conversion, quantity break and tax basis. Distinguish blank, explicit zero and manual price. A free line requires authority and a reason. |
| 2 · Rank candidates | Filter inactive, expired, wrong-unit and out-of-scope rows. Use a published precedence table. In this example a named agreement outranks the general list. Within a tier compare priority and effective quantity break. A tied economic conflict stops confirmation. |
| 3 · Discount | Apply approved line deals first. Apply the end discount to each eligible remainder with the selected currency rounding. Allocate fixed amounts by eligible basis with a stable residual rule. Zero, excluded and deposit rows cannot absorb it by accident. |
| 4 · Complete | Calculate charges and tax using the approved sequence and inclusive policy. Allocate freight to the chosen shares. Show cost and margin only to permitted roles. Record rule winners, rejected candidates, conversions, bases, versions, discounts, residuals and overrides. |
| 5 · Publish | Preview all impacted rows with the issuing evaluator. Validate conflicts, maker and independent approver. Publish one immutable matrix version or keep the old one. A deliberate reprice affects open shares only and requires a fresh decision. |

> Q11. Three eligible €33.33 lines each lose €3.33. An excluded €20 line stays €20. The invoice nets €110.00. A document-wide 10% would produce about €108.00. That €2 difference is a business-rule error, even if the journal balances.

*[Insight terms](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)    /    [Test Q11](WORKED_ACCEPTANCE_CASES.md#q11)    /    [Price tests](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/test/pricing_test.dart)    /    [Tax #16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16)*

<a id="sp-section-8"></a>

## 8. Order changes without losing the promise

**Sales  /  04** · SP12–SP16, SP19  •  S04, S05, W03

**Maintain the customer’s original request, the company’s promise and the actual fulfilment separately. A backorder is a dated obligation that someone owns.**

| Decision | Required behaviour |
| --- | --- |
| Release an agreement | Track approved quantity and value ceilings, effective dates, customer or supplier, site, item and currency. Reserve an approved release at confirmation. Count historical fulfilment and open commitments once. Cancellation restores only the eligible unfulfilled portion. |
| Bundle or promotion | Record the saleable parent, component revision and price allocation. Reserve and issue physical components once. Enforce free quantities, alternative groups, voucher limits and interaction with discounts. A reversal restores only policy-eligible uses. |
| Promise a date | Calculate projected availability by date from eligible inventory, earlier demands, firm incoming supply and policy buffers. Show the difference between projected and physically reservable. Do not promise quarantined or other-company goods. |
| Split or substitute | Split the schedule with request, promise, source, location, quantity and reason. Require consent and price review for substitutions, different packs or changed delivery cost. Preserve who authorised each exception. |
| Revise or short-close | Compare the previous revision, goods in work, invoices, claims, deposits and residual capacity. Stop conflicting warehouse work before cancellation. Release only uncommitted obligations. A posted movement requires a linked correction. |

### Why an item total is insufficient

Two separate five-unit lines for the same item are priced at €10 and €12. Deliver three from the second. The correct remaining order is 5 × €10 plus 2 × €12, or €74. Consuming the first row instead leaves €80. Both screens would still show seven units. Test a reversed row order and a purchase schedule in the same way.

> For a blanket quantity of 100, release 60, refuse 41, release the last 40 and cancel ten unfulfilled. Exactly ten become available. A replay, a return or an expired agreement must never reopen capacity automatically.

*[Existing helper](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/hub_document_conversion.dart#L308-L337)    /    [Source line ownership #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19)    /    [Stock contract](stock/STOCK_COMMANDS.md)*

<a id="sp-section-9"></a>

## 9. Credit decisions at the right moment

**Sales  /  05** · SP17–SP18  •  S06, C05, D01, R02

**One commercial commitment should appear in exactly one exposure bucket at a time. Replacing a delivery by an invoice should not consume the customer’s limit twice.**

### Define and reserve the exposure

Use the [existing credit policy](INSIGHT_BUSINESS_WORKFLOWS.md#credit). Establish the scope, business cutoff, tax basis, rate version and treatment of deposits, disputes and unapplied credits. For this fixture use open receivables plus confirmed unshipped commitments plus delivered unbilled value. Only reduce exposure for a qualifying, enforceable offset under the chosen policy.

| Checkpoint | Illustrative exposure against a €1,000 limit |
| --- | --- |
| Before confirmation | €750 open receivables plus €200 delivered unbilled leaves €50 available. |
| New €100 order | Proposed total €1,050. Hold the €50 excess. An exemption from payment days changes only the ageing test. |
| After authorised release | Reserve the €100 once. Recheck if the amount, approval, stage, document revision or exposure changes. Two devices cannot spend the same headroom. |
| Bill the earlier €200 | Receivables rise to €950. The corresponding unbilled share falls to zero. With the new order unchanged, exposure is still €1,050. |

### Enforce the decision

Compare current and proposed policy against the same facts. Show oldest overdue item, critical date, grace, excluded invoices, individual and group limits and reasons. A comparison cannot authorise release. Serialise all affected customer and group positions in stable scope order. Recheck at commitment, increases, release, checked dispatch, billing and direct/free-text issue.

A release has a unique ID, scoped action, permitted maximum, decision snapshot, expiry, approver and reason. Consume it with the authorised operation. An unchanged retry recovers the first result. A different operation or changed terms require a new decision.

> Intercompany and group credit are distinct. A company release cannot waive a group hold. A restricted operator sees the decision and permitted reason without another company’s protected balances.

*[Insight checkpoints](INSIGHT_BUSINESS_WORKFLOWS.md#credit)    /    [Exposure locking](INSIGHT_BUSINESS_WORKFLOWS.md#credit)    /    [Multi-company policy](MULTI_COMPANY.md#commercial)*

<a id="sp-section-10"></a>

## 10. From delivery to invoice and cash

**Sales  /  06** · SP20–SP25, SP31  •  W05, S07, S08, M01, M02

**The invoice queue should show how much has been delivered, billed and paid against each share. Users need to understand an imbalance without leaving the document.**

### First prove the existing example

Under the [Q03 interim policy](WORKED_ACCEPTANCE_CASES.md#q03), start with ten units at €10, charge €20 each and omit tax in this isolated test. A direct, stock-updating invoice is a different route to the same economic effects.

| Step | Posted effect and remaining work |
| --- | --- |
| Deliver six | Debit interim issue €60 and credit inventory €60. Four remain in stock. Six await billing. No receivable yet. |
| Bill four | Debit receivables €80 and credit revenue €80. Debit cost of sales €40 and release €40 interim. Two delivered but unbilled leave €20 interim. No new issue. |
| Receive €50 | Debit bank €50 and credit the customer €50. Apply it to the invoice. The invoice is open for €30. |
| Undo allocation | The invoice returns to €80 outstanding and €50 is unapplied. Net receivable is €30. No second cash movement. |

### Combine invoices carefully

Partition by legal issuer and book, payer, currency and rate policy, tax point, payment schedule, address, layout and required customer reference. Show conflicting fields. Separate incompatible groups. Preserve each order, delivery and schedule share through aggregation. Reserve all billed shares under one authoritative commit.

Direct sale, partial delivery, collection and early billing must share the same progress ledger. A direct line with a warehouse fulfilment link must not issue it again. A cash sale needs one invoice, one tender and one allocation with a recoverable failure state after each step.

> Insight Transport Process and Routes stays the distribution workflow. Reserve one issue owner at release. Verify loading, dispatch, delivery evidence, refusals, cash, empties and final reconciliation. A driver or a printed picking slip cannot post a second sale.

*[Existing stock GL](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2128-L2172)    /    [Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md)    /    [Billing #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12)    /    [Distribution #27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27)*

<a id="sp-section-11"></a>

## 11. Service, corrections and customer rebates

**Sales  /  07** · SP24–SP31  •  S07, S08, W06, R01–R03

**Separate work performed, goods returned, amount credited, claim earned, allocation and money paid. One action may request several of them, but each must retain its own evidence.**

| Workflow | Required evidence |
| --- | --- |
| Service and recurring | Accept the service milestone or eligible interval. For 10 of 30 days at €90 issue €30 once. Enforce one schedule, period and component identity on the server. Restart between draft and posting. Cancellation stops future runs and links any correction. |
| Free-text invoice | Use description, account, dimensions and tax per row. €100 at 18% plus €50 at explicit zero gives €168. Post two income credits and €18 tax in one owned voucher. No item, goods, ordinary rebate or route. A €59 credit and €100 receipt leave €9 after matching. |
| Customer return | Inspect receipt and disposition. Allow credit before or after goods under policy. Cap cumulative quantity, net, discount, tax and refund separately. Preserve the paid amount and original cost share. A price correction moves no stock. Mixed +3 and −3 creates two activities even at zero net. |
| Customer Rebates | Use CRA as the primary agreement. One entitlement owner per date across CRA and legacy TIA. €1,000 less €100 excluded and €100 returned earns €40 at 5%. A later eligible €100 return changes entitlement to €35. Post only the €5 difference. |
| Settlement and output | Freeze the approved claim set and sign-off. Use a customer credit, matched prior credit or selected payable once per share. Separate bank payment and balance disposal. Archive the original and mark copies. An adjustment may require contribution and commission corrections. |

### Current implementation boundary

[Recurring drafts](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/selling/recurring_invoice_service.dart#L64-L106) are saved before the template checkpoint. The [Team guard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/team/team_posting_guard.dart#L50-L75) controls official local submits. Prove a durable Team job and exact restart. The server’s [invoice income leg](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L1139-L1166) alone does not demonstrate a multi-account free-text document.

*[Rebates #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29)    /    [Returns #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14)    /    [Owner rules](INSIGHT_BUSINESS_WORKFLOWS.md#rebates)    /    [Free-text journal controls](INSIGHT_BUSINESS_WORKFLOWS.md#billing)*

<a id="sp-section-12"></a>

## 12. From demand to a supplier decision

**Purchasing  /  01** · SP03, SP32–SP35  •  P01, P02, C05

**A purchase request authorises demand. A request for quotation asks for terms. An award assigns a share to a supplier. Only the approved commercial commitment should reach the order book.**

### Supplier and demand controls

Keep an approved supplier site, purchasing currency, payee, payment terms, lead times, unit multiples, minima, tax profile, compliance expiry and hold reasons per company. Separate purchasing authority from independent bank-detail verification. A change to a payee must invalidate affected unsigned payment proposals.

| Stage | Required behaviour |
| --- | --- |
| Request | Identify source, including sales shortage, replenishment, manual or approved production demand. Record needed-by date, destination, requesting centre, project, quantity or approved amount, estimate and budget owner. Preserve purchase versus transfer choice. |
| Approve | Route by effective role, category and cumulative amount in approval currency. Include related requests when applying anti-split policy. Hold missing rates and invalid grants. If commitments are enabled, transfer the reservation rather than counting both request and order. |
| Invite | Create a request revision and supplier-specific invitations with attachments, deadline, time zone and response channels. No supplier sees another offer. Record no-bid and expiry. A correction produces a new revision and a decision on responses already received. |
| Respond | Store supplier reference and version, original unit, price basis, currency, discounts, minimum, delivery schedule, freight, tax, incoterm, validity, substitutions and exclusions. Preserve withdrawn and superseded responses. A late submission needs an explicit exception. |
| Select | Show eligibility and comparable delivered cost with a common valuation date. Preserve ranking and tie reasons. Split approved shares atomically. Revalidate supplier standing, price expiry and capacity before creating orders. |

> A direct purchase may bypass solicitation only under an approved policy. Retain the reason, limit, approver, supporting evidence and subsequent receipt or service requirement. A selected urgent order is not authority to bypass invoice matching.

*[Buying module](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/buying/buying_module.dart#L10-L43)    /    [Procurement #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13)    /    [Existing comparison example](WORKED_ACCEPTANCE_CASES.md#q04)*

<a id="sp-section-13"></a>

## 13. Compare offers and commit the right amount

**Purchasing  /  02** · SP34–SP37  •  P02, P03, F06

**Unit price alone can select the wrong offer. Show the buyer the original bid and the cost of the actual release in the same quantity and currency.**

### Worked sourcing example

Retain Q04’s €900 versus €920 comparison before charges. In this separate variant the buyer needs 100 units. Supplier A charges €90 for a box of ten and €35 per release. Supplier B charges 10 currency units per single at €0.92 per currency unit and freight is included. All tax in this example is recoverable and outside the comparison.

| Proposed award | Calculation | Decision |
| --- | --- | --- |
| A supplies all | 10 boxes × €90 + €35 = €935, or €9.35 per unit. | Lower item price. Higher total cost. |
| B supplies all | 100 × 10 × €0.92 = €920, or €9.20 per unit. | Choose B if all 100 arrive in time and no other constraint applies. |
| B can supply only 40 | A supplies six boxes at €540 plus €35. B supplies 40 singles at €368. Combined €943. | Show the €23 premium against the unconstrained B offer. If A can deliver all 100, the split also costs €8 more than A. Require a recorded reason. |

### Contract and acknowledgment

Optimise only within the approved constraints. Round up to order multiples only when excess demand is authorised. Separate one-time and proportional charges. Preserve the quote currency, dated comparison rate and actual posting rate. Keep recoverable tax, non-recoverable cost and cash requirement visible separately.

Confirm an immutable purchase order revision. Track sent, acknowledged, accepted in part, changed or rejected by line. A supplier counteroffer must never rewrite the approval. Reapprove increased price, quantity, changed destination or materially later date under the configured policy. Notify affected sales and stock users.

> With 60 units already awarded, a second buyer requesting 41 fails. Forty may proceed once. Cancelling ten unfulfilled units restores only that share to demand and to any applicable blanket commitment.

*[Q04 comparison](WORKED_ACCEPTANCE_CASES.md#q04)    /    [Existing purchase order fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/buying/buying_module.dart#L69-L86)    /    [Current P02 and P03 design](USER_FUNCTIONAL_SPECIFICATION.md#scr-p02)*

<a id="sp-section-14"></a>

## 14. Receive goods and accept services

**Purchasing  /  03** · SP38–SP39, SP44  •  P03, P04, W10

**Separate what arrived from what the business accepted, owns, can use and may pay for. A supplier’s delivery document alone cannot determine all five.**

| Observation | What must remain visible |
| --- | --- |
| Arrivals | Scan order revision and line, schedule, supplier note, pack, lot or serial, date, location and condition. Record physical arrival even when matching or inspection is unresolved. A recount corrects an observation without generating another receipt. |
| Inspection | Record accepted free, accepted on hold and unowned rejects separately. A commercial rejection needs disposition, reason, owner, due date and follow-up. An owned hold may affect value while preventing release. |
| Quantity exception | Apply cumulative contract limits in the signed base unit. Require an amendment or authorised tolerance before recognising excess. A short delivery leaves the balance due unless independently short-closed. A replacement needs its own reference. |
| Services | Authorise hours, milestone amount or measured progress against a service line. Name the responsible recipient and evidence. Keep retention, disputed amount and remaining value separate. No fictitious warehouse receipt. |
| Bill before receipt | Block by default in this example. If explicitly enabled, post to the configured provisional account and match the original share on later receipt. Keep payment eligibility distinct. Do not invent inventory or release the full order. |

### Two core operator tests

**Goods.** Of 100 ordered, 82 arrive. Accept 75 as free and five on a company-owned hold. Keep two supplier-owned rejects in custody. The company owns 80, can use 75 and is owed 20. Under an acceptance-only rule the five held units are also ineligible for billing until inspection is released.

**Service.** Approve €1,000 of work, certify €400 and receive a €450 invoice. Hold the excess €50. Under a whole-document block no payable posts. If approved partial processing is supported, issue a separate €400 match with €50 still disputed. A duplicate certificate gives no extra capacity.

*[Warehouse rules](CORE_STOCK_AND_WAREHOUSE.md#sw-section-6)    /    [Current receipt logic](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L1665-L1718)    /    [Purchasing screen](USER_FUNCTIONAL_SPECIFICATION.md#scr-p04)*

<a id="sp-section-15"></a>

## 15. Match a bill to the right receipts

**Purchasing  /  04** · SP40–SP45  •  P05, W12, F03, M04

**A supplier invoice may balance and still clear the wrong liability. Match both quantity and the original unbilled value for each receipt or service share.**

### The €80 difference

Under [Q04](WORKED_ACCEPTANCE_CASES.md#q04), receive 100 units at €10. Invoice 40 units at €12 before any sale. Assume immediate capitalisation, no tax and no second stock movement.

| Measure | Required result | If the stock bill alone clears GRNI |
| --- | --- | --- |
| Initial inventory / GRNI | €1,000 / €1,000 | €1,000 / €1,000 |
| Bill for 40 | Debit GRNI €400 and inventory €80. Credit payables €480. | Debit GRNI €480. Credit payables €480. |
| After billing | 100 units worth €1,080. GRNI €600 for 60 unbilled units. | 100 units worth €1,000. GRNI €520. Both balances are short €80. |

This comparison follows the inspected [stock-line split](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L2201-L2253) with standard stock-line inputs. It is a static prediction. The server needs receipt-level allocations to support the selected policy. For sold units, follow the original cost flow to inventory, cost of sales or approved variance.

### Prevent two different kinds of duplicate

**Document.** Reserve a normalised supplier reference in the company’s authorised identity scope before posting. Include supplier identity, reference series and document family under a versioned rule. A manual bill and an imported copy must converge. A missing reference needs an approved, traceable alternative.

**Share.** A new reference cannot claim an already billed share. Lock every relevant schedule, receipt and provisional value. Allocate the cumulative difference with a deterministic final cent. Check received, previously matched, newly matched and residual quantities before commit.

> Test two receipts, six at €10 and four at €12. Bill five from the first and two from the second at €11. Clear €74 of the €108 original liability. Add €3 to cost, owe €77 and retain €34 unbilled.

*[Existing invoice fields](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/51f3816f2ca926334f3b59d1a5153488be8f4594/lib/modules/buying/buying_module.dart#L88-L133)    /    [Finance §4](CORE_FINANCE.md)    /    [Receipt share rules](stock/STOCK_COMMANDS.md)*

<a id="sp-section-16"></a>

## 16. Exceptions, supplier credits and performance

**Purchasing  /  05** · SP43–SP48  •  P01, P05, P06, M04

**Give every difference an owner, a reason, the amount at risk and a next decision. Recording an invoice and releasing cash are separate permissions.**

| Exception | Required rule and evidence |
| --- | --- |
| Price and quantity | Evaluate price, quantity, freight, tax and rounding separately, by share and cumulatively. Use the tighter configured absolute and percentage limit for this test. Never offset a favourable row against a different excess. |
| Disputed invoice | Show expected versus actual, original evidence, prior approvals, held amount, due date, owner and ageing. Resolve with corrected bill, approved variance, credit, short-close or rejection. Hold payment until the blocker is cleared. |
| Landed cost | Deduplicate the charge source. Allocate by the approved quantity, value, weight or explicit split. Retain the final residual, origin currency and share. Reprice sold and unsold units using the cost policy. An informational freight estimate cannot also capitalise the actual bill. |
| Supplier return | Link authorisation, dispatch, lot, original cost, replacement request, debit note and supplier credit. Do not book the same economic credit twice. Keep restocking fees and tax adjustments separate. Reopen replacement capacity only under the agreed terms. |
| Payment proposal | Select eligible AP shares by due date or authorised discount date. Block disputes, duplicate commitments and changed payees. Recheck beneficiary version before approval and issue. Resolve an unknown bank response before another instruction. |

### Make the scorecard actionable

Use schedule shares due in the period, excluding timely cancellations by policy. Freeze the accepted promise before measurement. Score on-time-in-full, accepted quality and invoice accuracy with traceable denominators. No observations means unavailable. A missing mandatory metric blocks a grade. Preserve the weights, raw records and authorised exceptions.

> Example only. Eight of ten schedules complete on time, 95 of 100 received units accepted and nine of ten invoices correct. At 50%, 30% and 20% the score is 86.50. A threshold of 90 requires review before award. Changing the promised date afterwards cannot improve the historical score.

*[Supplier commitments #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13)    /    [Payments #15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15)    /    [Charges #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23)    /    [Purchase correction #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14)*

<a id="sp-section-17"></a>

## 17. One order chain across multiple companies

**Shared controls  /  01** · SP49, SP54–SP55  •  S04, P03, P05, F08

**The selling and buying companies may have different dates, prices, currencies, tax decisions and approval rules. They still need a common explanation for goods in transit and amounts due.**

### Pair the business event, keep each company accountable

Create a cross-reference between approved party roles, companies, counterpart documents, stable line and schedule shares. Initiate from either side. Use a single correlation identity and an origin marker so the generated order cannot generate another order back. Reuse an existing compatible counterpart only after a deliberate match.

| Stage | Required local and group outcome |
| --- | --- |
| Seller dispatches six of ten | Buyer receives an expectation. It has no automatic authority to accept goods, issue numbers or post a payable. Buyer confirms four. Leave four unshipped and two in transit with one economic owner. |
| Invoice arrives | Match seller invoice shares to the buyer’s own purchase commitments and accepted evidence. Compare currency, quantity, tolerance and charges. Prevent unauthorised access to the other book. |
| Partner period closed | Persist the acknowledged side and a visible pending counterpart. No silent redating or duplicate delivery. Resolve by approved open-period action, compensation or a linked exception. |
| Consolidate | Reconcile internal receivables and payables, revenue and cost, FX and any embedded profit in closing inventory. Post authorised group adjustments in the consolidation scope only. Keep unmatched facts visible. |

### Extensions and selected routes

Prove ordinary sales and purchases on the vanilla book. Build the [Studio overlays](ATLAS_STUDIO.md#acceptance) under STU08–09. Test 100.00 and 100.01 with valid, wrong-book and revoked credit approvals. The sales user sees the credit panel without designer access. A buyer’s preview cannot receive goods. Return to the intact draft. Neither package can waive native rules.

> Require standard retail. Keep drop shipment and external marketplaces subject to their existing selection rules. If chosen, qualify linked third-party delivery, responsibility for title, no invented warehouse move and one bill or issue per accepted share.

*[Company pairing](MULTI_COMPANY.md#trade)    /    [Studio #30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30)    /    [Selected workflows #32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32)    /    [Integration #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33)*

<a id="sp-section-18"></a>

## 18. What the developer should implement first

**Shared controls  /  02** · SP15–SP16, SP40–SP43, SP50  •  Rust and PostgreSQL

**Start with a shared allocation model. Sales and purchasing need the same protection against stale approvals, duplicate economic events and transactions that succeed after a device loses its reply.**

| Record or service | Minimum contract |
| --- | --- |
| Document revision | Keep tenant, company, book, stable document, revision, line, schedule and optional split. Preserve parent revision, effective and recorded times, terms, units, price result, tax and approval fingerprints. Do not use display sequence as identity. |
| Source allocation | Link the exact source and target by kind, signed quantity in both units, net, tax, original provisional value, recognised value and currency. Use separate balances for goods, billing, returns, credits, applications and refunds. |
| Business decision | Store versioned facts and result for pricing, exposure, promise, approval, supplier selection, tolerance and hold. Include assessor, scope, validity and evidence. A changed input invalidates the relevant dependent decision. |
| Commit and replay | Identify the request, actor, company, action and canonical input. Reject different content under a used key. Distinct keys still compete on the underlying capacity and supplier identity. Repeat only unfinished work. |
| Posted result | Keep document number, official record, affected ledgers, updated residuals, decision consumption, audit and durable outgoing event together in one local transaction. External notifications run afterwards. |

### Transaction sequence

Authenticate and check current rights. Resolve an authorised replay. Lock affected identities in a documented order. Re-read revisions, grants, dates, period locks, cumulative caps and exposures. Recalculate exact amounts with the approved profile. Persist effects once and reconstruct the response from stored IDs. A failure before commit leaves everything unconsumed.

> Use the existing posting authority for monetary effects. Add nonfinancial commands for quote decisions, releases and awards. A generic document save must not confer a commercial approval or permit stock and money to bypass authoritative checks.

*[Posting authority](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/engine.rs#L218-L316)    /    [Data model](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/3cf978c79817a7bef9656e2a89565bcf322dc8fa/src/posting/model.rs)    /    [Concurrency #8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8)    /    The companion package gives proposed records and command examples.*

<a id="sp-section-19"></a>

## 19. The desktop and the month-end queues

**Shared controls  /  03** · SP30–SP31, SP50–SP51  •  Native Flutter

**Give each operator an actionable queue. From a single remaining amount, they should be able to find the original commitment, the decision and the next person responsible.**

| Workspace | Primary question and action |
| --- | --- |
| Sales | Which promised quantities will be late, on hold or short? Filter by customer, site, owner, route and date. Show requested, promised, reserved, delivered, returned, invoiced, credited and cash-open separately. Open a reschedule or release request. |
| Purchasing | Which demand lacks an offer, award, acknowledgment, delivery or accepted service? Show unconfirmed dates, commitments, late lines, excess, supplier standing, held bills and expected credits. Open the unconsumed share. |
| Finance | Which delivered or received shares remain unbilled? Reconcile goods, interim issue, GRNI, provisional clearing, AP, AR, tax, charges, claims, disputes and cash to the selected cutoff. Drill to the posted voucher and counterpart. |
| Commercial review | Show pipeline conversion, quotes won or lost, partner or territory targets, price overrides, net sales, supplier spend and contribution. Separate ordered, delivered, invoiced and settled date bases. Prevent duplicated totals when joining splits. |

### Make the work verifiable

Keep the [desktop workspace](DESKTOP_WORKFLOWS.md) with tabs, keyboard entry, linked panes and explicit company context. From the order open stock and credit, or from the bill open purchase, receipt and variance. Preserve selected line, scroll, draft, filters and original company across tabs. Show pending, rejected and unknown outcomes explicitly.

Exercise a 30-line order, leading-zero identifiers, repeated products, credit lines, keyboard-only review and invalid pasted values. An invalid rectangle must not change the draft. Recheck grants on drill, export, reprint and background refresh. A denied query cannot masquerade as zero.

> From each invoice show direct entries separately from related delivery, return, payment and rebate. Keep the issue-time PDF and its fingerprint. Export the same cutoff, scope, currency and applied filters that produced the screen totals.

*[Transaction view #25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25)    /    [Reporting #26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26)    /    [Flutter workspaces #31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31)    /    [Screen catalogue](screens/SCREEN_CATALOG.json)*

<a id="sp-section-20"></a>

## 20. One transaction chain that must balance

**Worked example** · SP56  •  A new synthetic book  •  Independent of FC31 and SW52

**Buy ten, sell six, receive the supplier’s higher price, take one unit back, collect part and accrue the rebate. Ask four teams to explain the same five units.**

Start with €200 cash against €200 capital. Use exact decimals, half-up cents, a 10% illustrative tax on sales and purchases, full input recovery, immediate cost adjustment, FIFO and no currency difference. The 5% rebate is accrued against revenue, with no tax at accrual for this example. These are test settings.

| Event | Required result |
| --- | --- |
| 1 · Receive ten at €10 | Inventory €100 and GRNI €100. There is one accepted receipt. |
| 2 · Deliver and bill six | List €20 each, then 10% line and 5% eligible end discount. Net unit €17.10. Net €102.60, output tax €10.26 and AR €112.86. Initial cost €60 leaves four worth €40. Delivery interim clears on invoice. |
| 3 · Supplier bills ten at €12 | Clear GRNI €100. Add €8 to inventory and €12 to cost of sales. Recoverable input tax €12. AP €132. Four remain worth €48. |
| 4 · Accept one sale return | Restore €12 inventory from the corrected layer. Issue €17.10 net credit plus €1.71 tax and allocate €18.81. Five remain worth €60. Net sales €85.50 and cost of sales €60. |
| 5 · Receive and pay | Apply €70 from the customer and pay the supplier €100. Cash becomes €170. AR €24.05 and AP €32 remain. The next month clears both and leaves the earlier cutoff intact. |
| 6 · Accrue customer rebate | 5% of €85.50 rounds once from €4.275 to €4.28. Contribution after this rebate is €21.22. No customer credit or cash is implied by accrual. |

### Independent close

Cash €170 + receivables €24.05 + inventory €60 + net tax asset €3.45 = €257.50. Payables €32 + accrual €4.28 + opening capital €200 + profit €21.22 = €257.50. Keep input and output tax separately traceable.

> Post facts through the product. Compare actual transactions with the independent example. Replaying a bill or returning a second unit against the same return confirmation must not alter any balance.

*[Existing finance month](finance/README.md)    /    [Existing warehouse run](stock/README.md)    /    Synthetic reference only. See [events and expected entries](trading/TRADING_SCENARIOS.json).*

<a id="sp-section-21"></a>

## 21. Who delivers what, and when?

**Delivery plan** · Required assignments inside the existing five workstreams

**The highest priority is agreeing one source-line and amount contract before Sales, Procurement and Warehouse implement further conversions. That decision affects all five teams.**

| Existing workstream | Trading contribution and handoff |
| --- | --- |
| A · Finance and multi-company | Own posting roles, source amounts, group exposure, advance balances, clearing, dated balances and group reconciliation. Review [#10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10), [#15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15), [#16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16), [#17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17) and [#26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). |
| B · Inventory and costing | Persist line allocations, receipt layers and status, physical ownership, issue recognition, cost adjustment and reversal. Drive [#18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18), [#19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19), [#22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22), [#23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23) and [#24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). |
| C · Trading and rebates | Own party decisions, quotation, pricing and credit [#11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11), sales and billing [#12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12), procurement [#13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13), returns [#14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14) and rebates [#29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29). Specify the expected document history before development. |
| D · Flutter and distribution | Prove Atlas Studio, role-specific forms, linked transactions, issued copies, exceptions and route handoff using [#25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25), [#27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27), [#30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30) and [#31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31). |
| E · Migration and reconciliation | Prove integrations, replay, open orders, accepted receipts, disputed invoices and recovery using [#33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33), [#34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) and [#35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). Preserve source IDs and opening attribution. |

### Dates worth protecting

**15–31 January.** Freeze terms, reference keys and cumulative controls. Demonstrate repeated sales and purchase rows, quote acceptance and a credit race. **15–28 February.** Prove both financial chains, supplier matching, reversals, a populated month and import continuity. Reassess feasibility if the interim accounts do not reconcile.

**March.** Finish distribution, rebate, selected modules, extensions, recovery, native packaging and independent review. Pin the build before candidate acceptance. The commercial release target remains conditional on evidence.

> Do not defer a missing core workflow to the pilot. If a target slips, move the forecast and keep the full four weeks through a real month-end.

*[Team delivery plan](../team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams)    /    [Operating evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md)    /    [CI policy](../CI_POLICY.md)*

<a id="gates"></a>
<a id="sp-section-22"></a>

## 22. When to accept sales and purchasing

**Release decision** · Two milestones  •  Same build, same evidence, no extra CI

Require [the full CRM decision](CORE_CRM.md#gates) alongside all trading evidence. Link each CR procedure to the existing SP cases. Keep CRM functionality and controlled dispatch complete in M3. M4 qualifies real service operation.

**Sales and purchasing completeness blocks M3 until SP01–SP57 are accepted for the required scope. Keep each result pending until the relevant users can reproduce it.**

| Gate | Required evidence and stop conditions |
| --- | --- |
| [M3 #37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) · 24 March | Run SP01–SP56 for the required profile. Record every one of the 145 outcome decisions and results for all core and selected variations. Resolve all 28 findings. Require SP56, FC31 and SW52 on separate books using the same build. Require exact matched quantities and balances, independent reference results, customer and supplier reporting, migration, interruption, recovery and no unresolved core discrepancy. Keep finance, warehouse, XF01–XF11 and [Studio STU01–11](ATLAS_STUDIO.md#acceptance) gates intact. |
| [M3 #38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) · 26 March | SP57. Use two or more real users on two actual devices. Include a lost reply and competing staff actions. Sales and Purchasing attest to promises and exceptions. Warehouse and Finance reconcile independently. Retain SW46, XF12 and STU12. Target RC by 31 March. |
| [M4 prerequisites](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2) and [pilot #45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) | SP58–SP59 and STU13–14. Prove live selected services, output, providers, monitoring, recovery and support readiness. Run three companies for four actual weeks through month-end with P1–P10, FC34 and SW47. Reconcile accounts, inventory, open promises, disputes, claims and intercompany items locally and at group level. |
| [M4 #49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) · 14 May review | SP60 and STU15. Retest affected processes and renew invalidated evidence after fixes, upgrades or package changes. Preserve SW48, signed builds, support and final independent approval. Target Team 1.0 readiness on 17 May 2027. |

### Evidence to retain

Record client, exact backend pin, protocol, schema, package set, company, book, policy, roles, devices, period cutoff, test input, transaction IDs, actual effects, exceptions and dated approvals. Use synthetic facts for public examples. Keep private operational evidence in controlled storage.

> Do not accept a missing or failed core case, an unapproved deviation, an unresolved balance, lost history, unsafe recovery, duplicate effect or sample-only result. Make the current Team tasks the only completion record. Use focused local checks and the planned manual hosted validation round per milestone, with existing exceptions for changes, failures or missing required evidence.

*[Pilot scope](../team/TEAM_1_0_SCOPE_AND_PILOT.md)    /    [M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)    /    [M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)    /    Application evidence pending. Manual CI only.*
