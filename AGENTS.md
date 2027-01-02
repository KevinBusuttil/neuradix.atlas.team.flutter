# Neuradix Atlas development

**Team M3 · Specification 1.22 · 2 January 2027.** [Customer support, field service and maintenance](docs/specification/CORE_SERVICE.md) are mandatory. Require [native Flutter](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#service-workflows), [Rust and PostgreSQL controls](docs/specification/CORE_SERVICE.md#authority), [SV01–57 and SE01–24](docs/specification/service/README.md) on the paired candidate, including the desk with dispatch disabled. M4 verifies live operation, pilot close and release under SV58–60. Preserve migration first, five streams and minimal manual CI. Acceptance is pending.

**Team M3 · Specification 1.21 · 2 January 2027.** [CRM completeness](docs/specification/CORE_CRM.md#gates) is mandatory. Require [native Flutter workflows](docs/specification/USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows), [Rust authority](docs/specification/crm/CRM_COMMANDS.md), CR01–57 and CE01–20 on one paired candidate. M4 verifies live operation under CR58–60. [Task evidence](docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence) · [Five workstreams](docs/team/TEAM_FIRST_DELIVERY_PLAN.md#crm-delivery). Implementation and acceptance remain pending. Preserve Team-first priority, independent engineering, existing owners and manual CI. No automatic provider sends from imported history or local examples.

**Independent development · 2 January 2027.** Apply [the engineering policy](docs/specification/INDEPENDENT_ENGINEERING.md) to staff and coding assistants. Begin from agreed outcomes, original designs and synthetic tests. Keep source exports, legacy SQL and role catalogues, schema maps, private routines and real records out of development prompts, worktrees used for generation, build inputs, tests and releases. Keep authorised readers and migrations in a separate restricted project. Record origin, decision, reviewer and independent expected results in the owning issue. Stop reuse of questionable material and send it for review. Continue unaffected work. Use [Inventory Profiles](docs/specification/INVENTORY_PROFILES.md) and [the neutral import contract](docs/specification/HISTORICAL_IMPORT.md) for all new stock and adoption work.

**Current priority: Team first (31 December 2026).** Follow
`docs/team/TEAM_FIRST_DELIVERY_PLAN.md`: Team app/backend baseline and M3/M4
readiness precede dedicated Solo M1/M2 work. Solo-only UX, observations, pilots
and release work are deferred, not cancelled. Do not let milestone numbering,
canonical-document location or a pending Solo-only gate redirect the work queue.
Keep shared-code fixes and necessary Solo regressions; preserve all Team release
gates and Solo's independent/offline, non-finance-user requirements.

This repository is one complete Flutter ERP application. Its fixed edition is
in `lib/edition/edition_defaults.dart`; the companion edition lives in the
other `neuradix.atlas.*.flutter` repository. Core and Hub have been integrated
inside this package. Read `docs/evolution/README.md` and the current architecture,
implementation plan and consolidation status before changing behaviour.

Solo targets business-minded owners with no finance knowledge. Standard setup,
daily work, corrections and report preparation must be understandable without
an accountant's help. Accountant review is a separate activity. Test this with
representative users; developer tests do not establish owner usability.

Team has distinct operational and finance interfaces. Preserve server posting
authority and the defined offline POS contract. Missing a Team session cannot
turn the Team executable into a local financial authority. Presentation changes
never grant permissions or alter accounting outcomes.

Keep Solo standalone and usable offline. Preserve working modules, currencies,
costing methods, customisations, identifiers, history and backup formats.
Keep domain calculations separate from widgets. Port shared financial, schema,
engine and protocol changes to the companion edition and run
`python3 tool/check_shared_sources.py /path/to/companion` before calling them
aligned. Record explicit exceptions and cross-repository follow-up work.

Use two active milestones only: M3 Team RC and M4 Team 1.0. The baseline and
small implementation tasks are work inside them, not additional milestones.
Continue eligible implementation after the initial baseline when asked for M3.
Use focused local tests for each changed behaviour and complete relevant local
financial/recovery/integration checks before preparing a candidate.

CI is temporarily manual-only in the Team app, Solo app and backend. Plan one
coordinated hosted validation round per milestone, with additional runs only for
changed candidates, failures or evidence unavailable locally. Do not add automatic
push/PR triggers or duplicate unit runs. Native builds select a platform; Solo's
extra gate is explicit. Follow `docs/CI_POLICY.md`, preserve required release
checks and never claim unexecuted tests or device/pilot acceptance.

The consolidation checkpoint does not complete the Rust evolution, full P0
baseline or all Solo usability requirements. Follow the next eligible bounded
work package and keep implementation status and target requirements distinct.

Read `docs/specification/README.md` and the functional/technical specification
before selecting implementation scope. Prioritise common trading, stock and
finance, then delivery reconciliation/driver collections, returns/returnables
and rebates under the Team delivery plan. Optional modules are selected and
qualified. F27/G19 require HR, native Malta payroll and EU coverage controls in M3.
Other country implementations and specialist regional branches are deferred.
Do not turn the complete third-party feature inventory into a mandatory release list.
Track requirements, current capabilities, fixtures, exact revisions and remaining
blockers in the existing Team baseline/evidence record; source inspection alone
does not establish numerical approval or completed Atlas implementation.

Use generic domain names in code, schemas, routes, flags, tests, UI and GitHub
labels. Do not include a reference customer's name or abbreviation in product
identifiers. The first live customer uses the commercial Team build; identity,
accounts, source mappings, dates, credentials and acceptance belong in private
deployment configuration. Qualify two synthetic company profiles and a fresh
book. Keep specification, architecture and plan copies identical in both apps;
Team is canonical. No production cutover is implied by a development milestone.

Use `docs/specification/USER_FUNCTIONAL_SPECIFICATION.md` and its structured screen
catalogue for role navigation, fields/actions/states, reporting and acceptance.
Wireframes are proposed designs, not proof of implementation. Map enabled screens
to the existing requirement/fixture/candidate evidence; keep financial and stock
contracts authoritative. Screen work stays inside M3/M4 and adds no automatic CI.

The required UI direction is a modern original, accessible Atlas experience.
Follow `docs/specification/VISUAL_DESIGN_SYSTEM.md` and the design tokens for
coherent typography, rounded surfaces, clear figures/actions and accessible light
and dark themes. Preserve Team role detail and Solo's plain-language workflows.
The visual assets are proposed design targets, not implemented Flutter evidence.

The M3/M4 execution tasks and actual evidence are in
`docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md`, linked to the two Team
coordination issues and 47 execution issues. Use these task IDs; do not create a
competing completion tracker. After each increment update the owning issue and
baseline with completed/partial/outstanding status, exact revisions, commands,
results and remaining acceptance. Test-file presence and historical runs do not
establish current acceptance. Close a task only when its bounded exit conditions
pass; keep the milestone open until the whole declared release gate is accepted.
