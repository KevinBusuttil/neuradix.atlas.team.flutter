# Atlas Team · Project management and costing acceptance pack

**Specification 1.17 · User edition 1.15 · 2 January 2027** · [Release decisions](../CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates) · [Team evidence register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/main/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#project-evidence)

The product must demonstrate the full standard profile in M3. Individual companies may keep the module inactive. Status and evidence belong to the existing Team issues. All application outcomes are pending. The 1.16 and 1.14 source observations below are retained for comparison.

## How to use the pack

1. Read [the 22-section contract](../CORE_PROJECT_MANAGEMENT_AND_COSTING.md). Use the linked revisions to inspect earlier implementation and regression risks. Sections 6–20 define required workflows and sections 21–22 assign qualification.
2. Resolve the [28 findings](PROJECT_FINDINGS.csv). Seven conflicts, ten partial areas and eleven unproven areas describe the initial source review. Reproduce the baseline where possible, then provide candidate-specific evidence for each required outcome. The counts do not measure completeness.
3. Use the [technical contract](PROJECT_COMMANDS.md), [32 posting decisions](PROJECT_POSTING.csv) and [synthetic inputs](PROJECT_SCENARIOS.json) to agree independent expectations, ownership, rounding, configuration, approval and failure behaviour. The accounting illustrations use invented EUR amounts and example tax rates. No client or jurisdictional suitability is assumed.
4. Follow the [47 task references](PROJECT_WORKSTREAMS.csv). The 41 assigned tasks carry the checks across the five existing streams. The other six retain their scope. The first referenced task leads each check. Dates and states reflect review time. Follow the live issues for current status.
5. Copy the [60 procedures](PROJECT_ACCEPTANCE.csv), posting decisions and findings into a controlled candidate record. Retain immutable originals. Import CSV files as UTF-8 with a header row and comma delimiter. Preserve check IDs and issue references as text. Record actual client and host commits, schema, policy, environment, company, book, site, cutoff, recorded checkpoint, actor, device, operation identity, expected and actual effects, linked receipt, evidence, exceptions and dated independent reviewer. Keep private evidence and restricted source mappings outside product development.
6. Mark an application result Pass, Fail, Blocked or Pending execution. No silent exclusion of a required route. An approved optional exclusion must identify the scope, decision owner and substitute control. One evidence link may support several rows if every expected result remains independently visible.

## Required acceptance sequence

Keep the migration-first order. Use the project fixture in the linked week, supply results or explicit gaps by 25 February for the 26 February assessment and preserve the 28 February review. The March and April fixture dates are synthetic. See [the handoffs](PROJECT_COMMANDS.md) for staging and throughput definitions.

- PJ01–56 in M3-T35 on the pinned Flutter, Rust and PostgreSQL candidate, including the complete March and April fixture, two company profiles, a fresh book, inactive operation, opening and full history. Resolve the M3 aspects of every finding and review PV01–32. Preserve existing mandatory suites, using clean separate examples.
- PJ57 in M3-T36 on the same pair with two actual users and two physical devices. Include Project Management, contributors, Purchasing, Warehouse, Billing and independent Finance decisions. Demonstrate entitlement contention, loss of a response, protected rates and recovery.
- PJ58 before pilot entry. PJ59 through four real weeks and a genuine month-end across the same three companies. PJ60 after retesting on the final signed pair. Include an active project business, operating factory and asset owner. They can overlap. Keep controlled rehearsals separate from real operations.
- Keep the 31 March RC and 17 May 2027 readiness dates conditional on evidence. Reforecast a delay. Use the existing manual CI policy with focused local checks and one planned coordinated hosted round at each milestone.

## Local reference checks

Run locally from the Flutter repository root with Python 3 and the standard sqlite3 module.

~~~sh
python3 -B docs/specification/projects/verify.py
python3 -B docs/specification/projects/negative.py
~~~

The first script validates register relationships and selected calculations. It builds an independent debit and credit example, a small schedule comparison, fixed fee and retention checks, a group and FX bridge and an in-memory SQLite illustration of one billing right with serial requests, withdrawal, rollback and replay. It uses no application data or network. The model accepts a simple aggregate hold for one right. It intentionally does not implement production permissions, independent per-draft holds or database concurrency.

The second script alters each of 52 numerical inputs separately and expects every altered case to disagree with the original controls. This tests the sensitivity of the examples. Neither script executes Flutter, Rust, the Atlas schema or simultaneous device sessions. Neither can mark an acceptance case as passed.

## Source evidence at review

- [Team client and specifications, 0936aa5](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/0936aa5de84da2cf1a2cbf03460fd72d4ec65f03)
- [Backend selected by the Team pin, 3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa)
- [Backend main, 31d96c7](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/31d96c7771b40f75ffb075c92e1de96658bb5504)
- [M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1) and [M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)
