# Atlas Team · CRM qualification

**Product 1.21 · User edition 1.19 · 2 January 2027 · Required for M3 · All application results pending**

[Core CRM](../CORE_CRM.md) · [Native Flutter](../USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows) · [Rust decisions](CRM_COMMANDS.md) · [Worked examples](../WORKED_ACCEPTANCE_CASES.md#crm-run) · [Canonical status](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#crm-evidence)

## What to build and prove

1. Implement [F04 and J02](../FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#crm-scope). Resolve all [28 findings](CRM_FINDINGS.csv). Start with CF02, CF04, CF05, CF12 and CF15–17. The source and specification ratings describe the review before adoption. Keep the application result separate.
2. Run [CR01–56](CRM_ACCEPTANCE.csv) with the [20 business effects](CRM_EFFECTS.csv) on the paired build. Check the [24 CRM outcomes and 35 selling interfaces](CRM_COVERAGE.csv) individually. Keep the original [SP procedures](../trading/TRADING_ACCEPTANCE.csv) and all other gates. An interface observation supplements the full trading test.
3. Record the [workstream assignments](CRM_WORKSTREAMS.csv) in existing task evidence. Preserve all 47 task IDs and five streams. The two coordination issues remain the milestone owners. The 36 affected issues receive CRM checks. Eight open tasks need no new assignment and the three closed tasks retain their previous scope. All_checks includes gate review duties.
4. Require the complete [M3 decision](../CORE_CRM.md#gates) and CR57 on two physical devices. Keep a separate operational result for CR58–60. No M3 functionality can be deferred to the live pilot. Require independent reviewers, candidate-specific proof and requalification if versions change.

## Source and result interpretation

The [inspection references](SOURCES.csv) include product documents D01–27, pre-change Flutter UI01–34, Rust R01–08, tests T01–14, version evidence V01–02, two primary authority references P01–02 and issue snapshots I1–49. They preserve provenance, including older wording superseded by this specification. Pin links identify the exact source reviewed. Live issue URLs can change. Selectors in the outcome map point back to the existing Atlas register for traceability. Keep third-party source inventories outside new implementation, tests and build inputs under [independent engineering](../INDEPENDENT_ENGINEERING.md).

**Source assessment.** Conflict identifies a path at odds with the required result. Partial identifies an existing component. Unproven means no specific complete implementation was demonstrated. The 28 areas comprise seven conflicts, 14 partial foundations and seven unproven areas. The evidence records source inspection, with no inference that an incident occurred.

**Pre-1.21 specification.** Detailed means a decision and its key failure behaviour were sufficiently defined. Partial indicates a material transition or calculation was still open. Ambiguous identifies different possible win events. Gap indicates a missing domain contract. The 28 assessed areas are a different measure from the 24 CRM outcomes. Neither count gives a completion percentage.

**Result evidence.** Record scope, profile, exact Team revision, server pin, actual server revision, schema, protocol, policies, extensions, device versions, actors, cutoff, independent expectations and actual effects. Include response IDs, before and after balances, timings, sanitised capture references, unresolved differences, reviewer and date. Keep identifiable records, private evidence and provider credentials out of GitHub. Keep all statuses pending until demonstrated.

## Local checks

From the repository root, use Python 3.10 or later with Europe/Malta timezone data.

```sh
python3 docs/specification/crm/verify.py
```

This checks register links, cross-repository task references and the [synthetic examples](CRM_EXAMPLE.json) offline. It calculates coverage, forecast, accepted balances, campaign shares, commission, response clocks and credit exposure, including 13 intentionally invalid cases. It does not execute the Flutter or Rust applications, a database, security enforcement, network delivery, a live pilot or simultaneous users. Use local checks first and the existing [manual CI policy](../../CI_POLICY.md).
