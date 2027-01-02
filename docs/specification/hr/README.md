# HR and payroll acceptance

**Atlas Team · Specification 1.20 · F27 / G19 / J18 · 2 January 2027 · Application evidence pending**

Use the [product contract](../CORE_HR_AND_PAYROLL.md), [native Flutter views](../USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows), [technical authority](../FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#hr-authority), [March example](../WORKED_ACCEPTANCE_CASES.md#hr-run) and [Team register](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#hr-evidence) together. The Team register and existing issues remain the status record. The files here are reusable test definitions.

| Register | How to use it |
| --- | --- |
| [28 findings](HR_FINDINGS.csv) | The evidence and review classifications describe the earlier 1.19 baseline. Each requirement is binding. Close through its linked checks, with separate proof of M4 operation where applicable. |
| [60 procedures](HR_ACCEPTANCE.csv) | HP01–56 and HP57 block M3. HP58–60 block M4. The first issue leads and the rest supply dependencies. An M4 dependency on an M3 check receives that result. A cross-milestone link never moves the implementation deadline. |
| [32 posting decisions](HR_POSTING.csv) | Prove every HV row in M3, including deliberate non-postings. Reconcile authorised source shares and the ledger both ways. Run HP38 with HV10 and HV15 on a disposable candidate before enabling employee payments. |
| [47 tasks](HR_WORKSTREAMS.csv) | Filter by stream, task and lead check. Thirty-nine open tasks have direct HR assignments. Five open tasks retain their scope and three closed foundations retain their historical status. The two coordination issues own the milestone decisions. |
| [Sources](SOURCES.csv) | MT, EU and AC identify external references. S, D, B and T refer to the prior specification, Dart, backend and test paths. I identifies live issue links. GD, GB and GP identify the inspected revisions. MT26 is the consolidated FSS reference. MT04 is archival and MT10 is a May 2022 guide. Recheck rates, legal interpretation, calendar, format and channel at qualification. |

## Local reference check

From the repository root, run `python3 -B docs/specification/hr/verify.py` with Python 3.10+ and standard SQLite. Keep [the synthetic inputs](MARCH_2027.json) and the blank evidence columns unchanged. [The verifier](verify.py) checks mappings, screen contracts and arithmetic, rejects 51 individual mutations and exercises a serial in-memory replay model. It does not execute Atlas, prove PostgreSQL races, validate a legal rule, contact a bank or filing service, or count as a device or pilot result. Use local checks first and the [existing manual candidate policy](../../CI_POLICY.md).

## Evidence and approval

Keep actual evidence in restricted storage. Capture the precise Flutter revision, backend pin and actual Rust revision, schema, PostgreSQL version, company, book, period, hardware, rule set and source version, duty roles, independent expected results, observed effects and denials, references, differences, fixes, reviewer and date. Publish only sanitised conclusions and opaque references. Retain the original signed comparison after correction. Require zero unexplained differences.

HR confirms employment, sector and leave. A Malta payroll specialist signs the tax year, applicable methods, contribution weeks, edge cases and forms. Finance and Treasury sign costs, liabilities, approved formats and actual settlement. The filing owner validates the current schema, receipt and amendment path. The privacy lead signs access, retention, lawful processing and the reporting unit. Release owners retain change notices, rollback and retest decisions. Activation is an independent employer decision.

The original static review inspected Team `d0ddec6`, Rust `979cf64` and the client pin `3cf978c`. Historic evidence and a matching source subset cannot approve a different pair. Keep customer data, source exports, payroll details, identity documents, bank files and production receipts outside public repositories, issue bodies, logs and CI.
