# Neuradix Atlas — Functional and Technical Specification

**Version 1.22 · 2 January 2027 · Product specification baseline**
**Owner:** Busuttil Technologies Limited / Kevin Busuttil  
**Delivery priority:** Atlas Team, then dedicated Atlas Solo work  
**Commercial workflows.** Retain Transport Process and Routes for BP06. Use independent financial policies, stock controls and reconciliation. The Malta payroll profile is mandatory. Other country implementations remain deferred.<br>
**Status:** Requirements and design, supported by source inspection. This is not a declaration that these capabilities are implemented, tested or commercially accepted.

The companion [user functional specification and screens](USER_FUNCTIONAL_SPECIFICATION.md) defines 90 proposed screen families, role navigation, field/action/state contracts, reports and screen acceptance. Its [visual direction](VISUAL_DESIGN_SYSTEM.md) requires a modern, independently designed interface with original Atlas components and accessible light/dark themes. It is aligned with this v1.22 baseline and does not change the financial or stock rules below. Proposed layouts are not implementation or release evidence.

**Revision 1.22 · Customer support, field service and maintenance are mandatory for the M3 Team RC.** F22 adds J19, G21 and REP36–38. [Scope](#service-scope) · [Native Flutter](USER_FUNCTIONAL_SPECIFICATION.md#service-workflows) · [Technical rules](#service-authority) · [Acceptance](#service-acceptance). Implementation is partial and qualification remains open.

**Revision 1.21 · CRM completeness is mandatory for M3 Team RC.** F04 extends BP01 and J02 from first enquiry through fulfilment and follow-up. Use the [scope](#crm-scope), [native Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows), [technical authority](#crm-authority) and [approval rules](#crm-acceptance). Implementation and acceptance remain open.

**Revision 1.20 · Complete HR and payroll are mandatory for M3.** [F27 and J18](#hr-scope) require the [Malta profile and EU controls](CORE_HR_AND_PAYROLL.md), [eight Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows), [G19 authority](#hr-authority) and [release decisions](#hr-acceptance). Employer activation is configurable. A provider import cannot substitute for native pay. Keep every earlier gate, including REST and read-only MCP, on the same pair.

**Revision 1.19 · Both the REST API and MCP server are mandatory for M3 Team RC.** F24 requires [functional coverage](#rest-mcp-scope), [native administration](USER_FUNCTIONAL_SPECIFICATION.md#integration-workflows), [technical authority](#rest-mcp-authority) and [candidate acceptance](#rest-mcp-acceptance). Existing optional provider choices cannot defer either interface.

**Revision 1.18 · POS and retail management completeness is mandatory for M3 Team RC.** Use the [profile](#retail-scope), [native Flutter journeys](USER_FUNCTIONAL_SPECIFICATION.md#retail-workflows), [transaction boundaries](#retail-authority) and [release decisions](#retail-acceptance). Product qualification includes a full store-to-bank workflow. Individual companies choose when to activate it. Prior scope and evidence gates remain binding.

**Revision 1.17 · Project management and costing completeness is mandatory for M3 Team RC.** Deliver the [standard project profile](#project-scope), [native Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#project-workflows), [Team authority](#project-authority) and [independent acceptance](#project-acceptance). Retain migration first, the earlier mandatory requirements and company-level activation.

**Revision 1.16 · Fixed asset completeness is mandatory for M3 Team RC.** Deliver the [standard asset profile](#asset-scope), [native Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#asset-workflows), [server controls](#asset-authority) and [acceptance decisions](#asset-acceptance). This adds to all prior mandatory requirements. Activation remains a per-company choice.

**Revision 1.15 · Manufacturing and production planning completeness is mandatory for M3 Team RC.** Deliver the [standard factory](#production-scope), [native Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#production-workflows), [authoritative planning and posting](#production-authority) and [independent acceptance](#production-acceptance). Preserve 1.14 independent engineering, Inventory Profiles and both import modes and all earlier mandatory gates. No company has to run a factory to use Team.

**Revision 1.13 · Sales and purchasing completeness is mandatory for M3 Team RC.** Deliver the [sales and purchasing contract](CORE_SALES_AND_PURCHASING.md), [native Flutter workflows](USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows) and [server controls](#trading-authority). Require [independent acceptance](#trading-acceptance) on the same pair as finance, stock and warehouse, multi-company, the Rust and Flutter framework and Atlas Studio. Keep all existing gates. M4 cannot absorb unimplemented core trading.

**Revision 1.12 · Atlas Studio is mandatory for M3 Team RC.** Implement the [native workspace](ATLAS_STUDIO.md#workspace) and [server and developer interfaces](ATLAS_STUDIO.md#technical). A working runtime alone leaves M3 open. Preserve finance, stock and warehouse completeness, multi-company coverage and all extension checks. The [prototype and mockups](ATLAS_STUDIO.md#design) are design references.

**Revision 1.11 · Stock and warehouse completeness is mandatory for M3 Team RC.** [The stock contract](CORE_STOCK_AND_WAREHOUSE.md), [server rules](stock/STOCK_COMMANDS.md) and [operating workflows](USER_FUNCTIONAL_SPECIFICATION.md#stock-workflows) are binding. Prove the physical, financial and operational records together on the same candidate as the finance and extension checks. [M3-T35 and T36](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence) require independent Warehouse and Finance approval. M4 verifies live operation and requalifies affected changes. Implementation and acceptance remain open.

**Revision 1.10 · The Rust and Flutter extension framework is mandatory for M3 Team RC.** The [application contract](EXTENSION_FRAMEWORK.md) and [operator workflows](USER_FUNCTIONAL_SPECIFICATION.md#extension-workflows) require two independently packaged applications and unchanged vanilla behaviour on a common candidate. This requirement applies alongside financial completeness, irrespective of optional-module choices. M4 verifies the approved framework in operation.

**Revision 1.9 · Financial completeness is mandatory for M3 Team RC.** [Core finance](CORE_FINANCE.md) is a binding part of this specification. Team must implement and prove the accounting, controls and reproducible close on the exact native Flutter and Rust/PostgreSQL candidate. The [M3 decision](CORE_FINANCE.md#gates) and [user workflows](USER_FUNCTIONAL_SPECIFICATION.md#finance-workflows) supplement the existing posting, stock, commercial and multi-company requirements. M4 independently verifies the released workflows under real operating conditions. All new acceptance results remain pending.

**Revision 1.8.** [Multi-company operations and group reporting](MULTI_COMPANY.md) is a binding part of the Team core. Deliver one sign-in with separate company contexts, simultaneous Flutter workspaces, shared masters with local control, automated paired trade and consolidated reporting with eliminations. [J14 and REP29](USER_FUNCTIONAL_SPECIFICATION.md#company-workspace) and [the M3/M4 register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#company-evidence) define user behaviour and proof. This decision supersedes earlier optional classifications. Preserve one-company use, existing Customer Rebates, Transport Process and Routes and independent Solo operation.

**Revision 1.7.** [Customer Rebates and Insight business workflows](INSIGHT_BUSINESS_WORKFLOWS.md) is a binding part of this specification. Use Customer Rebates as the primary agreement, claims, review and settlement workflow. Retain legacy entitlements with one effective owner. Add native free-text billing and the distribution checks below. [Screen edition 1.6](USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace) and [M3/M4 ownership](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#insight-evidence) carry the same decisions. Implementation and acceptance are pending.

**Revision 1.6.** Adopt [Insight Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md) for BP06 within the existing M3 and M4. One Transport Route represents one vehicle run. It owns the stops, allocated sales order lines and warehouse release. Route Feedback controls reconciliation. additional warehouse loads and work hierarchies are excluded from the operating model. Keep native Flutter, server posting authority, direct deliveries and all earlier desktop requirements.

**Revision 1.5.** Retain native Flutter for Atlas Team. The [desktop workflows and acceptance checks](DESKTOP_WORKFLOWS.md) and [proposed views](screens/desktop/README.md) extend the 1.4 baseline. Desktop changes affect interaction, data retrieval and disclosure. All existing financial rules, worked cases, handheld and offline POS guarantees continue to apply.

**Revision 1.4.** The [worked acceptance cases](WORKED_ACCEPTANCE_CASES.md) are part of this contract. General controls apply across enabled modes. Sample account roles, posting choices, tolerances, rounding and examples define repeatable tests. They do not prove candidate acceptance. Track completion and test evidence in the [Team baseline](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md) under M3 Team RC and M4 Team 1.0. No automatic CI or new milestone follows from these changes.

<a id="independent-authority"></a>

## Independent product decisions for M3 and M4

[Independent engineering](INDEPENDENT_ENGINEERING.md) · [Inventory Profiles](INVENTORY_PROFILES.md) · [Historical import](HISTORICAL_IMPORT.md)

**M3 requires all three contracts.** They take precedence over older instructions to follow a source implementation. F11 and G01–G22 use versioned economic policies and independent vouchers. F13–F16 use versioned profiles, physical positions, reservations, immutable quantity events and separate book-level costs. F25 and F26 require both opening-only and full-history operation through a neutral package, with incremental changes and recovery. No specific source adapter ships as a core dependency. F02 extensions and Studio use the same Rust authority. Native Flutter shows the selected policy, rejected operations and authorised drill-down.

**M4 requires field evidence.** Demonstrate the chosen profiles during the three-company pilot. Repeat recovery and import rehearsals on isolated copies, review release contents and record independent decisions in the [Team register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#independent-evidence). Keep actual migration approval private. Existing finance, stock, trading, Studio, extension and device gates remain in force.

## 1. Product contract and reference baseline

Atlas provides an independent ERP with transparent financial and stock history. Business users work with familiar documents. Accountants trace each posting to the policy, transaction and approval that produced it.

> Atlas will retain a detailed stock transaction model internally, while users work with familiar receipts, deliveries, invoices, credit notes, payments and cost adjustments.

Four requirements govern the design.

1. **ERPNext functional retention.** Retain the business outcomes, controls, useful configuration, reports and integration capabilities in the pinned ERPNext 16 reference. Replacing its implementation or screens must not silently remove a workflow. “Most” is managed through a complete retention register, not an arbitrary percentage or a small selection of modules.
2. **Configurable accounting.** For each enabled business event specify the recognition point, account role, dimensions, signs, currencies, tax effects, settlement and reversal rules. Independently establish expected vouchers. A balanced total alone cannot qualify a policy.
3. **Atlas stock history.** Persist source-line identity, separate goods/billing/payment progress, provisional and original financial costs, subsequent dated value adjustments, allocation lineage and exact GL links. Closing adjustments appear in the ordinary stock ledger by default.
4. **Multi-company Team core.** Operate separate legal companies through one identity. Share approved data, coordinate both sides of intercompany trade and reconcile local books to consolidated statements. Keep company configuration independent of the product.

### 1.1 Sources and what was checked

| Reference | Pinned basis | Use and limitation |
| --- | --- | --- |
| ERPNext | **v16.64.2**, published 30 December 2026; commit `0ff50b0e620615441e7af81eafc6be14661f6bbf` | Release checked against the official repository; source downloaded and inspected. Inventory includes **281 non-child DocTypes and 194 reports**. This is not a runtime audit of all 475 objects. |
| Prior proprietary reference review | Source material was previously inspected, including an incomplete archive | Retain a restricted provenance record. Review existing material under IE01. Use independent outcome descriptions and synthetic fixtures for product work. |
| Agreed stock behaviour | Attached `Neuradix_Atlas_Stock_Transaction_Functionality(1).md`, 31 December 2026 | Governs stock, mixed orders, returns, cost allocation, closing and before/after reporting. Its numeric fixture is retained in section 7. |
| Atlas target architecture | Architecture revision **0.10**, evolution plan **1.8**, accounting baseline ACC-01–ACC-09 | Preserves the existing Flutter investment, Team authority, Solo offline operation, typed financial evolution and migration continuity. |
| Atlas delivery baseline | Team `350d9142c62fef4c0a4e22e3aa0fab8d5b6dcea8`; Solo `44a15b1653c20d827a86e0b630e5bba28c7f6ab6`; backend `28984211c15c742eaec21d19d9b2bf1f3c5f4934` | Dated repository baseline used for the initial specification. Refresh before implementation; later documentation revisions do not establish new runtime evidence. |

**Evidence boundaries.** Earlier inspection and output reviews do not establish current permissions, enabled configuration, numerical equivalence or application acceptance. Prior vendor-specific catalogues, extractor tools and findings are historical records. Follow [independent engineering](INDEPENDENT_ENGINEERING.md) for all new work, including assistants. Compare actual deployments privately under [historical import](HISTORICAL_IMPORT.md).

Companion files:

- [Initial posting profile](INITIAL_COMMON_POSTING_PROFILE.md) and [Q07](WORKED_ACCEPTANCE_CASES.md#q07) define native business cases. Approval and execution remain pending.
- [ERPNext retention register](ERPNext16_Feature_Retention_Register.csv): every inventoried top-level DocType and report, with proposed treatment and qualification status.
- [Inventory Profiles](INVENTORY_PROFILES.md) govern physical identity, commitments, value and controlled changes.
- [Reusable extension capabilities](EXTENSION_CAPABILITY_REGISTER.csv): generic business capabilities derived from selected extension paths; source-specific class names are not product interfaces.
- [Business workflow priorities](BUSINESS_WORKFLOW_PRIORITIES.csv): business priorities for selecting common workflows and relevant extensions.

### 1.2 Precedence and scope

Agreed business outcomes and independent accounting policy govern the product. Retain the functional coverage register for gap checks. Use one authoritative posting engine. Reconcile authorised historical facts separately from subsequent native transactions.

Maintain existing validated policies during migration. A change of method or scope requires explicit approval, versioning, conversion and reconciliation. Earlier recorded facts remain immutable. A fresh installation needs no source software, mapping, reader or credentials.

The business feature target includes finance, sales, procurement, inventory, manufacturing, subcontracting, assets, projects, quality, service and administration. Optional common-business modules are enabled when relevant. **F27 requires the Malta payroll profile and EU coverage controls. Other country implementations and specialist regional posting paths remain deferred.** Retaining their source identities for historical data does not require implementing them. The earlier source inventory remains private reference evidence for traceability and future assessment only.

### 1.3 Initial common-business scope

All Team candidates must implement and qualify [multi-company operations](MULTI_COMPANY.md#scope) alongside the ordinary trading core. Company-specific configuration governs usage. Changing the number of companies, mapping a different industry or using a single company requires no code branch. The Malta payroll profile is mandatory. Other country implementations remain deferred.

| Scope | Included or deferred behaviour |
| --- | --- |
| **Included — Team integration** | Qualify the [REST API and MCP server](REST_AND_MCP.md) for all supported business profiles, custom applications and a fresh company. Keep individual connections opt-in. |
| **Included — common business core** | Company/users/masters; CRM and quotations; sales/purchase orders; receipts/deliveries; direct and staged invoices; stock and service lines; mixed sales/returns; credits; cash/bank receipts/payments; advances and settlement; ordinary journals/allocations; generic configurable VAT/tax; multicurrency/FX; stock counts/transfers/valuation/cost adjustments; financial/operational reports; period/year end; migration, backup and recovery. |
| **Included — multi-company Team core** | Dated company groups, company and book switching, independent local stores, concurrent windows, shared masters and overrides, cross-company stock comparison, configurable group credit and rebates, linked intercompany documents, reconciliation, consolidation and eliminations. |
| **Included — standard factory** | Qualify F16–18 for M3, including customer and supplier processing, quality, costing and planning. Enable by company and site. W09 works independently. |
| **Included — fixed asset management** | Qualify the entire standard tangible asset lifecycle, physical control, measurement, posting, upgrade and reconciliation for M3. Configuration controls activation by company. |
| **Included — projects and costing** | Qualify time and materials, fixed fees, internal assignments and capital construction. Require project budgets, commitments, cost, performance, billing, continuity and close on the M3 release candidate. |
| **Included — standard POS and retail** | Multi-outlet retail from assignment to bank and returns, close, recovery and migration. Required in M3 with per-company activation. |
| **Included — HR and payroll** | Standard employment lifecycle, time and leave, native gross-to-net, dated Malta rules and outputs, EU coverage and privacy, controlled external processing, employee and statutory settlement and reconciliation. All required in M3. |
| **Mandatory M3 — Support, field service and maintenance** | Complete [F22](CORE_SERVICE.md) on the paired product, including company plant. Each company chooses whether to operate dispatch and maintenance. |
| **Optional — common business modules** | Specialist service options beyond [F22](#service-scope), general budgets outside project scope, additional rebate variants and commissions outside priority BP07. Qualify those selected for the business or release. |
| **Deferred — specialist processing** | Public-sector encumbrances/reservations; bills of exchange/promissory-note lifecycles; additional native payroll jurisdictions outside F27, specialist concession and certification regimes, complex investment eliminations and funding waterfalls outside the standard project profile; lean/Kanban and specialist process costing; centralised cross-company payment/settlement; historical currency conversion; inflation adjustment. Bespoke loan/facility and insurance-document programmes remain candidates to assess against the reference business needs, not automatic core requirements. |
| **Deferred — other country implementations** | Outside F27 and G19, national tax returns, e-invoicing/fiscal certification, country-specific VAT/withholding rules, regional asset/depreciation variants and other country-specific handlers. A configurable generic tax engine remains included; it is not a claim of national compliance. |
| **Reference/history only** | Deprecated/sentinel/system categories and unused specialist enum members. Preserve imported identity and existing data, but do not create a new posting handler solely because the enum exists. |

Optional does not mean implemented; it means a common reusable capability with an explicit activation boundary. Existing working Atlas capabilities and historical records remain preserved. A deferred origin may be imported as historical evidence through a reconciled path, but new live posting is rejected unless a supported handler is deliberately added. This scope decision does not weaken accounting accuracy for the common sources that are implemented.

The [ERPNext register](ERPNext16_Feature_Retention_Register.csv) retains Blanket Order in common trade. Six consolidated reports move into the core. There are 340 common rows, 116 optional common-module rows, seven optional adapters, three ancillary rows and nine deferred country rows. All 475 retain their own execution status. Record primary routes, fields, access, independent expectations, failures and evidence under [Q01](WORKED_ACCEPTANCE_CASES.md#q01).

### 1.4 Reusable business priorities

**Prioritise the ordinary trading, distribution, stock and finance workflows found in a representative established business.** Atlas Team is a commercial product for multiple independent organisations. The first live installation uses the same commercial core and qualified adapters. Private applications belong in separately versioned packages with explicit grants. Keep the product free of customer-specific branches.

Use the following priorities to organise original user journeys. Earlier source-based analysis informs the review of missing outcomes. It does not prescribe form layouts, algorithms, labels, schemas or code.

| Priority / reference | Functional focus | Evidence and scope decision |
| --- | --- | --- |
| **Core — BP01** | [Full CRM](CORE_CRM.md#gates), orders, approved pricing and end discounts, credit control, picking, collection, delivery, item and free-text billing | Qualify original pricing, one-use releases, stock-neutral charges, allocations and exact issued output alongside line-level fulfilment. |
| **Core — BP02** | Purchase orders/receipts, supplier invoices, charges, accruals and settlement | Purchase posting and charge paths. Generic freight, duty and insurance cost allocation belong in the common model; a marine-cargo declaration application does not automatically follow. |
| **Core — BP03** | Stock dimensions, warehouse/status, quantity/UOM, valuation, close/recalculation and contribution | Inventory transaction, settlement, posting and cost classes. Preserve source GL and costs for the selected method with the agreed Atlas ledger presentation. |
| **Core — BP04** | AR/AP, cash/bank, customer receipts, supplier payments, credit allocation and period reports | Party/settlement/voucher paths and reference collection journal integration. Distinguish money collected, clearing and invoice settlement. |
| **Priority distribution module — BP05** | Partial/full returns, reasons, approval, disposition and undelivered quantities | Insight route returns and independently qualified financial outcomes. Generalise these into typed Atlas return operations; keep goods, credits and refunds independent. |
| **Priority distribution module — BP06** | Transport Plan, Transport Route, stop, load line, picking, loading, driver and Route Feedback | Use the [Insight process](TRANSPORT_PROCESS_AND_ROUTES.md#decision). Qualify linked returns, payments, credits, clearing and exceptions with ordinary Atlas commands. Preserve unmatched balances visibly. |
| **Priority commercial module — BP07** | Customer Rebates, Finance review, accrual, customer deduction and selected payable settlement | Require the [Customer Rebates workflow](INSIGHT_BUSINESS_WORKFLOWS.md#rebates) in the distribution profile. Preserve TIA compatibility and prior claims. Qualify changes, payable VAT and existing credit allocation. |
| **Priority distribution module — BP08** | Returnable/deposit items and their charges/credits | Deposit-return generation and deposit-item flags are concrete source evidence. Keep container quantity, commercial charge/credit and monetary advance distinct; derive accounting from actual item/profile setup. |
| **Required M3 — BP09** | POS sales, imports, offers, loyalty, commission, payments and reconciliation | Prove canonical sale, stock, return and settlement ownership under F21/G17 and J17. Qualify external adapters and country certification separately. |
| **Factory, assets, projects and service — BP10** | Mandatory manufacturing and production planning, fixed assets, project management with costing, support, field service and maintenance. Preserve independent conversion and repacking. | All four standard areas must pass. Test company activation separately from M3 product completeness. |
| **Assess separately — BP11** | Loan-funded concessions/facility bonuses and bespoke insurance documents | Custom loan/insurance code exists. Determine whether the reusable business need justifies inclusion; otherwise preserve historical data and defer the specialised programme. |
| **Required M3 — BP12** | HR, native Malta payroll, EU coverage and protected provider continuity | F27, G19, J18 and REP30–32. Require [HP01–57 and HV01–32](hr/README.md) on the paired candidate, then HP58–60 in M4. |

These are priorities inside M3/M4, not new milestones. First qualify the core trading/stock/finance profile, then selected distribution/commercial workflows using the same tested posting commands. A generic receipt/payment/return is not deferred merely because a reference customer operates in a particular country; statutory country packs are.

**Multi-company is a core requirement across BP01–BP04.** Use company and book as part of each operation's identity. Preserve one group party or product identity where authorised while keeping local trading terms and balances separate. Company-aware credit and pricing apply to sales, linked intercompany orders connect purchasing to fulfilment, stock comparison cannot authorise movement, and Finance reconciles each member to REP29. Follow the [ownership matrix](MULTI_COMPANY.md#masters) across distribution and commercial modules.

### 1.5 Product naming and the first live deployment

Use domain names such as delivery reconciliation, driver collection, returnable container and rebate agreement in code, schemas, API routes, feature flags, tests, labels, menus and reports. Do not embed a reference customer's name or abbreviation in any product identifier, string or fixture. A legacy source symbol is private adapter mapping data, not a new Atlas product type. The public repositories contain synthetic identities and generic requirements; actual company names appear only as ordinary configured business data at an installation.

The first live customer is a deployment of commercial Atlas Team. Keep its account/dimension mappings, enabled posting profiles, source extracts, balances, cutover dates, integration credentials, user acceptance and operational handover in a separately controlled deployment plan. Retain the two independent synthetic profiles and fresh book. Add a three-company group, repeat with different membership and include an unrelated tenant to prove that onboarding, accounting and reporting work independently of any particular installation. Customer migration acceptance is separate from product acceptance. Passing M3 is not production authorisation; M4 includes the bounded pilot and release decision. A deferred statutory capability remains deferred and must not be claimed by the first deployment.

## 2. Editions, users and interface expectations

There are two complete Flutter applications: `neuradix.atlas.team.flutter` and `neuradix.atlas.solo.flutter`. Core and Hub are internal application source, not a separately marketed framework. Shared financial and protocol changes are maintained consistently across both repositories.

| User | Default experience | Expected capability |
| --- | --- | --- |
| Solo owner | Business dashboard, guided setup, few actions, plain language | Sell, record purchases/expenses, collect/pay money, correct mistakes, count stock, understand unpaid amounts and prepare accountant reports without finance assistance. |
| Team operator | Role-specific workspace and action lists | Perform sales, purchasing, warehouse or production work with relevant defaults; no need to understand ledger mechanics. |
| Team manager | Exceptions, approvals, cash/stock/customer position | Review commitments, credit limits, margins, purchasing and delivery readiness; approve only where configured. |
| Accountant/controller | Finance workspace | Vouchers, subledgers, dimensions, tax, reconciliation, periods, cost history, adjustments and exports. |
| CFO | Financial and operational analysis | Statements, budget/actual, cash forecasts, working capital, contribution, inventory valuation, period-end exceptions and group reporting. |
| Administrator/developer | Setup, permissions, integration and diagnostics | Configure metadata and rules, manage access/devices, operate integrations and recovery, inspect audit evidence. |

**UX-01:** Show independent goods, billing and money progress: “100 received · 60 billed · 40 awaiting invoice”; “2 returned · credit pending”; “credit available · refund not paid”. A receipt can already affect the accounts; do not describe all pre-invoice activity as non-financial.

**UX-02:** Direct invoices, cash sales and direct purchases remain available without mandatory quotations, orders, picks or approvals. A single action may perform several controlled domain operations atomically. Advanced staged workflows use the same domain rules.

**UX-03:** Team is approachable without hiding necessary finance terminology from specialists. Operational users see their work; accountants can open journals, posting profiles and cost allocations. Hiding a screen does not grant or revoke permissions.

**UX-04:** Solo uses labels such as “Customers owe you”, “Bills to pay”, “Money received”, “Send to accountant” and “Count stock”. Account mappings, ordinary tax defaults and cost mechanics are supplied by validated setup packages. An owner must not choose debit/credit accounts to complete ordinary supported work.

**UX-05:** Solo core operations, local printing/export, backup and recovery remain offline. Team uses the authoritative service; losing a session must not turn it into a local financial authority. Retain the separately defined offline POS contract and visibly distinguish queued activity from server-confirmed posting.

**UX-06:** Search, filters, saved views, keyboard entry, barcode entry, accessible labels, responsive layouts, attachments, document links, audit history and printable outputs are consistent across modules. Busy/failed operations show a recoverable status; retries cannot create duplicates.

**UX-07 · Desktop workspaces.** Keep Home focused on balances and tasks. Use an adjustable, compact workspace for sales, purchasing, stock, accounting and administration. Support document tabs, resizable and collapsible panes, detached native windows, two monitors, selectable authorised text and equivalent keyboard, right-click and visible-menu actions. Preserve draft, focus and position. Respect scaling, screen readers and light/dark themes. Maintain comfortable touch mode on smaller devices.

**UX-08 · Registers and line entry.** Use virtualised grids with pinned keys, adjustable columns, personal views, fast keyboard entry, full-result query, grouping, subtotals and explicit selection scope. Permit rectangular Excel-compatible copy and validated preview/undo of draft paste. Reconcile authorised view, print, spreadsheet and drill-through results. Follow [DT01–DT14](DESKTOP_WORKFLOWS.md#interaction-and-acceptance) for acceptance within F02, F03, F04–F11, F13–F16, F23 and F26 and the enabled workflows using those controls.

## 3. Functional requirements — features users can expect

“Retain” below means implement an equivalent business outcome in Atlas and qualify it. It does not assert that the current Atlas build already contains it. These requirement families also classify the retention register.

### 3.1 Foundation, administration and commercial work

| ID | Capability and expected behaviour | Principal acceptance condition |
| --- | --- | --- |
| F01 | **Business setup:** legal entities, fiscal years, charts, base/reporting currencies, branches, warehouses, numbering, addresses, contacts, bank accounts, opening balances and generic tax defaults. Support a fresh business and a business with history. Support one or many companies in a tenant, dated groups, independent books and chart templates. | Setup produces usable defaults; legal-entity data cannot mix; imported balances reconcile before normal use. Keep company identity, calendar, tax registration, numbering, bank, close and control balances independent. |
| F02 | **Metadata and customisation:** fields, custom entities, lists, forms, workflows, print formats, reports, imports, notifications and role workspaces. Preserve existing customer extensions and custom values. Deliver [Atlas Studio](ATLAS_STUDIO.md) and [Rust and Flutter applications](EXTENSION_FRAMEWORK.md) with custom DocTypes and scoped standard document extensions in M3. | Prove versioned migration, server enforcement and native Flutter behaviour. No customisation may bypass posting controls or change posted facts. |
| F03 | **Users and governance:** role/company/record/field permissions, approval limits, segregation of duties, device membership, session revocation and audit. Discover authorised assignments after one sign-in. Bind roles, devices and credentials to each company. | Server or local authority validates permissions at commit; reports and exports enforce the same scope as screens. Preserve concurrent company workspaces. Revoke one assignment without granting access through another. |
| F04 | **[CRM completeness](CORE_CRM.md) · mandatory M3.** Cover leads and prospects, customer roles and contacts, ownership, opportunities and alternatives, activities, appointments, campaigns and permissions, quotation handover, sales outcomes, retention, complaints and dated reporting. | Qualify J02 from first enquiry through fulfilment and follow-up. Preserve source, owner, loss and reopening history. Respect channel, identity, access and availability controls. Only current issued offers may receive decisions. Confirm accepted shares once. Prove [CR01–57 and CE01–20](crm/README.md) with no speculative posting, then operate CR58–60 in M4. |
| F05 | **Sales:** quotations, orders, blanket arrangements, repeated items, alternatives, variants, price lists, promotions, discounts, charges, payment terms, credit limits and delivery schedules; optional drop shipment and mandatory intercompany trading in Team. Use a Trade Agreement Journal and matrix, line then eligible end discounts, delivery defaults and credit comparison. Resolve shared party, pricing versions, overrides and group exposure. | Partial delivery/billing works by stable line identity; commitments and actual movements remain distinct; mixed positive/negative order lines are supported. Publish a complete approved version. Preserve overrides, original discounts and one-use credit decisions through dispatch and billing. A sale can create the paired purchase order once. Check aggregate and local limits independently. Preserve approved zero versus blank, promotion and bundle use, original promise, schedules, exposure by stage and exact remaining quantity by source. Recheck changes against limits. An accepted, current offer is consumed once across every channel. |
| F06 | **Customer billing:** invoices, cash sales, free-text/service invoices, subscriptions, recurring invoices, credit notes, advances, instalments, dunning and statements. Offer distinct item-free invoices and credits with income account, tax and dimensions on each line. | Stock and non-stock lines post once; credit, refund and goods return remain independent; original taxes/discounts and correction reasons are traceable. One owned voucher and settleable open item per free-text document. No stock, COGS or automatic ordinary rebate. A source link alone cannot settle it. Preserve each instalment, original service interval and billed share. Separate a credit, its allocation, a refund and any goods return. Permit grouping only for compatible issuer, payer, tax, terms and output requirements. Keep original share evidence, independent credits, approved service intervals and durable Team billing jobs. |
| F07 | **Procurement:** material requests, RFQs, supplier quotations/comparison, purchase orders, supplier scorecards, approvals, receipts, rejected goods, price/quantity tolerances and matching. Link intercompany purchase and sale lines automatically in either initiation direction. | Order → multiple receipts → partial/multiple supplier invoices reconciles without receiving stock twice. Record expected and actual receipts separately and block mismatched or duplicated shares. Preserve supplier eligibility, invitation revisions, comparable cost, capacity, cumulative approval limits, scored evidence, acknowledgment and short-close. Separate owned, held, accepted and payable quantities. |
| F08 | **Supplier bills:** stock/service/asset purchases, direct bills, purchase credits/debit notes, supplier advances, charges, withholding and landed-cost invoices. Match linked customer and supplier invoices to approved commercial and goods evidence. | Payables, received-not-billed, recoverable tax, capitalised costs and expenses reconcile independently. Maintain a balanced AP leg with independent tax, period, number, settlement and reversal. Make approved unpaid expenses, opening payables and supplier credits independently settleable. Preserve supplier statements and discrepancies at each cutoff. Enforce one supplier identity per bill across devices and channels. Require accepted goods or certified service, cumulative tolerance and dispute decisions. Relieve exact original receipt accrual and trace sold and unsold variances. |
| F09 | **Money and banking:** receipts, payments, payment requests/orders, split tenders, bank imports/rules, matching, deposits, cash/bank transfers, fees, cheques, overpayments and refunds. Support item-free open items and claim-linked credits. | Money movement and settlement are separate facts; bank import/matching does not book the same cash twice; allocations can be reversed with history. Undo allocation independently of cash and preserve write-off and reversal links. Support partial matching and undo, advances, account offsets under agreement, payment instructions, uncleared instruments, uncertain outcomes and group or partial bank matches. Separate financing proceeds from customer collection. |

Sales/purchase documents shall retain original and current terms where corrections occur: item description, entered and stock UOM, conversion, quantity, unit price, line/header discounts, charges, tax basis, currency, rate, due dates, warehouse, dimensions, project and source references. Zero price is a valid explicit value; a missing required value is not silently converted to zero.

Commercial documents shall support save-draft, review, approve where configured, post, print/export/send, view related work and controlled correction. Email or payment-provider delivery failure does not roll back an already committed invoice and does not justify posting it again.

### 3.2 Finance and controls

| ID | Capability and expected behaviour | Principal acceptance condition |
| --- | --- | --- |
| F10 | **Generic tax:** configurable codes/templates, inclusive/exclusive pricing, exemptions, recoverable/nonrecoverable tax, adjustments, generic tax reports and optional configurable withholding. F27 governs Malta payroll separately. Other country rules, returns and fiscal adapters are deferred. Support effective Finance approval of selected classifications. | Calculation, recognition date, correction basis, rounding and settlement match the selected generic policy; document identity survives reversals and imports. No national compliance claim is implied. Distinguish source-line zero VAT from missing evidence and invalidate changed classifications. Freeze source bases, recovery, rounding and recognition events. Reconcile withholding, deferred tax, partial releases, corrections, settlement and the issued return. |
| F11 | **General ledger:** journals, templates, recurring/accrual/deferral entries, source vouchers, dimensions, allocations, exchange revaluation, write-offs, period locks and year-end; optional extra books or layers and mandatory Team group reporting. Where selected, stage bank transfers in a reviewed worksheet. Maintain a separate group adjustment ledger for translation and eliminations. | Balanced entries with exact source links; versioned account resolution and financial reporting; no unexplained plug entries. Deduplicate external rows and preserve posted voucher identity through matching and reversal. Trace every approved consolidation version to the unchanged company books. Require period readiness, ledger diagnostics, protected rebuild, signed snapshots and a reproducible single fiscal transfer with controlled reopen and reclose. Qualify recurring entries, prepayments, linked parties and FX through settlement. |
| F12 | **Budgets and commitments** · Require project budgets, dated revisions, transfers, phased cost plans, dimensional distribution, procurement commitments, simultaneous spend controls, overrides, forecast and variance. Preserve broader selected cost-centre and account budgets. | Relieve original shares once through acceptance, matching, return or cancellation. Keep commitments separate from actual GL unless explicitly authorised. Show open commitments, actuals, funds available and remaining forecast separately. |
| F23 | **Reporting and analysis:** GL, statements, AR/AP, bank, tax, stock, operational, manufacturing, asset, project and management reports; configurable financial report templates and group views. Include rebate eligibility, statement and settlement drill-through. Require REP23 project profitability and REP24 budget control with independent cost and revenue bases. Issue REP29 with member columns, intercompany matching, group adjustments and eliminations. | Every financial total has a declared date/currency/book basis and drill-down; exports agree with the visible report. Reconcile earned benefit once and distinguish imported as-of costs in the monthly Finance pack. Reconcile every group total to dated inputs and protect partial and restricted scopes. Rebuild the ledger, statements, analysis and exports from the same authorised cutoff. Report gross open items, unused funds, net exposure, timing items and reconciliation exceptions separately. |

Accountants shall be able to inspect a voucher before posting, including main account, full dimensions, debit/credit, transaction/accounting/reporting currencies, tax, posting type, source line and the rule that selected the account. Preview is explanatory and has no financial effect. Posting revalidates the preview's inputs and configuration versions.

Retain configurable purchase-expense visibility and separate service-expense treatment found in ERPNext 16, but map them through the policy-driven profile. Additional presentation entries must not duplicate an expense already booked by the recognised economic event. Financial report templates must support reusable rows, account/category filters, formulas and drill-down with deterministic validation; a template cannot write financial entries.

Retain periodic inventory-accounting workflows as an explicit alternative profile where required. ERPNext's **Periodic Accounting Entry** is a stock-to-GL comparison utility for non-perpetual books. It is not the Atlas cost-closing operation and must not run as an unexplained balancing shortcut in a perpetual book. The two profiles have separate reconciliation expectations and cannot both own the same economic effect.

<a id="finance-scope"></a>

#### Mandatory finance in a working book

| User outcome | Required behaviour | Acceptance |
| --- | --- | --- |
| Open and control a book | Set up chart, categories, calendars, dimensions, role limits, opening items and mapped policies. A prior settlement reduces the opening share once. | [Posting](CORE_FINANCE.md#posting), [openings](CORE_FINANCE.md#close) and FC01–FC05, FC27 |
| Trade and recognise results | Follow partial goods, billing, credits, interim value, cost and revenue. Include item-free billing, accruals, deferrals, Customer Rebates, returns and route custody. | [Journals](CORE_FINANCE.md#journals), [trading](CORE_FINANCE.md#trading), FC06–FC13 and FC38 |
| Collect, pay and clear | Distinguish obligation, cash, match, unused balance and bank clearance. Cover held items, advances, approved differences, refunds, guarantees, provider clearing, subscription and statement retries. | [Items](CORE_FINANCE.md#items), [bank](CORE_FINANCE.md#bank), FC14–FC23 and FC40 |
| Recognise tax and currency | Use effective rules for tax points, charges, recovery and withholding. Separate currency units, carrying value, realised and unrealised FX, bank fees and group translation. | [Tax](CORE_FINANCE.md#tax), [FX](CORE_FINANCE.md#fx) and FC24–FC26 |
| Issue, diagnose and correct | Tie every statement to its book and source, clear exceptions, issue and lock, transfer the result once, authorise reopening and reissue without rewriting history. Recover a damaged projection without reposting. | [Close](CORE_FINANCE.md#close), [reports](CORE_FINANCE.md#reports), [diagnostics](CORE_FINANCE.md#retained), FC28–FC36 and FC39 |
| Retain associated workflows | Test secured borrowing separately from early settlement discounts. Preserve recurring billing, instruments, linked parties, pricing and analytical reports. Respect module and jurisdiction choices. | [Financing](CORE_FINANCE.md#retained), [other workflows](CORE_FINANCE.md#reference), FC32 and FC36–FC40 |

The [136 reference outcomes](finance/FINANCE_COVERAGE.csv) refine the retained functions. They do not require a separate screen or storage model for each source object. Qualify the standard asset lifecycle and project budgets for M3. Wider budgets remain a separate company choice. A configured source or selected module must meet its posting and reconciliation obligations. Preserve country and specialist exclusions, including specialist financing beyond the controlled borrowing example.

### 3.3 Inventory, manufacturing and specialist operations

| ID | Capability and expected behaviour | Principal acceptance condition |
| --- | --- | --- |
| F13 | **Items and storage:** effective Inventory Profile per released variant, stock/service/asset flags, variants, groups, brands, barcodes, UOMs, suppliers, prices, lead times, warehouse hierarchy, enabled inventory dimensions and item/warehouse account mappings. Allow shared product and barcode identities with effective company-specific overrides. | Tracking dimensions and financial cost-pool dimensions are distinct and immutable for posted facts. Do not pool quantities, tracking, warehouse identity, tax or valuation through a shared item. [Item release and storage](CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) require exact scan factors, stable position keys, local overrides and versioned cost profiles. |
| F14 | **Warehouse operations.** Include handling units, profile-controlled allocation and saved dimension views. Availability, reservations, picking, putaway, receipts, direct and routed deliveries, transfers and transit, returns, counts, quarantine, serials, batches, expiry and traceability. Classify stock changes by purpose, protecting imported origins. Compare permitted availability by company, site, unit and date. | Release routed picks by order line and run. Verify actual vehicle and quantities. A reservation, pick, loading scan or expected return cannot create an economic stock movement. Preserve lot and serial history. Show source voucher, effective date, execution time, before and after costs and reversal. Restrict reservations to the owner. Link a separate transfer of title to both companies. Use [SW01–SW30 and SW52](stock/STOCK_ACCEPTANCE.csv). Include capacity, holds, recall, short picks, disputed transfers and a count with live movements. Record physical custody independently of ownership. |
| F15 | **Inventory costing:** provisional receipts, invoice price adjustments, freight/duty/landed costs, original-source return costs, supported valuation methods, production costs, write-downs, recalculation/closing and stock-to-GL reconciliation. | Immutable original values plus dated adjustments; fully consumed items and zero-quantity adjustments are supported; no repeated allocation. [Cost and close rules](CORE_STOCK_AND_WAREHOUSE.md#sw-section-15) require exact depletion, restored layer order, receipt matching and attributable changes through fully consumed stock. |
| F16 | **Manufacturing and planning.** Approved multi-level bills and recipes, resources, routes, forecasts, master schedules, material planning, finite schedules, firming, orders, staging, job cards, time, repeated partial and intermediate outputs, yield, scrap, rework and cost settlement. | Reproduce demand and constrained dates. Preserve frozen revisions and lot lineage. Respect order-owned claims through staging and report only new consumption. Reconcile WIP, finished goods and variances. |
| F17 | **Subcontract processing.** Prove both directions in M3. Track supplier custody of owned inputs, partial service receipts, process loss, unused returns and customer-owned work. | Reconcile custody separately from title. Absorb eligible outside service once. Invoice inward service without capitalising customer materials. |
| F18 | **Quality.** Require incoming, in-process and outgoing inspection templates, sampling, holds, release, rejection, nonconformance, corrective action, review, quality cost and downstream recall. | Enforce eligibility in planning, reservation, use and shipment. Trace lots both ways. Disposition needs authority and cannot silently erase quantities or book a loss. |
| F19 | **Fixed assets** · Approve spend, acquire once, accumulate construction costs, commission components, manage books, schedules, custody, counts, service, valuation, transfers, sale and retirement. | Reconcile every movement, charge and disposal to its authorised source by company, component, book and cutoff. Preserve prior balances, replace parts once, post only to designated ledgers and prove recovery. |
| F20 | **Project management and costing** · Require J16, estimates, templates, work breakdown, dependencies, capacity, baselines, change control, approvals, timesheets, expenses, items, outside work, overhead, milestones, costing, billing, recognition and close. | Reconcile source shares, budget, incurred and recognised cost, WIP, earned revenue, retention, cash and forecast by project and book. Preserve operational time separately. Prove partial and corrective paths, restart, upgrade and both import modes. |
| F21 | **POS and retail management.** Require standard multi-outlet checkout, returns and exchanges, shifts, tenders, offers, value and points, custody, stock, output, imports, offline operation, settlement and month-end in M3. | Preserve operator, issuer, original terms, quantities, funding and residual rights. Reconcile accepted amounts through drawer, bank and books. Each retry, return, shift and statement respects prior postings. Rust confirms final close. |
| F22 | **[Customer support, field service and maintenance](CORE_SERVICE.md) · mandatory M3.** Handle requests, clocks, equipment, warranties, contracts, returns, estimates, dispatch, offline visits, repair, preventive and corrective work, inspection and release. | Prove J19 and REP36–38. Link approved actuals to stock, time, cost, claims and billing once. Keep support available without dispatch. Include internal plant work without a customer. |

Cost-method coverage shall preserve existing validated Atlas FIFO/moving-average behaviour. The pinned ERPNext item metadata also includes **LIFO and Standard Cost**; qualify standard-cost and moving-average variance paths independently. These are explicit retained method requirements where enabled, with separate accounting-framework/configuration and test qualification. A label shared between products is not proof of an identical algorithm. No book is silently converted to a different method.

Preserve the order entitlement when source and work positions coincide. Test another order competing for it. Keep intermediate and secondary output, lots, work consumption and reversals attributable to the originating declaration.

### 3.4 Integration, continuity and extensions

| ID | Capability and expected behaviour | Principal acceptance condition |
| --- | --- | --- |
| F24 | **Integration.** Require the [REST resource API and read-only MCP server](REST_AND_MCP.md#gates) in M3. Retain durable import/export, webhooks, email, payments, banking, shipping, barcode/printing and optional external services. For selected capture and AI services apply supplier rules, duplicate controls, human review and a shared company budget. | Require RM01–21 before RC and RM22–24 for M4. Each adapter declares document ownership, idempotency, external status and reconciliation; secrets are excluded from business exports. Generated proposals never post automatically. |
| F25 | **Migration and continuity:** opening-only and full-history imports, a source-neutral package contract with separately qualified private adapters, masters, documents, stock/cost layers, GL, tax, open balances and settlements. Separate historical rebate references from transferable unpaid obligations. Upgrade a single connected book to a verified company context. | IDs and dates are preserved through mappings; imported outstanding work can continue; historical ledger and opening entries are never counted twice. Validate owner intervals, carry-in and remaining balances before activation. Separate legacy caches, map common identities explicitly and recover open pairs without duplicate effects. |
| F26 | **Operations:** backups, restore, upgrades, health/queue visibility, diagnostics, support exports, retention and measured performance. | A tested restore reproduces documents, stock/cost history, vouchers, pending work and report results, with integrations paused until explicitly resumed. |
| F27 | **[HR and payroll](CORE_HR_AND_PAYROLL.md) · mandatory M3.** Deliver employment, development, time, leave, benefits, expenses, employee self-service, native pay, settlement, corrections, statutory close and exit. Require Malta qualification, EU mobility and privacy controls and a controlled external route. Lending products, education, healthcare and unrelated specialist applications remain deferred. | Prove J18 and G19 from source through bank, filings and reporting for native and provider cases. One owner per covered right. Preserve historic employment references. Require HP01–57 and HV01–32 in M3 and HP58–60 in M4. |
| F28 | **Distribution and commercial modules.** Apply Insight route planning, dispatch, driver collections, route reconciliation, returns, deposits and commercial rebates. Qualify posting profiles from configuration and vouchers. Assess specialist loan, facility and marine insurance programmes separately. Customer Rebates is the primary workflow for the distribution profile. Qualify local and group-wide Customer Rebate rules with company-specific accrual and settlement. | Use the route and exact source rows for goods, invoice, credit, tender, allocation and voucher links. Preserve agreement lineage. Verify each enabled mode. A transfer of custody or completed stop cannot settle an invoice or close a route. One effective owner, an approved period difference and one settlement per share across customer and payable routes. Preserve route ownership and correct each share once when pooled thresholds change. |

Additional country packs beyond F27 and specialist source implementations are deferred. The retention register records this decision separately from the retained common ERP features. Existing imported history is preserved and reconciled; unsupported new country/specialist events are rejected before posting, never silently discarded. No national certification or blanket equivalence to any source product is claimed.

For **transport operations** allocate sales order rows before generating delivery documents. Validate line availability, route resources and customer readiness. A supervisor approves short picks and releases the unpicked remainder. Verify the truck and contents, generate the authorised documents once, issue the manifest and confirm departure. Keep driver outcomes separate from vehicle return and supervisor closure.

For **route reconciliation** record actual quantities, undelivered and returned goods, reasons, dispositions, empties, deposits, each payment mode and existing credits separately. Preview linked credits, refunds, clearing transfers, allocations and discrepancies. Track every child and retry independently. A post-dated cheque needs a maturity and clearing policy. Bank settlement stays distinct. [Route Feedback and closure](TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) govern all outcomes.

For **Customer Rebates**, R01 maintains shared contracts, schemes, scope, exclusions and validated terms. R02 explains calculated claims and thresholds, simulates and reviews full-period omissions and prospective changes. R03 approves, accrues, matches eligible earlier credits and settles by customer credit or approved payable. Link every amount to the source invoice row and version. Keep terms validation, approval, accrual, credit, transfer and bank settlement distinct. Support a legacy Trade Incentive Agreement through one dated owner per logical agreement. Claims and issued documents survive conversion. Qualify tax and recognition with approved fixtures.

**Commercial operations.** Follow the [common and selected requirements](INSIGHT_BUSINESS_WORKFLOWS.md#decision). S05 publishes price revisions independently of rebates. S06 checks critical dates and limits. S07 posts free-text documents without stock. C06 preserves the issued PDF and D01 tracks address-specific pickups. W09 qualifies duty conversion and hamper assembly. F08 reconciles rebates, contribution and month-end. Only the declared options enable additional worksheets, specialist programmes, capture services, POS, VAT approvals or private history adapters.

For **deposit/returnable items**, distinguish a physical container item, a refundable commercial charge and an ordinary monetary advance. Do not infer GL accounts or stock value solely from the word “deposit”. The inspected reference routine assigns a zero cost field on generated deposit return lines; investigate this against item settings rather than zeroing all Atlas return costs. The agreed original-source-cost rule continues to govern ordinary goods.

### 3.5 Common workflow decisions

| Responsibility | Required behaviour | Acceptance |
| --- | --- | --- |
| Sales, procurement and finance | Keep priced agreement releases separate from production. Resolve competing prices, dates, currency, unit conversion, discount stacking, rounding, credit exposure, authorised overrides, split supplier awards, service acceptance and match tolerances. Preserve the accepted revision. | [Commercial rules](WORKED_ACCEPTANCE_CASES.md#q11) and [receipt matching](WORKED_ACCEPTANCE_CASES.md#q04) |
| Banking | M04 includes an informational bank guarantee register with dates, evidence, expiry and controlled release. No automated settlement or specialist instrument lifecycle. | [Guarantee tracking](WORKED_ACCEPTANCE_CASES.md#q01) |
| Warehouse | Receiving, picking, shipping, conversion and billing have separate owners. Require bounded BOM conversion and reversal with full production disabled. | [Warehouse and conversion](WORKED_ACCEPTANCE_CASES.md#q12) |
| Distribution | Keep physical returns, undelivered goods, credit, collection, custody, refund, loss and clearing distinct. A difference with a driver cannot reopen an already settled customer invoice. Preserve per-child status and stable retry identity. | [Route and container reconciliation](WORKED_ACCEPTANCE_CASES.md#q13) |
| Commercial agreements | Resolve version, exclusions, competing tiers, tax, accrual date and prior entitlement. Correct only the difference and preserve the original sale, credit or payable and later recovery links. | [Rebate correction](WORKED_ACCEPTANCE_CASES.md#q14) |
| Inquiry | Provide a read-only, permission-filtered view from every posted document, with separate totals for its own effects and related history. | [Navigation](WORKED_ACCEPTANCE_CASES.md#q02) and [partial sale](WORKED_ACCEPTANCE_CASES.md#q03) |

<a id="trading-scope"></a>

### 3.6 Mandatory sales and purchasing scope

Apply [sections 5–19](CORE_SALES_AND_PURCHASING.md#sp-section-5) to F04–F08, J01–J05 and their finance, warehouse, distribution, commercial and paired-company dependencies. Retain all core behaviours across roles, imports, generated actions and direct commands. The [145 outcomes](trading/TRADING_COVERAGE.csv) refine the retained scope without requiring one new screen per row.

| Responsibility | Required controls |
| --- | --- |
| Customer terms and commitments | One effective site and party context. Reproducible CRM and opportunity history. Only issued quotations may receive a customer decision. Keep unaccepted, accepted, converted and superseded shares distinct. Preserve explicit zero, agreement ceiling, eligible discounts and an auditable promise date. |
| Selling and fulfilment | Recheck local and applicable group exposure without duplicate commitments. Consume one-use releases only with the approved action. Keep direct, staged, early and cash sales separate. Preserve Insight Transport Process and Routes, returnables, service, recurring and item-free billing, rebate corrections and corrections to issued copies. |
| Sourcing and procurement | Trace request, invitation, superseded offers, unit and currency normalisation, total delivered cost, approved split, supplier acknowledgment and purchase amendments. Retain qualified direct purchasing with a reason and spend authority. Preserve the original promise for scorecards. |
| Acceptance and payment | Distinguish goods acceptance, inspection, title, certified service, accounting and payment eligibility. Verify source-level amounts, original interim relief, charges, cumulative thresholds and duplicate identity before posting. Keep corrections, dispute resolution, beneficiary checks, cash and bank matching separate. |
| Accountability | Show gross signed operations, booked sales, purchase spend, unbilled and disputed shares, original and revised cost, contribution, commission, credit, issued copies and accountable next actions. Preserve historical views, approval scopes, ledgers and reversals. |

Country implementations outside F27 and unrelated specialist paths remain deferred. Record supported variants at T04. An optional module, custom application, pilot workaround or imported journal cannot stand in for a missing core operation.

<a id="production-scope"></a>

### Standard factory and planning scope

Apply [the manufacturing contract](CORE_MANUFACTURING_AND_PLANNING.md) to BP10, F16–18 and J08. Qualify a factory, a distributor and a fresh book. Include both make-to-stock and make-to-order, alternate resources and materials, bought, transferred and subcontracted supply, semi-finished stock, co-products, by-products, quarantined lots, rework, scrap and actual and standard settlement in separate books. Ordinary recipe and batch operations are required. Advanced optimisation, specialist process costing, lean systems and machine automation remain separate.

Prove that configuration changes affect future eligible work only. Resolve all live obligations before disabling production, retain historic enquiry and preserve W09 without planning. Stock, reservations, inspection, fiscal locks, rights and traceability remain enforceable in every channel.

<a id="asset-scope"></a>

### Standard fixed asset scope

Apply [the fixed asset contract](CORE_FIXED_ASSETS.md) and [60 acceptance checks](assets/ASSET_ACCEPTANCE.csv) to BP10, F19, J15, G13, A24, O02, REP22 and FC32. Include ordered and direct purchases, staged receipts, credits, contributed stock, internal construction, component replacement and qualifying improvements. Require depreciation, estimates, corrections, impairment and recovery, revaluation, held-for-sale controls, split, partial disposal, scrap, retirement, proceeds, tax, settlement and reversal. Include physical verification and service history. Demonstrate policy variants in isolated examples. A company need not apply mutually exclusive treatments to the same asset.

Qualify an owner, a different book configuration, a new book and inactive operation. Restrict changes to effective versions. Block unsafe deactivation while obligations remain. Preserve original IDs, evidence, drill-through and controlled correction rights after deactivation. Keep site rules, book purposes, calendars, thresholds, useful lives, tax treatments, accounts and numbering configurable. Record limits for specialist or local treatments without narrowing the core tests.

<a id="project-scope"></a>

### Standard project scope

Apply [project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md) to BP10, F12, F20, F23, J16, G12, G15, A25, A30, A31, FC32, O01, O09, REP23 and REP24. Require four profiles. Time and materials must support priced, free and non-billable time, expenses, services and materials. Fixed fees must support accepted deliverables and partial milestone billing. Internal and warranty assignments retain cost without a customer invoice. Capital work transfers eligible shares to the asset register on readiness.

Require a simple point-in-time contract and an independently justified over-time contract, a change in estimate, unbilled and deferred balances, contract fulfilment costs, capped retention and release, loss review, and allocation between project, inventory, factory WIP and capital work. Qualify a controlled supplier hold separately. Keep policy, activation, account roles, fiscal calendars, currencies, tax, names and rates configurable. Specialist certification and complex public contracts remain separate. Do not waive these standard outcomes by classifying all project accounting as deferred.

Demonstrate two company profiles, a new book and an inactive company. Guard deactivation while claims, unapproved work, automatic jobs or financial balances need resolution. Preserve historical enquiry. The company can trade, manufacture, service equipment and construct a fixed asset without enabling general project management.

<a id="retail-scope"></a>

### Required standard POS and retail profile

For BP09, F21 and J17 require the [22-section retail contract](CORE_POS_AND_RETAIL.md#gates) in Team M3. Exercise multi-store setup and safe retirement, cashier and supervisor assignment, merchandise and barcode units, labels, dated prices and promotions, held baskets, assisted sale, collections, split payment and declared change. Prove controlled offline issuance, stock protection and replenishment, output and copy recovery, linked returns, exchanges, liability balances, coupons, points, commissions, blind count, deposits, cash-up, management statements, chargebacks and payout. Trace every import and correction through the same operations. Standard coverage includes declared supported equipment and payment modes. Qualify specialist devices, additional providers, hospitality, advanced offers, external channels and country certification before making those claims.

Use two unrelated configurations, an empty book, multiple outlets and a linked three-company case. Prove ordinary sales, credits, finance and stock remain independent in a company with retail inactive. Retain history and control pending obligations during suspension. Keep company data and source mappings outside the common implementation. Earlier selection wording applies to deployment or specialist variants only.

<a id="service-scope"></a>

### Service from receipt through release · F22

Use the [binding workflow and data rules](CORE_SERVICE.md) with [Flutter edition 1.20](USER_FUNCTIONAL_SPECIFICATION.md#service-workflows). Require ordinary support, field and depot repair, warranty and service agreements, internal plant and preventive work in M3. The same product must support a company that only needs the desk. In that profile S02 keeps intake, correspondence, ownership, deadlines, escalation, resolution and reopening. Suppress new disabled jobs, generation and dispatch messages on every interface. Protect authorised history and resolve open obligations before switch-off.

- F04 and F22 share a case and a dated conversation. Preserve first receipt, human response, arrival, restoration and resolution independently. Merge, pause, reopen and escalation retain prior episodes and promises. Publish reviewed knowledge and only the permitted customer's evidence.
- Keep installed equipment, serial inventory and financial assets separate. Establish dated ownership, site, custody, component history and coverage per charge. A job may need several visits, crews or a depot. Internal breakdowns require no customer. Plans, quotes and reservations cannot become chargeable actuals by default.
- Prove mixed cover, partial billing, external repair, no-access, refusal, replacement and recovery. Coordinate capacities, holds, inspections, calibration and independent return to use with production. Retain the original contracts for CR38/41, FA26/33, PJ21/24 and all [linked procedures](service/SERVICE_ACCEPTANCE.csv).

<a id="crm-scope"></a>

### CRM and customer follow-up · F04

The [complete CRM contract](CORE_CRM.md) applies to native Team without a private extension or paid connector. Qualification, local customer activation, quotation acceptance, a binding win, invoicing and settlement are different facts. A qualified enquiry can yield several opportunities. A prospect can receive a controlled proposal without credit approval. Preserve one need across alternative bids, partial acceptance, project award and later releases.

- Track the original receipt, identity evidence, local relationships, assigned queue, deadlines, commitments, appointments, contact authority, stage and loss episodes. Keep rights scoped to the current company, actor and purpose.
- Require communication history, campaigns, preferences, customer overview, simple cases, dated contracts and renewals, sales targets, forecasts and conversion reporting. [Standard service execution](#service-scope) is mandatory in the product. Basic complaint resolution must work when a company disables dispatch.
- Reconcile the [24 CRM outcomes and 35 adjoining selling observations](crm/CRM_COVERAGE.csv) to SP01–60. Exercise controlled messaging in M3. The live provider checks in M4 cannot substitute for implemented dispatch, suppression and recovery controls.

<a id="hr-scope"></a>

### HR and payroll · F27

Follow the [binding workflow and qualification matrix](CORE_HR_AND_PAYROLL.md) and [J18 in Flutter](USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows). Keep people, authorised users, dated legal employments and assignments distinct. Give each employer an inactive, provider or native mode with exclusive ownership for the declared population and period. Support a safe parallel run, clean book, opening and full history. A country package qualifies an explicit year, sector, population, payment profile and reporting route. Require the complete 2027 Malta matrix, including statutory and exception paths. Resolve labour, tax and social coverage separately for EU work and stop ambiguous cases.

Pay approved hours once across orders, projects, routes and stores. Reconcile PJ16–17, MP41, commissions and stock adjustments to their source shares. Preserve prior rights, employer debts and pay transparency evidence through transfer, termination, correction, migration and restoration. Employee loan recovery belongs to payroll. A separate lending business remains outside this requirement.

<a id="rest-mcp-scope"></a>

### Required integration capabilities

Under F24 a developer discovers standard and namespaced custom records, their permitted fields, children, links, restrictions and valid actions. An authorised client can query these records, maintain eligible drafts and request named business actions. A second user can use a read-only Model Context Protocol (MCP) client to find and trace the same permitted data. No model or external AI subscription is required. Denied data must also remain hidden in metadata, filter options, related records and error messages.

Administration uses SCR-A01, A02, A05 and A07 to enrol, preview, scope, rotate, pause, revoke and audit integrations. Require the [domain inventory and application contract](REST_AND_MCP.md), including standard business records and independently installed custom applications. Connections start off. Company activation and external provider selection are separate decisions from acceptance of the Team product.

## 4. Required end-to-end business journeys

| Journey | User steps and expected result | Controls and exceptions |
| --- | --- | --- |
| J01 Direct sale | Select customer/items → invoice or cash sale → optional receive payment → print/send. | Stock issue, revenue/tax, receivable and payment are separate linked effects inside the permitted combined action. Non-stock items create no fictitious stock. |
| J02 Order to cash | Enquiry → qualify → prepare and issue offer → accept eligible shares → confirm order or binding award → reserve and pick → one or more deliveries → partial or consolidated invoices → collect, reconcile and follow up. Permit a direct authorised order. | Keep lead, deal, option and source links. Bind only committed scope once. Repeated items retain line IDs. Allocate invoices to deliveries and reconcile unbilled delivery, returns, commitments, cases and cash at cutoff. [Q11 and CRM](WORKED_ACCEPTANCE_CASES.md#crm-run). |
| J03 Buy to pay | Request/RFQ/order → receive accepted/rejected quantities → match supplier invoice → pay. | Partial receipts/invoices, price differences, goods before/after bill, non-stock accruals and returns are explicit. Receipt accrual clears only for billed portions. |
| J04 Customer exchange | One order includes new positive lines and negative return lines → deliver/receive in any permitted sequence → invoice/credit → settle/refund. | Never net quantities to decide warehouse work or cost; a zero-net order still has gross operations. Expected returns are not available goods. |
| J05 Supplier return | Select eligible goods/source → dispatch return → receive supplier credit → allocate/refund. | Goods, credit and cash have independent limits. Restocking fees and carrying-value/credit differences post to declared accounts. |
| J06 Stock count | Select scope and count cutoff → enter observed quantities → review explained differences → post. | Freeze or reconcile intervening movements; value differences under the active method; do not replace the cost of all unaffected stock. SW22–23 require a signed roster, blind observations, independent recount, exact sequence and a separate zero-difference outcome. |
| J07 Cost review | Record late supplier cost → select eligible receipts → preview allocation → post immediately or in a cost-closing run. | Costs already allocated are excluded across run IDs; zero-on-hand costs can reach COGS; original transactions remain visible. SW37–41 require remaining charge identity across runs, source shares, reversal order and the three report bases. |
| J08 Manufacture | Approve demand → time-phase and schedule supply → firm, release and reserve → stage, consume, work and inspect → declare partials → settle, sell and reconcile. | [Connected order](WORKED_ACCEPTANCE_CASES.md#production-run), external service, interruptions, correction, work-in-progress and two period ends must reconcile to original effects. |
| J09 Accountant period review | Review bank/AR/AP/tax/stock exceptions → reconcile → post authorised adjustments → issue reports → lock period. | Stock cost close, fiscal-period lock and year-end transfer are distinct actions. Reports state effective and recorded cutoffs. [FC31](WORKED_ACCEPTANCE_CASES.md#finance-month) and the separate FX, locked-period, year-end and group cases must pass for M3. |
| J10 Solo accountant handover | Choose period → review missing documents → generate sales, purchases/expenses, payments, outstanding and applicable stock/tax reports with attachments. | Plain-language guidance; complete dated coverage including credits/returns; export works offline and excludes unrelated private data. |
| J11 Take on existing business | Choose opening or history scope → map → preview exceptions → import resumably → reconcile → approve handover. | Preserve source lineage and pending receipts/credits/refunds; no historical external emails, collections or dispatches are sent during import. |
| J12 Transport Process and Routes | Plan → allocate stops and lines → release → pick → verify loading → generate documents → dispatch → capture → declare return → reconcile Route Feedback → close. | Keep direct sales independent. Each child posts once. Cash custody and bank clearance stay separate. No closure with blocking discrepancies or unknown results. [Q13](WORKED_ACCEPTANCE_CASES.md#q13) SW14–18 and SW52 require verified load, a single issue owner and separate return, document, money and sync reconciliation before supervisor closure. |
| J13 Customer Rebates | Validate CRA terms → calculate claims → review full period → approve and accrue → match eligible existing credits or settle remaining shares → allocate, pay and reconcile. | Preserve source, legacy ownership, version and corrections. Resume failed groups once and separate payment from balance disposal. No goods return follows. [Q14](WORKED_ACCEPTANCE_CASES.md#q14) |
| J14 Multi-company operations | Select companies and books → share approved masters → compare availability → pair sales and purchase orders → dispatch and receive → invoice and match → reconcile and consolidate. | Keep every financial leg balanced and recoverable. Resolve partial failures and eliminate internal results in REP29. [Worked proof](MULTI_COMPANY.md#examples) |
| J15 Fixed asset lifecycle | Approve purchase → match or construct → commission components → tag and assign → run charges → verify and replace → sell or retire → close. | Trace shares, supplier and customer balances, physical custody, each book, exact voucher allocations and group effects both ways. Prove import, restore and interrupted retries. |
| J16 Project to close | Estimate and award → approve work, budget and resources → capture and accept time, service and stock → assign costs → reserve and invoice partially → review performance → settle and close. | Trace every source, rate, revision, allocation, invoice right, voucher, credit and receipt. Resolve interrupted drafts and preserve rights through import, upgrade, period close and authorised corrections. |
| J17 Store to bank | Assign register and float → scan, price, hold and resume → split tender → issue, synchronise and count → authorise variance and close → reconcile payout → return next day. | Resolve competing claims, device loss, uncertain payment and late costs. Trace source and balances in REP26 and the books after recovery. |
| J18 Employment to statutory close | Approve headcount → hire → set terms → approve time, leave and claims → calculate → independently approve and post → issue → settle → file and reconcile → amend or exit. | Reconcile source, payee, GL, cost, bank and filing by employer. Check H01–H08, REP30–32 and [the March run](WORKED_ACCEPTANCE_CASES.md#hr-run). Prove provider handover and replay without duplicate effects. |
| J19 Request or trigger to service close | Receive a complaint, breakdown or due cycle → identify equipment → decide cover and authority → reserve people and parts → complete one or more visits → inspect, release, settle and follow up. | Prove the desk without dispatch, mixed field repair, depot exchange and internal plant work. Recover a lost reply, replay offline evidence and reopen without a duplicate. See [worked cases](WORKED_ACCEPTANCE_CASES.md#service-run). |

<a id="5-ax-compatible-gl-output-contract"></a>

## 5. Configurable accounting and posting policy

<a id="51-meaning-of-compatibility"></a>

### 5.1 Required accounting outcomes

For each event and cutoff verify the independently approved recognition policy. For imported history verify the recorded outcome and its explicit mapping. Compare all of the following.

- Legal entity, book/posting layer, accounting date and source event.
- Main account and the full financial-dimension combination, including control/offset accounts.
- Debit and credit amounts separately; transaction, accounting and reporting currencies, rate/date and rounding basis.
- Posting type, tax code/basis/amount, party/subledger effects, asset/project/inventory references and settlement effects.
- Interim recognition, relief/reversal, final recognition, subsequent adjustment and period-end treatment.
- Source-to-voucher grouping and distribution according to a captured summarisation policy, with lossless allocations to source lines.

Historical imports preserve actual source voucher IDs/numbers, line facts and dates. New Atlas postings use Atlas identities but must preserve a deterministic comparison mapping. A new GUID is not an accounting difference; netting away a required interim account or reversal is. Different permitted GL summarisation needs a documented lossless bridge; unrestricted net-total comparison is not sufficient.

Keep the commercial event, movement purpose and accounting role independent. One event can create several roles. Map external classifications at the adapter and preserve their original values as opaque evidence. Unknown classifications and numeric zero require context. Neither implies a decision to omit a posting.

### 5.2 Versioned posting profile

**GL-POL-01:** Resolve a source event using a versioned profile containing company/book, effective dates, source/event type, item/customer/vendor/asset/project groups or specific records, tax, financial dimensions, inventory model, physical/financial posting options, rounding, recognition and summarisation. Preserve the resolved configuration snapshot with the posting.

**GL-POL-02.** Resolve approved exceptions, group rules and permitted fallbacks in the declared priority order. Return the winning rule and reasons for rejection of alternatives. Reject missing or ambiguous required accounts before committing. Never substitute suspense automatically.

**GL-POL-03:** Every registered source/event declares whether it produces quantity, value, subledger, tax, GL, commitment or non-posting effects. “No GL” must be an explicit supported outcome, not the default for an unrecognised event.

**GL-POL-04:** Separate receipt/delivery accounting from invoice recognition and later cost settlement. Clear original interim amounts for allocated quantities, including final rounding residuals. Same-day combined actions may be convenient, but must not erase required posting stages or source evidence.

**GL-POL-05:** Document cancellations, returns, credit notes, settlement undo and cost-run reversal have different meanings. Each has a dedicated rule and dependent-effect checks. Do not blanket-delete GL rows or assume every reversal uses today's account mapping or tax rate.

**GL-POL-06:** Different costing methods and model settings have explicit price-difference and settlement rules. The example of allocating a late cost between inventory and sold goods is not imposed on moving average, standard cost or every regional model.

**Qualification record.** For each company, book, effective period, event, stage and mode, freeze the inputs, profile version, resolution order, selected rule, dimensions, costing basis, tax, rates and independent expectations. Apply [Q07](WORKED_ACCEPTANCE_CASES.md#q07) and the [business profile](INITIAL_COMMON_POSTING_PROFILE.md). Preserve signed amounts, sides and correction flags in each currency. Verify grouped postings by source and side. Separate standard-cost changes from rounding.

### 5.3 Source-family posting catalogue

Use the following economic families and configurable account roles. Authorised Finance reviewers approve the accounts, rules and dimensions for each enabled profile. Deferred families are boundaries for future work.

| ID / scope | Sources/events | Required accounting behaviour and controls |
| --- | --- | --- |
| G01 — Included | General, transfer, recurring, allocation and correction journals | Balanced account/offset distributions with dimensions, currency, layer, source, approval and reversal. Allocation rules retain basis and source/target provenance. |
| G02 — Included | Sales delivery, invoice, free-text invoice, credit and return | Delivery's configured interim inventory/COGS and optional accrued revenue/tax; invoice relieves applicable interim entries and recognises revenue, tax and AR. Return stock value is independent of credit price. A free-text sale debits AR and credits line income and tax. Its credit reverses those directions without stock. |
| G03 — Included | Purchase receipt, invoice, service/asset bill, credit and return | Configured receipt inventory/accrual and purchase-expenditure/offset treatment; invoice clears matched accrual, records AP/tax and price/charge effects. Handle service accrual and fixed-asset paths separately. |
| G04 — Common charges; optional interest/fees | Customer/vendor charges, interest, collection fees and reimbursements | Appropriate party balances, income/expense, tax and control accounts; due dates and settlements retained. Free-text sources do not acquire stock effects. |
| G05 — Included; specialist instruments deferred | Payments, receipts, bank, cash, deposits, fees, cheques, bills of exchange and promissory notes | Cash/bank/clearing against party or approved GL accounts; instrument lifecycle and fees/discounts remain linked. Matching an imported statement does not itself duplicate money movement. |
| G06 — Included | Settlement, un-settlement, cash discounts, write-offs, over/underpayment and penny differences | Dated allocations and any applicable discount/FX/tax/write-off entries; separate allocation from payment posting. Undo checks dependent transactions and period restrictions. |
| G07 — Common FX; conversion programmes deferred | Unrealised/realised FX, currency conversion and reporting conversion | Currency/rate/date provenance, gain/loss and reversal basis; handle ledger and party revaluation distinctly. Reporting-currency effects are not stock quantity. |
| G08 — Generic tax only | Tax recognition, withholding, settlement, adjustments and rounding | Preserve code, basis, recoverability, tax point, tax/offset accounts, withholding liability and payment/settlement. Country-specific rules remain explicit. |
| G09 — Included | Stock movement/adjustment, count, transfer/transit/scrap, quarantine and ownership changes | Quantity/value effects by scope and policy; gains/losses versus transfers are distinct. Same-account transfer need not invent P&L. Preserve applicable interunit or transit accounting. |
| G10 — Included; qualified methods only | Cost invoice variance, landed charges, cost close/recalculation, revaluation, write-down and reversal | Dated value-only entries, cost lineage and GL links. Support standard-cost variances, moving-average price differences and other qualified models; no duplicate cost allocation. |
| G11 — Required manufacturing | Material use, time, burden, intermediate and finished output, external work, by-products, scrap, WIP and settlement | Apply [27 value and custody decisions](production/PRODUCTION_POSTING.csv) using native company rules. Staging alone is not consumption. A correction restores original shares. |
| G12 — Included project accounting | Operational hours, cost distributions, service accruals, WIP and transfers, contract costs, earned and deferred revenue, fees, deposits, certification, retention, reversals and elimination | Apply [PV01–32](projects/PROJECT_POSTING.csv). Assign a source exactly once. Never infer earnings from a draft, progress entry, invoice or cash alone. Preserve the approved performance basis, remaining rights and separate book effects. |
| G13 — Included fixed assets | Direct or staged purchase, construction, commissioning, subsequent costs, charge, correction, valuation, transfer and retirement | Apply [AV01–28](assets/ASSET_POSTING.csv). One owner for each cost or settlement. Clear accruals and construction by share. Separate accumulated balances, reserve, tax, proceeds, gain or loss, group eliminations and non-posting books. |
| G14 — Core close and consolidation | Separate fiscal closes, opening transfer, retained earnings, translation and group differences | Preserve local periods and layers. Group journals eliminate internal balances, turnover and unrealised margin. Version, approve and reverse in the group layer only. |
| G15 — Required project budgets | Baseline, transfers, requests, orders, accepted shares, accrual relief, actuals, cancellation and year carry | Keep a distinct commitment ledger and release proportionally as actuals replace commitments. Qualify other activated budget treatments separately. Public-sector reservations remain deferred. |
| G16 — Core intercompany trading | Linked sales, purchases, goods, invoices, credits, AR/AP, interunit balances and matching | Keep each entity balanced. Map reciprocal accounts, tax, FX and dimensions and reconcile each source share under the same pair ID. Centralised cross-company cash settlement remains deferred. |
| G17 — Required retail | POS receipts, returns, tender, statements, loyalty, commission, underpayment and settlement | Apply [RV01–32](retail/RETAIL_POSTING.csv). Separate retained cash, change, card clearing, fees, deposits and liabilities. Link original cost and reversals. X, Z and statement aggregation never repost a sale or payment. |
| G18 — Customer Rebates | Accrue or correct earned value, adopt a qualifying issued credit, create a customer credit or transfer to AP and pay | Resolve expense, accrual, forfeiture, tax, beneficiary and offset from the frozen profile. Trace each amount through source, statement, run, voucher, allocation and reversal. Adoption adds no voucher. Consumption cannot cross both routes. |
| G19 — Included in M3 | Native and imported payroll, benefits, employee expenses and advances, employer burdens, statutory obligations, settlement and signed differences | Use [HV01–32](hr/HR_POSTING.csv). Preserve source ownership, approvals, control totals and private employee, statutory and third-party ledgers. Clear estimates once. Publish safe balanced vouchers. Keep accrual, cash and filing independent. Forbid supplier settlement of employee debt. |
| G20 — Deferred | Regional transactions outside mandatory G19 | Explicit country/configuration handlers and fixtures for the relevant enum variants. Do not reinterpret them as generic journals without preserved semantics and evidence. |
| G21 — Mandatory M3 | [Service decisions and corrections](service/SERVICE_EFFECTS.csv) | SE01–24 reuse each responsible subledger. Prove zero effect for plans and holds, distinct physical issue and charge, cost revaluation, tax, recovery, expense versus improvement, reversal and source-to-voucher navigation. |
| G21 — Reference/history | Summarised/system/legacy categories and non-posting origins | Preserve imported categorisation; expand or bridge underlying origins where available. Unknown origin/type blocks new posting until mapped; absence of a literal code reference does not prove a type is unused. |
| G22 — Priority reusable flows; specialist programmes assessed separately | Customer extensions, deposit/loan concessions, route reconciliation and custom reversals | Register the real business origin above the journal helper; reuse qualified financial commands and retain extension inputs, references and reporting dimensions. |

For **included or activated optional** families, fixtures cover positive/negative, partial, return, reversal, generic tax, FX, rounding, cutoffs and applicable account/dimension differences. Deferred categories require no implementation or release fixtures now. Cost close, production and fixed assets require their own evidence; a generic sales/purchase fixture cannot qualify them.

### 5.4 Illustrative journal patterns

These simple design fixtures omit tax and foreign currency. Qualify those effects separately for each applicable profile.

| Event | Debit | Credit | Explanation |
| --- | --- | --- | --- |
| Receive purchased stock at provisional value 200 | Receipt inventory 200 | Receipt accrual 200 | Applies when receipt accounting is enabled. |
| Invoice the same goods at 200 | Receipt accrual 200 | Supplier payable 200 | May also require source-specific purchase-expenditure and reclassification entries; not a universal four-line template. No second stock receipt. |
| Deliver stock costing 100 | Interim issue/COGS 100 | Inventory 100 | Accounts and timing follow the selected delivery profile. |
| Invoice a delivered sale for 200 | Customer receivable 200 | Sales 200 | Relieve/reclassify any provisional revenue/COGS entries as the profile requires. No second stock issue. |
| Receive customer payment 200 | Bank/clearing 200 | Customer receivable 200 | Settlement links the payment to the invoice; it is not another receipt of money. |
| Receive returned goods costing 16 | Inventory 16 | Applicable issue/COGS reversal 16 | Credit may be 40 and occur on another date. |
| Issue customer credit 40 | Sales return/allowance 40 | Customer receivable/credit balance 40 | A later refund is a separate Dr customer / Cr bank event. |
| Price-only customer credit 10 | Sales allowance 10 | Customer balance 10 | No goods movement; no inventory cost change solely because a sales price changed. |
| Stock shortage: 2 at cost 10 | Stock shortage expense 20 | Inventory 20 | Quantity −2; unaffected cost layers retained. |

## 6. Internal stock transaction specification

<a id="stock-authority"></a>

### Required stock commands and invariants

[The logical records](CORE_STOCK_AND_WAREHOUSE.md#sw-section-13) and [command matrix](stock/STOCK_COMMANDS.md) apply to Flutter, integrations, active imports and extension calls. Reuse the Team Rust transaction boundary and PostgreSQL safeguards. A local projection, pending scan or extension must never grant a stock right or post a journal independently.

| Protected state | Required invariant at commit | Evidence |
| --- | --- | --- |
| Supply, demand and custody | Freeze exact entered unit, factor, base quantity, company, economic owner, physical custodian, location, status, trace and line revision. Lock eligible claims and allocations. A share changes state once. Keep stock available to plan, free to pick and dated available-to-promise separate. | SW01–14, SW44, SW52 |
| Warehouse work | Movement within a location hierarchy conserves units and value unless there is a separate authorised economic event. Preserve holds, capacity, original age, single live serial and transformation history. Release a picked claim only after physical undo. | SW05–12, SW19–26, SW51 |
| Issue, billing and return | Use stable portions, explicit posting owner and cumulative limits. Separate gross fulfilment, return rights, credit, money, custody and cost. Reject ambiguous source selection, alternate-key races, invalid pack conversion or unsupported purpose. | SW13–18, SW27–30, SW32–33 |
| Stock and GL | Store signed amount independently of signed quantity. On valuation-only events keep quantity zero and movement rate null. Reconcile one physical fact across books, with per-book cost, exact allocation, policy, account, currency and GL-line shares. Preserve original, as-issued and latest attribution. | SW31–41, SW50–51 |
| Idempotency and recovery | Validate membership, policy, periods, approvals and all affected versions under lock. Bind command ID to scoped intent. Store outcome, events, projection sequence, audit and outbox atomically. Rebuild and compare at the same checkpoint. | SW08, SW11, SW38–39, SW42–45, SW49, SW52 |

Reject a partial command before committing its first leg. In a multi-stop or partner workflow retain separately committed children, expose an incomplete parent and resume only missing work. Validate different operation IDs competing for the last entitlement. Apply [XF06](EXTENSION_FRAMEWORK.md#acceptance) without permitting a package to disable native checks. Rehearse schema, sync and decimal conversion on an isolated copy before activation. Preserve the existing offline till exception, while ordinary warehouse capture stays pending.

Use [the 115 retained outcomes](stock/STOCK_COVERAGE.csv) to refine F13–F15 and connected purchasing, sales, finance and dispatch workflows. Preserve standard quarantine, FEFO where applicable, recall, replenishment, direct and routed selling, interunit stock, signed corrections, W09 conversion and standard-cost returnables independently of advanced quality, full manufacturing or optional interfaces.

### 6.1 Identities and relationships

Persist logical responsibilities for **origin, stage/quantity event, value entry, fulfilment allocation, invoice allocation, cost allocation, reservation and related operation**. Reuse existing tables where suitable. Design persistence around these responsibilities.

One source line can generate multiple dated portions by warehouse, batch/serial or invoice. An invoice can cover portions of several receipts/deliveries. Repeated lines for the same SKU must never be merged to determine fulfilment, return rights or cost. Maintain entered UOM/quantity and stock UOM/quantity with the exact posted conversion.

Every quantity/value fact records tenant/company, item, source document/line, origin identity, tracking dimensions, valuation scope, effective date/time, recorded time, actor, policy version, operation/posting batch and correction links. Preserve source dates separately: order expectation, goods date, value/accounting date, document date and available source-recorded timestamp. Unknown historical timestamps remain unknown; import time is not substituted for them.

### 6.2 Stage effects and progress

| Stage | Quantity/availability | Cost/GL rule |
| --- | --- | --- |
| Quote/order | Demand or expected supply; no on-hand movement | Normally no actual GL; explicit commitment policies are separate. |
| Reservation | Allocates eligible availability; no change in on-hand | No inventory value merely from reservation. |
| Ordinary warehouse pick/register | Changes operational state or location/availability according to the workflow | No artificial value row solely to show progress. If ownership/valuation really changes, model that distinct event. |
| Receipt/delivery/return | Signed actual quantity once | Applicable provisional/value and accounting effects; disposition determines usable availability. |
| Invoice or credit | Allocates billed/credited quantities and values | No repeated movement for already received/delivered goods. Purchase price/charge differences may create value adjustments. |
| Payment/credit allocation | No stock quantity | Party settlement; no allocation of inventory cost. |
| Cost adjustment/close | Quantity zero | Dated value and accounting effects with original-movement and cost-source links. |

Display gross requested, reserved, picked, delivered, returned, invoiced, credited, paid and outstanding measures as appropriate. Do not force them into one mutually exclusive header status. Invoiced is not synonymous with paid or finally costed.

### 6.3 Returns and mixed orders

- A `+10` sales-order line can produce a `−10` stock issue; a `−2` return line can produce a `+2` receipt. Preserve both even if the SKU matches. Zero-net orders still require separate operations.
- Return eligibility is based on actual original movements net of prior effective returns/reversals. Credit eligibility is based on original invoice quantity/value, discounts, taxes and prior credits. Price-only allowances do not consume physical-return rights.
- Goods-first, credit-first and combined flows are supported. Pre-invoice returns adjust remaining billing obligations or use an explicitly linked gross-bill-and-credit policy. No credit against a nonexistent invoice is invented.
- Customer-return cost follows the original issue and applicable subsequent cost lineage under the qualified source-linked policy. It is not the customer's selling price. Unreferenced returns require an explicit permitted valuation/tax basis and visible provenance.
- Supplier returns remove eligible goods from their current location; supplier credit and carrying value can differ. Restocking fees, nonrecoverable freight and variances are explained through accounts.
- Returned inspection/damaged stock does not become available for normal sales. Disposal or write-down is separately recorded. A credit for goods retained by the customer cannot create warehouse stock.
- For a paid invoice, a credit creates an available balance; allocating it or refunding money is another recorded action. The same applies to pre-invoice advances.
- A mixed order may produce a legally supported mixed signed invoice or linked invoice/credit-note documents. There is one owner of each receivable/credit effect. Do not both net a negative line into a new invoice and separately credit it again.
- Concurrent return/credit/refund requests revalidate cumulative limits under locks. Idempotency alone is insufficient because different requests can have different keys.
- Corrections consider later credits, refunds, replacement deliveries and cost changes. Preserve original events and add permitted reversals/compensations.

**Source selection.** Use company, original line, movement, allocated quantity and valuation component to recover attributable cost. An item/warehouse match, row order or current average cannot resolve a repeated line. Reject ambiguous tracked originals, excess quantities and concurrent reuse. A genuinely unreferenced return or missing imported history requires explicitly authorised policy and visible provenance. See [Q05](WORKED_ACCEPTANCE_CASES.md#q05).

### 6.4 Cost bases and allocation

Retain **cost at receipt/delivery**, **original financial stock cost**, and **individual later adjustments**. Zero cost is valid; absence of a financial stage is a different state. Financial recognition replaces the provisional basis for its allocated quantity rather than adding both values.

For example, receive 100 at provisional 10 and invoice 40 at 12, with no issues or other costs: current value is `40 × 12 + 60 × 10 = 1,080`, not `1,000 + 480`. If all 100 are invoiced at 12, value is 1,200; a later capitalisable 100 produces 1,300. The original 1,000 remains history.

Persist receipt layers and issue allocations with original receipt age, method, financial dimensions and policy version. Tracking batch/serial need not equal the financial cost pool. Record allocation ordering, rounding residual ownership, backdating, unpriced receipts, negative-stock treatment, production dependencies and return cost propagation per method.

Late costs can affect remaining inventory, sold goods, returned goods, production outputs or supplier returns. Quantities and allocated amounts must reconcile across the complete chain. Do not leave an adjustment stranded just because on-hand is zero. Do not assume the same allocation algorithm for every method.

**Interim relief.** Store the allocated receipt or issue quantity, original interim amount and remaining amount per line. The final allocation consumes the exact rounding residual. Price and charge differences follow the valuation method independently of accrual clearing. For the unissued capitalisation example in [Q04](WORKED_ACCEPTANCE_CASES.md#q04), a €480 bill clears €400 of accrual and adds €80 to value. Never derive the released accrual solely from the bill amount.

### 6.5 Ordinary stock ledger

The default ledger includes movements **and zero-quantity value entries**, including cost-close adjustments and reversals. Orders, ordinary picks, payments and invoice-only events appear in related transaction history when they have no stock quantity/value effect; they do not receive artificial stock rows.

| Column group | Required data |
| --- | --- |
| Scope | Company, item, stock UOM, warehouse, enabled dimensions, valuation scope/method, currency/book. |
| Identity | Ledger/value-entry ID, entry type, origin, source document/line, original movement and signed order-line identity. |
| Timing | Posting/effective date, recorded timestamp, source dates, deterministic sequence and atomic batch. |
| Effect | Signed quantity change, signed inventory-value change, scoped running quantity/value, provisional indicator where applicable. |
| Cost history | Original movement amount, prior adjustments, selected adjustment, before/after values and labelled attributed movement cost. |
| Attribution | Receipt/issue/cost allocations, cost-source invoice/charge line, reason, closing run and policy version. |
| GL | Voucher, exact GL entry IDs and amount allocations where several value entries share a GL line. |
| Audit | Actor, state, reversal/correction links, comparison/report snapshot basis. |

A zero-quantity adjustment has **no movement unit cost**; show blank/not applicable. Its amount divided by zero is not a rate. An adjusted unit cost belongs to the affected nonzero movement's cost analysis. Never sum incompatible UOMs/currencies into a single unit cost.

Movement-only filtering is permitted but clearly labels excluded value adjustments and limited totals. Permission-based cost hiding does not disable internal capture or change calculations.

## 7. Cost closing and before/after reporting

Closing allocates only remaining eligible cost differences. Supplier invoices, landed-cost processing and earlier closes may already have allocated part or all of a charge. Record consumed allocation identity across runs; a new run ID cannot make the same charge eligible again. A no-change close produces no artificial value or GL entries. Manual monthly closing is not compulsory for ordinary users.

### 7.1 Agreed numeric fixture

Assume EUR, no VAT, an open period and the attachment's pending-allocation policy. Receive 20 units at 10. A mixed order sells ten of these units and receives two returned units from an **older** sale costing 8 each. Sale and credit price are 20 per unit; net revenue is 160. The older invoice and new net balance have been paid/matched. A later freight bill of 40 relates only to the 20-unit receipt and has already posted **Dr Freight awaiting allocation 40 / Cr Supplier payable 40**.

| Entry | Event | Quantity | Stock-value change | Link |
| --- | --- | ---: | ---: | --- |
| SL-001 | Purchase receipt | +20 | +200 | New receipt at 10 |
| SL-002 | Delivery | −10 | −100 | Positive order line, consumes SL-001 |
| SL-003 | Customer return | +2 | +16 | Negative line, older original issue at 8 |
| SL-004 | Closing receipt-cost adjustment | 0 | +40 | SL-001 and freight bill |
| SL-005 | Closing issue-cost adjustment | 0 | −20 | SL-002 and same freight allocation |

SL-004 posts **Dr Inventory 40 / Cr Freight awaiting allocation 40**. SL-005 posts **Dr COGS 20 / Cr Inventory 20**. Both effects, their source allocations and GL links commit together. The supplier bill is not posted again. An intermediate arithmetic value of 156 between the two rows is not a separately committed balance.

| Measure | Before | This close | After |
| --- | ---: | ---: | ---: |
| On-hand quantity | 12 | 0 | 12 |
| Inventory value | 116 | +20 | 136 |
| Net COGS | 84 | +20 | 104 |
| Net sales | 160 | 0 | 160 |
| Gross profit | 76 | −20 | 56 |
| Customer outstanding | 0 | 0 | 0 |

Original movement values remain `+200 / −100 / +16`. Attributed values become `+240 / −120 / +16`. Remaining stock is `10 × 12 + 2 × 8 = 136`. The unrelated older return receives none of the new receipt's freight.

A later **new** charge of 20, with no intervening movements, adds 10 to remaining inventory and 10 to COGS: 146 and 114 respectively. Replaying either already allocated charge—even under another run ID—adds zero.

**Required cross-checks.** Execute [SW38 and SW39](stock/STOCK_ACCEPTANCE.csv) on separate clean, interruption and dependency copies. Inspect quantity, value, charge entitlement and voucher legs at each visible commit, including after restore. A no-change run posts no stock or GL. The distinct [SW50 finance sequence](CORE_STOCK_AND_WAREHOUSE.md#sw-section-20) and [SW52 operational sequence](CORE_STOCK_AND_WAREHOUSE.md#sw-section-19) must independently agree with FC31 and the warehouse positions. Do not combine their opening balances.

### 7.2 Comparison and history

For a selected closing run and consistent scope:

`Original value + Previous effective adjustments = Before`

`Before + This run's adjustment = After`

These are views of canonical entries, not additional postings. The second close starts from the first close's adjusted state. Store a manifest/checkpoint containing input revisions, source costs, allocations, policy, selected scope and posting batches. Revalidate changed inputs before commit. Large runs may have bounded atomic batches but cannot claim reconciled completion while required work remains.

An accounting report cutoff before the close's posting date retains value 116. A latest-attributed-cost analysis may show later costs but must be labelled accordingly. Reproducing a previously issued report also requires recorded-time or report-version information. Authorised backdating can change a current effective-date view; it must not erase what an earlier issued report contained.

Closed-period changes use the permitted current-period adjustment or explicit authorised reopening process. Reverse a close through dated linked entries, checking later consumption, returns and allocations. Restore, import and upgrades preserve all links and checkpoints.

**Close checkpoints.** Freeze eligible source revisions, scope, model, cutoff, period and policy. Consumption uniqueness follows the cost source, allocation and revision across runs. Recalculation changes no lock implicitly. Close advances a lock only under its declared policy after all required batches succeed. A reversal requires an authorised period, source links and either no dependent effects or a separately approved dependency sequence. [Q06](WORKED_ACCEPTANCE_CASES.md#q06) covers interruption, retry, reversal and conflicting balances.

## 8. Reporting specification

Every financial report accepts legal entity, date/period, book/layer, currency and applicable dimensions. It displays the basis, generation time and completeness state. Group conversion, eliminations and intercompany transactions are identified separately. Filtered access cannot leak hidden source documents through drill-down or exports.

| Report family | Required measures and drill-down |
| --- | --- |
| GL/day book/trial balance | Opening, debits, credits and closing; source type/posting type, voucher, dimensions, currencies and direct source/allocation links. |
| Financial statements | P&L, balance sheet, cash flow, formulas/categories, comparative/budget periods, dimensions, finance books and consolidation; reusable templates. |
| AR/AP and statements | Original amount, dated credits/payments/settlements, due dates, ageing, available credits/advances and outstanding **as of** cutoff using only allocations and reversals effective by then. Later settlements remain separate linked history. |
| CRM · REP33–35 | [Nine report definitions](CORE_CRM.md#reports) cover the opportunity pipeline, conversion, response, loss, targets, campaign costs and net attribution. Reconcile authorised drill-downs by effective and recorded cutoffs. |
| Service · REP36–38 | [Service measures](CORE_SERVICE.md#reports) cover clocks, fulfilment, costs, equipment and maintenance. | Reconcile historical and restated cohorts, claim and charge balances, equipment history, stock, REP23, available minutes and overlapping stops to source events. |
| Bank and cash | Book/statement balances, matched/unmatched lines, in-transit receipts/payments, fees, tender/shift differences and settlement explanations. |
| Tax | Tax base, code/rate, recoverability, tax point, original/correction documents, tax/GL reconciliation, settlement and regional exports. |
| Stock ledger and valuation | Movement and zero-quantity value entries; on-hand, provisional/financial values, allowances, original/as-of/latest cost and batch/serial traceability. |
| Stock/GL bridge | Opening value + receipts − issues ± transfers/production ± counts ± cost adjustments − write-downs = closing carrying value, mapped to inventory/interim/transit/allowance accounts. |
| Unfinished stages | Received-not-billed, delivered-not-billed, billed-before-goods, returns-awaiting-credit, credits-awaiting-goods and advances awaiting allocation, by line/date. |
| Contribution and profitability | Gross sales, discounts/rebates, returns, net revenue, original COGS, dated adjustments and contribution; identify legacy cost fields versus Atlas booked cost and latest analysis. |
| Operational and specialist | Sales/purchase analysis, availability/reservations, ageing/expiry, MRP/work-order/WIP/quality/variance, asset registers, project costing, service/SLA and budget/commitment reports. |
| Accountant handover | Period-complete invoices/credits, expenses/bills, payments, outstanding, applicable tax/stock, reconciliation exceptions and document attachments, in human-readable and structured formats. |

No report derives historical outstanding from today's open flag or historic cost from only the latest running balance. Reversed rows remain in history and affect reports according to the reversal's date. Preserve original source profitability as labelled imported evidence where supplied; it cannot substitute for or alter Atlas GL/stock balances.

### 8.1 Report definitions and proof

Each enabled report needs a formula, population, dates, source mappings, filters, exclusions, authority, independent expected totals, export parity and an exception route to the originating lines. Preserve both effective and recorded cutoffs. The [worked report cases](WORKED_ACCEPTANCE_CASES.md#q15) govern historical statements, FX, contribution and inventory reconciliation.

- **REP04 working capital** equals mapped current assets less current liabilities at a common cutoff. Show the account mapping, currency basis, exclusions and drill-down.
- **REP05 projected cash** equals confirmed opening cash plus expected receipts less planned payments by scenario and horizon. Show assumptions separately from past movements. Remove settled commitments exactly once.
- **REP15 contribution** subtracts applicable discounts, returns and earned rebates once from gross sales, then deducts the selected cost basis. Display original, dated, latest attributed and imported evidence separately. A payout does not create another cost.
- **REP11/13/14/17** reconcile goods, interim amounts, remaining allocations and dated adjustments to control accounts. A discrepancy must show its amount, affected scope and source. Never mark an unexplained difference as reconciled.

- **REP29 group statements and reconciliation** shows company results, translated values, combined balances before eliminations, differences, approved adjustments and consolidated results. Include trial balance, financial statements, cash flows, AR/AP detail and summaries, inventory and contribution. Verify the [group control totals](MULTI_COMPANY.md#examples). Company-source vouchers and group-only entries retain separate drill-down and access checks.
- **REP30 workforce and equality** reconciles people, FTE, comparable work, time, leave and protected pay-gap evidence by approved population.
- **REP31 payroll and labour** bridges gross to net, employee and employer obligations, weekly contributions and cost shares to clearing, projects, WIP and GL.
- **REP32 payment and statutory close** links reservations, confirmations, returns, paid balances, declarations and amendments. Apply F27 restrictions before any detail, total or export.

- **REP36 support** preserves receipt cohorts, priority, owner changes, pending, breached, reopened and unanswered cases with independent clock denominators and approved pause intervals.
- **REP37 field work and margin** reconciles visit outcomes, travel, first-time completion, eligible actuals, held and billed amounts, recovery, original and revised costs to REP23 and posted documents. Exclude drafts and voids from posted totals.
- **REP38 maintenance** reports frozen due cycles, misses, deferrals, usage, holds, inspection outcomes, union downtime, availability, repair duration and exposure per failure. Retain open and censored cases separately.
- **REP33 pipeline and forecast** values each selected open need once at dated net price, reporting currency per transaction currency and effective probability. Present accepted awaiting order, booked, lost and deferred separately. Exclude alternatives and missing rates from a complete total. Preserve the published view alongside restatements.
- **REP34 response and conversion** measures the first human response and first valid qualification from original receipt. Freeze cohort and calendar, separate elapsed and working time, count unanswered, historical owners, loss episodes and unique deals separately.
- **REP35 commercial outcomes** reconciles first and repeat sales, inactivity, seller and partner targets, campaign attribution and approved costs. Returns reverse original shares. A zero denominator is unavailable. Reconcile revenue, contribution, commission, rebate and cash on their own bases.

## 9. Technical architecture and ownership

Target architecture preserves Flutter and evolves domain logic into a shared Rust library. The current Dart/local and Rust/server implementations remain in compatibility paths until replacements are qualified. No new framework product, microservice fleet or mandatory standalone kernel repository is required.

```mermaid
flowchart TB
    F["Flutter edition interface"] --> H["Authoritative host"]
    M["Versioned metadata and profiles"] --> H
    H --> K["Typed domain rules"]
    K --> P["Posting plan and allocations"]
    P --> D["Atomic persistence"]
    D --> R["Reports and sync"]
    D --> O["Durable external outbox"]
```

Team host: existing Rust service and PostgreSQL. Solo host: local engine, with staged embedded Rust replacement and local SQLite; no required local web server. The library receives explicit business date, clock context, actor, configuration and source state, and does not depend on network availability or a particular database driver.

The authoritative host owns validation, permissions, concurrency, numbering and commit. Widgets and generic metadata CRUD do not own postings. External adapters receive committed events through an outbox; they cannot partially commit business books.

<a id="desktop-technical"></a>

### 9.1 Desktop rendering, sessions and query ownership

The existing Flutter desktop client owns presentation and editing. Rust and PostgreSQL own official Team commands and authoritative online report results. Require one versioned interface for list, aggregate, source and export requests. Retain the application’s local draft and offline till paths. Changing the UI must never confer local financial authority.

| Boundary | Required behaviour |
| --- | --- |
| Query | Authenticate and derive effective company, book, user and policy scope on the server. Validate permitted projection, typed predicates, dimensions, grouping, sort, period, valuation basis, locale-independent decimals and bounded page size. Use indexed database filtering and stable keyset or equivalent paging with an immutable tie-breaker. Do not fetch the first 200 and then search that subset. |
| Result | Return stable document, line, movement and allocation keys, revision, effective scope, checkpoint, freshness, page continuation and applicable counts and aggregates. Bind continuation to the caller, scope, query and revision. Reauthorise every page and export. Reject a changed scope or expired checkpoint and offer an explicit refresh. Keep results and totals at one consistent snapshot. Cancel obsolete requests and ignore late responses. |
| Rendering | Build visible rows and columns plus a bounded cache using a shared Flutter grid adapter. Separate edit state from recycled cells. Track focus, selection and pending validation by immutable keys. Evaluate native keyboard, clipboard, accessibility, licensing, maintenance and supported platforms before committing to a package. |
| Drafts | Parse clipboard text into a typed staging model. Validate the whole mapping, limits, permissions and revision. Derive new line IDs for inserted rows. Apply valid edits as one undoable draft change. Submit only through existing validated commands and preserve unknown-outcome recovery. No business mutations on navigation, print, restore, focus or paste alone. |
| Linked panes | Route focus and selection through stable company, book, workspace, document revision and line keys. Bind each query to its current selection generation, stock dimensions, date, unit, permission scope and snapshot. Cancel or reject obsolete replies. Pinning freezes the selected identity while access and data freshness still apply. Search, tile, detach and close tabs without duplicating controllers or triggering mutations. On reconnect revalidate availability, credit and pricing before any official order or reservation. |
| Sessions | Use one authenticated principal with multiple independent company and book contexts. Share a coordinator per company store and a lease per fully scoped editor. On detach reuse that scope. Revalidate access and ignore late responses after focus, identity or permission changes. |
| Data protection | Filter restricted data before sync, caching, aggregates, print, clipboard, deep links, accessibility and export. Enforce access on the server and through permitted offline data. Invalidate inaccessible values on restriction. On switching company, isolate the destination and preserve separately authorised work in its own context. Co-ordinate invalidation with history, cursor and pending-draft recovery. Hiding a column is insufficient. |
| View preferences | Version by principal, business, book, screen and schema. Validate stored field keys, clamp restored window bounds and preserve audit and domain data on reset. Never restore sensitive payloads from layout state. Distinguish stale permitted local data from complete online results. |

The [desktop checks](DESKTOP_WORKFLOWS.md) are binding for these interfaces. Preserve the supported client/backend pin and negotiate any new capabilities before using them. A design revision alone makes no protocol change.

<a id="route-contract"></a>

### 9.2 Transport authority and client responsibilities

The [route contract](TRANSPORT_PROCESS_AND_ROUTES.md#authority) governs F05/F09/F14/F28, J12 and A41. Desktop D01 plans eligible sales lines before delivery documents exist. Warehouse W03–W05 uses source-linked releases, physical picks and vehicle verification. D02 submits assigned stop evidence from a durable outbox. D03/D04 reconcile returns, money, custody, sync and exceptions. Preserve the native Flutter grids, keyboard actions, linked panes, independent windows, offline boundaries and disclosure controls.

Rust validates each route transition against the actual quantities, linked documents, revision, effective grants, resource bookings and active order-line allocations. Use a single database transaction for each effect and its recorded outcome. Preserve versioned authority checks in online, offline replay, recovery and upgrade paths. A mobile or desktop status edit cannot replace the state transition. Authorise dispatch on the server and require Returned before closure. Keep current route notes, event history and proof on upgrade. Flag ambiguous mappings and missing reconciliation evidence.

Use delivery-note stock issue plus stock-neutral billing as the reference policy. Where the invoice itself moves stock, qualify its separate return policy. An official transaction may precede vehicle departure. Confirming dispatch must never repeat an issue or billing. A run can have several pick lists and many documents. A direct delivery remains available outside the route flow for unallocated quantities. Keep accounting, inventory and period semantics independent of legacy load status.

<a id="commercial-contract"></a>

### 9.3 Customer Rebates and commercial authority

The [operational rules](INSIGHT_BUSINESS_WORKFLOWS.md#authority) apply to all relevant commands. Native Flutter submits typed intents and displays server explanations. Rust resolves policy, ownership, permissions, decimals, posting and historical balances. PostgreSQL enforces company and book boundaries, versioned rows and effect uniqueness. These are design responsibilities. Preserve the supported pin until a compatible protocol and migration pass.

| Interface | Required behaviour |
| --- | --- |
| Agreement maintenance | Validate, remove validation, revise, preview and confirm a bulk change, compare and transfer owner. Adapt CRA and eligible TIA terms to one immutable evaluation model. Key ownership by company, logical agreement and disjoint effective intervals. Import destination is independent of activation. |
| Invoice and claim events | Bind a unique source document, row and event to each logical entitlement. Write the rating outcome or a durable obligation to evaluate it with the sales event. Preserve holds. A return references the original contribution. Block period approval while rating is incomplete. |
| Review and approval | Simulate and explain through the same evaluator. Read a complete consistent period snapshot, then recheck its input fingerprint under lock. Reject stale or self-approved amendments. Append only the new difference against the approved previous result. |
| Accrual and settlement | Preview the statement and settlement groups. Reserve shares under lock and enforce total exclusivity across credit, manual adoption and AP commands. Record each effect, child status, audit and outbox together. On lost replies query the prior result. After payment success apply the separately approved remainder policy. |
| Free-text billing | Introduce a discriminated document and line kind carrying description, income, VAT and dimensions without item or stock links. Extend posting, print, settlement target resolution, ageing, allocation undo, controlled write-off, cancellation and reporting end to end. Preserve required item validation on ordinary lines. |
| Connected workflows | Version pricing publication, credit releases, attachments and PDF originals. Enforce unique pickup shares, classification approval and worksheet row identity. Apply duplicate checks to capture and shared usage limits to enabled AI. Preserve effective and execution time on stock and financial history. |

A posting command carries the company, book, actor, device, operation identity, expected revision, source IDs, reason and typed payload. A stale input requires a fresh preview. An identical committed retry returns the prior effect. A different intent under an existing key fails. Independent retries with fresh keys remain bound by the business uniqueness constraints. Test role changes, cross-company access, races and restore with pending children.

<a id="company-contract"></a>

### 9.4 Multi-company authority, storage and coordination

The [multi-company technical requirements](MULTI_COMPANY.md#authority) apply to all Team services. The one-company case uses the same contracts. Preserve native Flutter and the Rust/PostgreSQL server authority. The design extends the existing company keys and company-bound device grants. Verify single-book upgrade and isolation with [the group contract](MULTI_COMPANY.md#authority).

| Responsibility | Required contract |
| --- | --- |
| Context and authorisation | Resolve tenant, authenticated principal, assignment, company, book, device and policy version before a command or query. Use explicit group rights and dated membership for comparisons. Reject unauthorised sources, stale contexts and ambiguous legacy rows. |
| Client and sync | Use separate local company databases with isolated attachments, drafts, credentials, outbox, cursors and history. Bind every window, tab, pending reply, operation and worker to its original context. Protect every surface after revocation. |
| Master resolution | Apply approved sharing scope, identity, local extension, precedence, effective date and document snapshot. Preserve aliases and conflict history. Protect tax, cash, inventory, balances and postings by company. |
| Linked trade | Generate counterpart documents through approved paired commands. Persist typed partner and event IDs, atomic local posting and outbox, deduplicated inbox and independent leg status. Handle races, partial fulfilment, closed books, compensation, cancellation and recovery. |
| Group calculation | Coordinate shared credit headroom and approved pooled rebates using signed company shares. Bind REP29 to frozen company checkpoints, rates, mappings, approvals and elimination versions. Queries never confer posting rights. |
| Continuity | Negotiate versions. Migrate one book without changing its company ID, history, numbering or queues. Reconcile open pairs and paused work across asymmetric restore before resuming. Keep the existing backend pin until a compatible pair qualifies. |

<a id="finance-authority"></a>

### 9.5 Financial authority, reconciliation and release

Native Flutter displays authorised commands, issued outputs and recoverable drafts. All official Team effects follow the existing server boundary, including imports, jobs and corrections. Preserve the provisional offline till path and independent Solo operation. The [records and invariants](CORE_FINANCE.md#posting) apply to sections 10 and 11. Extend compatible records and the negotiated protocol before activation.

| Boundary | Required implementation and failure behaviour |
| --- | --- |
| Input and migration | Use canonical decimal strings, checked exact arithmetic, PostgreSQL numeric columns and an exact local codec. Preserve signed side, scale, currency and policy. Stage conversions, quarantine ambiguous records, compare both sides and controls, prove rollback and restart. Missing, malformed and excess-scale values fail before mutation. |
| Lock and retry | Bind operation identity to complete approved intent. Lock book, period, configuration, source and residuals in stable order. Reload revisions and balances inside the committing transaction. Apply the same rule to ordinary invoices, credits, advances, credit limits, stock shares, rebates and bank matches. Reject changed intent and stale approvals. |
| Open balances | Source voucher row and instalment create dated signed obligations or credits. Every match and undo carries both item IDs, amount in each currency, carrying relief, effective date, commit sequence and reversed share. Derive open balances from history. A cached current amount cannot answer a past query. |
| Bank and delivery | Own cash movements once in the GL. Keep statement and allocation identities, beneficiary revision, instruction status, fees, matching shares, timing exceptions and uncertain outcomes independently. Deduplicate inputs and use durable delivery status. Recovery cannot infer settlement from a sent request. |
| Financial reporting | Select eligible events by book, effective date **and** recorded-through checkpoint. Apply original currency and approved mapping revisions. Preserve row counts, source manifest, opening, activity, closing totals, classification and drill paths for each issued version. Full authorised output must reconcile before paging. |
| Close and recovery | Validate reconciliations and permissions at the close checkpoint. Compare the expected prior lock, reject intervening changes and post one transfer per authorised fiscal version. Preserve all issued predecessors. Compare a rebuilt projection before switching readers. Correct original errors by linked authorised entries. |

For a combined receipt and settlement that loses the race, roll back every effect including the payment. When applying existing cash, keep its unused amount available. Prove these two cases against independent connections, including cancellation, interrupted reply and replay. Capture exact source versions, locks, outcomes, new numbers, allocations and residuals. See [the server implementation map](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/main/docs/evolution/SPECIFICATION_IMPLEMENTATION.md#finance-authority).

<a id="trading-authority"></a>

### 9.6 Commercial authority and transaction limits

The [trading command contract](trading/TRADING_COMMANDS.md) specifies required records, transaction boundaries, examples, rejections and operator responses. Use the existing Rust and PostgreSQL Team authority for both financial and commercial commitments. Use exact quantities, currency scales and immutable source relationships. Preserve the existing supported offline POS exception.

1. Store party roles, document revisions, lines, alternative sets, schedules, splits, units, commercial decisions, service intervals, fulfilment and amount allocations with scoped IDs and effective and recorded dates. Preserve the original price, approval, decision and cost inputs. Display order and SKU are not allocation keys.
2. Keep goods-only, billed-only, both and neither quantities separate by source. An order for ten with six delivered and four matched has two immediately billable under a delivery-first policy, four awaiting delivery and six total still unbilled. A second entry route must observe the same consumption. Track replacements, returns, credits, refunds and money separately.
3. Validate current grants and replay identity, lock parties, commitments, absence-sensitive uniqueness keys and capacity in stable order. Re-read state and perform the final preview on the server. Recheck credit and approvals, supplier identity, period, calendar, cumulative amount limits and source value. A different request ID cannot bypass the business limit.
4. Commit decisions, number, official document, source links, stock and accounting effects, open balances, audit, recovery response and durable outbound messages together in the local book. Coordinate other companies or remote systems with acknowledged, recoverable operations. Separate external uncertainty from refusal. Do not retry a successful child.
5. Apply [the matching rules](trading/TRADING_COMMANDS.md#commands). When a bill consumes a receipt, relieve the original provisional value using the cumulative rounded share difference. Trace each price difference to remaining inventory, issued cost or approved variance. Restore the exact affected share on reversal. Reconcile both transaction and base currency.
6. Prove [competing requests](trading/TRADING_COMMANDS.md#races) with two sessions and recovery after interruption. A service job must deduplicate by contract, component and economic interval across schedule revisions. An ordinary form or Studio preview must never confer approval, consume a number or produce live effects.

Use [Insight commercial rules](INSIGHT_BUSINESS_WORKFLOWS.md), [stock](CORE_STOCK_AND_WAREHOUSE.md), [finance](CORE_FINANCE.md) and [multi-company](MULTI_COMPANY.md) together. The authoritative decision applies to the native client, imports, extensions, selected providers and generated commands under the same permissions.

<a id="production-authority"></a>

### 9.7 Planning, shop-floor and financial authority

Use the [persistent record and command contract](production/PRODUCTION_COMMANDS.md) for native Flutter, imports, adapters and extensions. The Rust host and PostgreSQL decide official changes.

1. Store approved, dated methods, output basis, units, yield, routing, calendars, rates and inspection revisions. Reject cycles and ambiguous effective versions. Freeze the selected revisions and estimates on release.
2. Follow the [planning algorithm](production/PRODUCTION_COMMANDS.md#planning). Pin demand, forecasts, fences, receipt dates, positions and reservations to a cutoff. Consume forecast once. Net by planning area and date, size lots, explode lead-time-offset components, reserve capacity and show infeasible dates. Retain demand-to-supply quantities and compare versions. Simulations cannot change official stock, orders or commitments.
3. Recheck entitlement, capacity intervals and input versions under lock when firming a share. A unique release identity produces one linked order or a recoverable exception. Treat provisional supply separately from firm promises.
4. For each [declaration](production/PRODUCTION_COMMANDS.md#commands), authorise actor, revision, company, book, quantity, ownership, period and inspection state. Lock affected balances in stable order. Commit the receipt, order progress, stock, cost, ledger, audit and outbox atomically. Use an immutable event identity and canonical payload. Recover the same receipt on retry and refuse conflicting content. Never complete from a local flag or timeout.
5. Associate lot, position, order claim, book pool, cost layer and original event. Apply measured consumption first and backflush only the uncovered cumulative entitlement. Track good, held, scrap, recovery, rework and remaining quantities separately. Reconcile open WIP, provisional receipts, residuals, sold shares and reversals at each cutoff.
6. Reconcile portable opening and complete history by order and operation. Test interrupted imports, lost replies, revoked devices, restore, upgrades and live contention. Source readers remain outside Atlas. Bind extensions and Studio to the same authority and deny visibility of unauthorised cost data.

<a id="asset-authority"></a>

### 9.8 Fixed asset command and reconciliation authority

The [application contract](assets/ASSET_COMMANDS.md) is normative. Native Flutter shows scoped proposals, approvals, observations and receipts. Rust on Team authorises transitions and computes official amounts. Preserve the local posting guard. No manual flag, direct ledger submission, timer, extension, generated form or replay can independently mark a schedule as posted.

| Boundary | Required decision |
| --- | --- |
| [Identity and history](assets/ASSET_COMMANDS.md#records) | Partition by tenant, company and book. Keep durable identities for tag, component, effective policy, source share, recognised amount, schedule revision, charge interval, event, journal allocation and custody. Preserve effective and recorded time, exchange basis, actor and supersession. |
| [Write transaction](assets/ASSET_COMMANDS.md#commands) | Check rights, approved snapshot, expected versions, calendar and remaining source shares under lock. Claim economic rights independently of request identity and schedule revision. Commit each authorised event, state changes, voucher links, audit, receipt and durable outgoing work atomically. Duplicate requests recover the receipt. Reject changed payloads, stale approvals and competing use. Coordinate independent company legs explicitly. |
| [Amounts](assets/ASSET_COMMANDS.md#calculations) | Use decimal arithmetic, dated rates, policy-based periods and bounded cumulative rounding. Preserve signed original distributions. Separate primary GL, alternate and memorandum books. Reconstruct as-of cost, accumulated charges, impairment, reserve, carrying amount and remaining life from events. Prevent duplicate overhead absorption. |
| [Upgrade and recovery](assets/ASSET_COMMANDS.md#recovery) | Resolve earlier local schedules and journals against durable evidence, quarantine ambiguity and prove the first next run. Qualify opening-only and full-history imports, interrupted posting, rollback, restore, replay and correction after close. |

Keep company-level Inventory Profiles, history isolation and independent engineering controls in force. A user must be able to trace a source to the asset and ledger and return to the exact source line under the same permissions.

<a id="project-authority"></a>

### 9.9 Project authority, costing and billing

The [project command contract](projects/PROJECT_COMMANDS.md) governs implementation. Native Flutter supports plans, drafts, observations and recoverable submissions. The Rust host authenticates the real principal and controls state changes. Never grant a manager role implicitly. Preserve official posting protection on billing, certification and retention. No client-side field, generated handler or background job may establish a financial result.

| Boundary | Authoritative result |
| --- | --- |
| [Records and ownership](projects/PROJECT_COMMANDS.md#records) | Partition by tenant, company and book. Keep signed award, activity, schedule, budget, time, cost, funding and recognition revisions. Preserve effective and recorded dates, original source, exact quantities, currency, rate, dimensions and voucher distributions. |
| [Schedule and funding](projects/PROJECT_COMMANDS.md#planning) | Reject dependency cycles and invalid intervals. Calculate float before capacity levelling. Lock shared bookings, spending limits and predecessor commitments. Roll up cost once and preserve each baseline. |
| [Commands](projects/PROJECT_COMMANDS.md#commands) | Bind the approved preview to versions, eligibility and expiry. Reserve exact source and payer shares reversibly. In the posting transaction revalidate period, authority and remaining rights, then commit the invoice, tax, AR, project allocations, GL, receipt, audit and durable delivery together. Reject stale or changed requests and recover the same authorised result on retry. |
| [Valuation](projects/PROJECT_COMMANDS.md#calculations) | Use exact units, signed decimal amounts, dated prices and independent cost rates. Distinguish missing and waived prices. Avoid duplicate payroll, overhead, service, inventory or asset cost. Freeze allocations and reverse original shares. Approve earning and catch-up decisions by obligation and period. |
| [Reporting](projects/PROJECT_COMMANDS.md#queries) | Reconcile incurred and recognised cost, commitments, net billing, earned amounts, balances and cash. Serve paged, permission-scoped data and exports from the same checkpoint. Retain the issued report after a correction. |
| [Continuity](projects/PROJECT_COMMANDS.md#recovery) | Resolve earlier billed flags against actual invoice status and line applications. Quarantine ambiguity. Prove both import modes, restart, controlled reclassification, late adjustment and a next invoice without repeating previously recognised value. |

Use the [migration-first handoffs](projects/PROJECT_COMMANDS.md#migration). Keep restricted readers and real records outside product work. Record independent expectations, provenance and evidence in the owning Team issue.

<a id="retail-authority"></a>

### 9.10 POS issuance, tender and shift authority

The [retail command contract](retail/RETAIL_COMMANDS.md#records) specifies the required keys, records, transitions, transaction boundaries, rejections, queries, calculation order, recovery and device tests. Extend shared sale, receivable, stock, costing, tax, banking and payment services. Rust enforces authenticated legal company, book, store, till, terminal, operator, device, series, session and effective policy. Validate grants for each operation. Flutter displays the accepted quote, status and residual rights. Only eligible receipts use the bounded offline till rules. No detached view, optional extension or retry grants general offline posting authority.

1. Bind immutable source identity, operation and payload to one decision. Lock remaining quantity, tender and value rights across all channels. On matching replay return the stored result. Refuse a changed payload. Commit local economic effects and durable dispatch intent together in PostgreSQL. Query uncertain external outcomes by original reference before any further collection or repayment.
2. Follow [calculation and allocation rules](retail/RETAIL_COMMANDS.md#calculations). Two items at €11.80 inclusive must quote and settle €23.60. Present €10 cash and €15 card, give €1.40 change and debit €8.60 drawer plus €15 clearing. Credit €20 sales and €3.60 illustrative tax. Issue €12 cost once. A balanced entry misclassifying the card as cash fails.
3. Preserve original terms and cost links for partial refunds, exchanges, fees and chargebacks. Resolve mismatches through explicit decisions. Rust closes the shift against series, device watermarks, custody, approvals and method totals. Keep Z immutable, link corrections and carry outstanding settlement separately. Printing, X, Z, reconciliation and recovery cannot recreate the sale.
4. Require [continuation and recovery](retail/RETAIL_COMMANDS.md#continuity) across schema upgrades, opening and historical adoption. Retain pending operations, settlement references, last issued numbers, balances, rights and evidence. Prove [the two-day case](WORKED_ACCEPTANCE_CASES.md#retail-run) from each path.

<a id="service-authority"></a>

### Service transactions, integration and recovery · F22 and G21

The [records and invariants](CORE_SERVICE.md#records), [command contract and HTTP example](CORE_SERVICE.md#authority) and [24 effect decisions](service/SERVICE_EFFECTS.csv) are binding. Native Flutter, schedulers, supported REST operations, extensions and portal actions call the same Rust services with PostgreSQL transactions. Keep MCP read-only. Derive tenant, legal company, permission, purpose, assignment and field visibility from current authority at read, write, download, export and replay.

| Decision | Authoritative test |
| --- | --- |
| [Desk and messaging](CORE_SERVICE.md#desk) | Deduplicate provider events, store the policy snapshot with the episode, union only authorised pauses and claim each escalation once. An unknown delivery stays held for enquiry. Clipboard copy cannot complete contact. |
| [Unit and coverage](CORE_SERVICE.md#cover) | Preserve effective intervals for site, custodian, meter, owner and component. Lock competing entitlement allocations against effective limits and payer terms. Enforce an accepted estimate revision before excess work. |
| [Visits](CORE_SERVICE.md#visits) | Commit case conversion and backlink atomically. Lock crew, resource, time and transfer dependencies in consistent order. Exclude overlapping active bookings including travel. Failed rebooking leaves the original intact. Verify signed evidence and quarantine revoked offline submissions. |
| [Actuals and settlement](CORE_SERVICE.md#settlement) | One source allocation controls claims from jobs, visits and projects. Reject invalid numbers, distinguish agreed zero from missing data and keep draft, operational closure, stock issue and official posting separate. A later cost change retains the source and before/after amounts. |
| [Maintenance](CORE_SERVICE.md#plans) | Lock the cycle, lease and cursor together. Store occurrence plus reasons exactly once, preserve missed work and authorised meter resets. Intersect downtime with eligible capacity. Release only the reviewed hold. |
| [Migration and restore](CORE_SERVICE.md#gates) | Reconcile both adoption routes by company. Preserve unbilled, paused, in-flight and quarantined work. Fence automation until independent checkpoints, external effects and current grants agree. |

<a id="crm-authority"></a>

### CRM decisions and protected history · F04

Use the [logical records and request envelope](CORE_CRM.md#records) and [commands, invariants and failure tests](crm/CRM_COMMANDS.md) for native Flutter, authorised REST clients, portal, import and extension paths. The Rust service owns current role, visibility, eligibility and all commitments. PostgreSQL transactions protect the same business action across devices and request keys.

| Boundary | Required rule |
| --- | --- |
| Identity and access | Review shared names and endpoints. Resolve approved source mappings by scope. Record dated aliases, local customer activation and contact purpose. Filter restricted content before search, counts, sync, cache, export or attachments. CRM mutations cannot fall back to a privileged role. |
| Handover | Resolve original source and operation intent separately from the transport key. Under lock validate current role and expected revisions, create or reuse one approved link and one requested draft, preserve activity references, audit, outbox and result atomically. |
| Offers and awards | Customer reads project only approved released content. Decide the granted revision within validity. Race opposing decisions. Lock each line and option across orders, retail and projects. Prevent excess and repeated use. Apply [existing commercial rules](trading/TRADING_COMMANDS.md) to price, credit and promises. |
| Communications | Check the current controller, person, purpose, channel and objection before dispatch. Copying produces a draft. Correlate provider receipts. Hold unknown outcomes until reconciled. Preserve one event across linked records. |
| Finance and recovery | Apply [CE01–20](crm/CRM_EFFECTS.csv). No speculative GL, AR, tax, inventory or planning demand. Restore consent and restriction history before reopening. Replay both adoption modes with no regenerated outreach. Keep MCP read-only. |

Include all seven [source conflicts](crm/CRM_FINDINGS.csv) in regression evidence. A conditional UI action or a saved form cannot replace a server restriction.

<a id="hr-authority"></a>

### HR, payroll and employee settlement authority · G19

The [records, command boundaries and calculation order](CORE_HR_AND_PAYROLL.md#3-records-keys-and-authority) are binding on Flutter, Rust and PostgreSQL. Recheck tenant, employer, engagement, permitted book, purpose, field grants and expected version on every command and protected read. Flutter captures intent and shows a held reason, authorised next action and current status. No device may issue pay, book payroll, release cash or file offline. The POS exception does not extend to payroll.

| Invariant | Required implementation and failure proof |
| --- | --- |
| Identity and confidentiality | Separate protected HR, pay, medical and banking records from ordinary sync and projections. Reauthorise every detail drill. Redact even sparse totals where a person is identifiable. Test revocation, stale clients, attachments, logs, exports, backups, Studio, extensions, REST and MCP. |
| Pay decision | Freeze population, service segments, dated terms, FS4, work-state decisions, inputs, YTD, weekly rights, bank revisions, costing and policy. Price in fixed decimal. Trace bases, intervening rounding and residuals. Reject lost precision at the GL boundary. A change voids approval. |
| Commit and recovery | Bind an authorised independent approval to immutable results. Lock source ownership and relevant periods. Commit only reconciled results, employee and authority balances, dated deltas, safe GL, cost shares and gated delivery intents together. Test rollback, identical retry, changed retry and a second key attempting the same economic right. |
| Settlement | Only typed employee obligations may clear employee balances. Reject supplier inference by direction. Reserve verified payees once. Separate release, acknowledgement and settlement. Keep uncertain items reserved pending inquiry. Reopen only confirmed returns. Correct closed periods by signed differences in an authorised period. |
| Provider and integrations | Track coverage and permitted effects through a dated transfer. Suppress every external effect in parallel comparison and historical adoption. REST requires explicit scoped projections, with dedicated commands for controlled writes. Keep MCP read-only. Exclude private documents, personal payroll and arbitrary writes from generic tools. |

Use [the posting decisions](hr/HR_POSTING.csv) for each economic event and deliberate non-posting. Keep limited employee and legal document access after departure independent of operational login. Reconcile to exact minor units by employer, currency, book, obligation and reporting cutoff.

<a id="rest-mcp-authority"></a>

### 9.11 REST API and MCP server authority

Implement [REST v1](REST_AND_MCP.md#rest-resource-contract) and the [read-only MCP server](REST_AND_MCP.md#mcp-server-contract) over shared Rust query, schema and authorisation services. Keep independent transport versions. Require bounded database paging and field-level projection at a defined checkpoint. Validate OpenAPI against running handlers. Exercise an independent MCP client on stdio and Streamable HTTP. Limit MCP to `atlas_describe`, `atlas_list` and `atlas_get`.

Only REST may request changes through this integration surface. The normal Team command service revalidates draft versions, actor, scope, approvals, extension rules and economic identity. Require durable replay and linked corrections. Deny direct table access, arbitrary method dispatch, generic edits of posted records and write tools. Keep history staging, activation, reconciliation and recovery on the [dedicated import path](HISTORICAL_IMPORT.md#hi03).

## 10. Logical data model

The following defines responsibilities and mandatory fields, not final SQL names. Existing compatible tables should be extended rather than duplicated.

| Entity | Minimum technical contract |
| --- | --- |
| Tenant / group / legal entity / book | Stable IDs, dated group hierarchy, membership, code, name, colour, book ownership, base and reporting currency, calendar, registration, numbering, lock and assignment history. |
| Shared identity and extension | Tenant and sharing scope, party, item or chart identity, effective version, aliases, participating companies, local overrides, approval and immutable resolved facts. |
| Partner policy and paired operation | Effective directional policy, source and destination company and book, source and counterpart document, line, quantity, ownership date, amounts, rate, local result, retry status, discrepancy and linked correction. |
| Consolidation run | Authorised reporting scope, snapshot per book, cutoff, translation table, mappings, matched shares, difference owner, adjustment and elimination journal, approval and issued or superseding version. |
| Master/version | Party, item, warehouse, dimensions, tax and account identities; valid configuration version; posted snapshots retain facts used at the time. |
| Document / line / posted snapshot | Stable IDs, business number, type, status, source links, exact amounts/UOM, revision, effective/document dates, immutable posted payload and extension schema version. |
| Operation / posting batch | Command identity, idempotency scope/key, source revision, actor, policy version, timestamp, status, request fingerprint and returned result. |
| Transaction origin | Company, source type/document/line, direction, original quantity/UOM, related operation and legacy mapping. |
| Stage event / reservation | Origin, stage, scope, signed committed/available quantities, allocation owner, date, revision and expiry/release links where relevant. |
| Stock movement | Origin and source line, actual signed stock quantity, dimensions, date, posted UOM conversion, physical-cost basis and batch. |
| Inventory value entry | Movement/origin, amount/currency, basis/type, provisional/final/adjustment classification, effective and recorded dates, cost source, rule and reversal link. |
| Fulfilment / invoice allocation | Ordered/receipt/delivery/invoice line endpoints, quantity/UOM and relieved provisional amounts; separate links for returns/credits. |
| Cost layer / allocation | Receipt origin/age, valuation scope/method, quantity/value remaining, issue/output attribution, cost-source identity and adjustments consumed. |
| Party entry / settlement | Party, control account, source, currency amounts, due dates; dated allocations and reversal links independent of current open state. |
| Tax fact / allocation | Source line, code/rate/basis, recoverability, recognition date, tax currency, correction provenance and GL links. |
| Voucher / GL entry | Entity/book/layer, accounting and document dates, source category, line posting type, dimensions/account, signed amount for each transaction/accounting/reporting currency, independent source credit-side and correction flags (IsCredit, IsCorrection), debit and credit projections, reversal and voucher-group links. Where a source omits a fact preserve availability and provenance. |
| Source-to-GL allocation | Source/value/tax/settlement ID, GL entry ID, attributed amount/currency and basis; many-to-many with conserved totals and company constraints. |
| Asset / project / production subledger | Domain event, source/book, quantity/cost/time or asset value, appropriate allocations and GL ownership; no second independent ledger authority. |
| Transport Plan / Transport Route | Company, date and warehouse, run ID and revision, vehicle and crew bookings, operational and reconciliation axes, capacity, manifest and lifecycle timestamps. |
| Transport Stop / Transport Load Line | Stable visit, customer and ship-to, order row, units and conversion, dimensions, allocations, released, picked, short, loaded, fulfilled, returned and released-back quantities. Retain all pick, scan, amendment and document links. |
| Transport Route Feedback / adjustment | One reconciliation record per run. Registration, proof, verified goods, reason and disposition, returnables, split tenders, cheque instruments, allocations, cashier session and handover, clearing, unresolved differences, child identities, counted variances, sign-offs and immutable snapshot. Link late adjustments separately. |
| Rebate contract, scheme and agreement | Stable source and logical IDs, CRA or legacy representation, version, effective owners, validation and activation, periods, groups, selections, exclusions, thresholds, order, rates, units, tax and accounts. |
| Contribution, period and review | Exact sale or return row, membership and calculation facts, signed quantities and bases, prior result, forecast, differences, hold, evidence, approval fingerprint and claim. |
| Statement and processing run | Frozen group membership, beneficiary, cap, accrual, reservation, consumed amount, credit, AP, source VAT, vouchers, allocations, payments, remaining action, checkpoint and reversal links. |
| Free-text document and open item | Number, kind, party snapshot, original lines, currency, dates, description, net, VAT, income, dimensions, credit limits by source, owned voucher, allocation and write-off history. |
| Commercial evidence | Published journal version, defaults and overrides, critical dates, one-use credit authority, issued PDF digest, pickup shares, stock purpose, original cost and as-of adjustments. |
| Returnable/deposit relationship | Container/item identity and movement, separate commercial charge/credit, source references and declared valuation/accounting policy; never conflate with a monetary advance. |
| Close run / batch checkpoint | Input revisions, scope/cutoff, policy, cost sources, allocation progress, posting batches, completion/reversal state and comparison snapshot. |
| Import batch / source mapping | Source system/company/table/record/line, original business number, source dates, content/version marker, target IDs and reconciliation status. |
| Audit / outbox / report snapshot | Actor/reason and command; durable external delivery state; exact report scope, effective/recorded cutoffs and version. |

**Constraints:** company-scoped foreign keys; immutable posted amount/quantity facts; unique idempotency key within its declared scope; exact allocation conservation; no duplicate serial ownership; validated dimension combinations; no over-return/over-credit/over-settlement; balanced vouchers in the required book/currencies; exact stock-value/GL bridge according to policy.

Flexible document JSON and typed rows are not separate writable truths. Define ownership by command/entity. Reporting projections may be rebuilt from canonical records; financial posting cannot depend on an asynchronously stale projection.

## 11. Commands, arithmetic and transaction processing

### 11.1 Command and response contract

Use typed commands for post invoice, receive/deliver/return goods, allocate invoice, receive/pay/refund, settle/unsettle, transfer/count stock, adjust/close/reverse cost, produce/consume, post asset/project/journal, close/reopen period and import approved batches. Preview is separate from commit.

Route commands cover allocate, amend, release, pick, approve shortage, scan, generate, dispatch, capture, declare return, register, verify, hand over, decide exception, close and adjust. Bind each to its caller, run, policy, source identities and revision. Recheck live eligibility under lock. Replaying a lost reply must find the original outcome before revision checks for new work. Reject changed intent. Grouping and retry retain successful child results. Review [the transaction boundaries](TRANSPORT_PROCESS_AND_ROUTES.md#authority) with the envelope rules below.

Use ordinary qualified goods, credit, payment and settlement commands. Route closure cannot create a balancing receipt or issue. Calculate, approve and post rebate results against their own source eligibility and use each recognised accrual or credit only once.

Every posting request includes company/book, source document and revision, command schema version, idempotency key, effective date, selected configuration version and decimal inputs. Identity and permissions come from the authoritative session/local host. The server rejects stale or invalid versions with structured errors identifying the affected source line and corrective action.

Amounts, quantities, prices and rates cross JSON/native boundaries as explicit decimal representations. Use separate types with declared scale, bounds and rounding. PostgreSQL uses appropriate `NUMERIC`; SQLite uses a proven exact codec such as scaled integers or canonical decimal text with exact calculations. A `DECIMAL` column declaration alone does not prevent floating coercion. No binary floating-point aggregation is acceptable for official monetary totals.

Responses return operation state, committed document revision, official number, posting-batch/voucher/value-entry IDs, warnings and sync checkpoint. Retrying an identical completed request returns its recorded result. Reusing the key with a different payload is rejected. Following a timeout, query operation status before resubmitting a logically new operation.

#### Binding, versioning and recovery

Extend the negotiated Team protocol with a versioned capability and typed request and result definitions before enabling each command. These are target contracts. Preserve compatibility for supported readers. Unsupported posting versions fail before mutation, retain drafts and explain how to recover. Never downgrade an official command to a weaker local operation.

| Boundary | Required contract |
| --- | --- |
| Envelope | Authenticated company and book, operation type and stable operation ID, mandatory retry key, expected document revision, document and immutable line IDs, schema and configuration versions, effective date, preview dependencies and canonical decimal values. Never take authority from payload flags. |
| Binding | Persist unique company/book retry key with operation kind, source, revision and canonical business fingerprint. Normalize field order and typed decimal representation. Preserve meaningful line order, stable identities, allocation choices and all business inputs. Exclude transport timestamps. Reject mismatched intent even for the same document. Independently enforce one economic effect per source action and cumulative allocation limits under competing keys. |
| Preview | Declare the exact affected source, stock, price, exchange rate, tax, approval, profile and period versions. Recheck under the commit lock. A material change requires renewed review. Never silently accept a changed amount. |
| Outcome | Provide an authorised operation lookup by scoped identity with pending, committed, rejected and unresolved outcomes. Return original number, revision, identifiers, allocations, warnings and checkpoint for an identical confirmed retry. Check present disclosure rights on every response. Recheck authority before any new effect. |
| Error | Return a stable code, affected line or field, current revision when visible, retry disposition and next step. Distinguish invalid inputs, stale preview, key conflict, unsupported schema, denial and uncertain result. On uncertainty query first. Never assume a timeout means failure. |
| Delivery | Persist the outcome, audit and pending external deliveries in the same commit as the number and economic facts. Use stable per-recipient or per-child delivery identities. Reconcile unknown external outcomes before retry. Restore with delivery workers paused. |

#### Numeric policy

Version the scale, maximum magnitude, intermediate precision, conversion order, rounding stage and mode, tie-breaking order and residual recipient for each currency, unit, price, rate, charge and tax basis. Require decimal strings in new financial command versions. Reject missing required values, malformed or non-finite data, excessive precision and overflow before coercion or number allocation. Persist allocated residuals by stable line. Use the original allocation and sign on reversal. Prove [changed retries and recovery](WORKED_ACCEPTANCE_CASES.md#q08) and [decimal boundaries](WORKED_ACCEPTANCE_CASES.md#q09) on all applicable stores.

### 11.2 Atomic posting sequence

1. Validate command shape, installed capability, actor and company/book scope.
2. Load and lock authoritative document, allocations, applicable stock/party balances, period and configuration revisions in a deterministic order.
3. Revalidate cumulative limits, stock policy, period state and current source versions.
4. Compute deterministic quantity/value/tax/settlement effects and a balanced posting plan using exact arithmetic.
5. Validate complete source coverage and account/dimension resolution; compare conservation and reconciliation invariants.
6. Commit official numbering, posted state, quantities/values, allocations, subledgers, GL links, audit, idempotency result and outbox atomically.
7. Publish the committed sync result; deliver external effects asynchronously with independent retry state.

Preserve current Team posting serialisation initially. Optimise lock scope only with measured concurrency and invariant tests. Two different requests cannot both consume the same return entitlement, reservation, cost source or available credit. An interrupted close/import resumes from durable checkpoints without repeating committed effects.

Cross-company actions require balanced, separately scoped postings and a coordinated operation state. Never advertise whole-operation completion if one required company leg failed. Define retry/compensation and period handling explicitly; do not hide cross-database partial completion.

### 11.3 Metadata, extensions and security

Use versioned, validated metadata for forms, fields, actions and workflow profiles. Team distributes authoritative versions; Solo installs local versions that work offline. Custom fields may be metadata-defined. New posting behaviour requires a registered and tested core command. Applications may request the command through the host. Configurable formulas use a bounded evaluator, not arbitrary server/client code execution.

Enforce tenant/company/role/field/export boundaries in commands, reports and attachments. Restrict changes to control accounts, posting policies, fiscal locks and imported financial data. Record reasons for overrides and corrections. Session/device revocation invalidates further official posting; queued offline work follows the documented reconfirmation/rejection policy. Backup access, secrets and operational logs must respect the same isolation boundary.

<a id="studio-authority"></a>

**Atlas Studio · F02 and F03.** Implement [SCR-A02](USER_FUNCTIONAL_SPECIFICATION.md#scr-a02) in native Flutter. Require the scoped explorer, visual designer, external editor handoff, role-aware sandbox, local test feedback and application release review defined by the [binding technical contract](ATLAS_STUDIO.md#technical). Resolve the selected package, owner and effective metadata for every authorised request. Use stable IDs and versioned overlays. Require a base digest and expected draft revision, return typed diagnostics, retain concurrent edits and block stale publication.

The server checks design, publish, package, activation and recovery rights separately. Enforce the same business rules on document, API, sync, job and import paths. No designer or preview can grant live access, bypass a protected field or write accounting or inventory facts. The local developer adapter resolves approved source references and test IDs against a trusted checkout. Keep private source, paths and credentials out of operator clients and shared logs. Native components require compatible signed distribution. Scope changes invalidate sensitive caches and previews.

Require [STU01–STU12](ATLAS_STUDIO.md#acceptance) with the existing XF, finance and stock evidence. Studio adds no new execution authority, front end, optional module or screen family.

<a id="extension-authority"></a>

**Mandatory Team application contract.** Implement the [package and lifecycle](EXTENSION_FRAMEWORK.md#package), [Rust interfaces](EXTENSION_FRAMEWORK.md#rust) and [native Flutter registration](EXTENSION_FRAMEWORK.md#flutter) as one versioned interface. Each application can define new DocTypes with linked child records, extend standard DocTypes, register server-side rules and commands, and supply independently authored Flutter behaviour. Persist the resolved installation revision per tenant and permitted company or book. A manifest stored only on a device cannot activate behaviour.

Bind every command to trusted context, effective capabilities, input digest, operation identity and expected revision. Apply applicable rules on direct API, normal imports, actionable sync, generated jobs and integrations as on native entry. Validate proposed effects at the host before committing. Only core commands can post. Commit authorised domain facts, extension records and durable event intents atomically. Deliver external effects after commit with duplicate protection. Preserve historical policy for review and reversal. Suppress live handlers and delivery on approved historical fact import.

Reject untrusted packages, dependency conflicts, stale activation, required-handler failure and incompatible clients visibly. Protect unaffected scopes. Preserve existing metadata, pending work, issued values and links through upgrade, disable, recovery and export. Metadata-only changes need no binary rebuild. Bespoke native components require a compatible signed build. Keep private implementations outside vanilla repositories.

### 11.4 Effective permissions and financial approval

Resolve the effective grant at the authoritative boundary for each action and disclosure. Scope it by business, book, route, location, record, field, amount, currency, delegation dates and device. An administrator may manage settings without financial powers. Separate submit, cancel, approve, lock, reopen and sensitive export. Prevent self-grant and protected self-approval. Reopening requires a distinct explicit grant, expected lock and audited reason. A material amount, payee, bank account, allocation or applicable rule change invalidates approval. Verify the [role matrix](WORKED_ACCEPTANCE_CASES.md#q10) through UI, API, cache, reports, file outputs, attachments, direct links and replay. Revocation blocks further protected access. Revalidate offline work on reconnect.

## 12. Migration, operations and performance

Provide reusable source adapters with mapping profiles, preview, bulk staging, bounded validation, resumable import and exception reports. Keep customer-specific mappings outside the generic product specification. Preserve source identities, accounting dates, voucher lines, physical/original financial costs, individual adjustments, allocation links, open items, settlements, pending goods/credit/refund work and remaining cost layers/age.

Opening-only import loads approved balances and operational continuity detail. Full-history import loads historical facts and continuation links. Do not generate opening stock/GL again for history already counted. Do not silently run new posting logic over imported old documents; store the original outcome and qualify subsequent operations against it. Explicitly label missing legacy cost/lineage detail and provide an approved continuation basis rather than fabricating history.

Validate at bulk boundaries and on changed dependencies; avoid full-history replay or remote validation per row. Reconcile source counts and totals by entity/period/account/currency/item/scope, plus tax, AR/AP, settlements, stock and cost layers. Disable external communications and collection/dispatch side effects during historical loading.

Backups include database state, metadata/profile versions, attachments and required identity mappings. Restore into an isolated environment, verify financial/control totals and pending-operation identity, and prevent accidental re-delivery of old external effects. Upgrades use versioned schema/data migrations and a proven recovery path. Solo recovery remains a normal local operation.

Measure interactive save/post/report latency, concurrent posting, bulk import throughput, close duration, memory and restore time on declared hardware and representative books. Establish numeric budgets from measurements before performance acceptance; do not invent throughput from an in-memory unit suite. Index by company, date, source/line, allocation and valuation scope; use validated report snapshots for large books without losing transaction drill-down.

For each advertised adapter state explicitly whether it supports opening balances, full history or both, the provenance of continuation cost and which historical actions remain available. Missing history requires a declared continuation basis or an actionable refusal. Prove [Q16](WORKED_ACCEPTANCE_CASES.md#q16) independently per route. Agree measured capacity and recovery budgets before release qualification under [Q17](WORKED_ACCEPTANCE_CASES.md#q17). Record live pilot and required POS evidence separately under [Q18](WORKED_ACCEPTANCE_CASES.md#q18).

**Desktop performance.** For [DT01/DT02](DESKTOP_WORKFLOWS.md#dt01) instrument a 100,000-entry ledger, a document with 500 editable rows and a 30-line keyboard journey. Measure p95 first usable page, filter, next page, key-to-paint and return-to-source latency, frame times, memory after repeated tab/window cycles and full filtered export. Freeze budgets and test profiles before qualification. Record cold/warm runs, fetch and cell counts, network conditions, consistency under concurrent edits and failures under Q17. Use the same screens and data scope when comparing results.

## 13. Acceptance and proof of compatibility

### 13.1 Source qualification process

Finance independently signs the expected event and period results for each enabled policy. Use two synthetic company profiles and an empty installation. Require repeatable inputs, typed quantities, account resolution and journal sides. The [first business cases](INITIAL_COMMON_POSTING_PROFILE.md) and [Q07](WORKED_ACCEPTANCE_CASES.md#q07) keep the full qualification workload. Record the input, expectation, implementation revision, observed output and reviewer separately.

For imports, an authorised private operator reconciles the source documents, original allocations, valuations, dated adjustments, settlements, tax, voucher sides, dimensions and currency totals at consistent checkpoints. Preserve actual results separately from native synthetic comparisons. Product acceptance cannot depend on the presence of a specific implementation or any customer’s data.

Apply IE01–IE03, IP01–IP12 and HI01–HI07 on the pinned M3 candidate. Require IE04 and HI08 with the M4 pilot, recovery, support and distribution reviews. A new source or revised policy reopens affected evidence. Any unclassified economic event remains blocked pending resolution.

### 13.2 Acceptance catalogue

| Case | Required result |
| --- | --- |
| A01 | The register records retained, optional and deferred/reference dispositions. Each feature selected for the candidate has an Atlas implementation/adapter and qualification evidence; unselected inventory rows do not become release gates. |
| A02 | The common posting register identifies selected common/optional paths; sections 1.3 and 5.3 identify deferred/history-only boundaries. Every **enabled common** source/event has a qualified handler; the full 47/224 inventory is not an implementation gate. |
| A03 | For each enabled source/configuration, Atlas matches independently approved account/dimension/date/currency/posting-type and subledger fixtures. Preserve original signed amounts, independent debit or credit side, correction flags and reversible allocations in every applicable currency. |
| A04 | Same-day direct versus staged sale/purchase yields the correct policy outcome without duplicate stock, tax, party or payment effects. |
| A05 | Repeated items, partial fulfilment, many-receipt invoices and cross-period billing clear only allocated original interim amounts. The unissued receipt fixture clears 400 of original accrual on a 480 bill and leaves 600 open. Reject duplicate supplier commitments. |
| A06 | Goods before invoice and permitted invoice before goods retain correct progress, quantity and accrual/exception reporting. |
| A07 | Positive/negative mixed order and zero-net exchange retain gross operations, independent costs and a single commercial effect. Use +10/−2 for net +8 units and +3/−3 for zero. Complete both gross warehouse tasks. |
| A08 | Goods-first/credit-first/combined returns, price-only credit, paid-invoice refund and pre-invoice advance refund behave independently. Returning the second of two identical item and warehouse lines costing 8 and 12 restores 12 before adjustments, independently of any credit. |
| A09 | Concurrent return, credit and settlement requests cannot exceed separate limits, including different idempotency keys. Run SW05, SW10–11 and SW34 for concurrent claims, lot eligibility and independent physical and financial policies. |
| A10 | Damaged/quarantined returns, different warehouses, UOM, batches/serials and unreferenced-return permissions preserve truthful stock and provenance. |
| A11 | Physical/original financial/adjustment costs remain distinct; 100-at-10/40-at-12 partial recognition gives 1,080 without double counting. Bounded W09 conversion must also preserve input, output and added cost even with full manufacturing disabled. SW25–26 and SW32 must reconcile independent quantity and value, including conversion with advanced production off. |
| A12 | Late cost after partial sale or all stock sold reaches the right inventory/expense destinations under each qualified method. |
| A13 | The section 7 fixture yields stock 12/value 136/COGS 104/profit 56; second new charge yields 146/114; replays add zero. SW38–39 require atomic batch visibility, restored charge entitlement and no published €156 intermediate balance. |
| A14 | Close entries have zero quantity, blank movement unit cost, exact source/value/GL allocations and atomic batch visibility. |
| A15 | Before/after, prior-close, as-of, latest-attributed and previously issued report views remain distinguishable and reproducible. |
| A16 | Close reversal/restart with subsequent issues, returns, invoices and period locks preserves history and adds no duplicate effects. |
| A17 | Count 100→98 at cost 10 posts −2/−20 and a 20 shortage; concurrent movements and unaffected layers are preserved. Use the W08 count procedures in SW22–23 with full coverage, stale-sheet refusal and corrective approval. |
| A18 | Write-down/limited reversal, subsequent sale/disposal and allowance release do not expense the same loss twice. |
| A19 | Reconcile transfer, transit and interunit balances. Demonstrate automated seller and buyer orders, deliveries, receipts, invoices, AR/AP, inventory and corrections under one operation. Recover a failed counterpart without duplicate effects. Use SW19–21 and SW52 to explain title, loss and dimensional balances, even when group quantity is unchanged. |
| A20 | FIFO/moving-average and additional enabled model fixtures pass independently, including negative stock/backdating, variance and rounding policies. Check source-attributed conversion costs and reversal separately from the required factory. SW31–40 cover precise depletion, FIFO cancellation priority, original monetary shares and backdated dependencies. |
| A21 | On the mandatory factory profile reproduce the master plan, material requirements, capacity, approved orders, partial and intermediate outputs, job costs, losses, WIP, actual and standard settlement, late adjustments and sale through two periods. Prove retry and reversal. |
| A22 | Protect order-owned reservations through same-position staging, lot selection, consumption, returns and cancellation. A competing order cannot consume protected shares. Reject a held lot and trace affected outputs and shipments. |
| A23 | Prove processing for and by others. Reconcile partial issues, supplier custody, unused materials, losses, accepted service and charges. Keep customer materials out of owned inventory. Reconcile service billing and reversal. |
| A24 | Prove J15 on the standard asset profile. Reconcile physical verification, construction, depreciation, replacement, remeasurement, transfer and disposal by company and book to REP22 and GL. Prevent duplicate cost or charge, prove retry, import and reversal, and match the independent worked case. |
| A25 | Qualify all four standard project profiles through J16. Prove planning, time and spend approval, actual cost, partial billing and recovery, earned and deferred balances, retention, source-linked corrections, cutoff and project close. Require PJ01–57 and PV01–32 for M3. |
| A26 | Free-text invoices and credits preserve account, dimension, VAT, receivable, output, allocation, write-off and reversal history without inventory. Prove the priority rebate, payable, return, deposit and route collection paths for distribution. Qualify other selected rebates or commissions separately. Specialist programmes remain conditional. |
| A27 | Settlement/undo, cash discounts, overpayment, write-off, tax and FX agree with historical AR/AP at every cutoff. Count dated allocation and undo only through the cutoff. Preserve unapplied money independently. |
| A28 | Bank matching, payment fees, ordinary cheques and required POS shifts never duplicate cash or existing sales. Reconcile split tender, change, refunds, custody, terminal clearing, deposits, variance and server-confirmed Z under RT01–57. Specialist negotiable-instrument lifecycles are deferred. Register, expire and release an informational guarantee without a new money movement. |
| A29 | Generic tax and enabled configurable withholding fixtures pass for codes, recoverability, recognition, adjustments and settlement. Country-specific fixtures/certification are not required in this scope. |
| A30 | Preserve independent company close, opening, deferrals, mandatory project budget controls and other activated budgets. Require consolidated trial balance, financial statements, receivables and payables, reconciled matching, signed adjustments and eliminations in a separate group layer. Preserve all company books. |
| A31 | Reconcile GL, stock, party, tax, assets, REP23 project margins, REP24 commitments and REP26 retail movements through payout and return. Trace both combined voucher allocations and REP29 group results to source rows. Prove working capital, actual and projected cash, contribution, translation and reversal of unrealised margin. Reconcile [SE01–24](service/SERVICE_EFFECTS.csv) to the same issue, service cost, unbilled balance, later adjustment, claim, asset decision, cash and posted margin. Prove each no-effect decision and the REP23 link. |
| A32 | Posting-profile changes affect new applicable postings; old snapshots/reversals retain the intended original policy. |
| A33 | Stale preview/revision, missing account, invalid decimal or unknown event fails before financial effects are committed. A changed payload under the same key fails even when the document ID matches. No invalid amount may silently become zero. |
| A34 | Retry, timeout, process failure and different-key concurrency preserve numbering and atomic stock/GL/subledger effects. Test recovery by operation identity, a lost reply and reused intent across keys, including opportunity conversion and supplier award. Race SW11 and SW27 under distinct keys and retry SW52 after commit with a lost response. Apply RM06–08 to REST, Flutter and command retries. |
| A35 | Enforce tenant, group, company, book, role, record, field, attachment and export permissions. Revalidate each read, write, approval, replay and report. Test revocation in concurrent company windows. Administration alone grants no financial or group authority. Include tool discovery, REST metadata, cursors and delegated identities under RM02–05 and RM13–15. |
| A36 | Migration preserves history and pending work; import retry and history/opening combination produce no duplicates. |
| A37 | Backup/restore and upgrades preserve all IDs, cost/GL links, settlements, queued operations and report checkpoints. |
| A38 | Prove the exact Team backend and native client with multiple roles, devices and company contexts. Include keyboard, handheld, scaled text, isolated database and draft recovery, reconnect and denial of local authority fallback. |
| A39 | Supported Solo operations and accountant export run offline; representative non-finance owners complete ordinary journeys without finance assistance. Include unaided blank setup, trading, stock count and offline accountant handover independently of backup. |
| A40 | Performance and bulk processing meet measured, agreed workload budgets; failed large jobs resume with accurate progress. Agree numeric latency, throughput, close and recovery thresholds before testing and record actual results. Require RM18 with concurrent API requests, tool calls and bulk loading. |
| A41 | A Transport Route controls planning, release, checked loading, dispatch and return. Closure requires reconciled documents, goods, money and sync, signed exceptions where permitted, exact source lines and retry-safe child postings. Preserve gross effects and prohibit fabricated settlement. Use SW14–18. Stop resolution is separate from signed Route Feedback. |
| A42 | Customer Rebates preserves eligible and excluded sales, version and dated ownership across CRA and TIA. Demonstrate cumulative awards, approved differences, accrual, existing credits, source VAT, recoverable runs and corrected customer or payable settlements without double consumption. |
| A43 | Qualify two independent synthetic profiles and a fresh book. Require [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance) on the same pair with distinct executable applications and a clean vanilla control. Add a three-company group, an unrelated tenant and a different membership configuration on the same generic build. Preserve one-company use. Require M4 group reconciliation through month-end with no fixed customer, company count, codes, accounts or dates. Apply SW08 and XF06 to inspected lots. Standard holds, tracing and cost controls remain mandatory in the vanilla book. Require [REST and MCP](REST_AND_MCP.md#gates) on that same candidate, including the two active extension fixtures and clean control. |

Retain and link existing ACC-01–ACC-09, N1–N5 and C01–C10 fixtures rather than creating contradictory completion claims. This catalogue extends them across the wider business coverage. No cases above are marked executed by this document.

<a id="finance-acceptance"></a>

### 13.3 Mandatory financial completeness decision

Apply the [M3 and M4 decision rule](CORE_FINANCE.md#gates) to A01–A43. The [40 procedures](finance/FINANCE_ACCEPTANCE.csv) refine the relevant checks under their existing owners. M3-T35 proves the full working book including the [22 source events](WORKED_ACCEPTANCE_CASES.md#finance-month), controlled failures, member and group results, migration, restore and reclose. M3-T36 requires the same build with real users and devices and independent financial reconciliation. Both results must be recorded before RC approval. A missing test, invalidated result or unexplained difference in required scope blocks acceptance.

M3 covers the accounting under controlled inputs for external services. FC34 and the signed operational checks stay in M4. A later receipt cannot change an issued balance. A provider retry cannot recollect money. A fiscal correction must preserve the previous statements and produce a reconciled replacement. See the [single acceptance record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence).

<a id="trading-acceptance"></a>

### 13.4 Mandatory sales and purchasing completeness decision

**M3-T35** requires [SP01–SP56](trading/TRADING_ACCEPTANCE.csv) for the approved scope. Close all [28 findings](trading/TRADING_FINDINGS.csv) with observed evidence. Account for all 145 reference outcomes, including explicit selection decisions for conditional variations. Exercise [SP56](WORKED_ACCEPTANCE_CASES.md#trading-run), SW52 and FC31 on separate books of the same candidate. Retain all applicable A, Q, FC, SW, XF and STU cases.

**M3-T36** requires SP57 on that pair with two actual users on two devices. Obtain Sales and Purchasing confirmation, independent Warehouse and Finance reconciliation, SW46, XF12 and STU12. Missing functionality, proof, rights enforcement or recovery, an unexplained difference or duplicate effect keeps M3 open.

**M4** requires SP58 before pilot entry, SP59 through four actual weeks and month-end in three companies and SP60 on the signed release pair. Preserve every existing commercial gate. Reopen any approval affected by changes. See [decision rules](CORE_SALES_AND_PURCHASING.md#gates) and [evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence).

<a id="production-acceptance"></a>

### Manufacturing and production planning acceptance

M3-T35 requires [MP01–56](production/PRODUCTION_ACCEPTANCE.csv), resolution of all 28 findings for M3, recorded coverage for 80 business outcomes and 27 posting decisions, and the [connected order](WORKED_ACCEPTANCE_CASES.md#production-run). Keep later operational results explicitly pending. M3-T36 requires MP57 with two users on two physical devices and independent Planning, Production, Quality, Warehouse and Finance decisions. Preserve all earlier gates on the same pair including Sales and Purchasing.

M4 verifies MP58–60 through deployment, four actual weeks, three companies including a working factory, month-end and the final signed pair. [Evidence rules](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#production-evidence) block approval for a missing core path, discrepancy, unresolved hold, duplicate effect, unsafe recovery or absent decision. Repeat affected checks after changes.

<a id="asset-acceptance"></a>

### Fixed asset acceptance

M3-T35 requires [FA01–56, the 28 findings and AV01–28](assets/README.md) on the same candidate as FC32 and all earlier suites. M3-T36 requires FA57 on that pair with two actual users and two physical devices, recovery after a lost response and independent functional and Finance decisions. Missing evidence, unsupported core paths, duplicate value, unexplained balances or a failed recovery block M3. Run the [worked asset case](WORKED_ACCEPTANCE_CASES.md#asset-run) separately from the other fixtures.

M4 requires FA58 before pilot entry, FA59 during four actual weeks through month-end in the same three companies and FA60 on the signed release pair. Preserve the operating factory and include an asset owner. Repeat affected tests after corrections. Follow the [Team evidence rules](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#asset-evidence).

<a id="project-acceptance"></a>

### Project management and costing acceptance

M3-T35 requires [PJ01–56](projects/PROJECT_ACCEPTANCE.csv), resolution of the M3 aspects of [all 28 findings](projects/PROJECT_FINDINGS.csv), evidence for [PV01–32](projects/PROJECT_POSTING.csv) and the [independent project ledger](WORKED_ACCEPTANCE_CASES.md#project-run). M3-T36 requires PJ57 on the identical pair with two actual users and two physical devices. Obtain Project Management, contributor, Purchasing, Warehouse, Billing and independent Finance decisions alongside all earlier decisions. Unexplained balances, unowned costs, leaked rates, orphaned or duplicated rights, failed recovery and missing evidence keep M3 open.

M4 verifies PJ58 before pilot entry, PJ59 in four actual weeks through month-end with a live project business in the three-company pilot and PJ60 on the signed release pair. Preserve every previous requirement and both timed migration rehearsals. Record [the decision and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#project-evidence).

<a id="retail-acceptance"></a>

### Retail evidence required in addition to prior gates

Use the [60 procedures, 28 findings, 32 posting decisions and assignments](retail/README.md) with Q18, A28, A31, FC32, SP55 and P3. Application outcomes remain pending.

**M3-T35 · 24 March 2027.** Require RT01–56, the M3 controls for every finding R01–28 and all RV01–32 posting or no-effect decisions on the exact candidate. Reconcile from receipt through stock, cost, settlement, bank, tax, liabilities and group reporting in both directions. Compare fresh, opening-only and full-history runs and ordinary trading with retail inactive. Retain independent expected results and signed actuals.

**M3-T36 · 26 March.** Pass RT57 on the identical pair with two actual users and two physical tills. Work disconnected for at least 60 minutes. Recover a lost reply and failed print, race a return and a coupon, reconnect and reconcile series, sync, rights, stock, custody, payout and books. Obtain cashier, store management, inventory and independent Finance decisions. A missing result or unresolved core defect blocks the conditional 31 March RC.

**M4-T01–T06 · RT58.** Start from accepted M3. Before pilot entry prove signed delivery, enabled payments and peripherals, monitoring, revocation, terminal uncertainty, backup, restore and delayed replies. No repeat capture, refund, print or sale.

**M4-T07 · RT59.** Include a trading outlet alongside the factory, asset owner and active project in the same three actual companies. Roles may overlap. Require four full weeks through actual 30 April month-end, P1–P10, signed store, stock, local and group finance reconciliation. Keep P3 for at least one hour offline on the same pair. Use a separate POS-enabled setup if a target deployment lacks tills and also test its disconnected draft. That setup cannot replace live trading evidence.

**M4-T08–T11 · RT60.** Correct findings, rerun affected checks and prove upgrade, restore, support and both timed isolated migration rehearsals including the signed pair. Require HI08 and IE04. Review readiness on 14 May. Keep 17 May 2027 conditional on evidence. Qualify deployment, providers, hardware and local fiscal approval separately.

<a id="service-acceptance"></a>

### Service acceptance · F22 and J19

[The 28 findings](service/SERVICE_FINDINGS.csv) require positive and adverse evidence under [SV01–60](service/SERVICE_ACCEPTANCE.csv). On 24 March #37 requires SV01–56, SE01–24, all 28 findings resolved, native workflows, real PostgreSQL, actual integration clients, both migration paths and independent reconciliation for enabled and support-only profiles. #38 requires SV57 on 26 March with two actual users on two physical devices and the identical Flutter and Rust pair. Missing standard functionality blocks the 31 March RC. The [worked examples](WORKED_ACCEPTANCE_CASES.md#service-run) define expected results only.

M4 verifies live operation under SV58, the four-week three-company pilot and actual April close under SV59, and signed requalification and release under SV60. A core defect reopens its M3 gate. Preserve the [five workstreams](service/SERVICE_WORKSTREAMS.csv), migration priority, existing CI budget and all earlier gates.

<a id="crm-acceptance"></a>

### CRM acceptance · F04 and J02

Require [CR01–56, CE01–20, CF01–28 and the full CRM outcome map](crm/README.md) under #37, followed by CR57 on the identical pair with two actual users and two physical devices under #38. No incomplete core workflow, unexplained difference, unauthorised disclosure or repeated effect permits M3 approval. Run CR58–60 for service operation, pilot and release. Keep all existing gates.

Exercise A04–07, A09, A32–38, A40 and A43 with the [worked CRM scenarios](WORKED_ACCEPTANCE_CASES.md#crm-run), independent business review and [exact candidate evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence).

<a id="hr-acceptance"></a>

### HR and payroll acceptance

Apply [HP01–60 and HV01–32](hr/README.md) to F27, G19 and J18 alongside A01, A20–25, A28, A31, A34–38, A40 and A43. HP01–56 and all HV decisions precede HP57 on the same paired release. Missing HR or payroll functionality blocks M3. Require independent payroll and Finance expectations, the protected provider route and both adoption modes. HP58–60 verify operated services, two consecutive complete pay cycles and month-end in the three-company pilot, historical year-end, requalification, signed upgrade and release. Follow the [decision table](CORE_HR_AND_PAYROLL.md#gates) and [existing tasks](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#hr-evidence).

<a id="rest-mcp-acceptance"></a>

### Mandatory REST and MCP decisions

Apply [RM01–24](integrations/REST_MCP_ACCEPTANCE.csv) alongside Q08–10, Q16–17 and [the integrated run](WORKED_ACCEPTANCE_CASES.md#rest-mcp-run). Both interfaces must pass on one pinned candidate with real clients, PostgreSQL, native Flutter and independently reviewed controls. M3-T35 requires RM01–20 and M3-T36 requires RM21. Missing or failed mandatory evidence blocks RC. M4 verifies operation of the accepted interfaces through RM22–24. See [owners](integrations/REST_MCP_WORKSTREAMS.csv) and [decision rules](REST_AND_MCP.md#gates).

## 14. Delivery within the existing two milestones

| Milestone | Work inside the milestone | Exit evidence |
| --- | --- | --- |
| **M3 — Team Release Candidate** | Require [complete service](CORE_SERVICE.md#gates) through SV57 and SE01–24. Require [complete CRM](#crm-acceptance) through CR57, including CE01–20. Require [REST and MCP](#rest-mcp-acceptance) through RM21. Require RT01–57 and RV01–32 including independent acceptance. Refresh current app/backend baseline; map this specification to existing capabilities; approve independent profiles and expected results; implement missing approved Team workflows and accounting/stock contracts; qualify enabled modules and source paths; integrate UI/reports/migration. | Candidate-specific traceability from requirement to code/fixture/result, no unresolved blocking financial differences, backend integration and selected native/device evidence. [Project management and costing](#project-acceptance), [fixed assets](#asset-acceptance), [manufacturing and planning](#production-acceptance), [sales and purchasing](#trading-acceptance), [financial completeness](#finance-acceptance), [stock and warehouse completeness](#stock-acceptance), [Rust and Flutter extension acceptance](EXTENSION_FRAMEWORK.md#decision) and [Atlas Studio](ATLAS_STUDIO.md#decision) must all pass before RC sign-off. |
| **M4 — Team 1.0** | Require accepted M3 service and SV58–60. Reopen M3 for a core failure. Require accepted CRM and CR58–60. Require accepted M3 interfaces and RM22–24. Require RT58–60 including the live outlet. Pilot-driven corrections, multi-user real business/accountant reconciliation, upgrade/restore/deployment/support readiness and final release pairing. | Accepted pilot/period-end evidence, operational readiness and signed release checklist for the declared product scope. Require accepted M3 projects and fixed assets, PJ58–60, FA58–60, MP58–60, SP58–60 and accepted M3 factory, trading, finance, stock, extension and Studio evidence, STU13–STU15, the signed application inventory, SW47–48, independent warehouse and accountant sign-off and requalification of every affected change. |

The broad common-business functional target is retained, with country/specialist exclusions now explicit. Grouping work into two milestones does not imply it is small, already present or deliverable by an invented date. Baseline, modules, posting families and P0–P7 are internal work packages, not new milestones. Declare the optional modules selected for each candidate and qualify their common posting paths. Publish only the capabilities proved for the selected profile.

Use the ordered work groups and candidate scope record in [the Team delivery plan](../team/TEAM_FIRST_DELIVERY_PLAN.md). M3 implementation must address the included common core and selected distribution/commercial workflows; optional modules are declared and qualified, and unsupported paths remain visible. A feature list is never completion evidence.

Run relevant local tests with each behavioural change. Use one planned coordinated manual GitHub validation round per candidate milestone; additional runs only for failures, changed candidates or checks unavailable locally. Avoid duplicate unit suites and unchanged native matrices. No new automatic CI is needed for writing this specification. Dedicated Solo UX/release work stays deferred while preserving existing offline functionality and shared correctness fixes.

The [worked cases](WORKED_ACCEPTANCE_CASES.md) refine these gates. Dedicated [Solo owner trials](WORKED_ACCEPTANCE_CASES.md#q19) follow Team. Declare company activation separately from mandatory product qualification and P3. Keep the four-week pilot through month-end and all P1–P10 evidence.

<a id="stock-acceptance"></a>

**Stock and warehouse acceptance.** The [release decisions](CORE_STOCK_AND_WAREHOUSE.md#gates) and [SW procedures](stock/README.md) extend A01–A43. M3-T35 verifies SW01–SW45, SW50–SW52 and the selected M3 paths of SW49. M3-T36 completes SW46 with two real users on two devices, independent Warehouse and Finance decisions and the same approved client, pin, schema, policy and package set. Preserve the separate FC and XF obligations. Missing core capability, unexplained balances, absent evidence or unsafe concurrency keep M3 open. M4-T07 and T11 require SW47 and SW48 including enabled live interfaces and retests. No mandatory M3 work moves to the pilot.

**Studio acceptance.** M3-T28 and T29 deliver the native workspace. T35 verifies STU01–STU11 and T36 requires STU12 on that same pair. M4-T01–T11 preserve that acceptance and verify signed operation, pilot observations and affected retests through STU13–STU15. Any missing mandatory check blocks the relevant decision. Use the [canonical task record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence).

**Extension acceptance.** [M3-T28](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#task-m3-t28) integrates the working framework. T35 requires XF01–XF11 on the pinned candidate. T36 requires XF12 and independent review. Missing evidence blocks M3. M4-T01–T11 verify the signed profile, operational safety, the existing pilot, upgrades and affected retests before release. See [evidence and owners](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#extension-evidence).

**Finance acceptance.** Exercise the [candidate procedure](finance/README.md) with the actual client, matching backend pin and PostgreSQL. Reconcile gross and net results and all applicable reports. M4 requires the same financial controls during the signed four-week three-company pilot through month-end. Financial completeness cannot be deferred from M3 to that pilot.

**Multi-company acceptance.** Deliver J14 and REP29 under [the existing M3/M4 tasks](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#company-evidence). M3 implements all core functionality and qualifies the three-company scenarios plus independent tenant and single-company regression. M4 requires the same functions on the signed four-week three-company pilot through month-end, with independent accountant review and no unexplained differences. Scope declaration cannot defer group features.

**Commercial acceptance.** Apply [M3 and M4 qualification](INSIGHT_BUSINESS_WORKFLOWS.md#qualification) with M3-T09/T10/T27, Q03/Q05/Q11–Q16 and the existing signed pilot. Qualify both settlement routes in the reference profile. Record any controlled exercise separately from live use. Include conversion, preserved history and open obligations in migration evidence. Use [the historical continuity tests](HISTORICAL_IMPORT.md#hi06) to verify residual obligations.

**Transport acceptance.** Use the [Insight process and acceptance ownership](TRANSPORT_PROCESS_AND_ROUTES.md#qualification) with M3-T25/T26 and the existing [Q13 examples](WORKED_ACCEPTANCE_CASES.md#q13). Prove the distribution reference profile through closure, late adjustments and independent financial reconciliation. M4 repeats the process on the signed pilot build through month-end. A successful driver stop or a working direct delivery alone cannot satisfy A41.

**Desktop acceptance.** M3-T29 owns DT01–DT14 with T07, T23, T24, T28 and T34–T36. Deliver functional Windows desktop evidence and qualify every additional claimed target. M4-T06–T11 repeat the signed-build, permission, operational, release and month-end checks on the commercial profile. Track results under A31, A34, A35, A38 and A40 alongside the existing worked cases. See the [desktop evidence record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#desktop-evidence).

**Trading acceptance.** [The existing five workstreams](../team/TEAM_FIRST_DELIVERY_PLAN.md#trading-delivery) own SP01–SP60 within M3/M4. The independent Sales and Purchasing decision supplements all existing release decisions. Retain Team first, native Flutter and the [manual-only CI policy](../CI_POLICY.md).

## 15. Decisions and missing evidence to resolve during implementation

The specification is actionable without pretending that company configuration is known. Resolve these against a concrete posting/profile proposal and fixture pack, not by guessing account numbers:

1. **Common policies.** Record enabled business events, inventory profiles, physical and financial recognition, adjustments and selected optional modules. Prove configuration changes preserve earlier facts.
2. **Qualification.** Obtain independent account and voucher expectations for every active profile. Keep source-specific validation with the authorised deployment owner. Demand specific missing evidence without requiring a broad extraction for product development.
3. **Method-specific valuation:** Preserve existing methods and approve exact rules for provisional/negative stock, late costs, standard-cost variance and moving-average differences before activating each new path.
4. **Document policy:** Select mixed signed invoice versus linked invoice/credit representation and generic numbering/tax defaults, without forcing a second order. Country-specific fiscal/tax adapters are deferred.
5. **Required profiles and selection.** Freeze factory, fixed asset and project profiles, including subcontracting, quality, project budgeting, asset books and recognition policies. Require standard retail. Select wider budgeting and other additional modules separately. Require native payroll and controlled provider import separately under F27, with explicit period ownership.
6. **Migration evidence:** Choose opening/history continuity scope, source availability and reconciliation thresholds. Explain missing legacy detail without manufacturing it.
7. **Measured release budgets:** Set performance, backup/restore and recovery objectives from representative workloads and supported target devices.

These are qualification inputs, not evidence that the underlying requirements are optional. The companion decision/evidence file states which conclusions were observed in source and which are Atlas design requirements.

## 16. Reference links

- [ERPNext v16.64.2 release](https://github.com/frappe/erpnext/releases/tag/v16.64.2).
- [Pinned ERPNext source](https://github.com/frappe/erpnext/tree/0ff50b0e620615441e7af81eafc6be14661f6bbf).
- [Official ERPNext version 16 overview](https://frappe.io/erpnext/version-16).
- [Current architecture](../evolution/BTL_Rust_ERP_Architecture_v0_1.md).
- [Team delivery plan](../team/TEAM_FIRST_DELIVERY_PLAN.md).
- Historical research and private mapping records remain subject to [the provenance review](INDEPENDENT_ENGINEERING.md#checks). Keep accepted product tests independent of deployment extracts.
