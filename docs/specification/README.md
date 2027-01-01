# Atlas product specification

**Version 1.13 · 1 January 2027.** Requirements and source evidence, not a declaration of implemented or accepted features.

**M3 requires [sales and purchasing completeness](CORE_SALES_AND_PURCHASING.md#gates).** Qualify the entire order-to-cash and procure-to-pay chain on the same candidate as the other mandatory gates. [60 procedures](trading/TRADING_ACCEPTANCE.csv) and [145 outcomes](trading/TRADING_COVERAGE.csv) refine existing tasks. Implementation evidence is pending.

**[Atlas Studio](ATLAS_STUDIO.md) is mandatory for M3.** Deliver the native Flutter designer and the underlying Rust and Flutter framework on the same candidate. [Design references](ATLAS_STUDIO.md#design) include the offline walkthrough and both mockups. [Acceptance](ATLAS_STUDIO.md#decision) remains pending.

**M3 requires [stock and warehouse completeness](CORE_STOCK_AND_WAREHOUSE.md#gates).** Qualify physical work and cost history through independent Warehouse and Finance review alongside the mandatory extension and finance contracts. [Evidence and owners](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence) remain open.

**M3 requires the [Rust and Flutter extension framework](EXTENSION_FRAMEWORK.md).** Deliver working private applications on a common release, including custom DocTypes, server rules and native UI. [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance) remain open under [existing tasks](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#extension-evidence).

**M3 requires financial completeness before RC approval.** Run the full finance workflow on the paired native Flutter client and Rust/PostgreSQL server. The [decision rule](CORE_FINANCE.md#gates) distinguishes implementation, current candidate results and M4 pilot evidence. Financial sign-off remains open.

| Document | Purpose |
| --- | --- |
| [User functional specification and screens](USER_FUNCTIONAL_SPECIFICATION.md) | Edition 1.11 with 82 proposed modern screen families, role navigation, fields/actions/states, reports, journeys and acceptance; Team first and Solo later |
| [Sales and purchasing](CORE_SALES_AND_PURCHASING.md) | [User journeys](USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#trading-authority), [commands](trading/TRADING_COMMANDS.md) and [the integrated example](WORKED_ACCEPTANCE_CASES.md#trading-run) |
| [Trading acceptance](trading/README.md) | [28 findings](trading/TRADING_FINDINGS.csv), [workstream assignments](trading/TRADING_WORKSTREAMS.csv), [inputs and results](trading/TRADING_SCENARIOS.json) and [approvals](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence) |
| [Stock and warehouse management](CORE_STOCK_AND_WAREHOUSE.md) | [User workflows](USER_FUNCTIONAL_SPECIFICATION.md#stock-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#stock-authority), [command rules](stock/STOCK_COMMANDS.md) and [worked warehouse run](CORE_STOCK_AND_WAREHOUSE.md#sw-section-19) |
| [Stock acceptance](stock/README.md) | [52 checks](stock/STOCK_ACCEPTANCE.csv), [97 stock and 18 related outcomes](stock/STOCK_COVERAGE.csv), [example inputs](stock/STOCK_SCENARIOS.json) and [five workstreams](stock/STOCK_WORKSTREAMS.csv) |
| [Atlas Studio](ATLAS_STUDIO.md) | [Interactive prototype](studio/Atlas_Studio.html), [designer](studio/Atlas_Studio_Designer.png), [sales user](studio/Atlas_Sales_User.png), [15 checks](ATLAS_STUDIO.md#acceptance) and [ownership](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence) |
| [Application extension framework](EXTENSION_FRAMEWORK.md) | [User workflows](USER_FUNCTIONAL_SPECIFICATION.md#extension-workflows), [technical authority](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#extension-authority), package lifecycle, Rust handlers, Flutter components and same-build acceptance |
| [Core finance](CORE_FINANCE.md) | Binding posting, settlement, tax, currency, finance reports, repair and financial close requirements. [Finance screens](USER_FUNCTIONAL_SPECIFICATION.md#finance-workflows) |
| [Finance acceptance](finance/README.md) | [40 checks](finance/FINANCE_ACCEPTANCE.csv), [136 outcomes](finance/FINANCE_COVERAGE.csv), [worked month](finance/CORE_FINANCE_MONTH.json) and [task ownership](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence) |
| [Multi-company operations and group reporting](MULTI_COMPANY.md) | Required Team core. Company switching, simultaneous native workspaces, isolated books, shared masters, paired trade, consolidated statements and eliminations. [Acceptance examples](MULTI_COMPANY.md#examples) |
| [Customer Rebates and Insight business workflows](INSIGHT_BUSINESS_WORKFLOWS.md) | Primary CRA workflow, compatible history, Finance review and settlement, free-text billing, pricing, credit, inventory and selected controls. [Existing tasks](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#insight-evidence) |
| [Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md) | Insight operating model for BP06. Transport Plan, route, warehouse verification, driver evidence, cashier and supervisor closure in M3/M4. |
| [Desktop workflows](DESKTOP_WORKFLOWS.md) · [Five proposed desktop views](screens/desktop/README.md) | Native Flutter keyboard, grids, Excel transfer, windows, monitors, authorised output and DT01–DT14 acceptance in M3/M4 |
| [Worked acceptance cases](WORKED_ACCEPTANCE_CASES.md) | Q01–Q18 refine Team qualification. Q19 preserves later Solo owner testing. Includes numerical examples, required failure handling and evidence boundaries. |
| [Visual and interaction design](VISUAL_DESIGN_SYSTEM.md) | Required Revolut Business-inspired original Atlas UI; light/dark themes, typography, components, responsive behaviour and UI acceptance |
| [Structured screen register](screens/SCREEN_REGISTER.csv) | 72 Team and 10 later Solo screen families, scope and requirement references |
| [ERPNext screen traceability](screens/ERPNext16_Screen_Traceability.csv) | 475 pinned objects with 20 primary workflows mapped, including five transport references. Blanket Order now belongs to common trade. Qualification remains open. |
| [Functional and technical specification](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md) | User journeys, edition interfaces, common business scope, AX-compatible GL, stock/cost history, technical contracts and acceptance |
| [Initial common posting profile](INITIAL_COMMON_POSTING_PROFILE.md) | Configuration/usage-informed qualification order; returns, payable rebates, conversion, interunit stock and costing profiles |
| [Posting qualification findings](POSTING_QUALIFICATION_FINDINGS.md) | Follow-up conclusions, evidence states and bounded implementation handoff |
| [First-profile role selection](Initial_Common_Posting_Profile.csv) | Generic role/context selection with aggregate-only or complete-output review state; source fixtures and execution pending |
| [Business workflow priorities](BUSINESS_WORKFLOW_PRIORITIES.csv) | Eleven generic priority groups, with requirement and qualification references |
| [ERPNext 16 retention register](ERPNext16_Feature_Retention_Register.csv) | 281 non-child DocTypes and 194 reports from pinned v16.64.2; retained, optional and deferred scope |
| [Common AX posting register](AX2012_Common_Posting_Coverage_Register.csv) | 207 selected common/optional/priority roles; reference candidates, not a demand to implement every AX enum |
| [Extension capabilities](EXTENSION_CAPABILITY_REGISTER.csv) | Reusable distribution, commercial and adoption capabilities; private source names omitted |
| [AX settings and usage extraction](AX2012_DATA_COLLECTION.md) | Read-only SQL and instructions to qualify actual posting profiles/types during M3 |
| [Source baseline and decisions](SOURCE_BASELINE_AND_DECISIONS.md) | What was inspected, what was inferred and which configuration/voucher evidence is still missing |

The [Team delivery plan](../team/TEAM_FIRST_DELIVERY_PLAN.md) controls implementation order: **M3 Team RC → M4 Team 1.0**. Dedicated Solo delivery waits; its non-finance-owner and local/offline contracts remain. Architecture revision 0.10 and evolution plan 1.8 retain the existing financial, history and recovery requirements.

Team is the canonical publication location; Solo carries identical specification, architecture and plan copies. The backend links this specification and maintains a focused implementation mapping. Update shared documents together rather than creating edition-specific accounting rules.

Use domain names in code, API routes, schemas, flags, tests, UI and GitHub labels. Real customer identity, posting setup, source mappings, data and live-deployment evidence belong in separately controlled configuration and deployment records. The first live customer uses the same commercial Atlas Team build. Country implementations and specialist AX paths remain deferred.

The common core and selected priority workflows require explicit implementation and acceptance. Optional-module selection is recorded in M3; full ERPNext retention and AX source inventories are not automatic release gates. Preserve existing working capabilities and history. Static source inspection cannot establish numerical parity with a configured AX installation.

Follow [minimal CI policy](../CI_POLICY.md): local checks while working, one planned coordinated manual hosted round at each milestone candidate, extra runs only when justified. Documentation publication requires no hosted CI and does not change application behaviour.
