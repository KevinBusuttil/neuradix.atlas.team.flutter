# Neuradix Atlas — Source Evidence and Scope Decisions

**Decision · 2 January 2027 · Product 1.20.** [F27 and G19](CORE_HR_AND_PAYROLL.md) require standard HR, native payroll, the Malta profile and EU controls. This supersedes older blanket country deferrals only for that scope. Retain the original source inventories as historical references. The [independent requirements and source register](hr/README.md) use synthetic examples and public guidance. Specialist review and product acceptance remain pending.

**Historical evidence only · Superseded for implementation on 2 January 2027.** The text below records prior research. Exclude its instructions, linked extraction scripts, source inventories and numeric role registers from product development, AI context, build inputs, tests and releases. Keep any authorised source work in a separate private adapter. Review earlier materials under [IE01](INDEPENDENT_ENGINEERING.md#checks). Use [Q07](WORKED_ACCEPTANCE_CASES.md#q07) for active posting expectations.

1 January 2027 · Companion to functional/technical specification version 1.9

## 1. Scope decisions incorporated

- Team remains first; M3 Team RC and M4 Team 1.0 are the only active milestones. Local tests and manual candidate CI remain the delivery policy.
- Retain the common ERPNext business capabilities and agreed detailed stock history; do not implement every AX enum member.
- Defer country-specific implementations outside F27 and unrelated specialist AX lifecycles.
- Use trading/distribution reference requirements to prioritise reusable stock, finance and commercial workflows. Product identifiers, labels, schemas and fixtures remain customer-neutral.
- Adopt [Insight Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md#decision) for BP06. Transport Route controls the run, with Route Feedback for reconciliation. The original AX observations below describe historical source evidence only. Preserve their applicable accounting and valuation controls. Exclude an AX warehouse load or work hierarchy from operational design.
- Keep driver collections, returns, deposits and rebates reusable. Confirm the selected financial modes using setup and vouchers. Assess loan, facility and insurance programmes separately.
- This publication updates product requirements and plans. It does not implement these capabilities, qualify AX output, complete runtime/pilot acceptance or run hosted CI.

<a id="finance-sources"></a>

### Financial completeness decision · 1 January 2027

[Specification 1.9](CORE_FINANCE.md#review) records the source evidence at Team 8d75a5d and backend b9527ff against pin 3cf978c. The posting registry, finance routes and earlier fixtures establish a working foundation. Risks remain around permissive conversion and binary floats, replay intent, the difference between supported settlement targets, ageing from a current balance and inconsistent currency bases. Ordinary payment revalidation under the commit lock needs a controlled race test. Source review alone does not demonstrate a race occurred.

The [reference crosswalk](finance/FINANCE_COVERAGE.csv) retains 84 document and 52 report outcomes from the included Accounts and four setup references. Each has an observable result. Preserve the original 475-row inventory and the 41 output-reviewed and seven aggregate-only posting-profile dispositions. [M3 approval](CORE_FINANCE.md#gates) requires actual financial completeness. The local example and its negative tests establish arithmetic expectations only. M4 independently rechecks real operation.

<a id="company-sources"></a>

### Multi-company scope decision · 1 January 2027

[Specification 1.8](MULTI_COMPANY.md) makes multi-company operation, intercompany trading and consolidated reporting with eliminations part of Team core. Six consolidated reports move to common scope. The 475 references retain their source identities and execution evidence. Use the existing candidate and pilot gates. Keep company names, codes, mappings and evidence of live use private.

| Inspected source | Finding and remaining work |
| --- | --- |
| [Backend membership](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/2f04b33062dfe3f6c28cfffc73857de45c4bf91a/migrations/0001_init.sql) and [company postings](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/2f04b33062dfe3f6c28cfffc73857de45c4bf91a/migrations/0002_postings.sql) | Company and user memberships, separate devices, documents, stock, ledger, numbering and settlement keys exist. Preserve those boundaries and add dated group and book contexts. |
| [Company-bound access tests](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/2f04b33062dfe3f6c28cfffc73857de45c4bf91a/tests/tenant_isolation.rs) | The tests include a person in two companies and a device restricted to one. Keep these tests and add the permitted group cases, denial and concurrent client coverage. |
| [Flutter session](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/7bf0e7241127ed936d1bc96b136e9d4833f5f0a8/lib/team/team_session.dart) and [dashboard](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/7bf0e7241127ed936d1bc96b136e9d4833f5f0a8/lib/experience/team/team_dashboard_data.dart) | The current client stores one active connection and uses a single connected book. The company control opens connection settings. Replace this assumption through scoped contexts and isolated stores. A disconnect or migration is unsuitable for routine switching. |
| [Client database](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/7bf0e7241127ed936d1bc96b136e9d4833f5f0a8/lib/platform/core_ui/src/providers/core_providers.dart) and [lock refresh](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/7bf0e7241127ed936d1bc96b136e9d4833f5f0a8/lib/team/team_books_lock.dart) | The current installation opens one database and copies a server lock across company rows in that book. Bind lock refresh and recovery to the exact authorised company and book. |

The reviewed backend source, migrations and test files match those at the Team pin 3cf978c. Static review cannot establish a release result. Group reporting, shared data, automatic counterpart recovery and a three-company pilot require recorded implementation and acceptance.

<a id="insight-sources"></a>

### Customer Rebates and distribution decision · 1 January 2027

Adopt the [Insight workflow requirements](INSIGHT_BUSINESS_WORKFLOWS.md). This is a source comparison and a product decision. Company settings, usage, contracts and financial evidence must be verified for each migration. Keep private repository details, source identifiers, customers, accounts and settings outside product code and public fixtures.

| Reviewed revision | Evidence and consequence |
| --- | --- |
| Insight main 46f0e5d | Customer Rebate and Trade Incentive terms coexist. The operator and migration guides, ownership checks, calculation engine and processing runs distinguish new-import preferences from existing source identity, dated ownership and live mode. Settings can default new imports to CRA while older imports can still resolve to TIA. Some group, selection and discount combinations cannot transfer equivalently. Make CRA primary and protect active exceptions. |
| Insight main 46f0e5d | Free-text billing, commercial terms, credit control, sales documents, conversion, stock purpose, worksheets, capture and AI guidance inform reusable workflows. Preserve business outcomes using native Team commands. Source-specific journal and document conventions are adapter concerns. |
| Insight integration 6f86c4c | Finance period review, previously issued credit matching, historical references and print copies, VAT approval, legacy line cost and monthly Finance pack inform additional requirements. These were reviewed separately from main. The Atlas history cutoff and activation belong to company configuration. |
| Atlas Team 3eb99aa and backend 9c60859 | Standard item lines require an item. The inspected posting path resolves a single invoice income account and limits payment targets to sales and purchase invoices. Existing billing helpers and an item-based service line cannot establish item-free settlement. Implement and qualify the distinct S07 path under M3-T10. M3-T27 remains outstanding. |

The reviewed posting code at the Team backend pin matched the reviewed backend head. The accepted version pairing still requires candidate testing. Preserve historical AX accounting and stock observations below. Use Q03, Q11 and Q14–Q16 for the additional checks.

## 2. Source provenance and limitations

ERPNext v16.64.2 was verified against the official release (30 December 2026) and checked out at `0ff50b0e620615441e7af81eafc6be14661f6bbf`. The metadata inventory covers 281 non-child DocTypes and 194 reports; child tables are represented through their parent workflows, not counted as separate features. Inventory is not a comprehensive execution audit. Framework features such as metadata/workflow/permissions are Atlas requirements informed by the existing architecture, not proof that all Frappe framework internals were audited.

The dedicated AX class/dictionary exports are the main static reference. Forms, queries, menus, macros and SSRS were indexed to identify related surfaces; selected posting structures/methods were inspected. At the initial static baseline, no AX application was compiled or run and no live configuration/ledger had been supplied. Subsequent private extracts and selected vouchers are covered by the follow-up findings; no AX runtime or Atlas parity test was executed for this publication. Standard AX contains many branches a business may never use. Custom names/comments establish source implementation, not current activation or frequency. Private extension symbols are deliberately omitted from the public product evidence.

The supplemental private project archive contains an XPO ending partway through `RetailFiscalDocument_BRT` (at a partial field). It has no normal end marker. The dedicated Classes, Dictionary, Forms, Macros, Menus and Queries exports have end markers. Checked `InventTrans`, `InventSettlement`, `GeneralJournalAccountEntry` and `InventPosting` table bodies match between the archive and dedicated dictionary; the archive adds label records. The archive is supplemental, not a complete replacement for the separate exports.

### Source file hashes

| Inspected XPO | Bytes | SHA-256 |
| --- | ---: | --- |
| `03-AOT_Data-Dictionary.xpo` | 198835270 | `0e66b0ff05f27312670935855e941bf2fc8fe3e345d839754d1014196d89d7c0` |
| `04-AOT_Forms.xpo` | 165781013 | `4d452e6ab61c4e94540abe867cd915ef3a116957ef10fa76d499e09a95e0849f` |
| `06-AOT_Menus.xpo` | 11412443 | `48511fd331dd5d2592cdd3dc80e8ec66632b45860c644b3fdb110ee3de3f2436` |
| `05-AOT_Macros.xpo` | 4030631 | `04344a4505f787069f46dd778c8f4c1664953ca2b647952d4fc175fa7413d0ef` |
| `07-AOT_Queries.xpo` | 15108694 | `9170708991e901ab87ade8be0786386f1a3434f9b7f19992cde1d7075ca337b3` |
| `02-AOT_Classes.xpo` | 303712679 | `bce96c52a7f1ac5c81c50a0e295f0820bf45e1a7690823b9b72c7bd511d902f9` |
| Supplemental private project export | 177468104 | `de650951b4f444b18673d1569001237debf46e16e4f7ca2a6439cf0a5e89752c` |
| `AOT_SSRS Reports.xpo` | 737659716 | `3e1ff9bedef8ba8fb263bbbb11c28ffcf9f192f44fa11ce21ea7df8e465051ba` |

Hashes identify the inspected uncompressed XPO bytes. The report ZIP member uses its extracted name; the supplemental project export is described without its private filename. Local numeric prefixes distinguish the uploaded source copies. Source code is not included in the deliverable bundle.

## 3. AX observations and public source references

Standard object locations use one-based line numbers in the supplied dedicated XPOs. Implementation-specific symbols remain in the private source review; their evidence IDs and generic observations are retained below. “Inspected” means static inspection of the named field/method/surface, not executed voucher equivalence.

| Ref | Source location | Observation / implication |
| --- | --- | --- |
| AX-01 | `03-AOT_Data-Dictionary.xpo:5638330 — LedgerTransType` | 47 categories; source/journal classification is different from line posting type. Full inventory is reference, not delivery scope. |
| AX-02 | `03-AOT_Data-Dictionary.xpo:5632692 — LedgerPostingType` | 224 line-purpose values, including standard, country and specialist branches. Select only required common profile roles. |
| AX-03 | `03-AOT_Data-Dictionary.xpo:5615159 — InventTransType` | 36 origin types; an origin category does not by itself establish quantity, value or GL effects. |
| AX-04 | `03-AOT_Data-Dictionary.xpo:5530253 — AssetTransType` | 60 asset variants, including historical/regional detail. Standard assets are optional; regional/specialist handlers are deferred. |
| AX-05 | `03-AOT_Data-Dictionary.xpo:5684584 — ProjTransType` | 9 project categories; basic costs/billing are distinct from advanced WIP/retention. |
| AX-06 | `03-AOT_Data-Dictionary.xpo:1305818 — GeneralJournalEntry` | Accounting/document dates, ledger, source voucher/company, posting layer and journal category are explicit header facts. |
| AX-07 | `03-AOT_Data-Dictionary.xpo:1299978 — GeneralJournalAccountEntry` | Transaction/accounting/reporting currency amounts, posting type, dimensions/account, credit/correction flags and subledger links support a richer comparison than net trial balance. |
| AX-08 | `03-AOT_Data-Dictionary.xpo:1672340 — InventTrans` | Separate physical, posted, adjustment and settled cost fields; physical/financial/inventory dates; original/return/transit links; quantity and status fields. |
| AX-09 | `03-AOT_Data-Dictionary.xpo:1619887 — InventSettlement` | Adjustment/settlement amount, quantity, original transaction reference, posting types/dimensions, date, voucher, posted/cancelled state. |
| AX-10 | `03-AOT_Data-Dictionary.xpo:1718314 — InventTransPosting` | Origin, physical/financial posting classification, voucher/date, main/offset dimensions and posting types establish inventory-to-ledger traceability. |
| AX-11 | `03-AOT_Data-Dictionary.xpo:1597546 — InventPosting.itemLedgerDimension` | Account lookup considers configured specific item, group/category and fallback relations; actual setup values are required. |
| AX-12 | `03-AOT_Data-Dictionary.xpo:1596286 — InventPosting.accountType2LedgerPostingType` | Inventory account roles map to distinct sales, purchase, production, variance and other line posting types. |
| AX-13 | `02-AOT_Classes.xpo:2658227 — InventMov_Sales.mustBeBookedPhysically` | Physical posting depends on model behaviour and sales parameters; not a universal fixed journal pattern. |
| AX-14 | `02-AOT_Classes.xpo:2658238 — InventMov_Sales.mustBeBookedPhysicalRevenue` | Physical revenue depends on item-model-group and sales packing-slip settings. |
| AX-15 | `02-AOT_Classes.xpo:2652472 — InventMov_Purch.postingOperations` | Separates stocked purchase, asset-associated and ordinary purchase-expense roles. |
| AX-16 | `02-AOT_Classes.xpo:2651954 — InventMov_Purch.mustBeBookedPhysically` | Purchase physical posting depends on model and vendor parameters. |
| AX-17 | `02-AOT_Classes.xpo:2679202 — InventMovement.updateLedgerPhysical` | Creates physical voucher/value effects under the selected model/accounts; participates in financial-update paths too. |
| AX-18 | `02-AOT_Classes.xpo:2825747 — InventUpd_Financial.updateFinancialReceipt` | Uses quantity portions, physical ledger handling, financial model valuation and adjustments. Exact branch outcomes need profile-specific fixtures. |
| AX-19 | `02-AOT_Classes.xpo:2825447 — InventUpd_Financial.updateFinancialIssue` | Uses model-specific issue cost and physical/financial handling, including return context and adjustments. |
| AX-20 | `02-AOT_Classes.xpo:2482594 — InventAdjustPost.updateNow` | Adjustment posting coordinates item/production effects, summarisation and voucher completion; inventory close is not just a GL balance plug. |
| AX-21 | `02-AOT_Classes.xpo:2536065 — InventCostPost.postInventCostTransVariance` | Variance posting checks posted state, resolves variance/offset roles and dimensions and creates voucher entries. |
| AX-22 | `02-AOT_Classes.xpo:2632031 — InventModelType_MovingAverage.physicalSettlementList` | Moving-average physical settlement references its specific price-difference posting type; do not impose the FIFO example on all models. |
| AX-23 | `02-AOT_Classes.xpo:3339671 — LedgerVoucher.post` | Voucher processing uses transaction scope, balance checks and general-journal transfer. Atlas must preserve atomicity without copying the AX table design. |
| AX-24 | `02-AOT_Classes.xpo:3338559 — LedgerVoucher.createVoucherLinks` | Voucher-group links are explicitly created inside an existing transaction. |
| AX-25 | `02-AOT_Classes.xpo:261854 — AssetPost.post` | Asset/book updates and optional ledger posting include a purchasing/inventory acquisition path intended to avoid duplicate acquisition effects. |
| AX-26 | `02-AOT_Classes.xpo:3916664 — ProdUpdHistoricalCost.run` | Production end coordinates BOM, route, indirect cost and production updates under a voucher/transaction. Optional common manufacturing needs its own fixtures. |
| AX-27 | `02-AOT_Classes.xpo:4127446 — ProjPost` | Inspected posting-method surface includes cost, turnover, WIP/accrued and non-GL paths. This is not an exhaustive audit of the advanced project algorithm. |
| AX-28 | Private extension review; source identity retained outside product repositories | The inspected actual-line calculation uses the line value and allocated end discount; preserve invoice/discount facts for reporting. |
| AX-29 | Private extension review; source identity retained outside product repositories | The inspected extension links invoice posting to load reconciliation status and references. |
| AX-30 | Private extension review; source identity retained outside product repositories | The inspected receipt hook creates/cleans insurance-related data conditionally; this alone does not establish a separate GL posting. |
| AX-31 | Private extension review; source identity retained outside product repositories | Party voucher layer carries custom rebate identity; agreements cannot be inferred solely from generic journal type. |
| AX-32 | Private extension review; source identity retained outside product repositories | The inspected accumulation creates a customer credit line and clears line tax groups in this branch; exact tax handling must be captured per selected route. |
| AX-33 | Private extension review; source identity retained outside product repositories | Initialises ledger/customer roles, corrected rebate amount, dimensions and tax groups with reference conditional accumulation handling. |
| AX-34 | Private extension review; source identity retained outside product repositories | Initialises vendor/ledger roles, vendor posting profile/payment details and tax inputs; optional reference AP route needs a separate fixture. |
| AX-35 | Private extension review; source identity retained outside product repositories | Creates negative lines from undelivered quantities, converts UOM-related prices/discounts and records original invoice/inventory references. |
| AX-36 | Private extension review; source identity retained outside product repositories | Creates deposit/returnable lines with item/UOM/price/reason/dimensions and sets a cost field to zero. Do not generalise this to ordinary goods return valuation. |
| AX-37 | Private extension review; source identity retained outside product repositories | Separates configured post-dated-cheque handling from driver/customer clearing; dates, maturity and counterpart accounts are parameter-dependent. |
| AX-38 | Private extension review; source identity retained outside product repositories | Connects selected credits to customer open transactions and performs settlement; this is separate from goods movement. |
| AX-39 | Private extension review; source identity retained outside product repositories | Calls packing-slip then invoice posting for a full return; Atlas can expose one action while retaining distinct effects and controls. |
| AX-40 | Private extension review; source identity retained outside product repositories | Return dimensions depend on delivery/return location, active dimension setup and warehouse status defaults. |
| AX-41 | Private extension review; source identity retained outside product repositories | Creates a driver-account payment journal line, payment mode, amount, load reference and no line tax groups; actual cash/clearing mapping needs setup evidence. |
| AX-42 | Private extension review; source identity retained outside product repositories | Inspected retail import orchestration groups by customer/date, references sales and payment matching and keeps source POS identities. Live integration frequency/configuration was not checked. |
| AX-43 | Private extension review; source identity retained outside product repositories | Custom loan/facility logic can post standard journals through LedgerJournalCheckPost when final posting is enabled; source existence is not an automatic scope commitment. |
| AX-44 | `04-AOT_Forms.xpo:1822854 — InventTrans` | Inventory/transaction form definition inventoried as a UI reference; no screen/session acceptance performed. |
| AX-45 | `07-AOT_Queries.xpo:261488 — InventTransFinancialPosting` | Financial posting query definition inventoried as a navigation/report relationship reference. |
| AX-46 | Private extension review; source identity retained outside product repositories | Custom SSRS report inventoried; its presence is not proof of active use or a requirement for a new loan engine. |

### Enum-reference coverage

The automated class/table scan found literal references for 215/224 posting types, 41/47 journal categories, 36/36 inventory origins, 59/60 asset types and 8/9 project types. A symbol reference may be in a mapping, report, upgrade or validation branch: it is not evidence that a posting path ran. Absence of a literal reference is not proof that a type is unused; dynamic/configured mappings exist.

The private inventory contains all 376 inspected members. The public common posting register selects 207 included, optional and priority role candidates; country/specialist and history-only rows remain outside the initial backlog. A compound operation may use several members: these counts are not feature counts or implementation estimates. The extension capability register groups selected private custom-path observations into reusable business requirements; it does not publish private source names or pretend to inventory every custom behaviour.

## 4. ERPNext source observations

| Ref | Pinned source | Observation / Atlas consequence |
| --- | --- | --- |
| ER-01 | [setup/doctype/company/company.json:127](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/setup/doctype/company/company.json#L127) | Item/group/brand versus warehouse inventory-account selection is a configurable reference capability. |
| ER-02 | [stock/doctype/item/item.json:401](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/doctype/item/item.json#L401) | Item metadata includes FIFO, Moving Average, LIFO and Standard Cost; method qualification remains separate. |
| ER-03 | [stock/doctype/item_standard_cost/item_standard_cost.py:229](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/doctype/item_standard_cost/item_standard_cost.py#L229) | Standard-cost source has explicit revaluation lifecycle; it is not merely a renamed FIFO report. |
| ER-04 | [accounts/doctype/financial_report_template/financial_report_template.py:15](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/accounts/doctype/financial_report_template/financial_report_template.py#L15) | Template rows/formulas, validation and export are present; retain configurable financial statement outcomes. |
| ER-05 | [accounts/doctype/budget/budget.json:47](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/accounts/doctype/budget/budget.json#L47) | Budget metadata includes cumulative expense controls, revision and multi-period distribution. |
| ER-06 | [accounts/doctype/journal_entry/journal_entry.py:229](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/accounts/doctype/journal_entry/journal_entry.py#L229) | Periodic Accounting Entry compares stock/account balances; validation rejects perpetual-inventory companies. Distinct from Atlas cost close. |
| ER-07 | [controllers/buying_controller.py:828](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/controllers/buying_controller.py#L828) | Purchase-expense pair is settings-dependent, excludes non-stock rows, and avoids a second stock-purchase pair on non-stock-updating purchase invoices. |
| ER-08 | [controllers/stock_controller.py:1161](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/controllers/stock_controller.py#L1161) | Separate expenses-added-to-stock pair has explicit conditions; map through one Atlas posting owner rather than blindly adding it to AX journals. |
| ER-09 | [stock/doctype/purchase_receipt/purchase_receipt.py:463](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/doctype/purchase_receipt/purchase_receipt.py#L463) | Receipt GL path includes item/stock/accrual and related effects; matched purchase and later charges need explicit policy translation. |
| ER-10 | [accounts/doctype/purchase_invoice/purchase_invoice.py:1103](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/accounts/doctype/purchase_invoice/purchase_invoice.py#L1103) | Invoice GL assembly separates supplier/item/tax/payment/difference concerns. This method surface is not proof of Atlas implementation. |
| ER-11 | [accounts/doctype/sales_invoice/sales_invoice.py:2009](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/accounts/doctype/sales_invoice/sales_invoice.py#L2009) | Sales GL assembly and stock-update path exist; functionality is retained while AX-compatible posting is selected separately. |
| ER-12 | [stock/doctype/landed_cost_voucher/landed_cost_voucher.json:21](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/doctype/landed_cost_voucher/landed_cost_voucher.json#L21) | Landed-cost metadata includes source receipts, allocations by quantity/amount/manual and vendor-invoice attribution. |
| ER-13 | [subcontracting/doctype/subcontracting_inward_order/subcontracting_inward_order.py:275](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/subcontracting/doctype/subcontracting_inward_order/subcontracting_inward_order.py#L275) | Inward processing explicitly models customer-provided materials and work-order/delivery/return paths. |
| ER-14 | [manufacturing/doctype/job_card/job_card.json:38](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/manufacturing/doctype/job_card/job_card.json#L38) | Job-card metadata includes SFG tracking, secondary items, material and time/quantity progress. |
| ER-15 | [manufacturing/doctype/master_production_schedule/master_production_schedule.json:35](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/manufacturing/doctype/master_production_schedule/master_production_schedule.json#L35) | MPS links demand, forecasts, orders/material requests and planning dates. |
| ER-16 | [stock/doctype/stock_closing_entry/stock_closing_entry.py:368](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/doctype/stock_closing_entry/stock_closing_entry.py#L368) | Stock-closing source builds balance records and guards pending ledger changes/reposts. This is not evidence that ERPNext implements the agreed Atlas adjustment ledger. |
| ER-17 | [stock/valuation.py:162](https://github.com/frappe/erpnext/blob/0ff50b0e620615441e7af81eafc6be14661f6bbf/erpnext/stock/valuation.py#L162) | Pinned reference contains a distinct LIFO implementation; optional method inclusion needs qualification, not an assumed equivalent algorithm. |

The official v16.64.2 release specifically identifies a reservation correction when work-order source and WIP warehouses coincide. The specification includes this as an independent regression expectation. Country implementations in the ERPNext source inventory are marked deferred; generic tax configuration is retained. The official v16 product overview and subcontracting documentation were also consulted for orientation; implementation assertions above are tied to the pinned source.

## 5. Decisions that need configuration or execution evidence

A subsequent private configuration and usage review informs the [initial common posting profile](INITIAL_COMMON_POSTING_PROFILE.md). The public documents retain generic requirements only. This adds configuration/usage evidence; it does not mark source-to-voucher fixtures, Atlas execution or pilot acceptance complete. The subsequent [posting qualification findings](POSTING_QUALIFICATION_FINDINGS.md) incorporate grouped rebate population, stock/settlement and complete selected-voucher outputs. The earlier rebate-cap and disabled-extract gaps are resolved for scope discovery; source inputs, missing role fixtures, journal ownership and variance/close-run links remain bounded qualification gaps. The original source observations below are retained as a dated baseline.

| Item | Established now | Evidence still needed |
| --- | --- | --- |
| Scope | common business including F27, other country and specialist branches deferred | Confirm selected common modules and actual reference modes during M3, rather than inheriting the entire AOT |
| AX posting | Model-dependent accounts, types, dimensions, dates and clearing paths exist | Actual posting profiles, item-model groups, tax parameters and source-to-voucher fixtures |
| reference collections | Driver/customer clearing and post-dated-cheque branches exist | Payment-mode settings, maturity/clearing accounts and real examples |
| Rebates | Customer-credit/AP routes, accumulation and agreement links exist | Enabled agreement types, eligible sales, tax/rounding/accrual settings and voucher outcomes |
| Deposits | Deposit-specific negative lines and special cost-field treatment exist | Item classification, whether stock is valued, commercial charge/credit and exact GL roles |
| Stock costs | Physical/original financial/adjustment history and settlement structures exist | Method-specific AX expected values and selected period/backdating rules |
| Atlas target | Functional requirements and 43 acceptance families specified | Current implementation mapping, fixture execution, device/pilot/accountant acceptance |
| Latest reference | ERPNext tag and commit fixed for reproducibility | Future upgrades receive a bounded difference review; no automatic adoption of changed semantics |

## 6. Source links

- [ERPNext v16.64.2 release](https://github.com/frappe/erpnext/releases/tag/v16.64.2).
- [Pinned source tree](https://github.com/frappe/erpnext/tree/0ff50b0e620615441e7af81eafc6be14661f6bbf).
- [Official ERPNext v16 overview](https://frappe.io/erpnext/version-16).
- [Official subcontracting documentation](https://docs.frappe.io/erpnext/subcontracting).
- The agreed stock attachment and current Atlas architecture/plan are identified in section 1 of the main specification.
