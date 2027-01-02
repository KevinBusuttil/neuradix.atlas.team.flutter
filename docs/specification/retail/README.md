# Atlas Team · POS and retail management acceptance

**2 January 2027 · Product 1.18 · User edition 1.16 · Required for M3 · All application decisions pending**

Use [the retail contract](../CORE_POS_AND_RETAIL.md#gates) and [the canonical acceptance register](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#retail-evidence). The standard profile is required for product acceptance. Enabling a particular deployment remains a separate decision. The findings and source links preserve the review of product 1.17. This package extends existing gates and does not establish a pass.

## Start here

1. Read the [22-section contract](../CORE_POS_AND_RETAIL.md), particularly sections 3–5 and the examples in 14–15. Inspect the linked code before choosing implementation work. Links point to the revisions reviewed. Team issues are live.
2. Use the [28 findings](RETAIL_FINDINGS.csv) to distinguish nine conflicts, ten partially covered areas and nine outcomes that were not established. Start with the first demonstration group. These are engineering and scope observations rather than estimates of completion. Review groups suggest order only.
3. Review the [technical contract](RETAIL_COMMANDS.md) and [32 accounting decisions](RETAIL_POSTING.csv) with operators and an independent accountant. Include decisions that intentionally have no financial effect. Keep evidence for the original status as well as the correction.
4. Use the [60 procedures](RETAIL_ACCEPTANCE.csv). The [47 existing tasks](RETAIL_WORKSTREAMS.csv) include the mapping to all 44 open execution tasks in the five current streams. The first referenced task leads a check. Co-owners provide only the relevant evidence. The two coordination issues remain [M3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1) and [M4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2).
5. Import CSV files as UTF-8 with a header row and comma delimiter. Preserve identifiers as text. Use controlled copies for actual results. Record the exact builds, database, hardware, policies, company, book, store, cutoff, operator, device, operation, receipts, disposition, expected versus actual effects, exceptions, reviewer and date. Keep external data, real identities, provider details and source mappings in their approved private systems.
6. Use Pending execution, Pass, Fail or Blocked for each candidate result. Preserve failed attempts and link subsequent decisions. The included checks have no power to approve a product. Keep independent operating and accounting sign-off. An unresolved core case blocks acceptance.

## What qualifies

- Require product evidence for controlled cash, confirmed and split card tender, declared change, promotions, linked returns, exchanges, original costs, stock protection, balances, store credit, gift value, points, commissions, cash custody, close, recovery, retail data import and store-to-bank reconciliation. Prove a multi-outlet environment and the same ordinary business without retail. The two-day example uses synthetic amounts. Its rates, numbers, times and company settings are test choices.
- Gate each external provider, processor-supported deferred mode, scale, printer, fiscal adapter, advanced promotion, marketplace, hospitality or specialist deployment separately. Do not promise universal device support, statutory compliance or live customer rollout. Keep ordinary Team postings under server authority.
- M3-T35 requires RT01–56, RV01–32 and resolution of every applicable finding. M3-T36 requires RT57 on two physical tills with independent approval and the identical candidate. Keep all existing finance, inventory, sales, manufacturing, assets, projects, multi-company, Studio, extension, continuity and independent engineering requirements. Preserve manual CI.
- M4 entry requires RT58. RT59 adds a live outlet to the existing three-company, four-week pilot through actual month-end. Preserve P3 and the separate deployment exercise if needed. RT60 covers fixes, upgrade, support, timed isolated rehearsals and the signed release pair. Preserve the 26 February assessment and conditional 31 March and 17 May 2027 product targets. Reforecast a missing dependency without waiving evidence.

## How to verify the examples

From docs/specification/retail run the two local commands below. Run with Python 3 and its standard sqlite3 module. No package installation, network access, GitHub Actions, payment or external data is required.

~~~sh
python3 -B verify.py
python3 -B negative.py
~~~

The [synthetic inputs](RETAIL_SCENARIOS.json) use integer cents, basis points and simplified EUR accounting. The [first script](verify.py) checks register relationships and selected calculations. It builds a two-day ledger and a simple carried state for comparison. Its in-memory serial model validates atomic rollback, duplicate delivery, conflicting content and residual rights. It does not import data into Atlas or test real races. Expect €23.60 due, €8.60 retained in cash, €15 card clearing, €1.40 change, €73 count, €0.60 shortage and trial balances of €233.60 and €221.80 per side. The [second script](negative.py) independently alters 59 input values and checks that every altered example is detected. Rerun after changing an example. The product controls still require approval and execution on a real candidate.

## Reviewed revisions

- [Atlas Team Flutter 8346de8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/8346de8843ba74c0c78aceed461847715235a09b)
- [Current Rust backend 5f423bd](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/5f423bdcf9d2a3920990af2ed525a216316b74b5)
- [Client-pinned Rust backend 3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa)

The reviewed backend source, migrations and test tree agree with the client pin. Repository inspection, earlier hosted jobs and these independent checks do not establish device, application, database, payment, fiscal or pilot acceptance.
