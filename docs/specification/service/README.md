# Service qualification · F22

[Product 1.22](../FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#service-scope) · [Flutter 1.20](../USER_FUNCTIONAL_SPECIFICATION.md#service-workflows) · [Binding design](../CORE_SERVICE.md) · [Approval register](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#service-evidence)

Run `python3 docs/specification/service/verify.py` from the repository root with Python 3.10+ and IANA time zone data. It reads local files, runs independent calculations, tries 16 invalid variations and exercises a small SQLite concurrency example in a temporary directory. It does not launch Atlas, contact a provider or prove PostgreSQL behaviour.

| Evidence | How to use it |
| --- | --- |
| [28 findings](SERVICE_FINDINGS.csv) and [source references](SOURCES.csv) | The observations, 12 conflicts, nine partial foundations, seven unproven areas and prior coverage describe the reviewed revisions before 1.22. Historical line references and issue dates stay fixed. External material provides background only. Each finding has two mandatory M3 checks. |
| [60 procedures](SERVICE_ACCEPTANCE.csv) | SV01–56 and all 24 effects are required at #37. SV57 requires two real users on two physical devices under #38. SV58–60 cover pilot entry, April close and release. The first issue leads and the others contribute evidence. Retain all 72 linked checks in their existing domains. |
| [24 decisions](SERVICE_EFFECTS.csv) | Prove posting and deliberate absence of posting, custody, owner, quantity and correction. Retain independent expected and actual effects, linked transactions, vouchers and evidence. |
| [Five workstreams](SERVICE_WORKSTREAMS.csv) and [46 screens](SERVICE_SCREENS.csv) | Before_1_22 fields preserve prior coverage. Lead_checks and All_checks govern the current assignments. Three closed tasks and two unrelated tasks have no new service scope. Current_scope describes the current catalogue. |
| [Worked cases](../WORKED_ACCEPTANCE_CASES.md#service-run) and [example inputs](SERVICE_EXAMPLES.json) | Recreate each result independently, including failure, replay and reversal. Keep the candidate's output separate from the expected amounts. |

The registers are the pending specification baseline. Record execution separately on the linked task using a sanitised run reference, company profile, exact pair, configured pin, policy, source and posting IDs, expected and actual results, differences, reviewer, date and retest. Keep names, private messages, site access details, signatures and raw attachments out of GitHub. All prior gates remain cumulative.
