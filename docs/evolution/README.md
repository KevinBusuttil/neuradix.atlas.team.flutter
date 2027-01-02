# Atlas architecture and implementation

**Team M3 · Specification 1.22 · 2 January 2027.** [Customer support, field service and maintenance](../specification/CORE_SERVICE.md) are mandatory. Require [native Flutter](../specification/USER_FUNCTIONAL_SPECIFICATION.md#service-workflows), [Rust and PostgreSQL controls](../specification/CORE_SERVICE.md#authority), [SV01–57 and SE01–24](../specification/service/README.md) on the paired candidate, including the desk with dispatch disabled. M4 verifies live operation, pilot close and release under SV58–60. Preserve migration first, five streams and minimal manual CI. Acceptance is pending.

**Team M3 · Specification 1.21 · 2 January 2027.** [CRM completeness](../specification/CORE_CRM.md#gates) is mandatory. Require [native Flutter workflows](../specification/USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows), [Rust authority](../specification/crm/CRM_COMMANDS.md), CR01–57 and CE01–20 on one paired candidate. M4 verifies live operation under CR58–60. [Task evidence](phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence) · [Five workstreams](../team/TEAM_FIRST_DELIVERY_PLAN.md#crm-delivery). Implementation and acceptance remain pending.

**Team M3 · Specification 1.20 · 2 January 2027.** [Complete HR, native Malta payroll and EU coverage controls](../specification/CORE_HR_AND_PAYROLL.md#gates) are mandatory alongside REST and read-only MCP. Require [H01–H08](../specification/USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows), [G19](../specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#hr-authority) and [HP01–57 and HV01–32](../specification/hr/README.md) on the paired Flutter and Rust/PostgreSQL candidate. M4 verifies HP58–60 through service operation, two consecutive pay cycles, month-end and signed release. Keep migration first, five streams and manual candidate CI. Employer activation is separate. Acceptance remains pending.

**Team M3 · Specification 1.18 · 2 January 2027.** [POS and retail management](../specification/CORE_POS_AND_RETAIL.md#gates) is mandatory for Team RC. Enable per company. Require [RT01–57 and RV01–32](../specification/retail/README.md) with the pinned Flutter and Rust pair. M4 requires RT58–60, live outlet month-end, P3 and signed release checks. Keep [existing tasks and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#retail-evidence), migration priority, five workstreams and minimal manual CI. Solo delivery stays deferred. Acceptance is pending.

**Team M3 · Specification 1.17 · 2 January 2027.** [Project management and costing](../specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates) are mandatory for M3. [Native Flutter workflows](../specification/USER_FUNCTIONAL_SPECIFICATION.md#project-workflows) · [Technical requirements](../specification/projects/PROJECT_COMMANDS.md) · [60 checks](../specification/projects/README.md) · [Existing tasks](../specification/projects/PROJECT_WORKSTREAMS.csv). Company activation is configurable. Implementation and acceptance remain pending.

**Team M3 · Specification 1.16 · 2 January 2027.** [Fixed asset completeness](../specification/CORE_FIXED_ASSETS.md#gates) is mandatory. [Native Flutter workflows](../specification/USER_FUNCTIONAL_SPECIFICATION.md#asset-workflows) · [Technical requirements](../specification/assets/ASSET_COMMANDS.md) · [60 checks](../specification/assets/README.md) · [Existing tasks](../specification/assets/ASSET_WORKSTREAMS.csv). Company activation is configurable. Implementation and acceptance remain pending.

**Team M3 · Specification 1.15 · 2 January 2027.** [Manufacturing and planning completeness](../specification/CORE_MANUFACTURING_AND_PLANNING.md#gates) is mandatory. [Commands](../specification/production/PRODUCTION_COMMANDS.md) · [Acceptance](../specification/production/README.md) · [Task mapping](../specification/production/PRODUCTION_WORKSTREAMS.csv). Qualify native Flutter against the pinned Rust host. Require MP01–57 before the RC and MP58–60 in M4. Retain five workstreams and minimal manual CI.

**Required for Team 1.0 · Specification 1.14.** [Independent engineering](../specification/INDEPENDENT_ENGINEERING.md) · [Inventory Profiles](../specification/INVENTORY_PROFILES.md) · [Historical import](../specification/HISTORICAL_IMPORT.md). Protect independent design and private source boundaries. M3 qualifies both import modes, restart and reconciliation on the actual candidate. M4 proves live operation, two isolated rehearsals and cleared distribution. Keep the two milestones, five parallel streams, conditional 17 May 2027 target and existing manual CI only.

Atlas now has two complete Flutter applications. Each integrates the former
Core runtime/UI and Hub ERP source inside one application package. Solo and
Team have distinct interfaces and installation identities.

| Document | Purpose |
| --- | --- |
| [Product specification](../specification/README.md) | Version 1.18 · functional/technical requirements, business priorities and source/acceptance registers |
| [Sales and purchasing completeness](../specification/CORE_SALES_AND_PURCHASING.md#gates) | Mandatory M3 journeys, [60 procedures](../specification/trading/README.md) and [approval evidence](phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence) |

| [Stock and warehouse completeness](../specification/CORE_STOCK_AND_WAREHOUSE.md#gates) | Mandatory M3 physical and financial stock, [52 checks](../specification/stock/README.md) and [stock evidence](phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence) |
| [Atlas Studio](../specification/ATLAS_STUDIO.md) | Mandatory M3 native workspace, [prototype and mockups](../specification/ATLAS_STUDIO.md#design) and [M3/M4 decisions](phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence) |
| [Application extension framework](../specification/EXTENSION_FRAMEWORK.md) | Mandatory M3 Rust and native Flutter extensions, including the independent lot inspection case |
| [Financial completeness](../specification/CORE_FINANCE.md#gates) | Mandatory M3 working books, [40 finance checks](../specification/finance/README.md) and independent M4 close |
| [Multi-company core](../specification/MULTI_COMPANY.md) | Company workspaces, shared masters, intercompany trade, consolidation and proof inside M3 and M4 |
| [Customer Rebates and Insight business workflows](../specification/INSIGHT_BUSINESS_WORKFLOWS.md) | Primary commercial workflow, free-text billing and profile-dependent controls in existing M3/M4 tasks |
| [Team delivery priority](../team/TEAM_FIRST_DELIVERY_PLAN.md) | Active Team RC/GA order, deferred Solo work and next bounded increment |
| [Architecture](BTL_Rust_ERP_Architecture_v0_1.md) | Revision 0.10: integrated applications, edition responsibilities, Solo's non-finance audience and the wider financial/Rust target |
| [Implementation plan](Neuradix_Atlas_Evolution_Implementation_Plan.md) | Revision 1.8: M0 consolidation, P0–P7 sequence and owner/accountant acceptance |
| [Consolidation status](CONSOLIDATION_STATUS.md) | Imported revisions, implemented code, executed checks and remaining work |
| [Accounting baseline](ACCOUNTING_BASELINE_CASES.md) | Preserved ACC-01–ACC-09, original costs, counts, write-downs and reconciliation |
| [Phase 0 execution prompt](CLAUDE_CODE_PHASE_0.md) | Next bounded baseline task; includes owner usability and accountant handover |

## Repository responsibilities

| Repository | Responsibility |
| --- | --- |
| [Solo](https://github.com/KevinBusuttil/neuradix.atlas.solo.flutter) | Complete local/offline owner app; identical shared specification, architecture and plan |
| [Team](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter) | Complete collaborative app with business/finance interfaces; canonical shared specification, architecture and plan |
| [Team backend](https://github.com/KevinBusuttil/neuradix-atlas-team-backend) | Existing Rust/PostgreSQL Team authority and sync service; future shared Rust work |
| Legacy [Core](https://github.com/KevinBusuttil/mercantis.core.flutter) / [Hub](https://github.com/KevinBusuttil/mercantis.hub.flutter) | Historical sources and compatibility reference; new product work belongs in the edition repositories |

Core means `lib/platform/core` and `lib/platform/core_ui` in the integrated apps.
Hub means their ERP modules, workflows and reports. Those internal names and
persisted identifiers remain stable. There is no separately released Dart Core
framework and no additional shared Flutter repository to maintain.

Shared logic is intentionally duplicated in the two edition repositories. Make
paired changes, link companion commits and compare the shared-source allowlist
with `python3 tool/check_shared_sources.py /path/to/companion`. Keep the specification, plan
and architecture identical in both; do not silently fork accounting rules.

## Product acceptance

Solo is for business-minded people without finance knowledge. Daily operation,
setup, corrections and report preparation must not require a finance person.
An accountant later reviews reports; that does not make the accountant a
prerequisite for operating Solo. Use representative non-finance owners to test
this requirement. Optional advanced access must not complicate their default
journey. Solo remains fully local/offline for its supported everyday work.

Team supports fuller business operations and accountants/CFOs while retaining
approachable workflows. Its role/view-specific presentation never grants posting
permissions or bypasses server authority. The established offline POS contract
is retained.

## Next bounded work

Start M3 Team RC with the consolidation evidence and a short Team/backend
baseline refresh, then continue eligible implementation. M3 and M4 Team 1.0 are
the two active milestones; P0–P7 work packages are internal engineering tasks.
Use the Team delivery plan and manual milestone CI policy. Retain Solo-only work
as deferred; a standalone P0 audit is available only when that is the task. M0 does not complete the entire preservation baseline or the
owner usability requirements. The existing [commercialisation plan](../COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
and [Team release evidence](../team/TEAM_1_0_SCOPE_AND_PILOT.md) retain their gates;
historical results and platform identities in legacy documents must be refreshed
for the new apps. Follow [CI policy](../CI_POLICY.md) for proportionate validation.

Keep customer deployment dates, real datasets and source mappings outside these
shared public product documents. Use neutral requirements and synthetic fixtures.
