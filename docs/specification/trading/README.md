# Atlas Team · Sales and purchasing qualification

**Specification 1.21 · Mandatory Team CRM.** Use [the CRM contract](../CORE_CRM.md#gates) and [CR01–60](../crm/CRM_ACCEPTANCE.csv) alongside SP04–08. Qualification may produce a draft. Bind a win only to confirmed scope, reconcile subsequent releases once and preserve all 145 outcome decisions.

**Specification 1.13 · User edition 1.11 · Mandatory for M3.** All Atlas results remain pending. The [Team baseline](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#trading-evidence) and its issues own status and evidence.

## What to build and prove

1. Read [the operating contract](../CORE_SALES_AND_PURCHASING.md) and [the authoritative command rules](TRADING_COMMANDS.md) with the [native workflows](../USER_FUNCTIONAL_SPECIFICATION.md#trading-workflows). Preserve common functionality independently of private applications and client-specific data.
2. Resolve [28 findings](TRADING_FINDINGS.csv). The implementation column records the original inspection of Team 51f3816 and the pinned server. Seven conflicts, 13 partial areas and eight unproven areas require candidate evidence. The separate design column describes the previous baseline. The 13 entries needing detail now have binding closure requirements. None of these counts represents tested completion.
3. Exercise [60 procedures](TRADING_ACCEPTANCE.csv). Include competing users, lost replies, reversal and recovery where applicable. Use the same committed facts to verify UI, server records, ledger effects, reports, exports and historical cutoffs. A primary task leads the scenario. [The workstream index](TRADING_WORKSTREAMS.csv) identifies all contributors across the existing 47 tasks. The three closed foundation tasks receive no new work.
4. Record the precise observation for each of [145 reference outcomes](TRADING_COVERAGE.csv), even where a scenario is shared. These include all 35 Selling, 20 Buying and 24 CRM entries in the [Atlas reference inventory](../screens/ERPNext16_Screen_Traceability.csv), all additional F04–F08 entries and selected linked functions. The 86 DocType and 59 report references may share a screen. Keep the original scope classification. A linked report or an external reference is not proof of implementation.
5. Freeze included configurations and alternative evidence under M3-T04. For every row record core, selected variation or approved exclusion with its basis. Core controls must pass. Require [standard retail](../CORE_POS_AND_RETAIL.md#gates) for M3. Preserve the existing activation rules for capture, portal and other selected modes. Both subcontract directions are required in the [factory profile](../CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16). Use controlled external inputs for mandatory M3 accounting and work queues. Confirm live enabled providers, delivery and operational controls in M4.
6. Apply [the release rules](../CORE_SALES_AND_PURCHASING.md#gates). T35 collects SP01–SP56 for the approved scope alongside required Finance, stock and warehouse, extension and Studio checks. T36 completes SP57 with two users on two actual devices and independent reviews. M4 uses SP58 for service readiness, SP59 for the full three-company pilot and SP60 for renewed affected evidence and final approval. Preserve P1–P10, FC34, SW47–48 and STU13–15.
7. For each run retain exact client, backend pin, protocol, schema and signed applications, company and book, policy and package versions, date and cutoff, actors, devices, input and response IDs, document and ledger evidence, observed figures, exceptions and dated approvals. Keep sensitive customer evidence in controlled storage. Mark failed, unsupported and unexecuted cases separately. A simulated result cannot close an application task.

### Record the candidate decision

Use one controlled copy of the registers per candidate and profile. Link dated results from the owning Team issue. In the 145 outcome rows, 138 apply in full, three combine mandatory behaviour with a conditional variation and four depend on an explicit profile decision. Preserve the mandatory part of every mixed row. Record each selection or exclusion and its basis in the scope columns. For every applicable result, retain actual behaviour, an evidence reference, any exceptions and reviewer with date. In the findings register, keep the original inspection unchanged and record resolution separately. Close a finding only against approved results for the cases it affects at that stage. Later M4 checks cannot waive an M3 defect.

## Offline reference checks

Run from the application repository root using Python 3 and the standard library.

~~~sh
python3 -B docs/specification/trading/verify.py
python3 -B docs/specification/trading/negative.py
~~~

The first script validates reference relationships and selected synthetic calculations. The second injects 30 isolated errors into independent copies of the reference. Neither script starts Atlas or proves simultaneous execution. Use [the commercial facts](TRADING_SCENARIOS.json) to enter actual transactions on disposable books. Never import the expected vouchers as observed results.

| Example | Required observation |
| --- | --- |
| SP11, SP16 | €110.00 net after eligible discounts. Different source prices leave seven units worth €74.00 on the open order. |
| SP21 | €40 stock, €20 interim, €40 cost of sales and €30 receivable after cash. |
| SP34–35 | A delivered cost €935 and B €920. The capacity-constrained split costs €943. |
| SP41–42 | Single receipt example leaves €600 GRNI and €1,080 inventory. The separate multi-receipt bill clears €74, owes €77 and leaves €34 GRNI. |
| SP56 | Five units worth €60. Cash €170, AR €24.05, AP €32, rebate accrual €4.28 and profit €21.22. Balance €257.50 including net tax under the test policy. Subsequent cash €162.05 with customer and supplier settled. |
| Independent controls | Run [FC31](../finance/README.md) and [SW52](../stock/README.md) on separate books from SP56 using the same build. Preserve each unmodified baseline. |

Use [the existing CI policy](../../CI_POLICY.md). Start with local checks and plan one coordinated manual hosted round per milestone. Additional runs are limited to failures, changed candidates or required evidence unavailable locally. No new milestone, workflow or automatic trigger.
