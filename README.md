# Neuradix Atlas Team

**Team M3 · Specification 1.22 · 2 January 2027.** [Customer support, field service and maintenance](docs/specification/CORE_SERVICE.md) are mandatory. Require [native Flutter](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#service-workflows), [Rust and PostgreSQL controls](docs/specification/CORE_SERVICE.md#authority), [SV01–57 and SE01–24](docs/specification/service/README.md) on the paired candidate, including the desk with dispatch disabled. M4 verifies live operation, pilot close and release under SV58–60. Preserve migration first, five streams and minimal manual CI. Acceptance is pending.

**Team M3 · Specification 1.21 · 2 January 2027.** [CRM completeness](docs/specification/CORE_CRM.md#gates) is mandatory. Require [native Flutter workflows](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows), [Rust authority](docs/specification/crm/CRM_COMMANDS.md), CR01–57 and CE01–20 on one paired candidate. M4 verifies live operation under CR58–60. [Task evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence) · [Five workstreams](docs/team/TEAM_FIRST_DELIVERY_PLAN.md#crm-delivery). Implementation and acceptance remain pending.

**Team M3 · Specification 1.20 · 2 January 2027.** [Complete HR, native Malta payroll and EU coverage controls](docs/specification/CORE_HR_AND_PAYROLL.md#gates) are mandatory alongside REST and read-only MCP. Require [H01–H08](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows), [G19](docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#hr-authority) and [HP01–57 and HV01–32](docs/specification/hr/README.md) on the paired Flutter and Rust/PostgreSQL candidate. M4 verifies HP58–60 through service operation, two consecutive pay cycles, month-end and signed release. Keep migration first, five streams and manual candidate CI. Employer activation is separate. Acceptance remains pending.

**Team M3 · Specification 1.19 · 2 January 2027.** The [REST API and read-only MCP server](docs/specification/REST_AND_MCP.md#gates) are mandatory for Team RC. [Existing tasks and evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#rest-mcp-evidence) require RM01–21 in M3 and RM22–24 for M4. Keep migration first, five streams, local checks and minimal manual CI. Acceptance is pending.

**Team M3 · Specification 1.18 · 2 January 2027.** [POS and retail management](docs/specification/CORE_POS_AND_RETAIL.md#gates) is mandatory for Team RC. Enable per company. Require [RT01–57 and RV01–32](docs/specification/retail/README.md) with the pinned Flutter and Rust pair. M4 requires RT58–60, live outlet month-end, P3 and signed release checks. Keep [existing tasks and evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#retail-evidence), migration priority, five workstreams and minimal manual CI. Solo delivery stays deferred. Acceptance is pending.

**Team M3 · Specification 1.17 · 2 January 2027.** [Project management and costing](docs/specification/CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates) are mandatory for M3. [Native Flutter workflows](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#project-workflows) · [Technical requirements](docs/specification/projects/PROJECT_COMMANDS.md) · [60 checks](docs/specification/projects/README.md) · [Existing tasks](docs/specification/projects/PROJECT_WORKSTREAMS.csv). Company activation is configurable. Implementation and acceptance remain pending.

**Team M3 · Specification 1.16 · 2 January 2027.** [Fixed asset completeness](docs/specification/CORE_FIXED_ASSETS.md#gates) is mandatory. [Native Flutter workflows](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#asset-workflows) · [Technical requirements](docs/specification/assets/ASSET_COMMANDS.md) · [60 checks](docs/specification/assets/README.md) · [Existing tasks](docs/specification/assets/ASSET_WORKSTREAMS.csv). Company activation is configurable. Implementation and acceptance remain pending.

**Team M3 · Specification 1.15 · 2 January 2027.** [Manufacturing and planning completeness](docs/specification/CORE_MANUFACTURING_AND_PLANNING.md#gates) is mandatory. [Commands](docs/specification/production/PRODUCTION_COMMANDS.md) · [Acceptance](docs/specification/production/README.md) · [Task mapping](docs/specification/production/PRODUCTION_WORKSTREAMS.csv). Qualify native Flutter against the pinned Rust host. Require MP01–57 before the RC and MP58–60 in M4. Retain five workstreams and minimal manual CI.

**Team M3 · Specification 1.14.** [Independent engineering](docs/specification/INDEPENDENT_ENGINEERING.md) · [Inventory Profiles](docs/specification/INVENTORY_PROFILES.md) · [Historical import](docs/specification/HISTORICAL_IMPORT.md). [M3/M4 decisions](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#independent-evidence) retain the five streams, 17 May 2027 conditional target and minimal manual CI. Verification remains pending.

**Team M3 requires sales and purchasing completeness.** [Specification 1.13](docs/specification/CORE_SALES_AND_PURCHASING.md#gates) · [Native Flutter workflows](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows) · [60 checks](docs/specification/trading/README.md) · [Team decisions](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence). Application evidence remains pending across the existing five workstreams. Keep manual CI.

**M3/M4 task status:** [47-task register and actual test evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md) · [M3 Team RC tasks](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1) · [M4 Team 1.0 tasks](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2).
M3: 3 completed, 28 partial, 5 outstanding tasks. M4: 0 completed, 7 partial, 4 outstanding. Neither milestone is complete. These counts are not an effort-weighted percentage. Team is canonical; Solo delivery remains deferred. CI stays manual-only.

**Current delivery priority: Team first.** See the
[Team delivery plan](docs/team/TEAM_FIRST_DELIVERY_PLAN.md) for the active Team
RC/GA sequence and next increment. Dedicated Solo development and release work
are deferred; its product guarantees and necessary shared maintenance remain.

A complete Flutter ERP application for collaborative businesses, their operators,
accountants and CFOs. Team has a business overview, operational workspaces and
financial reporting, with simpler owner views still available. Official shared
posting is confirmed by the existing Atlas Team backend; the established offline
POS contract is retained.

This repository integrates the former `mercantis.core.flutter` runtime/UI and
`mercantis.hub.flutter` application in one package. The companion
[Atlas Solo application](https://github.com/KevinBusuttil/neuradix.atlas.solo.flutter)
has its own repository and a plain-language interface for non-finance owners.

For Team setup, prepare a business profile and connect to the backend, or use an
existing company invitation. A missing Team session cannot enable local official
posting. See the [backend](https://github.com/KevinBusuttil/neuradix-atlas-team-backend)
and the pinned protocol in `tool/team_backend.pin`; no server deployment is
performed by this repository consolidation.

## Product requirements and delivery

**Atlas Studio is mandatory for M3.** [Workspace and technical contract](docs/specification/ATLAS_STUDIO.md) · [Prototype and mockups](docs/specification/ATLAS_STUDIO.md#design) · [Acceptance record](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence). Native execution and approval are pending.

**Stock and warehouse completeness is mandatory for M3.** Follow [the stock contract](docs/specification/CORE_STOCK_AND_WAREHOUSE.md), [SW01–SW52](docs/specification/stock/README.md) and [the evidence record](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence). Require separate warehouse and finance sign-off on the same pinned candidate as the Rust and Flutter extension checks. Approval is pending.

**Rust and Flutter extensions are mandatory for M3.** Follow the [application contract](docs/specification/EXTENSION_FRAMEWORK.md) and [M3/M4 evidence record](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#extension-evidence). Implementation and qualification remain open.

**Financial completeness is mandatory for M3 Team RC.** The [financial contract](docs/specification/CORE_FINANCE.md#gates), [worked checks](docs/specification/finance/README.md) and [task evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence) require a reproducible financial close on the native Flutter and pinned Rust/PostgreSQL candidate. Sign-off remains pending. M4 includes independent member and group reconciliation during the existing pilot.

The [functional and technical specification](docs/specification/README.md)
defines the retained ERPNext 16 business features, common policy-driven posting
scope and detailed stock/cost history. [Business priorities](docs/specification/BUSINESS_WORKFLOW_PRIORITIES.csv)
and the [Team delivery plan](docs/team/TEAM_FIRST_DELIVERY_PLAN.md#specification-and-implementation-order)
keep execution within M3 Team RC and M4 Team 1.0. Country implementations outside F27 and
specialist regional paths are deferred. These are target requirements, not completed
feature claims. Code, labels and fixtures use generic business names; the first
live customer uses the commercial Team build with separate deployment configuration.

## Current implementation and plan

Start with the [architecture and implementation guide](docs/evolution/README.md).
The [architecture revision 0.10](docs/evolution/BTL_Rust_ERP_Architecture_v0_1.md)
and [plan revision 1.8](docs/evolution/Neuradix_Atlas_Evolution_Implementation_Plan.md)
record the edition split and the continuing M0/P0–P7 programme.
[Consolidation status](docs/evolution/CONSOLIDATION_STATUS.md) distinguishes actual
merged code and validation from future work.

The companion Solo application's acceptance rule is firm: a non-finance owner must be able to set up and
operate the business, correct mistakes and prepare the accountant's reports
using the app's guidance without needing a finance person. The current Solo owner
interface is the starting implementation; representative-user acceptance and
complete period-qualified accountant handover remain planned work.

## Run and validate

Use Flutter 3.44.0, matching CI:

```bash
flutter pub get --enforce-lockfile
flutter run
flutter analyze
flutter test --exclude-tags=team-e2e --concurrency=2 --timeout=2m
python3 tool/check_shared_sources.py /path/to/neuradix.atlas.solo.flutter
```

This repository defaults to Team via `lib/edition/edition_defaults.dart`.
Use the Solo repository for local Solo builds. Both use the internal package name
`neuradix_atlas_app` to keep common source compatible. There is no Core Git
package dependency, local multi-repository workspace or framework build step.

## Source layout

| Path | Responsibility |
| --- | --- |
| `lib/main.dart`, `lib/atlas_app.dart` | Application startup and edition-aware routing |
| `lib/edition` | Fixed build edition and posting-authority guard |
| `lib/experience/solo`, `lib/experience/team` | Distinct home experiences |
| `lib/platform/core` | Integrated metadata, document, storage and workflow engine |
| `lib/platform/core_ui` | Integrated Flutter UI/runtime components |
| `lib/modules`, `lib/ledger`, `lib/screens` | Preserved ERP features, calculations and workflows |
| `test/platform`, `test/edition`, `test` | Imported Core tests, edition checks and existing ERP regression tests |

New native identity: `com.neuradix.atlas.team`; display name: Neuradix Atlas Team.
Android, iOS/iPadOS, macOS and Windows runners are retained. Historical build
results do not prove these new identities on hardware. See the [transition and
validation notes](docs/evolution/CONSOLIDATION_STATUS.md) before moving existing
books, and the [Solo and Team release gates](docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md).

Preserved modules include selling, buying, stock, accounting, CRM, banking,
reporting and the optional specialist workflows already in Hub. Their existing
identifiers and financial behaviour remain stable. The Rust evolution and
stock-closing enhancements are separate later work packages.

## Maintenance

Apply shared financial/runtime/protocol fixes to both edition repositories,
link the companion commits and run the shared-source comparison. Separate
repositories intentionally require paired maintenance; do not reintroduce a
separate Flutter framework simply to avoid making the second change.

CI is temporarily manual-only: frequent local checks and one planned hosted
validation round for each of the two active Team milestones (RC and 1.0).
Milestone acceptance runs the combined unit suite once with pinned backend E2E
and security checks; native builds select a platform. Solo's extra release gate
and marketing renders remain explicit. See [CI policy](docs/CI_POLICY.md). The existing
[commercialisation plan](docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md) and
[Solo user guides](docs/solo/README.md) remain reference material; refresh legacy
branding, screenshots and acceptance evidence as each new edition is qualified.
