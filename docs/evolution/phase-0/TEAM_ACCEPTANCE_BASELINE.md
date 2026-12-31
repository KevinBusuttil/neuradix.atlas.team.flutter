# Atlas Team acceptance baseline and M3/M4 task register

Updated: **31 December 2026**. **M3 Team RC is in progress. M4 Team 1.0 is incomplete.**
There are exactly **two active delivery milestones**. Tasks and evidence reviews
inside them are not additional milestones. Dedicated Solo delivery remains deferred.

This is the canonical task/status/evidence record required by the
[Team delivery plan](../../team/TEAM_FIRST_DELIVERY_PLAN.md). It supersedes any
impression that historical M3 authority checkmarks completed the revised ERP scope.
The original multi-user foundation, the Core/Hub consolidation, the first modern
dashboard and acceptance of the full commercial application are distinct results.

## Start here

- [M3 Team RC coordination and checklist](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1)
- [M4 Team 1.0 coordination and checklist](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)
- [M3 task register](#m3-task-register) · [M4 task register](#m4-task-register)
- [Actual evidence ledger](#evidence-ledger) · [Screen ownership](#screen-ownership)

The 47 execution issues are centralised in the Team app repository, including
backend-owned work. Solo mirrors this document; the backend links here. Do not
duplicate the backlog across repositories. The two coordination issues represent
the existing M3/M4 delivery milestones; GitHub's native Milestone field is separate
administrative metadata. At publication, native milestone records are not created:
the available connector cannot manage them and browser creation needs sign-in.
All tasks are already grouped by M3/M4 in IDs, titles and the two checklists.

## Status definitions

| Status | Meaning | GitHub issue state |
| --- | --- | --- |
| **Completed** | The explicitly bounded deliverable is implemented and its stated evidence exists. It does not complete the entire screen family or milestone. | Closed as completed |
| **Partial** | Relevant working code or earlier implementation/evidence exists, but listed functionality, integration or current-candidate acceptance remains. | Open |
| **Outstanding** | The defined deliverable/acceptance has no completed implementation or executed result in the reviewed records. A design, fixture specification or nearby component is not completion. | Open |

Implementation status and test evidence are separate. A test file proves only
that a test is present; a passing historical run applies to its recorded revision
and scope. Unknown/unverified paths stay open. No task is closed merely because
its code compiles, a screen renders or a source voucher was reviewed.

Optional-module **selection** is mandatory; implementation/acceptance of an optional
mode is conditional on enabling it for the declared candidate. Record an explicit
defer decision and reason for unselected modes. Do not silently drop retained
requirements or mark them complete. Country/specialist implementations and Solo
owner usability trials are deferred; A39 is not a Team release gate.

## Overall position

| Milestone | Completed tasks | Partial tasks | Outstanding tasks | Release status |
| --- | ---: | ---: | ---: | --- |
| M3 — Team RC | 3 | 28 | 5 | In progress; no current full RC acceptance |
| M4 — Team 1.0 | 0 | 7 | 4 | Incomplete; no accepted real-business pilot or GA |

Counts describe **47 work packages**, not an effort-weighted percentage. M3-T30
contains separately listed conditional module tasks. There is substantial existing
foundation code, but the revised common ERP/AX/stock requirements remain incomplete.

## Immediate execution order inside M3

1. **M3-T23**: correct the dashboard ledger entry point and deliver a secure,
   exact-source View transactions flow for existing posted documents. Coordinate
   M3-T07 permission fixes; do not wait for unrelated optional modules.
2. **M3-T08/T10/T11/T12/T13/T17**: complete one purchase/receipt/invoice/payment
   and sale/delivery/invoice/collection/return chain against the actual backend,
   then extend the selected common profiles. Reuse verified existing capability.
3. **M3-T20/T21/T22**: complete cost methods, original/adjusted cost history and
   closing/reversal with before/delta/after and exact GL links; finish T23/T24
   adjustment drill-through and report reconciliation on that basis.
4. **M3-T25/T26/T27**: finish the selected delivery/collection, returnable and
   rebate paths alongside the remaining setup, screen, migration and quality gates.
5. **M3-T35/T36**: qualify the exact candidate and real users/devices, then accept
   Team RC. M4 handles real-business pilot findings and commercial readiness.

This ordering does not waive other enabled M3 tasks or require a new broad source
extract before useful implementation. Collect missing source facts per case.

## Evidence ledger

The implementation inspected for this status snapshot is Team
`bb80a3160b68bdbe43681f83dc2cf607fd307e91`, Solo
`0f8a8cb83d94ff4ee871bb713843c217008962fb`, backend
`5367ea843ad9d7b49c2707238f8cefcf592a9880`. The client backend pin remains
`3cf978c79817a7bef9656e2a89565bcf322dc8fa`. The backend diff from that pin contains
workflow/instruction/documentation changes, not runtime source changes. This
inspection does not replace execution against the actual pin.

| Evidence | What actually ran or was checked | Revision / result / limit |
| --- | --- | --- |
| **E01 — consolidation validation** | Earlier locked dependency, analysis and combined Core/Hub/edition unit/widget suites. The two hosted run conclusions were re-read for this update. | Team `b71de344ebd6eddf80ab7dd605247ead74f13616`: [run](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/actions/runs/52948121844); Solo `eda8a77b760f92eaac7c7699044c71a7870227f3`: [run](https://github.com/KevinBusuttil/neuradix.atlas.solo.flutter/actions/runs/52948116542). Both succeeded 31 Dec 2026. Recorded **1,532 passed, 20 skipped per app**, analysis clean. This predates the latest UI increment and is not pinned-backend/native/human acceptance. See [consolidation evidence](../CONSOLIDATION_STATUS.md). |
| **E02 — current dashboard/nav increment** | Local analysis, focused Team UI/edition/navigation suites, Team posting guards and mirrored Solo edition tests; synthetic Flutter render captures. Result logs were rechecked during this publication. | Tested runtime published as Team `bb80a3160b68bdbe43681f83dc2cf607fd307e91`, Solo `0f8a8cb83d94ff4ee871bb713843c217008962fb`: **171 + 14 Team tests**, **13 Solo tests**, analysis clean, one render-capture test. Commands and boundaries are preserved in the [dashboard record](#dashboard-navigation-execution-record). No live backend or native-device run. |
| **E03 — historical multi-device/restore foundation** | 23 Oct 2026: three app stores in one Linux development container against PostgreSQL/HTTP; one multi-device E2E scenario passed. A development backup/restore drill is recorded separately. | [Multi-device record](../../team/evidence/team-e2e-2026-10-23.md), [backend restore record](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/evidence/restore-drill-2026-10-23-local.md). The E2E record names a historical branch, not an immutable SHA. It is not current-pairing, physical-device, production-backup or pilot evidence. |
| **E04 — historical authority/recovery corrections** | November correction record reports backend MemStore/PostgreSQL tests, shared accounting fixtures and Team E2E for migration/history, journals/expenses/deposits, period lock and protocol. | [Dated correction evidence](../../release/COMMERCIALISATION_STATUS.md). Recorded totals at C6: 155 backend tests, 936 Hub unit tests and 16 fixtures. The document contains historical merge-state notes; none is adopted as a current status claim. Exact current pairing and affected cases require T35 revalidation. |
| **E05 — inspection/specification only** | Current source/test files, feature/screen registers and source-output qualification findings inspected. | Paths linked in each task are anchored to inspected SHAs. This proves code/design/test presence, **not execution or AX numerical equivalence**. No new complete closing, rebate or returnable lifecycle was evidenced. |
| **E06 — this task publication** | Unique task IDs/counts; all 28 requirement families, all 72 Team screen families and 42 Team acceptance cases assigned; referenced paths/links checked; 9 workflow files inspected for manual/reusable-only triggers; document diffs and companion copies checked. | Documentation/issue changes only. **No ERP test suite, native build, backend acceptance, hosted CI or production action was run for this publication.** Runtime files, dependency locks and backend pin remain unchanged. |

Historical passed/skipped counts are not added to current test counts. The 13
companion tests overlap edition coverage and are not 13 new independent features.
No percentage of the functional specification is inferred from test counts.

## M3 task register

| Task / GitHub issue | Deliverable | Implementation | Actual evidence |
| --- | --- | --- | --- |
| [M3-T01 #3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/3) | [Integrate Core/Hub into complete Team and Solo apps](#task-m3-t01) | **Completed** | E01, E02 |
| [M3-T02 #4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/4) | [Implement the first Team dashboard and responsive navigation slice](#task-m3-t02) | **Completed** | E02 |
| [M3-T03 #5](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/5) | [Keep two milestones and manual candidate CI](#task-m3-t03) | **Completed** | E06 |
| [M3-T04 #6](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6) | [Freeze the declared candidate profile and reconcile all requirement evidence](#task-m3-t04) | **Partial** | E05 |
| [M3-T05 #7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7) | [Complete business setup, membership and device onboarding](#task-m3-t05) | **Partial** | E01, E03, E04 |
| [M3-T06 #8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8) | [Qualify sync, concurrency, numbering and replay-safe posting](#task-m3-t06) | **Partial** | E02, E03, E04 |
| [M3-T07 #9](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9) | [Enforce permissions throughout UI, reports, exports and server commands](#task-m3-t07) | **Partial** | E02, E03, E04, E05 |
| [M3-T08 #10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10) | [Implement and qualify selected posting profiles and voucher preview](#task-m3-t08) | **Partial** | E01, E03, E04 |
| [M3-T09 #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11) | [Complete CRM, quotations, pricing, sales orders and credit control](#task-m3-t09) | **Partial** | E01, E03, E04 |
| [M3-T10 #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12) | [Complete sales delivery, invoicing and recurring/service billing](#task-m3-t10) | **Partial** | E01, E03, E04 |
| [M3-T11 #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13) | [Complete procurement, receipts and supplier-invoice matching](#task-m3-t11) | **Partial** | E01, E03, E04 |
| [M3-T12 #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14) | [Complete independent goods returns, credits, refunds and exchanges](#task-m3-t12) | **Partial** | E01, E03, E04 |
| [M3-T13 #15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15) | [Complete payments, allocations, advances and bank reconciliation](#task-m3-t13) | **Partial** | E01, E03, E04 |
| [M3-T14 #16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16) | [Qualify generic tax, charges and signed corrections](#task-m3-t14) | **Partial** | E01, E03, E04 |
| [M3-T15 #17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17) | [Complete GL journals, FX, period controls and year-end automation](#task-m3-t15) | **Partial** | E01, E03, E04 |
| [M3-T16 #18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18) | [Complete item, warehouse, reservation and traceability operations](#task-m3-t16) | **Partial** | E01, E03, E04 |
| [M3-T17 #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19) | [Complete detailed stock transactions and independent goods/billing progress](#task-m3-t17) | **Partial** | E01, E05 |
| [M3-T18 #20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20) | [Qualify counts, transfers, transit and interunit stock accounting](#task-m3-t18) | **Partial** | E01, E03 |
| [M3-T19 #21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21) | [Implement bounded BOM conversion, repacking and reversal](#task-m3-t19) | **Partial** | E01, E05 |
| [M3-T20 #22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22) | [Qualify costing methods and physical/financial negative-stock policies](#task-m3-t20) | **Partial** | E01, E03, E05 |
| [M3-T21 #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23) | [Complete landed costs, invoice price adjustments and cost allocation history](#task-m3-t21) | **Partial** | E01, E05 |
| [M3-T22 #24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24) | [Implement cost close/recalculation, before/after values and reversal](#task-m3-t22) | **Outstanding** | E05 |
| [M3-T23 #25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25) | [Add document View transactions and correct dashboard ledger navigation](#task-m3-t23) | **Partial** | E01, E02, E05 |
| [M3-T24 #26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26) | [Complete reconciled reports, templates, contribution and exports](#task-m3-t24) | **Partial** | E01, E02, E05 |
| [M3-T25 #27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27) | [Complete load planning, delivery reconciliation and driver collections](#task-m3-t25) | **Partial** | E01, E05 |
| [M3-T26 #28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28) | [Implement returnable containers and separate commercial deposits](#task-m3-t26) | **Outstanding** | E05 |
| [M3-T27 #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29) | [Implement rebate eligibility, accrual, customer deduction and payable settlement](#task-m3-t27) | **Outstanding** | E05 |
| [M3-T28 #30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30) | [Complete metadata, approvals, attachments, printing and work inbox](#task-m3-t28) | **Partial** | E01, E05 |
| [M3-T29 #31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31) | [Finish Team screen families and operational/accountant usability](#task-m3-t29) | **Partial** | E01, E02, E05 |
| [M3-T30 #32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32) | [Select and qualify optional ordinary modules without losing retained scope](#task-m3-t30) | **Partial** | E01, E05 |
| [M3-T31 #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33) | [Complete integration contracts and route generated transactions through Team authority](#task-m3-t31) | **Partial** | E01, E02, E04, E05 |
| [M3-T32 #34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34) | [Complete supported opening/history migration and continuity of pending work](#task-m3-t32) | **Partial** | E01, E04 |
| [M3-T33 #35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35) | [Qualify data preservation, upgrade, backup and recovery on the current candidate](#task-m3-t33) | **Partial** | E01, E03, E04 |
| [M3-T34 #36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36) | [Measure performance and produce installable native RC packages](#task-m3-t34) | **Partial** | E01, E05 |
| [M3-T35 #37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37) | [Run the complete current client/backend candidate qualification](#task-m3-t35) | **Outstanding** | E01, E02, E03, E04; current full run NOT EXECUTED |
| [M3-T36 #38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38) | [Complete real two-user/two-device RC acceptance and sign-off](#task-m3-t36) | **Outstanding** | No real-device RC acceptance recorded |

## M4 task register

| Task / GitHub issue | Deliverable | Implementation | Actual evidence |
| --- | --- | --- | --- |
| [M4-T01 #39](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/39) | [Deliver backend transactional email and observable send status](#task-m4-t01) | **Outstanding** | E05 |
| [M4-T02 #40](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40) | [Complete payment-provider clearing, fees, payouts and reconciliation](#task-m4-t02) | **Partial** | E04, E05; provider end-to-end NOT VERIFIED |
| [M4-T03 #41](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41) | [Qualify selected always-on integrations, portals and scheduled jobs](#task-m4-t03) | **Partial** | E01, E04, E05 |
| [M4-T04 #42](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/42) | [Prove production deployment, monitoring, alerting and rollback](#task-m4-t04) | **Partial** | E03, E04, E05 |
| [M4-T05 #43](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/43) | [Complete production-backup restore drills and recovery objectives](#task-m4-t05) | **Partial** | E03, E04; production drill NOT RECORDED |
| [M4-T06 #44](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/44) | [Complete security and privacy acceptance for the commercial profile](#task-m4-t06) | **Partial** | E01, E03, E04 |
| [M4-T07 #45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45) | [Run the real-business pilot and month-end accountant reconciliation](#task-m4-t07) | **Outstanding** | Pilot NOT STARTED in available records |
| [M4-T08 #46](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46) | [Resolve pilot findings and requalify changed candidates](#task-m4-t08) | **Outstanding** | No pilot defect/retest evidence yet |
| [M4-T09 #47](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47) | [Prepare signed native releases, distribution and upgrade support](#task-m4-t09) | **Partial** | E01, E02, E05 |
| [M4-T10 #48](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48) | [Complete commercial scope, user guidance and support readiness](#task-m4-t10) | **Partial** | E05; commercial approval NOT RECORDED |
| [M4-T11 #49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49) | [Complete final candidate validation and Team 1.0 release sign-off](#task-m4-t11) | **Outstanding** | Final GA acceptance NOT RECORDED |

## Updating and closing tasks

For every implementation increment, update the task issue and this record with
exact client/backend SHAs and pin, scope/profile, command or report, fixture and
independent expected result, command/environment/date and actual result. Link
failures and the remaining acceptance conditions. Keep archived evidence dated.
Close only the bounded task whose exit conditions passed. Keep the two milestone
coordination issues open until their entire declared release gate is accepted.

Existing M3.1-M3.8/M4.1-M4.6 headings remain historical work-package references;
the new T identifiers are explicit execution tasks under the same two milestones.
The mapping is: M3.1→T05/T07; M3.2/M3.3→T06 (conflicts included); M3.4→T08-T22/T31;
M3.5→T08/T35; M3.6→T07; M3.7→T07/T28/T33; M3.8→T33/T34. M4.1→T01;
M4.2→T02; M4.3→T03; M4.4→T04/T05/T09/T10; M4.5→T06; M4.6→T07/T08/T11.
Here T numbers belong to the milestone on the left. The UI, consolidation and
expanded ERP tasks supplement those old work packages; they do not renumber them.

### CI stays minimal

Follow [CI policy](../../CI_POLICY.md): focused local checks during implementation,
complete affected local qualification before a candidate, one planned coordinated
manual hosted round for M3 and one for M4. A round may contain client/backend/native
jobs. Additional runs require changed candidates, failures or required evidence
unavailable locally. No automatic push/PR/schedule/per-task CI is added; no required
accounting, security, recovery, native or human gate is removed. Documentation-only
updates do not trigger a hosted round. Solo gets shared fixes/local regressions,
not an extra hosted round or an early dedicated release.

## Task details

<a id="task-m3-t01"></a>

<details>
<summary><strong>M3-T01 — Completed: Integrate Core/Hub into complete Team and Solo apps</strong></summary>

**Issue:** [M3-T01 #3](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/3). **Owner area:** Flutter / both editions. **Dependencies:** None.

**Requirements:** F01, F02, F26. **Acceptance:** A01. **Screens:** Cross-cutting / candidate gate.

**What exists:** Core and Hub sources are integrated into two complete Flutter packages with distinct fixed editions and native identities. Existing identifiers and Solo offline authority are preserved.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Actual evidence:** E01, E02; use the ledger above for revision and execution limits.

**Verification to close:** Bounded consolidation is complete. Future shared changes still require source comparison and affected regressions; this does not complete the Rust evolution or M3.

**Source/test references inspected (presence is not a new test result):**

- [docs/evolution/CONSOLIDATION_STATUS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/CONSOLIDATION_STATUS.md)
- [tool/check_shared_sources.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_shared_sources.py)
- [tool/check_edition.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_edition.py)

</details>

<a id="task-m3-t02"></a>

<details>
<summary><strong>M3-T02 — Completed: Implement the first Team dashboard and responsive navigation slice</strong></summary>

**Issue:** [M3-T02 #4](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/4). **Owner area:** Flutter / Team; shared mirror in Solo. **Dependencies:** M3-T01.

**Requirements:** F03, F23. **Acceptance:** A31, A35. **Screens:** SCR-C02.

**What exists:** Team theme, responsive shell, cache-backed overview, quick-action navigation, sync status and light/dark appearance are implemented. Solo keeps its prior interface.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Actual evidence:** E02; use the ledger above for revision and execution limits.

**Verification to close:** Only the delivered dashboard/navigation slice is complete. Full SCR-C02, all report drill-through, remaining screen families and live-device acceptance stay in T23/T29/T36. The account-selection shortcut defect is explicitly tracked in T23.

**Source/test references inspected (presence is not a new test result):**

- [lib/experience/team](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team)
- [test/edition/team_dashboard_data_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_data_test.dart)
- [test/edition/team_dashboard_widget_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_widget_test.dart)

</details>

<a id="task-m3-t03"></a>

<details>
<summary><strong>M3-T03 — Completed: Keep two milestones and manual candidate CI</strong></summary>

**Issue:** [M3-T03 #5](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/5). **Owner area:** Flutter + backend / repository configuration. **Dependencies:** None.

**Requirements:** F26. **Acceptance:** A38. **Screens:** Cross-cutting / candidate gate.

**What exists:** Manual-only workflow triggers, coordinated candidate validation and selected-platform builds are configured. The existing suites and release gates are retained.

**Remaining work / completion conditions:**

- [x] Bounded deliverable completed; broader release/screen acceptance remains in its named open tasks.

**Actual evidence:** E06; use the ledger above for revision and execution limits.

**Verification to close:** Configuration checks are complete; running and accepting the M3/M4 candidates are separate open tasks. No hosted run is required for this documentation/issue update.

**Source/test references inspected (presence is not a new test result):**

- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)
- [.github/workflows](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/CI_POLICY.md)
- [.github/workflows/ci.yml](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/.github/workflows/ci.yml)

</details>

<a id="task-m3-t04"></a>

<details>
<summary><strong>M3-T04 — Partial: Freeze the declared candidate profile and reconcile all requirement evidence</strong></summary>

**Issue:** [M3-T04 #6](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/6). **Owner area:** Product scope + Flutter + backend. **Dependencies:** None.

**Requirements:** F01, F03, F25, F27, F28. **Acceptance:** A01, A02, A03, A43. **Screens:** SCR-A08.

**What exists:** Specification v1.3, the ERPNext retention register, common AX role register and usage/voucher qualification findings exist. They describe scope and source evidence, not completed Atlas features.

**Remaining work / completion conditions:**

- [ ] Record enabled common profiles, optional-module decisions and explicit deferred/history-only paths; do not activate every AX enum or country branch.
- [ ] Map approved source fixtures, independent expected results, current commands/reports and exact client/backend revisions for each enabled path.
- [ ] Qualify two synthetic company profiles with different identities/accounts and a fresh book; keep real deployment mappings private.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** A01-A03/A43 coverage and independent fixture review; source-output review must remain distinct from Atlas execution and acceptance.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md)
- [docs/specification/POSTING_QUALIFICATION_FINDINGS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/POSTING_QUALIFICATION_FINDINGS.md)
- [docs/specification/Initial_Common_Posting_Profile.csv](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/Initial_Common_Posting_Profile.csv)

</details>

<a id="task-m3-t05"></a>

<details>
<summary><strong>M3-T05 — Partial: Complete business setup, membership and device onboarding</strong></summary>

**Issue:** [M3-T05 #7](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/7). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F01, F03. **Acceptance:** A35, A38, A43. **Screens:** SCR-C01, SCR-A01, SCR-A04, SCR-F02.

**What exists:** Company setup, invitations, membership and device registration/revocation exist, with historical API and container E2E evidence.

**Remaining work / completion conditions:**

- [ ] Complete fresh-company defaults for charts, currencies, fiscal periods, warehouses, numbering and generic tax.
- [ ] Verify the current Team connection and company/cache boundary, member roles, lost-device replacement and invitation/revocation journeys.
- [ ] Prove setup works with both independent synthetic profiles without hard-coded business identity.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current pinned-backend onboarding/revocation tests plus real-device setup; no production onboarding acceptance is recorded.

**Source/test references inspected (presence is not a new test result):**

- [lib/screens/team_screen.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/screens/team_screen.dart)
- [test/ux/onboarding_profile_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ux/onboarding_profile_test.dart)
- [test/team_e2e/team_multi_device_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_multi_device_e2e_test.dart)
- [tests/api.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/api.rs)
- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)

</details>

<a id="task-m3-t06"></a>

<details>
<summary><strong>M3-T06 — Partial: Qualify sync, concurrency, numbering and replay-safe posting</strong></summary>

**Issue:** [M3-T06 #8](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/8). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F03, F11, F14, F26. **Acceptance:** A09, A34, A37, A38. **Screens:** SCR-C06, SCR-A05, SCR-A07.

**What exists:** Team sync, conflict handling, official numbering, idempotent submission and offline-till confirmation exist. Historical multi-device tests exercised conflicts, lost responses and stock convergence.

**Remaining work / completion conditions:**

- [ ] Re-run current pairing for partial pulls, duplicate/different-key commands, concurrent last-stock consumption and lost responses.
- [ ] Verify master/draft conflicts, immutable server-derived rows, atomic GL/stock/party effects and visible pending/rejected work.
- [ ] Preserve the bounded offline POS exception; disconnection must never enable general local Team financial authority.

**Actual evidence:** E02, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current real backend/PostgreSQL E2E and interruption/concurrency cases; local UI guard tests alone are insufficient.

**Source/test references inspected (presence is not a new test result):**

- [lib/team/team_sync_runner.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/team/team_sync_runner.dart)
- [test/team_sync_runner_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_sync_runner_test.dart)
- [test/team_posting_guard_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_posting_guard_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)
- [tests/authority_guard.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/authority_guard.rs)

</details>

<a id="task-m3-t07"></a>

<details>
<summary><strong>M3-T07 — Partial: Enforce permissions throughout UI, reports, exports and server commands</strong></summary>

**Issue:** [M3-T07 #9](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/9). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F02, F03, F24. **Acceptance:** A35, A38. **Screens:** SCR-C03, SCR-C04, SCR-C05, SCR-A01, SCR-A07.

**What exists:** Server role/company checks and dashboard document/field filtering exist. Existing generic search/list/form paths still need complete current-user scope qualification.

**Remaining work / completion conditions:**

- [ ] Review and remove privileged default/hard-coded-role paths where inappropriate; enforce record, field, company and export scope end to end.
- [ ] Verify approvals, segregation of duties, session revocation and forbidden actions after stale/offline sessions.
- [ ] Cover attachments, portal/report lookups and all navigation/deep links; presentation preferences must not grant permissions.

**Actual evidence:** E02, E03, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Negative tests with distinct operational and finance users against the current backend, including hidden fields, exports, search and direct document links.

**Source/test references inspected (presence is not a new test result):**

- [lib/experience/team/team_access.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team/team_access.dart)
- [lib/platform/core_ui/src/views/generic_form_view.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/platform/core_ui/src/views/generic_form_view.dart)
- [lib/platform/core_ui/src/views/generic_list_view.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/platform/core_ui/src/views/generic_list_view.dart)
- [test/platform/core/list_filter_and_row_access_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/list_filter_and_row_access_test.dart)
- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)

</details>

<a id="task-m3-t08"></a>

<details>
<summary><strong>M3-T08 — Partial: Implement and qualify selected posting profiles and voucher preview</strong></summary>

**Issue:** [M3-T08 #10](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/10). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T04.

**Requirements:** F01, F10, F11, F15. **Acceptance:** A02, A03, A32, A33. **Screens:** SCR-F03.

**What exists:** The posting engine, default account resolution and 16 shared legacy accounting fixtures exist. The selected AX-compatible account/dimension/posting-role profiles and full preview contract are not qualified.

**Remaining work / completion conditions:**

- [ ] Implement versioned posting configuration for enabled common source/event families with account, dimension, date, currency and posting-role attribution.
- [ ] Show an explanatory preview with source line and resolution rule; revalidate source/configuration revisions atomically at commit.
- [ ] Preserve correction signs and historical profile snapshots; reject unknown enabled events, invalid decimals and missing accounts before effects.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Independent expected debit/credit distributions and subledger/stock/tax outcomes for each selected profile; passing old fixture counts is not AX parity.

**Source/test references inspected (presence is not a new test result):**

- [src/posting/engine.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/engine.rs)
- [tests/fixtures.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures.rs)
- [test/accounting_contract_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/accounting_contract_test.dart)
- [docs/specification/AX2012_Common_Posting_Coverage_Register.csv](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/AX2012_Common_Posting_Coverage_Register.csv)

</details>

<a id="task-m3-t09"></a>

<details>
<summary><strong>M3-T09 — Partial: Complete CRM, quotations, pricing, sales orders and credit control</strong></summary>

**Issue:** [M3-T09 #11](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/11). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F04, F05. **Acceptance:** A04, A05, A07, A33. **Screens:** SCR-S01, SCR-S02, SCR-S03, SCR-S04, SCR-S05, SCR-S06.

**What exists:** CRM/selling metadata, conversion actions, quotation status, pricing and fulfilment helpers exist.

**Remaining work / completion conditions:**

- [ ] Complete leads/opportunities/activities and quote-to-order history; forecasting must not post GL.
- [ ] Qualify prices, discounts, promotions, charges, credit limits, payment terms and schedules, preserving explicit zero prices.
- [ ] Handle repeated item lines, mixed positive/negative exchanges and stable line-level fulfilment/billing references.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current order/pricing and credit-control scenarios, partials and mixed exchanges; exact source-line identity survives every conversion.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/crm](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/crm)
- [lib/modules/selling](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling)
- [test/pricing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pricing_test.dart)
- [test/hub_conversion_fulfilment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_conversion_fulfilment_test.dart)

</details>

<a id="task-m3-t10"></a>

<details>
<summary><strong>M3-T10 — Partial: Complete sales delivery, invoicing and recurring/service billing</strong></summary>

**Issue:** [M3-T10 #12](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/12). **Owner area:** Flutter + backend. **Dependencies:** M3-T08 M3-T09 M3-T17.

**Requirements:** F05, F06, F10, F14. **Acceptance:** A04, A05, A06, A07, A26. **Screens:** SCR-S07, SCR-S08, SCR-W05.

**What exists:** Sales Invoice and Delivery Note server posting, existing forms, conversion and recurring-invoice helpers are present; broader lifecycle and automated Team routes remain incomplete.

**Remaining work / completion conditions:**

- [ ] Qualify direct and staged sales, partial deliveries/invoices, repeated lines, goods-before-billing and permitted billing-before-goods.
- [ ] Complete cash/service/free-text billing, instalments, dunning and recurring generation through official Team commands.
- [ ] Reconcile quantity, revenue, tax, COGS, receivables and source links without duplicate goods or billing effects.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Source -> delivery -> invoice -> collection across period boundaries, plus mixed lines, retry and service-only paths.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/selling/hub_document_conversion.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_conversion.dart)
- [test/invoice_status_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/invoice_status_service_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t11"></a>

<details>
<summary><strong>M3-T11 — Partial: Complete procurement, receipts and supplier-invoice matching</strong></summary>

**Issue:** [M3-T11 #13](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/13). **Owner area:** Flutter + backend. **Dependencies:** M3-T08 M3-T17.

**Requirements:** F07, F08, F14, F15. **Acceptance:** A04, A05, A06, A11. **Screens:** SCR-P01, SCR-P02, SCR-P03, SCR-P04, SCR-P05.

**What exists:** Purchase documents, receipt/invoice server posting, conversion and duplicate-bill checks exist.

**Remaining work / completion conditions:**

- [ ] Complete requests/RFQs/comparison, supplier defaults/scorecards, approvals, tolerances and service acceptance.
- [ ] Support many receipts per invoice and partial/cross-period invoices with exact allocated interim amounts.
- [ ] Reconcile received-not-billed, tax, stock cost, expenses and payables; invoicing must not receive the same goods again.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** PO -> partial receipts -> partial/many-receipt invoices -> settlement, including goods/billing timing and duplicate invoice rejection.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/buying](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/buying)
- [test/duplicate_supplier_bill_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/duplicate_supplier_bill_test.dart)
- [test/hub_document_conversion_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_document_conversion_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t12"></a>

<details>
<summary><strong>M3-T12 — Partial: Complete independent goods returns, credits, refunds and exchanges</strong></summary>

**Issue:** [M3-T12 #14](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/14). **Owner area:** Flutter + backend. **Dependencies:** M3-T10 M3-T11 M3-T13 M3-T20.

**Requirements:** F06, F08, F09, F14, F15, F28. **Acceptance:** A07, A08, A09, A10, A26. **Screens:** SCR-W06, SCR-P06, SCR-S07.

**What exists:** Return flags, source-document links, reversal logic and stock-return tests exist. Full independent goods/credit/money limits and disposition policies are not accepted.

**Remaining work / completion conditions:**

- [ ] Support goods-first, credit-first, combined and price-only corrections, paid-invoice refunds and advance refunds.
- [ ] Preserve original price/tax/discount/cost, return reasons, quarantine/damage, warehouse/UOM/batch/serial provenance.
- [ ] Enforce separate return, credit and settlement limits under concurrent requests, including zero-net mixed exchanges.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Original-source return fixtures, partial/over-return rejection, credit without goods and goods without refund; compare each ledger independently.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/selling/hub_document_lineage.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_lineage.dart)
- [test/ledger_returns_stock_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_returns_stock_test.dart)
- [tests/posting.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/posting.rs)

</details>

<a id="task-m3-t13"></a>

<details>
<summary><strong>M3-T13 — Partial: Complete payments, allocations, advances and bank reconciliation</strong></summary>

**Issue:** [M3-T13 #15](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/15). **Owner area:** Flutter + backend. **Dependencies:** M3-T08.

**Requirements:** F06, F08, F09. **Acceptance:** A08, A09, A27, A28. **Screens:** SCR-M01, SCR-M02, SCR-M03, SCR-M04, SCR-S08.

**What exists:** Payment Entry, settlement, deposits, guided payments, bank import/matching and statements exist; some foreign-currency deposit and refund paths remain restricted.

**Remaining work / completion conditions:**

- [ ] Separate money movement from allocation, with settlement/undo history, split tenders, overpayment, write-off, cash discounts and partial refund.
- [ ] Qualify customer/supplier advances, cash/bank transfers, fees, ordinary cheques and posting-versus-clearing dates.
- [ ] Reconcile bank imports/rules and historical AR/AP cutoffs without double-booking cash or allocating twice.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Payment, cancellation/unallocation, partial/overpayment, FX and import/retry fixtures against current Team authority.

**Source/test references inspected (presence is not a new test result):**

- [test/guided_payment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/guided_payment_test.dart)
- [test/deposit_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/deposit_test.dart)
- [test/bank_matching_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/bank_matching_service_test.dart)
- [test/customer_statement_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/customer_statement_test.dart)
- [tests/c5_authority.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/c5_authority.rs)

</details>

<a id="task-m3-t14"></a>

<details>
<summary><strong>M3-T14 — Partial: Qualify generic tax, charges and signed corrections</strong></summary>

**Issue:** [M3-T14 #16](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/16). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T08.

**Requirements:** F10, F06, F08. **Acceptance:** A03, A27, A29. **Screens:** SCR-F05, SCR-S07, SCR-P05.

**What exists:** Tax templates/calculation, inclusive pricing and tax transactions exist. The revised common configuration/role matrix remains to be qualified.

**Remaining work / completion conditions:**

- [ ] Qualify inclusive/exclusive, exempt, recoverable/nonrecoverable tax, rounding and selected configurable withholding.
- [ ] Trace discounts/charges and tax recognition to original sources and corrections; preserve signed debit/credit correction conventions.
- [ ] Keep country returns, fiscal certification and specialist tax branches deferred.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Independent source/tax/voucher fixtures at event and period cutoffs; no jurisdictional compliance claim from generic calculation tests.

**Source/test references inspected (presence is not a new test result):**

- [test/hub_tax_engine_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_tax_engine_test.dart)
- [test/tax_inclusive_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/tax_inclusive_test.dart)
- [test/tax_return_builder_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/tax_return_builder_test.dart)
- [tests/fixtures.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures.rs)

</details>

<a id="task-m3-t15"></a>

<details>
<summary><strong>M3-T15 — Partial: Complete GL journals, FX, period controls and year-end automation</strong></summary>

**Issue:** [M3-T15 #17](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/17). **Owner area:** Backend + Flutter finance. **Dependencies:** M3-T08 M3-T13.

**Requirements:** F11, F09, F12. **Acceptance:** A27, A30, A32, A33. **Screens:** SCR-F01, SCR-F02, SCR-F04, SCR-F06, SCR-F07.

**What exists:** Server journals/expenses/deposits, base-currency stamping and one authoritative period lock exist. Several automatic journal-generating paths still submit locally and are refused in Team.

**Remaining work / completion conditions:**

- [ ] Route enabled recurring/accrual/deferral, year-end and other generated journals through official commands.
- [ ] Qualify dimensions, allocations, realised/unrealised FX, reporting currencies where selected and controlled period reopening.
- [ ] Distinguish fiscal opening/closing from ordinary category-zero journals/settlements; activate optional books/group reporting only with explicit evidence.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current C5 authority/period-lock cases plus cross-period FX, automated journal and year-end/opening reconciliation.

**Source/test references inspected (presence is not a new test result):**

- [test/year_end_close_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/year_end_close_service_test.dart)
- [test/team_books_lock_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_books_lock_test.dart)
- [test/team_e2e/team_authority_c5_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_authority_c5_e2e_test.dart)
- [tests/c5_authority.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/c5_authority.rs)

</details>

<a id="task-m3-t16"></a>

<details>
<summary><strong>M3-T16 — Partial: Complete item, warehouse, reservation and traceability operations</strong></summary>

**Issue:** [M3-T16 #18](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/18). **Owner area:** Flutter + backend. **Dependencies:** M3-T04.

**Requirements:** F13, F14, F18. **Acceptance:** A09, A10, A19, A20. **Screens:** SCR-W01, SCR-W02, SCR-W03, SCR-W04, SCR-W10.

**What exists:** Stock/item/warehouse metadata, UOM conversion, availability and stock checks exist; full dimension, reservation and warehouse-work coverage is not qualified.

**Remaining work / completion conditions:**

- [ ] Support enabled variants/barcodes/UOMs, batches/serials/expiry, stock status and item/warehouse account mapping.
- [ ] Separate tracking dimensions from financial cost pools; preserve immutable posted dimension facts.
- [ ] Qualify reservations, picking/putaway and quality holds; expected returns and reservations must not create physical stock.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Quantity/UOM/dimension/ownership fixtures, concurrent availability and blocked-stock selection, including traceability from source line to movement.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/stock/stock_module.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/stock/stock_module.dart)
- [test/ledger_uom_posting_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_uom_posting_test.dart)
- [test/ledger_service_stock_filter_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_service_stock_filter_test.dart)
- [src/posting/stock.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/stock.rs)

</details>

<a id="task-m3-t17"></a>

<details>
<summary><strong>M3-T17 — Partial: Complete detailed stock transactions and independent goods/billing progress</strong></summary>

**Issue:** [M3-T17 #19](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/19). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T08 M3-T16.

**Requirements:** F14, F15, F23. **Acceptance:** A04, A05, A06, A07, A11, A31. **Screens:** SCR-W11, SCR-W12.

**What exists:** Stock Ledger Entry, Bin and voucher references exist. They do not yet establish the complete agreed line/movement, physical/financial and dated-adjustment model.

**Remaining work / completion conditions:**

- [ ] Introduce/preserve stable source-line and movement identities, quantities/UOMs, ownership and physical/financial dates.
- [ ] Track expected/reserved/registered/received/delivered versus invoiced/credited/settled progress independently.
- [ ] Retain immutable original movements and cost facts with exact source and GL allocations; keep ordinary receipts/deliveries/invoices as user workflows.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Repeated-item partials, many-receipt allocations and the 100-at-10/40-at-12 recognition fixture; no duplicated quantity/value or overwritten originals.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/stock/stock_module.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/stock/stock_module.dart)
- [lib/ledger/ledger_derivation.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/ledger/ledger_derivation.dart)
- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)
- [src/posting/model.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/model.rs)

</details>

<a id="task-m3-t18"></a>

<details>
<summary><strong>M3-T18 — Partial: Qualify counts, transfers, transit and interunit stock accounting</strong></summary>

**Issue:** [M3-T18 #20](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/20). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T17.

**Requirements:** F14, F15. **Acceptance:** A17, A19, A34. **Screens:** SCR-W07, SCR-W08.

**What exists:** Stock Entry, count workflow and value-neutral transfer fixtures exist; broader transit/ownership/interunit rules require qualification.

**Remaining work / completion conditions:**

- [ ] Complete count snapshots and differences without overwriting concurrent movements or unaffected layers.
- [ ] Qualify warehouse/transit events, internal warehouse work, interunit balances and explicitly enabled intercompany ownership changes.
- [ ] Keep gross receipt/issue operations and source lineage even when financial net movement is zero.

**Actual evidence:** E01, E03; use the ledger above for revision and execution limits.

**Verification to close:** 100-to-98 count at cost 10, concurrent movement, transfer/transit cancellation and interunit stock-to-GL tie-outs.

**Source/test references inspected (presence is not a new test result):**

- [test/stock_count_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_count_test.dart)
- [test/stock_cogs_acceptance_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_cogs_acceptance_test.dart)
- [tests/fixtures/0008-transfer-value-neutral.json](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/fixtures/0008-transfer-value-neutral.json)

</details>

<a id="task-m3-t19"></a>

<details>
<summary><strong>M3-T19 — Partial: Implement bounded BOM conversion, repacking and reversal</strong></summary>

**Issue:** [M3-T19 #21](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/21). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T17 M3-T20.

**Requirements:** F14, F15, F16. **Acceptance:** A19, A20, A21. **Screens:** SCR-W09.

**What exists:** BOM/manufacturing and Stock Entry costing components exist; the agreed bounded conversion/reverse workflow is not fully qualified for Team.

**Remaining work / completion conditions:**

- [ ] Connect component consumption, finished output and additional costs to stable source quantities and cost lineage.
- [ ] Support reverse conversion, partials, UOMs and corrections without duplicating consumed materials or output.
- [ ] Keep this common stock workflow independent of enabling the full manufacturing/MRP/WIP module.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Synthetic conversion/reversal with source-cost, stock/GL and replay comparisons against current backend authority.

**Source/test references inspected (presence is not a new test result):**

- [test/manufacturing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_test.dart)
- [test/ledger_production_cost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_production_cost_test.dart)
- [lib/manufacturing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/manufacturing)

</details>

<a id="task-m3-t20"></a>

<details>
<summary><strong>M3-T20 — Partial: Qualify costing methods and physical/financial negative-stock policies</strong></summary>

**Issue:** [M3-T20 #22](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/22). **Owner area:** Backend + Flutter stock. **Dependencies:** M3-T08 M3-T17.

**Requirements:** F13, F14, F15. **Acceptance:** A09, A11, A12, A20, A34. **Screens:** SCR-W01, SCR-W12.

**What exists:** FIFO/moving-average behaviour and existing stock-cost tests are present. Standard-cost returnables, additional selected methods and profile-specific physical/financial policies are not qualified.

**Remaining work / completion conditions:**

- [ ] Preserve FIFO/moving average; qualify each additional enabled method, including bounded standard-cost returnables and LIFO only when selected.
- [ ] Separate physical and financial negative-stock rules, physical GL posting on/off, purchase accrual/expenditure and enabled physical-revenue/tax options.
- [ ] Resolve exact source/variance/settlement/GL roles; keep standard-cost change variance and rounding variance distinct.

**Actual evidence:** E01, E03, E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent per-method cases for backdating, returns, negative stock, source costs, rounding and concurrency; never silently convert a book to another method.

**Source/test references inspected (presence is not a new test result):**

- [test/stock_costing_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/stock_costing_test.dart)
- [test/ledger_valuation_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_valuation_test.dart)
- [src/posting/stock.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/posting/stock.rs)
- [docs/specification/POSTING_QUALIFICATION_FINDINGS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/POSTING_QUALIFICATION_FINDINGS.md)

</details>

<a id="task-m3-t21"></a>

<details>
<summary><strong>M3-T21 — Partial: Complete landed costs, invoice price adjustments and cost allocation history</strong></summary>

**Issue:** [M3-T21 #23](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/23). **Owner area:** Backend + Flutter stock/finance. **Dependencies:** M3-T17 M3-T20.

**Requirements:** F08, F15, F23. **Acceptance:** A11, A12, A13, A31. **Screens:** SCR-P06, SCR-W12.

**What exists:** Receipt valuation, stock costing and valuation services exist. Full immutable original-versus-adjusted cost allocation and late-cost handling remain incomplete.

**Remaining work / completion conditions:**

- [ ] Allocate freight, generic duty/charges and invoice-price changes to exact source receipts and downstream issues.
- [ ] Handle partial consumption and fully sold stock with correct inventory/expense destinations and no repeated allocation.
- [ ] Expose original, dated adjustment and latest attributed costs with exact movement and GL links.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Late-charge fixtures after partial sale/all goods sold, replay adds zero, stock/COGS/GL agree with independent expected allocations.

**Source/test references inspected (presence is not a new test result):**

- [test/valuation_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/valuation_service_test.dart)
- [test/ledger_valuation_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/ledger_valuation_test.dart)
- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)

</details>

<a id="task-m3-t22"></a>

<details>
<summary><strong>M3-T22 — Outstanding: Implement cost close/recalculation, before/after values and reversal</strong></summary>

**Issue:** [M3-T22 #24](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/24). **Owner area:** Backend + Flutter stock/finance. **Dependencies:** M3-T17 M3-T20 M3-T21.

**Requirements:** F15, F23. **Acceptance:** A12, A13, A14, A15, A16, A18, A31. **Screens:** SCR-W13, SCR-W11, SCR-W12.

**What exists:** The agreed model and independent accounting cases are specified. No completed current Team close/recalculation lifecycle or before/after execution evidence was found.

**Remaining work / completion conditions:**

- [ ] Implement atomic zero-quantity adjustment batches with blank movement unit cost, before/delta/after values and exact source/value/GL allocations.
- [ ] Keep physical/original financial/adjusted costs, as-of reports, prior closes and previously issued reports distinguishable.
- [ ] Support close versus recalculation identity, cancellation/restart after subsequent activity, period policy, write-down and limited reversal without double expense.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Run A13 numerical sequence (12 units/value 136/COGS 104, then value 146/COGS 114), zero replay, fully consumed stock, reversal and report-cutoff fixtures.

**Source/test references inspected (presence is not a new test result):**

- [docs/evolution/ACCOUNTING_BASELINE_CASES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/evolution/ACCOUNTING_BASELINE_CASES.md)
- [docs/specification/POSTING_QUALIFICATION_FINDINGS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/POSTING_QUALIFICATION_FINDINGS.md)
- [docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md)

</details>

<a id="task-m3-t23"></a>

<details>
<summary><strong>M3-T23 — Partial: Add document View transactions and correct dashboard ledger navigation</strong></summary>

**Issue:** [M3-T23 #25](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/25). **Owner area:** Flutter + backend projections. **Dependencies:** M3-T07 M3-T17; adjustment tab depends on M3-T22.

**Requirements:** F03, F11, F14, F15, F23. **Acceptance:** A15, A31, A35. **Screens:** SCR-C04, SCR-F04, SCR-W11, SCR-W12.

**What exists:** Account ledgers, GL/stock registers, voucher references and Related document lineage exist. A consistent document-to-GL/stock/settlement view is missing. Dashboard Open ledger currently lacks an account selection.

**Remaining work / completion conditions:**

- [ ] Add View transactions to posted deliveries, receipts, invoices/credits, payments, stock documents and journals, filtered by company and exact source identity.
- [ ] Show GL, relevant stock, party/tax and allocation/settlement entries, reversals and linked adjustments; payments must not invent stock movements.
- [ ] Fix Open ledger to select an account or open a meaningful ledger register; support source-line drill-through and report-filter equivalence.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Post and reverse complete sale/purchase/payment chains against the pinned backend; each view matches source-derived reports and respects restricted fields/company scope.

**Source/test references inspected (presence is not a new test result):**

- [lib/screens/account_ledger_screen.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/screens/account_ledger_screen.dart)
- [lib/modules/selling/hub_document_lineage.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_document_lineage.dart)
- [lib/experience/team/team_dashboard.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/experience/team/team_dashboard.dart)
- [test/account_ledger_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/account_ledger_test.dart)

</details>

<a id="task-m3-t24"></a>

<details>
<summary><strong>M3-T24 — Partial: Complete reconciled reports, templates, contribution and exports</strong></summary>

**Issue:** [M3-T24 #26](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/26). **Owner area:** Flutter + backend reporting. **Dependencies:** M3-T07 M3-T13 M3-T15 M3-T22 M3-T23.

**Requirements:** F06, F08, F09, F10, F11, F12, F14, F15, F16, F17, F18, F19, F20, F21, F22, F23. **Acceptance:** A15, A27, A30, A31, A35. **Screens:** SCR-F08, SCR-S08, SCR-F01.

**What exists:** Financial statements, GL/stock/party registers, report builder, customer statements and accountant exports exist. Full cutoff/currency/filter and revised cost/contribution equivalence is incomplete.

**Remaining work / completion conditions:**

- [ ] Reconcile GL, stock, AR/AP, tax and every enabled module at declared date/currency/book bases; show exact source allocations.
- [ ] Complete reusable financial report templates and original/as-of/latest cost/contribution views without changing issued historical reports.
- [ ] Make filtered exports match visible queries and enforce the same permissions; close historical cutoff and export coverage gaps.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent expected period/currency totals and source allocations, export comparisons, role-restricted reports and cost-close before/after snapshots.

**Source/test references inspected (presence is not a new test result):**

- [lib/reports](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/reports)
- [lib/manifest/hub_reports.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/manifest/hub_reports.dart)
- [test/financial_reports_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/financial_reports_test.dart)
- [test/accountant_export_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/accountant_export_test.dart)

</details>

<a id="task-m3-t25"></a>

<details>
<summary><strong>M3-T25 — Partial: Complete load planning, delivery reconciliation and driver collections</strong></summary>

**Issue:** [M3-T25 #27](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/27). **Owner area:** Flutter + backend distribution. **Dependencies:** M3-T10 M3-T12 M3-T13 M3-T17.

**Requirements:** F05, F09, F14, F28. **Acceptance:** A08, A09, A26, A28, A34, A41. **Screens:** SCR-D01, SCR-D02, SCR-D03.

**What exists:** Delivery routes, dispatch/driver screens and proof-of-delivery components exist. The complete load-to-return/credit/tender/clearing reconciliation is not accepted.

**Remaining work / completion conditions:**

- [ ] Connect order readiness/picking, route/load planning, driver stops, delivered/undelivered quantities and proof of delivery.
- [ ] Generate linked goods returns, credits, tenders, driver clearing and allocations using ordinary authoritative commands.
- [ ] Track durable child progress/retry and unresolved discrepancies; load completion must not fabricate settlement or conceal failed child operations.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** J12/A41 fixtures with partial deliveries, damaged/undelivered goods, existing credits, split collections and retries; all gross effects reconcile.

**Source/test references inspected (presence is not a new test result):**

- [lib/deliveries](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/deliveries)
- [test/deliveries_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/deliveries_test.dart)
- [test/driver_today_logic_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/driver_today_logic_test.dart)
- [test/pod_capture_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pod_capture_test.dart)

</details>

<a id="task-m3-t26"></a>

<details>
<summary><strong>M3-T26 — Outstanding: Implement returnable containers and separate commercial deposits</strong></summary>

**Issue:** [M3-T26 #28](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/28). **Owner area:** Backend + Flutter distribution. **Dependencies:** M3-T12 M3-T20 M3-T25.

**Requirements:** F14, F15, F28. **Acceptance:** A09, A12, A20, A26, A41. **Screens:** SCR-D04.

**What exists:** General stock and customer monetary-deposit components exist; neither establishes the selected returnable-container stock/charge lifecycle.

**Remaining work / completion conditions:**

- [ ] Track containers issued/returned/lost by source/customer/location separately from refundable charges and cash advances.
- [ ] Qualify bounded standard-cost and variance treatment, partial returns, damaged/lost containers and corrections.
- [ ] Reconcile quantity/cost, refundable charges, tax, payment and driver-load history without treating every deposit item as zero-cost stock.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Independent returnable fixtures through sale/delivery/return/credit/payment and load reconciliation; no current executed result recorded.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/INITIAL_COMMON_POSTING_PROFILE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/INITIAL_COMMON_POSTING_PROFILE.md)
- [docs/specification/POSTING_QUALIFICATION_FINDINGS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/POSTING_QUALIFICATION_FINDINGS.md)

</details>

<a id="task-m3-t27"></a>

<details>
<summary><strong>M3-T27 — Outstanding: Implement rebate eligibility, accrual, customer deduction and payable settlement</strong></summary>

**Issue:** [M3-T27 #29](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/29). **Owner area:** Backend + Flutter commercial agreements. **Dependencies:** M3-T08 M3-T10 M3-T13 M3-T14.

**Requirements:** F09, F23, F28. **Acceptance:** A26, A31, A34, A42. **Screens:** SCR-R01, SCR-R02, SCR-R03.

**What exists:** The selected rebate modes and source-output findings are documented. No completed Atlas agreement-to-accrual/credit/payable/payment lifecycle is evidenced.

**Remaining work / completion conditions:**

- [ ] Implement versioned agreements, eligible sales, exclusions, periods, calculation, approval and entitlement ownership.
- [ ] Qualify the selected customer credit/deduction and transfer-to-payables/payment routes, including tax and correction policy.
- [ ] Link source sales, agreement version, accrual, credit/payable, payment and contribution; prevent duplicate consumption across changes and retries.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** J13/A42 independent source/calculation/voucher/settlement fixtures for both selected outcomes; a reviewed payable voucher alone does not pass.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/POSTING_QUALIFICATION_FINDINGS.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/POSTING_QUALIFICATION_FINDINGS.md)
- [docs/specification/INITIAL_COMMON_POSTING_PROFILE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/INITIAL_COMMON_POSTING_PROFILE.md)

</details>

<a id="task-m3-t28"></a>

<details>
<summary><strong>M3-T28 — Partial: Complete metadata, approvals, attachments, printing and work inbox</strong></summary>

**Issue:** [M3-T28 #30](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/30). **Owner area:** Flutter + backend. **Dependencies:** M3-T07 M3-T31.

**Requirements:** F02, F03, F24, F26. **Acceptance:** A33, A35, A37, A40. **Screens:** SCR-C03, SCR-C05, SCR-C06, SCR-A02, SCR-A03.

**What exists:** Metadata forms/lists, workflow rules, approval inbox, notifications, attachments and print formats exist; complete current Team governance and operation-state UX remain to qualify.

**Remaining work / completion conditions:**

- [ ] Preserve custom fields/entities/history through migrations and version workflow changes; never let customisation bypass posting authority.
- [ ] Complete approval limits, actionable notifications, saved views and safe bulk-action preview/retry.
- [ ] Qualify attachment permissions/retention, printing/export fidelity and durable send/job status; backend email delivery is M4-T01.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Metadata/customisation upgrade, role-specific approvals, attachment and bulk retry tests; print/export output agrees with source documents.

**Source/test references inspected (presence is not a new test result):**

- [test/platform/core/permission_granularity_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/permission_granularity_test.dart)
- [test/approval_inbox_source_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/approval_inbox_source_test.dart)
- [test/hub_print_formats_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/hub_print_formats_test.dart)
- [test/platform/core/sync_attachment_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/sync_attachment_test.dart)

</details>

<a id="task-m3-t29"></a>

<details>
<summary><strong>M3-T29 — Partial: Finish Team screen families and operational/accountant usability</strong></summary>

**Issue:** [M3-T29 #31](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/31). **Owner area:** Flutter / Team UI. **Dependencies:** M3-T02; each owning business task below.

**Requirements:** F02, F03, F23, F26. **Acceptance:** A31, A35, A38, A40. **Screens:** SCR-C01, SCR-C02, SCR-C03, SCR-C04, SCR-C05, SCR-C06.

**What exists:** The first dashboard/nav slice uses the new design. The 72 Team screen families remain a design/functional target; existing generic screens are not completion of their revised contracts.

**Remaining work / completion conditions:**

- [ ] Complete dashboard queues/date filters/report scope and apply the visual system to each enabled operational and finance screen mapped below.
- [ ] Wire real commands, source drill-through and correct loading/empty/error/offline/retry states; keep actions and financial detail role-appropriate.
- [ ] Record keyboard, screen-reader, 200% text, compact layouts and real operator/accountant task completion on selected native platforms.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Production widget/integration checks plus human/device evidence per enabled screen; synthetic render snapshots alone do not accept usability.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/screens/SCREEN_REGISTER.csv](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/screens/SCREEN_REGISTER.csv)
- [docs/specification/VISUAL_DESIGN_SYSTEM.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/VISUAL_DESIGN_SYSTEM.md)
- [test/edition/team_dashboard_widget_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/edition/team_dashboard_widget_test.dart)
- [docs/release/ACCESSIBILITY_ACCEPTANCE.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/ACCESSIBILITY_ACCEPTANCE.md)

</details>

<a id="task-m3-t30"></a>

<details>
<summary><strong>M3-T30 — Partial: Select and qualify optional ordinary modules without losing retained scope</strong></summary>

**Issue:** [M3-T30 #32](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/32). **Owner area:** Product scope + Flutter + backend. **Dependencies:** M3-T04 M3-T08 M3-T17 M3-T31.

**Requirements:** F12, F16, F17, F18, F19, F20, F21, F22, F27. **Acceptance:** A21, A22, A23, A24, A25, A28, A30. **Screens:** SCR-O01, SCR-O02, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-O07, SCR-O08, SCR-O09, SCR-O10, SCR-O11, SCR-O12.

**What exists:** Existing manufacturing, assets, projects, service and POS components/tests are present. They are not blanket acceptance of all optional ERPNext modules.

**Remaining work / completion conditions:**

- [ ] For each optional family, record enabled-for-candidate or explicitly deferred with reason; preserve existing data/functions. No new milestone is created.
- [ ] If selected: budgets/commitments with separate ownership; full manufacturing/MRP/routings/WIP/SFG/FG/scrap and same-source/WIP reservation regression.
- [ ] If selected: outward/inward subcontract custody and quality inspection/nonconformance with stock-use controls.
- [ ] If selected: asset acquisition/depreciation/adjustment/disposal and basic projects/time/service/warranty/maintenance with authoritative automation.
- [ ] If selected: POS returns/tenders/loyalty/shifts/cash-up; preserve offline till authority but do not claim server cash-up completion.
- [ ] Retain employee references and controlled external payroll/expense journal import; native payroll and country/specialist engines remain deferred.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Execute the relevant A21-A25/A28/A30 module cases only for enabled modes. Unselected scope needs an explicit disposition; existing tests do not activate every module.

**Source/test references inspected (presence is not a new test result):**

- [lib/modules/manufacturing](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/manufacturing)
- [lib/modules/assets](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/assets)
- [lib/modules/projects](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/projects)
- [lib/modules/field_service](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/field_service)
- [test/pos_checkout_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/pos_checkout_test.dart)
- [test/manufacturing_autopost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_autopost_test.dart)

</details>

<a id="task-m3-t31"></a>

<details>
<summary><strong>M3-T31 — Partial: Complete integration contracts and route generated transactions through Team authority</strong></summary>

**Issue:** [M3-T31 #33](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/33). **Owner area:** Flutter + backend integrations. **Dependencies:** M3-T06 M3-T08.

**Requirements:** F06, F11, F16, F19, F20, F24, F27. **Acceptance:** A26, A28, A30, A33, A34, A35. **Screens:** SCR-A05.

**What exists:** API/protocol contracts, recurring/channel/manufacturing/asset helpers and durable queues exist. Several generated financial flows still use local submit and are blocked in Team.

**Remaining work / completion conditions:**

- [ ] Declare ownership/idempotency/reconciliation for imports, webhooks, scheduled jobs and external payroll/expense journals.
- [ ] Route every enabled automatic financial workflow through official server commands, with durable per-operation retry/status.
- [ ] Keep integration failure separate from committed invoices; redact secrets from business exports and support bundles. External delivery/provider acceptance remains in M4.

**Actual evidence:** E01, E02, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Negative local-authority checks plus end-to-end recurring, channel, manufacturing, depreciation and other enabled automation; timeout replay produces one effect.

**Source/test references inspected (presence is not a new test result):**

- [test/team_posting_guard_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_posting_guard_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)
- [test/manufacturing_autopost_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/manufacturing_autopost_test.dart)
- [test/asset_service_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/asset_service_test.dart)
- [src/protocol.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/protocol.rs)

</details>

<a id="task-m3-t32"></a>

<details>
<summary><strong>M3-T32 — Partial: Complete supported opening/history migration and continuity of pending work</strong></summary>

**Issue:** [M3-T32 #34](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/34). **Owner area:** Backend + Flutter migration. **Dependencies:** M3-T04 M3-T17 M3-T22.

**Requirements:** F01, F25, F27. **Acceptance:** A36, A37, A43. **Screens:** SCR-A04, SCR-W10, SCR-M02.

**What exists:** Opening tools and a one-time reconciled Solo-to-Team take-on path exist, with historical tests. A direct general AX/ERPNext full-history Team importer is not assumed implemented.

**Remaining work / completion conditions:**

- [ ] Select and finish opening-only and/or history take-on needed by the commercial profile, using reusable source-neutral adapters.
- [ ] Preserve IDs, dates, cost layers, GL/tax/party history and pending order/receipt/return/credit/payment progress; no historical sends.
- [ ] Make import resumable/idempotent; avoid opening-plus-history double counting and reconcile private deployment mappings separately.

**Actual evidence:** E01, E04; use the ledger above for revision and execution limits.

**Verification to close:** Two synthetic imported profiles plus fresh book, interrupted import/resume, post-take-on business continuation and accountant reconciliation.

**Source/test references inspected (presence is not a new test result):**

- [test/opening_take_on_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/opening_take_on_test.dart)
- [test/solo_to_team_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/solo_to_team_test.dart)
- [test/team_e2e/solo_to_team_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/solo_to_team_e2e_test.dart)
- [tests/solo_migration.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/solo_migration.rs)

</details>

<a id="task-m3-t33"></a>

<details>
<summary><strong>M3-T33 — Partial: Qualify data preservation, upgrade, backup and recovery on the current candidate</strong></summary>

**Issue:** [M3-T33 #35](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/35). **Owner area:** Flutter + backend operations. **Dependencies:** M3-T06 M3-T17.

**Requirements:** F25, F26. **Acceptance:** A34, A37, A38. **Screens:** SCR-A06, SCR-A07.

**What exists:** Backup/recovery, history divergence, device recovery, protocol and migration components have historical container evidence. Current native/current-pairing qualification remains open.

**Remaining work / completion conditions:**

- [ ] Verify upgrades/rollback and old-book preservation, including custom data, IDs, financial history, cost allocations and attachments.
- [ ] Restore server/device state with pending work, numbering floors and report checkpoints; pause integrations until explicitly resumed.
- [ ] Complete current protocol/contract drift and restore/fault evidence without requiring deferred Solo UX or a production cutover.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current client/server recovery E2E, crash/migration tests and native restore of a representative book; production backup drill is separately M4-T05.

**Source/test references inspected (presence is not a new test result):**

- [test/team_e2e/team_restore_e2e_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e/team_restore_e2e_test.dart)
- [test/platform/core/migration_safety_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/migration_safety_test.dart)
- [test/platform/core/crash_safety_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/platform/core/crash_safety_test.dart)
- [tests/history.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/history.rs)
- [scripts/restore_drill.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/restore_drill.sh)

</details>

<a id="task-m3-t34"></a>

<details>
<summary><strong>M3-T34 — Partial: Measure performance and produce installable native RC packages</strong></summary>

**Issue:** [M3-T34 #36](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/36). **Owner area:** Flutter + backend performance/release. **Dependencies:** M3-T29 M3-T33.

**Requirements:** F24, F26. **Acceptance:** A38, A40. **Screens:** SCR-C03, SCR-A04, SCR-A05, SCR-A06.

**What exists:** Native runners, selected-platform workflow, host benchmarks and device benchmark harness exist. New candidate native builds and device workload measurements have not been recorded.

**Remaining work / completion conditions:**

- [ ] Declare the pilot-supported platforms and measured workload budgets; build/install those targets and validate startup, updates and plugin behaviour.
- [ ] Measure realistic large lists/reports/imports, posting concurrency, memory, attachments, backup/restore and job resumption.
- [ ] Fix measured bottlenecks while preserving financial/recovery contracts; host timing is not device performance.

**Actual evidence:** E01, E05; use the ledger above for revision and execution limits.

**Verification to close:** Installable exact-SHA native artifacts and physical device measurements; use local builds first and one selected candidate build round.

**Source/test references inspected (presence is not a new test result):**

- [docs/release/PERFORMANCE_BASELINES.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/PERFORMANCE_BASELINES.md)
- [test/perf/host_benchmark_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/perf/host_benchmark_test.dart)
- [integration_test/device_benchmark_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/integration_test/device_benchmark_test.dart)
- [.github/workflows/release-build.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/release-build.yml)

</details>

<a id="task-m3-t35"></a>

<details>
<summary><strong>M3-T35 — Outstanding: Run the complete current client/backend candidate qualification</strong></summary>

**Issue:** [M3-T35 #37](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/37). **Owner area:** Flutter + backend / validation. **Dependencies:** All enabled M3 implementation tasks.

**Requirements:** F03, F11, F14, F15, F23, F25, F26. **Acceptance:** A01, A02, A03, A31, A34, A35, A36, A37, A38, A40, A43. **Screens:** Cross-cutting / candidate gate.

**What exists:** Earlier broad unit/widget runs and narrower current UI checks exist. There is no complete acceptance run for the revised current M3 profile.

**Remaining work / completion conditions:**

- [ ] Capture exact client/Solo/backend SHAs and matching backend pin; finish affected local financial, permission, storage, protocol and recovery suites.
- [ ] Run independent profiles/fresh book and all enabled common/priority scenarios against the actual backend/PostgreSQL; record expected/actual results and unresolved blockers.
- [ ] Perform one coordinated manual hosted candidate round when ready, reusing unchanged exact-revision evidence and avoiding duplicate unit runs.

**Actual evidence:** E01, E02, E03, E04; current full run NOT EXECUTED; use the ledger above for revision and execution limits.

**Verification to close:** Current complete candidate evidence, not an old green job or test-file inventory; no required acceptance gate is waived for CI cost.

**Source/test references inspected (presence is not a new test result):**

- [tool/team_backend.pin](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/team_backend.pin)
- [.github/workflows/full-acceptance.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/full-acceptance.yml)
- [test/team_e2e](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/tree/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/team_e2e)
- [.github/workflows/ci.yml](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/.github/workflows/ci.yml)

</details>

<a id="task-m3-t36"></a>

<details>
<summary><strong>M3-T36 — Outstanding: Complete real two-user/two-device RC acceptance and sign-off</strong></summary>

**Issue:** [M3-T36 #38](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/38). **Owner area:** Product acceptance + Flutter + backend. **Dependencies:** M3-T35 M3-T34.

**Requirements:** F03, F23, F26. **Acceptance:** A31, A35, A38, A40, A43. **Screens:** Cross-cutting / candidate gate.

**What exists:** The required protocol is documented. Historical multi-device runs used multiple databases in a container, not real users/devices.

**Remaining work / completion conditions:**

- [ ] Run actual operational and accountant journeys with two real users/devices, forced concurrent edits/submissions, intermittent connectivity and revocation.
- [ ] Reconcile goods/billing/money/GL, returns and all enabled priority flows; record accessibility, native installation and recovery outcomes.
- [ ] Resolve blocking defects and record owner acceptance of the declared Team RC scope. RC sign-off is not production cutover approval.

**Actual evidence:** No real-device RC acceptance recorded; use the ledger above for revision and execution limits.

**Verification to close:** Dated users/devices/builds/scenarios/results and sign-off after T35; developer tests or screenshots do not substitute.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [docs/ATLAS_TEAM_SMOKE_TEST.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/ATLAS_TEAM_SMOKE_TEST.md)

</details>

<a id="task-m4-t01"></a>

<details>
<summary><strong>M4-T01 — Outstanding: Deliver backend transactional email and observable send status</strong></summary>

**Issue:** [M4-T01 #39](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/39). **Owner area:** Backend + Flutter communication. **Dependencies:** M3-T28 M3-T31; M3 RC before production use.

**Requirements:** F02, F06, F24. **Acceptance:** A34, A35. **Screens:** SCR-C06, SCR-A05.

**What exists:** Print/export and reminder preparation exist. The historical Team scope records no complete backend sending/delivery-tracking capability.

**Remaining work / completion conditions:**

- [ ] Implement durable sends for the selected quotes, invoices, statements, reminders and purchase orders.
- [ ] Track queued/sent/provider-accepted/failed states and replay-safe retries; claim only status actually supplied by the provider.
- [ ] Preserve posting when delivery fails and qualify recipient permissions/templates and attachment output.

**Actual evidence:** E05; use the ledger above for revision and execution limits.

**Verification to close:** Provider-backed send/retry/failure evidence for the declared communication scope; no current executed delivery result.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [lib/modules/selling/hub_reminder_actions.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/lib/modules/selling/hub_reminder_actions.dart)

</details>

<a id="task-m4-t02"></a>

<details>
<summary><strong>M4-T02 — Partial: Complete payment-provider clearing, fees, payouts and reconciliation</strong></summary>

**Issue:** [M4-T02 #40](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/40). **Owner area:** Backend + Flutter payments. **Dependencies:** M3-T13 M3-T31.

**Requirements:** F09, F24. **Acceptance:** A27, A28, A34. **Screens:** SCR-M01, SCR-M03, SCR-A05.

**What exists:** A provider abstraction, verified Stripe webhook and payment posting tests exist. Full clearing/fees/payout and live end-to-end reconciliation is not complete.

**Remaining work / completion conditions:**

- [ ] Finish one selected provider: invoice link, verified event, clearing, payment/settlement, refund, payout and fees.
- [ ] Reconcile provider and bank totals with ordinary GL/settlement without merely setting an invoice Paid.
- [ ] Document enabled/disabled marketing scope; do not advertise payment links before provider-backed accounting acceptance.

**Actual evidence:** E04, E05; provider end-to-end NOT VERIFIED; use the ledger above for revision and execution limits.

**Verification to close:** Provider sandbox/live-approved test evidence for success, duplicate/reordered callbacks, refund, fees and payout-to-bank matching.

**Source/test references inspected (presence is not a new test result):**

- [src/pay.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/pay.rs)
- [tests/payments.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/payments.rs)
- [test/payout_import_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/payout_import_test.dart)

</details>

<a id="task-m4-t03"></a>

<details>
<summary><strong>M4-T03 — Partial: Qualify selected always-on integrations, portals and scheduled jobs</strong></summary>

**Issue:** [M4-T03 #41](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/41). **Owner area:** Backend + Flutter integrations. **Dependencies:** M3-T07 M3-T31.

**Requirements:** F06, F24, F27. **Acceptance:** A26, A34, A35, A40. **Screens:** SCR-A05, SCR-S08.

**What exists:** Portal and webhook components and client channel/recurring helpers exist. Complete provider/portal security and current Team end-to-end operation are not accepted.

**Remaining work / completion conditions:**

- [ ] Select the supported commerce, banking/shipping, scheduled-job and customer/accountant-portal scope; explicitly defer unused adapters.
- [ ] Complete authentication, ownership, replay/resumption, status/diagnostics and financial reconciliation for enabled connectors.
- [ ] Verify portal restrictions and production monitoring; integrations must not become prerequisites for Solo operation.

**Actual evidence:** E01, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Declared connector/provider and portal end-to-end tests, negative access/replay tests and operational failure/recovery evidence.

**Source/test references inspected (presence is not a new test result):**

- [src/portal.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/src/portal.rs)
- [tests/portal.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/portal.rs)
- [test/channel_import_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/channel_import_test.dart)
- [test/recurring_invoice_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/recurring_invoice_test.dart)

</details>

<a id="task-m4-t04"></a>

<details>
<summary><strong>M4-T04 — Partial: Prove production deployment, monitoring, alerting and rollback</strong></summary>

**Issue:** [M4-T04 #42](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/42). **Owner area:** Backend operations + release. **Dependencies:** M3-T33 M3-T36.

**Requirements:** F26. **Acceptance:** A37, A38, A40. **Screens:** SCR-A05, SCR-A07.

**What exists:** Health/readiness, logs, monitor/backup scripts and deployment/operations runbooks exist. Actual production configuration and firing alerts are not evidenced.

**Remaining work / completion conditions:**

- [ ] Deploy the explicitly qualified client/backend pairing with documented schema migration, rollback, secrets and capacity/retention policy.
- [ ] Configure external uptime, backup-age and job/error monitoring and prove representative alerts fire.
- [ ] Record support diagnostics, incident response and operational ownership; no production deployment is authorised by this task-register update.

**Actual evidence:** E03, E04, E05; use the ledger above for revision and execution limits.

**Verification to close:** Deployment/rollback rehearsal, forced outage/stale-backup alerts, readiness/log redaction and measured operational limits.

**Source/test references inspected (presence is not a new test result):**

- [docs/OPERATIONS.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/OPERATIONS.md)
- [docs/DEPLOYMENT_DIGITALOCEAN.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/DEPLOYMENT_DIGITALOCEAN.md)
- [scripts/monitor.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/monitor.sh)

</details>

<a id="task-m4-t05"></a>

<details>
<summary><strong>M4-T05 — Partial: Complete production-backup restore drills and recovery objectives</strong></summary>

**Issue:** [M4-T05 #43](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/43). **Owner area:** Backend operations + product owner. **Dependencies:** M3-T33 M4-T04.

**Requirements:** F25, F26. **Acceptance:** A36, A37, A38. **Screens:** SCR-A06.

**What exists:** Encrypted backup and isolated restore-drill tooling have historical container evidence. Real production-backup drill and explicit recovery-objective acceptance remain pending.

**Remaining work / completion conditions:**

- [ ] Declare acceptable RPO/RTO and retention; accept the documented 24-hour RPO or implement/qualify tighter recovery when required.
- [ ] Run a clean-host restore from the actual off-site production backup and reconcile documents, stock/cost/GL links and pending work.
- [ ] Establish the operational drill schedule and record device recovery, lost-history reporting and controlled integration resumption.

**Actual evidence:** E03, E04; production drill NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Filed production-backup restore report and accountant comparison; a development seed restore is not this evidence.

**Source/test references inspected (presence is not a new test result):**

- [scripts/restore_drill.sh](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/scripts/restore_drill.sh)
- [docs/evidence/restore-drill-2026-10-23-local.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/evidence/restore-drill-2026-10-23-local.md)
- [docs/team/TEAM_RESTORE_RECOVERY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_RESTORE_RECOVERY.md)

</details>

<a id="task-m4-t06"></a>

<details>
<summary><strong>M4-T06 — Partial: Complete security and privacy acceptance for the commercial profile</strong></summary>

**Issue:** [M4-T06 #44](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/44). **Owner area:** Backend + Flutter / security review. **Dependencies:** M3-T07 M3-T36 M4-T02 M4-T03.

**Requirements:** F03, F24, F26. **Acceptance:** A33, A34, A35, A37. **Screens:** SCR-A01, SCR-A07.

**What exists:** Historical tenant-isolation, role, replay, revoked-device and abuse tests exist. Current complete attachment, dependency, portal/provider and native credential qualification is still open.

**Remaining work / completion conditions:**

- [ ] Revalidate tenant/company enumeration, row/field/export boundaries, roles, stale revisions, revoked credentials and official posting authority.
- [ ] Qualify attachment handling, provider/webhook replay, rate abuse, secret/token storage/redaction and selected public endpoints.
- [ ] Run dependency/security checks and resolve critical/high release findings; record scope and residual decisions.

**Actual evidence:** E01, E03, E04; use the ledger above for revision and execution limits.

**Verification to close:** Current negative-test results and reviewed findings for actual release SHAs and selected endpoints; historical checks are not a full release assessment.

**Source/test references inspected (presence is not a new test result):**

- [tests/tenant_isolation.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/tenant_isolation.rs)
- [tests/abuse.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/abuse.rs)
- [tests/authority_guard.rs](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/tests/authority_guard.rs)
- [test/capture_key_storage_test.dart](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/test/capture_key_storage_test.dart)

</details>

<a id="task-m4-t07"></a>

<details>
<summary><strong>M4-T07 — Outstanding: Run the real-business pilot and month-end accountant reconciliation</strong></summary>

**Issue:** [M4-T07 #45](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/45). **Owner area:** Product owner + pilot users + implementation team. **Dependencies:** M3-T36 M4-T04 M4-T05 M4-T06; enabled integrations qualified.

**Requirements:** F05, F06, F07, F08, F09, F11, F14, F15, F23, F25, F28. **Acceptance:** A31, A36, A37, A38, A41, A42, A43. **Screens:** Cross-cutting / candidate gate.

**What exists:** A four-week pilot including one month-end and forced scenarios is documented. No completed real-business pilot evidence is recorded.

**Remaining work / completion conditions:**

- [ ] Approve the private deployment/take-on plan separately from product acceptance; use the standard commercial build and the qualified scope.
- [ ] Run P1-P10 with multiple roles/devices: concurrency, offline till, revocation/replacement, restore, alerts, journals/expenses/deposits and period lock.
- [ ] Reconcile ordinary trading plus enabled delivery collections, returns/returnables, rebates, contribution and stock close through month-end; obtain written acceptance.

**Actual evidence:** Pilot NOT STARTED in available records; use the ledger above for revision and execution limits.

**Verification to close:** Dated real-use log, exports/screenshots, accountant reconciliation, restore/alert evidence and customer sign-off; automated tests never count as pilot evidence.

**Source/test references inspected (presence is not a new test result):**

- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)

</details>

<a id="task-m4-t08"></a>

<details>
<summary><strong>M4-T08 — Outstanding: Resolve pilot findings and requalify changed candidates</strong></summary>

**Issue:** [M4-T08 #46](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/46). **Owner area:** Flutter + backend + pilot acceptance. **Dependencies:** M4-T07.

**Requirements:** F03, F11, F14, F15, F23, F26. **Acceptance:** A31, A34, A35, A37, A38. **Screens:** Cross-cutting / candidate gate.

**What exists:** No real pilot findings are available because the pilot has not been run.

**Remaining work / completion conditions:**

- [ ] Triage pilot defects by posting/stock/settlement, data loss, permissions, recovery and user-blocking severity.
- [ ] Fix root causes, add necessary regressions and repeat affected business/device scenarios on exact revised candidates.
- [ ] Close critical defects with evidence; retain explicit lower-severity release decisions and avoid re-running unchanged full matrices.

**Actual evidence:** No pilot defect/retest evidence yet; use the ledger above for revision and execution limits.

**Verification to close:** Issue-to-fix-to-regression-to-pilot retest links; final accounting and recovery reconciliation remains valid for the release.

**Source/test references inspected (presence is not a new test result):**

- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)

</details>

<a id="task-m4-t09"></a>

<details>
<summary><strong>M4-T09 — Partial: Prepare signed native releases, distribution and upgrade support</strong></summary>

**Issue:** [M4-T09 #47](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/47). **Owner area:** Flutter release + backend compatibility. **Dependencies:** M3-T34 M4-T08.

**Requirements:** F25, F26. **Acceptance:** A37, A38. **Screens:** SCR-A06.

**What exists:** Native project identities and manual selected-platform build workflows exist. Signed release/installation/upgrade acceptance for the declared Team platforms is not recorded.

**Remaining work / completion conditions:**

- [ ] Build/sign every platform actually claimed, verify clean install and supported upgrades with the qualified backend pairing.
- [ ] Retain accepted binaries/evidence beyond temporary CI artifact expiry and document distribution, rollback and supported versions.
- [ ] Prove safe update/restore and data preservation on representative devices; store publication is a separate authorised action.

**Actual evidence:** E01, E02, E05; use the ledger above for revision and execution limits.

**Verification to close:** Exact-SHA signed artifacts, installation/upgrade/rollback and device results for supported platforms; static identity checks alone do not pass.

**Source/test references inspected (presence is not a new test result):**

- [.github/workflows/release-build.yml](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/.github/workflows/release-build.yml)
- [tool/check_edition.py](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/tool/check_edition.py)
- [docs/team/TEAM_PROTOCOL_CONTRACT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_PROTOCOL_CONTRACT.md)

</details>

<a id="task-m4-t10"></a>

<details>
<summary><strong>M4-T10 — Partial: Complete commercial scope, user guidance and support readiness</strong></summary>

**Issue:** [M4-T10 #48](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/48). **Owner area:** Product owner + release/support. **Dependencies:** M4-T04 M4-T07 M4-T09.

**Requirements:** F23, F24, F26. **Acceptance:** A01, A38. **Screens:** SCR-A07.

**What exists:** Functional specifications and operations/policy templates exist. Team-specific approved commercial terms, supported-feature claims, user guidance and support acceptance are not recorded.

**Remaining work / completion conditions:**

- [ ] Publish the actually qualified feature/platform/integration scope, known limitations and support/incident procedures.
- [ ] Complete operator/accountant onboarding guides, training and administrative recovery documentation.
- [ ] Record owner-approved licensing, privacy/data handling, recovery objectives and service commitments; do not claim country certification or unqualified optional features.

**Actual evidence:** E05; commercial approval NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Review guidance against the final executable and pilot experience; commercial/owner decisions require recorded approval, not automated tests.

**Source/test references inspected (presence is not a new test result):**

- [docs/specification/USER_FUNCTIONAL_SPECIFICATION.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/specification/USER_FUNCTIONAL_SPECIFICATION.md)
- [docs/release/policies/COMMERCIAL_POLICY_CHECKLIST.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/release/policies/COMMERCIAL_POLICY_CHECKLIST.md)
- [docs/OPERATIONS.md](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/blob/5367ea843ad9d7b49c2707238f8cefcf592a9880/docs/OPERATIONS.md)

</details>

<a id="task-m4-t11"></a>

<details>
<summary><strong>M4-T11 — Outstanding: Complete final candidate validation and Team 1.0 release sign-off</strong></summary>

**Issue:** [M4-T11 #49](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/49). **Owner area:** Product owner + Flutter + backend release. **Dependencies:** All enabled M4 tasks; accepted M3.

**Requirements:** F03, F11, F14, F15, F23, F25, F26. **Acceptance:** A31, A34, A35, A36, A37, A38, A41, A42. **Screens:** Cross-cutting / candidate gate.

**What exists:** The GA gate is documented. No accepted Team 1.0 candidate or final pilot/release sign-off is recorded.

**Remaining work / completion conditions:**

- [ ] Record final exact client/backend/pin/platform revisions and all declared scope dispositions; retain valid unchanged evidence.
- [ ] Run the one coordinated manual M4 candidate validation round and any justified changed/failing checks, without duplicate unit or deferred Solo runs.
- [ ] Close required pilot, security, accounting, recovery, migration and packaging gates and record product-owner sign-off separately from customer cutover approval.

**Actual evidence:** Final GA acceptance NOT RECORDED; use the ledger above for revision and execution limits.

**Verification to close:** Complete signed release evidence and accepted real-business reconciliation; neither a green CI badge nor closed task count alone authorises GA.

**Source/test references inspected (presence is not a new test result):**

- [docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/COMMERCIALISATION_IMPLEMENTATION_PLAN.md)
- [docs/CI_POLICY.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/CI_POLICY.md)
- [docs/team/TEAM_1_0_SCOPE_AND_PILOT.md](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/bb80a3160b68bdbe43681f83dc2cf607fd307e91/docs/team/TEAM_1_0_SCOPE_AND_PILOT.md)

</details>

## Screen ownership

All 72 Team screen families have owning tasks. These links do not mark a whole screen implemented. T29 supplies the common visual/usability obligations alongside each business owner. The 10 Solo families stay deferred under their existing programme.

| Screen | User outcome | Owning tasks | Scope |
| --- | --- | --- | --- |
| SCR-C01 | Sign in and choose business | [M3-T05](#task-m3-t05), [M3-T29](#task-m3-t29) | Core |
| SCR-C02 | Team home and work queues | [M3-T02](#task-m3-t02), [M3-T29](#task-m3-t29) | Core |
| SCR-C03 | Search, lists and saved views | [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T34](#task-m3-t34) | Core |
| SCR-C04 | Document detail and linked history | [M3-T07](#task-m3-t07), [M3-T23](#task-m3-t23), [M3-T29](#task-m3-t29) | Core |
| SCR-C05 | Approvals, alerts and work inbox | [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29) | Core |
| SCR-C06 | Attachments, output and operation status | [M3-T06](#task-m3-t06), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M4-T01](#task-m4-t01) | Core |
| SCR-S01 | Customers and contacts | [M3-T09](#task-m3-t09) | Core |
| SCR-S02 | CRM pipeline and activities | [M3-T09](#task-m3-t09) | Core |
| SCR-S03 | Quotation and pricing review | [M3-T09](#task-m3-t09) | Core |
| SCR-S04 | Sales order and mixed exchange | [M3-T09](#task-m3-t09) | Core |
| SCR-S05 | Prices, discounts and sales agreements | [M3-T09](#task-m3-t09) | Core |
| SCR-S06 | Credit control and fulfilment/billing queue | [M3-T09](#task-m3-t09) | Core |
| SCR-S07 | Customer invoice, cash sale and credit | [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T14](#task-m3-t14) | Core |
| SCR-S08 | Customer account, recurring billing and collections | [M3-T10](#task-m3-t10), [M3-T13](#task-m3-t13), [M3-T24](#task-m3-t24), [M4-T03](#task-m4-t03) | Core |
| SCR-P01 | Suppliers and purchasing defaults | [M3-T11](#task-m3-t11) | Core |
| SCR-P02 | Requests, RFQs and supplier comparison | [M3-T11](#task-m3-t11) | Core |
| SCR-P03 | Purchase order | [M3-T11](#task-m3-t11) | Core |
| SCR-P04 | Goods receipt and service acceptance | [M3-T11](#task-m3-t11) | Core |
| SCR-P05 | Supplier bill and receipt matching | [M3-T11](#task-m3-t11), [M3-T14](#task-m3-t14) | Core |
| SCR-P06 | Supplier return, credit and landed costs | [M3-T12](#task-m3-t12), [M3-T21](#task-m3-t21) | Core |
| SCR-M01 | Money received and payments | [M3-T13](#task-m3-t13), [M4-T02](#task-m4-t02) | Core |
| SCR-M02 | Match payments, credits and advances | [M3-T13](#task-m3-t13), [M3-T32](#task-m3-t32) | Core |
| SCR-M03 | Bank import and reconciliation | [M3-T13](#task-m3-t13), [M4-T02](#task-m4-t02) | Core |
| SCR-M04 | Payment runs, deposits and cash transfers | [M3-T13](#task-m3-t13) | Core |
| SCR-W01 | Items, variants and units | [M3-T16](#task-m3-t16), [M3-T20](#task-m3-t20) | Core |
| SCR-W02 | Warehouses, locations and inventory dimensions | [M3-T16](#task-m3-t16) | Core |
| SCR-W03 | Availability and reservations | [M3-T16](#task-m3-t16) | Core |
| SCR-W04 | Picking, putaway and warehouse tasks | [M3-T16](#task-m3-t16) | Core |
| SCR-W05 | Delivery and dispatch | [M3-T10](#task-m3-t10) | Core |
| SCR-W06 | Returns, exchanges and disposition | [M3-T12](#task-m3-t12) | Core |
| SCR-W07 | Stock movement and transfer | [M3-T18](#task-m3-t18) | Core |
| SCR-W08 | Stock count and reconciliation | [M3-T18](#task-m3-t18) | Core |
| SCR-W09 | Convert stock and repack | [M3-T19](#task-m3-t19) | Core |
| SCR-W10 | Batch, serial, quality hold and traceability | [M3-T16](#task-m3-t16), [M3-T32](#task-m3-t32) | Core |
| SCR-W11 | Stock ledger | [M3-T17](#task-m3-t17), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23) | Core |
| SCR-W12 | Movement cost and landed-cost history | [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23) | Core |
| SCR-W13 | Cost close, adjustments and write-downs | [M3-T22](#task-m3-t22) | Core |
| SCR-D01 | Delivery and load planning | [M3-T25](#task-m3-t25) | Priority |
| SCR-D02 | Driver route and stop | [M3-T25](#task-m3-t25) | Priority |
| SCR-D03 | Load reconciliation and collections | [M3-T25](#task-m3-t25) | Priority |
| SCR-D04 | Returnable containers and charges | [M3-T26](#task-m3-t26) | Priority |
| SCR-R01 | Rebate agreement and eligibility | [M3-T27](#task-m3-t27) | Priority |
| SCR-R02 | Rebate calculation and accrual review | [M3-T27](#task-m3-t27) | Priority |
| SCR-R03 | Rebate credit, payable and settlement | [M3-T27](#task-m3-t27) | Priority |
| SCR-F01 | Finance workspace and period checklist | [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24) | Core |
| SCR-F02 | Accounts, dimensions and books | [M3-T05](#task-m3-t05), [M3-T15](#task-m3-t15) | Core |
| SCR-F03 | Posting profiles and accounting preview | [M3-T08](#task-m3-t08) | Core |
| SCR-F04 | Journals, vouchers and allocations | [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23) | Core |
| SCR-F05 | Generic tax setup and review | [M3-T14](#task-m3-t14) | Core |
| SCR-F06 | Exchange rates and revaluation | [M3-T15](#task-m3-t15) | Core |
| SCR-F07 | Period lock and financial year end | [M3-T15](#task-m3-t15) | Core |
| SCR-F08 | Reports, statements and contribution | [M3-T24](#task-m3-t24) | Core |
| SCR-O01 | Budgets and commitments | [M3-T30](#task-m3-t30) | Selected |
| SCR-O02 | Assets, depreciation and disposal | [M3-T30](#task-m3-t30) | Selected |
| SCR-O03 | BOMs, routings and production resources | [M3-T30](#task-m3-t30) | Selected |
| SCR-O04 | Demand, MRP and production planning | [M3-T30](#task-m3-t30) | Selected |
| SCR-O05 | Work orders and WIP | [M3-T30](#task-m3-t30) | Selected |
| SCR-O06 | Operator job and output tablet | [M3-T30](#task-m3-t30) | Selected |
| SCR-O07 | Subcontract processing and custody | [M3-T30](#task-m3-t30) | Selected |
| SCR-O08 | Quality inspections and nonconformance | [M3-T30](#task-m3-t30) | Selected |
| SCR-O09 | Projects, tasks, time and service billing | [M3-T30](#task-m3-t30) | Selected |
| SCR-O10 | Support, warranty and maintenance | [M3-T30](#task-m3-t30) | Selected |
| SCR-O11 | POS sale, return and tenders | [M3-T30](#task-m3-t30) | Selected |
| SCR-O12 | POS shift and cash-up | [M3-T30](#task-m3-t30) | Selected |
| SCR-A01 | Users, roles, devices and approvals | [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M4-T06](#task-m4-t06) | Core |
| SCR-A02 | Forms, fields and workflow designer | [M3-T28](#task-m3-t28) | Core |
| SCR-A03 | Print formats, reports and workspace configuration | [M3-T28](#task-m3-t28) | Core |
| SCR-A04 | Business setup, opening and history import | [M3-T05](#task-m3-t05), [M3-T32](#task-m3-t32), [M3-T34](#task-m3-t34) | Core |
| SCR-A05 | Integrations and durable job queues | [M3-T06](#task-m3-t06), [M3-T31](#task-m3-t31), [M3-T34](#task-m3-t34), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04) | Core |
| SCR-A06 | Backup, restore and upgrade | [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M4-T05](#task-m4-t05), [M4-T09](#task-m4-t09) | Core |
| SCR-A07 | Audit, diagnostics and data health | [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T33](#task-m3-t33), [M4-T04](#task-m4-t04), [M4-T06](#task-m4-t06), [M4-T10](#task-m4-t10) | Core |
| SCR-A08 | Module and commercial profile selection | [M3-T04](#task-m3-t04) | Core |

## Requirement and acceptance coverage

| Requirement | Owning tasks |
| --- | --- |
| F01 | [M3-T01](#task-m3-t01), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T08](#task-m3-t08), [M3-T32](#task-m3-t32) |
| F02 | [M3-T01](#task-m3-t01), [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M4-T01](#task-m4-t01) |
| F03 | [M3-T02](#task-m3-t02), [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T23](#task-m3-t23), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F04 | [M3-T09](#task-m3-t09) |
| F05 | [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T25](#task-m3-t25), [M4-T07](#task-m4-t07) |
| F06 | [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T24](#task-m3-t24), [M3-T31](#task-m3-t31), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T07](#task-m4-t07) |
| F07 | [M3-T11](#task-m3-t11), [M4-T07](#task-m4-t07) |
| F08 | [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T21](#task-m3-t21), [M3-T24](#task-m3-t24), [M4-T07](#task-m4-t07) |
| F09 | [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M4-T02](#task-m4-t02), [M4-T07](#task-m4-t07) |
| F10 | [M3-T08](#task-m3-t08), [M3-T10](#task-m3-t10), [M3-T14](#task-m3-t14), [M3-T24](#task-m3-t24) |
| F11 | [M3-T06](#task-m3-t06), [M3-T08](#task-m3-t08), [M3-T15](#task-m3-t15), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F12 | [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) |
| F13 | [M3-T16](#task-m3-t16), [M3-T20](#task-m3-t20) |
| F14 | [M3-T06](#task-m3-t06), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F15 | [M3-T08](#task-m3-t08), [M3-T11](#task-m3-t11), [M3-T12](#task-m3-t12), [M3-T17](#task-m3-t17), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T26](#task-m3-t26), [M3-T35](#task-m3-t35), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| F16 | [M3-T19](#task-m3-t19), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31) |
| F17 | [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) |
| F18 | [M3-T16](#task-m3-t16), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) |
| F19 | [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31) |
| F20 | [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31) |
| F21 | [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) |
| F22 | [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30) |
| F23 | [M3-T02](#task-m3-t02), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F24 | [M3-T07](#task-m3-t07), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M3-T34](#task-m3-t34), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T10](#task-m4-t10) |
| F25 | [M3-T04](#task-m3-t04), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| F26 | [M3-T01](#task-m3-t01), [M3-T03](#task-m3-t03), [M3-T06](#task-m3-t06), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| F27 | [M3-T04](#task-m3-t04), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M3-T32](#task-m3-t32), [M4-T03](#task-m4-t03) |
| F28 | [M3-T04](#task-m3-t04), [M3-T12](#task-m3-t12), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M4-T07](#task-m4-t07) |

All A01-A43 acceptance cases have task references except A39, which remains explicitly deferred Solo owner/offline acceptance. Relevant shared Solo integrity regressions remain required through T01/T33/T35. Existing ACC-01-ACC-09, N1-N5 and C01-C10 financial fixtures remain referenced by the owning stock/accounting tasks; none is newly marked executed here.

| Acceptance | Owning tasks |
| --- | --- |
| A01 | [M3-T01](#task-m3-t01), [M3-T04](#task-m3-t04), [M3-T35](#task-m3-t35), [M4-T10](#task-m4-t10) |
| A02 | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T35](#task-m3-t35) |
| A03 | [M3-T04](#task-m3-t04), [M3-T08](#task-m3-t08), [M3-T14](#task-m3-t14), [M3-T35](#task-m3-t35) |
| A04 | [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T17](#task-m3-t17) |
| A05 | [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T17](#task-m3-t17) |
| A06 | [M3-T10](#task-m3-t10), [M3-T11](#task-m3-t11), [M3-T17](#task-m3-t17) |
| A07 | [M3-T09](#task-m3-t09), [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T17](#task-m3-t17) |
| A08 | [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T25](#task-m3-t25) |
| A09 | [M3-T06](#task-m3-t06), [M3-T12](#task-m3-t12), [M3-T13](#task-m3-t13), [M3-T16](#task-m3-t16), [M3-T20](#task-m3-t20), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26) |
| A10 | [M3-T12](#task-m3-t12), [M3-T16](#task-m3-t16) |
| A11 | [M3-T11](#task-m3-t11), [M3-T17](#task-m3-t17), [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21) |
| A12 | [M3-T20](#task-m3-t20), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T26](#task-m3-t26) |
| A13 | [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22) |
| A14 | [M3-T22](#task-m3-t22) |
| A15 | [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24) |
| A16 | [M3-T22](#task-m3-t22) |
| A17 | [M3-T18](#task-m3-t18) |
| A18 | [M3-T22](#task-m3-t22) |
| A19 | [M3-T16](#task-m3-t16), [M3-T18](#task-m3-t18), [M3-T19](#task-m3-t19) |
| A20 | [M3-T16](#task-m3-t16), [M3-T19](#task-m3-t19), [M3-T20](#task-m3-t20), [M3-T26](#task-m3-t26) |
| A21 | [M3-T19](#task-m3-t19), [M3-T30](#task-m3-t30) |
| A22 | [M3-T30](#task-m3-t30) |
| A23 | [M3-T30](#task-m3-t30) |
| A24 | [M3-T30](#task-m3-t30) |
| A25 | [M3-T30](#task-m3-t30) |
| A26 | [M3-T10](#task-m3-t10), [M3-T12](#task-m3-t12), [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M3-T27](#task-m3-t27), [M3-T31](#task-m3-t31), [M4-T03](#task-m4-t03) |
| A27 | [M3-T13](#task-m3-t13), [M3-T14](#task-m3-t14), [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M4-T02](#task-m4-t02) |
| A28 | [M3-T13](#task-m3-t13), [M3-T25](#task-m3-t25), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31), [M4-T02](#task-m4-t02) |
| A29 | [M3-T14](#task-m3-t14) |
| A30 | [M3-T15](#task-m3-t15), [M3-T24](#task-m3-t24), [M3-T30](#task-m3-t30), [M3-T31](#task-m3-t31) |
| A31 | [M3-T02](#task-m3-t02), [M3-T17](#task-m3-t17), [M3-T21](#task-m3-t21), [M3-T22](#task-m3-t22), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T27](#task-m3-t27), [M3-T29](#task-m3-t29), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| A32 | [M3-T08](#task-m3-t08), [M3-T15](#task-m3-t15) |
| A33 | [M3-T08](#task-m3-t08), [M3-T09](#task-m3-t09), [M3-T15](#task-m3-t15), [M3-T28](#task-m3-t28), [M3-T31](#task-m3-t31), [M4-T06](#task-m4-t06) |
| A34 | [M3-T06](#task-m3-t06), [M3-T18](#task-m3-t18), [M3-T20](#task-m3-t20), [M3-T25](#task-m3-t25), [M3-T27](#task-m3-t27), [M3-T31](#task-m3-t31), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T01](#task-m4-t01), [M4-T02](#task-m4-t02), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| A35 | [M3-T02](#task-m3-t02), [M3-T05](#task-m3-t05), [M3-T07](#task-m3-t07), [M3-T23](#task-m3-t23), [M3-T24](#task-m3-t24), [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T31](#task-m3-t31), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T01](#task-m4-t01), [M4-T03](#task-m4-t03), [M4-T06](#task-m4-t06), [M4-T08](#task-m4-t08), [M4-T11](#task-m4-t11) |
| A36 | [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A37 | [M3-T06](#task-m3-t06), [M3-T28](#task-m3-t28), [M3-T32](#task-m3-t32), [M3-T33](#task-m3-t33), [M3-T35](#task-m3-t35), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T06](#task-m4-t06), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T11](#task-m4-t11) |
| A38 | [M3-T03](#task-m3-t03), [M3-T05](#task-m3-t05), [M3-T06](#task-m3-t06), [M3-T07](#task-m3-t07), [M3-T29](#task-m3-t29), [M3-T33](#task-m3-t33), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T04](#task-m4-t04), [M4-T05](#task-m4-t05), [M4-T07](#task-m4-t07), [M4-T08](#task-m4-t08), [M4-T09](#task-m4-t09), [M4-T10](#task-m4-t10), [M4-T11](#task-m4-t11) |
| A39 | Deferred Solo; not a Team milestone gate |
| A40 | [M3-T28](#task-m3-t28), [M3-T29](#task-m3-t29), [M3-T34](#task-m3-t34), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T03](#task-m4-t03), [M4-T04](#task-m4-t04) |
| A41 | [M3-T25](#task-m3-t25), [M3-T26](#task-m3-t26), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A42 | [M3-T27](#task-m3-t27), [M4-T07](#task-m4-t07), [M4-T11](#task-m4-t11) |
| A43 | [M3-T04](#task-m3-t04), [M3-T05](#task-m3-t05), [M3-T32](#task-m3-t32), [M3-T35](#task-m3-t35), [M3-T36](#task-m3-t36), [M4-T07](#task-m4-t07) |
## Dashboard navigation execution record

Preserved bounded UI evidence from the prior increment. Its open conditions are now tracked by the tasks above. This section does not claim that later documentation edits reran the application tests.

### Revisions and scope

| Component | Revision / status |
| --- | --- |
| Team app before this increment | `7822a32c5821b643001fa3f0b3dc6eb4dbc49752` |
| Solo companion before this increment | `ac834653a71e22fc3a2e60143cfcd7f70cc95460` |
| Implemented client revision | `bb80a3160b68bdbe43681f83dc2cf607fd307e91`; this archived UI result does not refer to later documentation commits |
| Backend pin | `KevinBusuttil/neuradix-atlas-team-backend` at `3cf978c79817a7bef9656e2a89565bcf322dc8fa`, unchanged |
| Backend execution | Not run for this presentation increment; no backend, protocol, financial engine or schema change |
| Product scope | Team dashboard and common navigation; existing routes remain the destination for business actions |
| Milestones / CI | M3 Team RC → M4 Team 1.0; manual-only workflows, no hosted run dispatched |

The shared implementation, tests and licensed font assets are mirrored into the
Solo repository. Its fixed edition still selects its existing theme, shell and
home. This does not start dedicated Solo UX or release work.

### Screen and requirement evidence

| Screen / requirement | State in this increment | Evidence and remaining boundary |
| --- | --- | --- |
| SCR-C02; REQ-F03/F23 | **Limited: dashboard implemented** | Real cache projection for cash, customer outstanding, bills due, recent records and drafts. Loading, error/retry, empty and missing-context states. Tests cover permissions, currencies, dates and refresh. Date-range selection, filtered report equivalence, stock KPIs, full work/approval queues and user acceptance remain open. |
| Common navigation; SCR-C01/C03/C05/C06 entry points | **Implemented navigation; existing destinations reused** | Desktop sidebar, compact rail, phone navigation and More sheet; selected state follows nested document routes. Current business links to existing Team connection settings. Search/Ctrl-or-Cmd-K, notifications, settings and sync status use existing app routes/providers. No new multi-company switcher, search engine, inbox or onboarding flow. |
| REQ-F02/F03 | **Limited: new presentation filters verified locally** | New menu/actions use metadata operations; new dashboard uses document/field grants and passes the current operator/roles to row-filtered reads. Owner/Accountant view preference grants no permissions. End-to-end authority across existing forms, search, exports and server sessions remains an RC qualification item. |
| REQ-F23; A31/A35 | **Limited: dashboard projection only** | Base-currency cash; separate transaction-currency AR/AP amounts; no invented exchange rate or sample production balance. Links open existing ledgers/registers; exact prefiltered reconciliation with every destination is still required before full SCR-C02/A31 acceptance. |
| REQ-F26; A38 | **Existing behaviour preserved; limited local regression evidence** | Last confirmed sync, pending/rejected work and errors visible. Refresh reloads the device cache. Posting authority tests pass; no live backend, native package, two-device or recovery qualification is claimed. |
| Other selected screens and accounting/stock requirements | **Unassessed by this increment** | Existing functionality and previous evidence remain in their owning trackers. This UI change does not establish new AX posting parity, stock-close, report/export or migration acceptance. |

#### Implemented behaviour and data basis

- Team alone opts into `TeamTheme`, `TeamShell` and `TeamDashboard` through
  `buildAtlasRouter`. Light/dark/system appearance uses the existing stored theme
  preference. DM Sans 400/700 is bundled with its OFL licence; there is no runtime
  font download or new package dependency.
- The shell consumes the existing workspace registry, feature switches and
  routes. Quick actions open invoice, receipt, stock, payment or account screens;
  they do not submit or post documents. Existing Team server authority and the
  offline POS exception are unchanged.
- The projection resolves the connected Team company against the local book.
  Unresolved/ambiguous context stops totals. Explicitly differently scoped rows
  are excluded; legacy unscoped rows are accepted only in the single-company
  cache. Full multi-company session/cache isolation remains a release gate.
- Cash sums cash/bank GL entries through today in the business base currency.
  Missing base amounts for a foreign-currency entry prevent a partial total.
  Future entries are excluded and signed reversal entries remain included.
- Customer outstanding uses current balances on submitted, non-future invoices,
  including credit balances, grouped by transaction currency. Bills due use
  positive current outstanding amounts due through the next seven days,
  including overdue bills; a missing due date falls back to the posting date.
  Missing amount/date/currency data produces a visible problem, not a false zero.
- These are cached current balances, not historical as-of receivables or a new
  financial report. Refresh is explicitly a cache reload. Completed sync and
  debounced document events refresh the projection without an extra network loop.
- Recent records show the latest permitted document identities/status/timestamps.
  Draft counts are labelled as drafts, not approvals or dispatch-ready orders.
  Users without finance access receive task-oriented content and permitted actions.

### Local validation

Environment: Flutter **3.44.0**, Dart **3.12.0**. Fixture data is synthetic and uses
the production router, themes, shell, dashboard and projection. Test fixtures
include two different currency/company identities, a fresh book, disconnected
and ambiguous contexts. These are unit/widget cases, not the full A43 company
lifecycle qualification.

| Executed check | Result |
| --- | --- |
| `flutter pub get --offline --enforce-lockfile` | Passed; dependency lockfile unchanged |
| `flutter analyze --no-pub` | Passed; no issues |
| `flutter test --no-pub test/edition test/ux/hub_shell_widget_test.dart test/ux/navigation_scope_test.dart test/platform/core_ui/shell test/owner_kpis_test.dart test/report_refresh_test.dart --reporter expanded --concurrency=2 --timeout=90s` | **171 passed**; includes Team projection/shell and existing Solo/navigation regressions |
| `flutter test --no-pub test/team_posting_guard_test.dart test/team_posting_test.dart --reporter expanded --timeout=90s` | **14 passed**; includes server-only journal submission, disconnected guards, period lock and offline till exception |
| Bundled-font Flutter render capture, `test/edition/team_dashboard_widget_test.dart`, test name `capture implemented dashboard using bundled fonts` | **1 passed** with `ATLAS_UI_CAPTURE_DIR` set; desktop light/dark and phone images rendered and visually inspected |
| Solo companion: `flutter pub get --offline --enforce-lockfile`, followed by `flutter test --no-pub test/edition/edition_experience_test.dart test/edition/edition_posting_guard_test.dart --reporter expanded --timeout=90s` | Dependencies resolved without lock changes; **13 passed** on the mirrored Solo checkout |
| `python3 tool/check_edition.py` in both apps | Passed; both fixed editions and 11 native identity files per app agree |
| `python3 tool/check_shared_sources.py ../merged` from Team | Passed; **747 matching files**, including the new font assets |

The widget suite exercises 360px phone, 390px phone at 2× text, 768px tablet,
1024px tablet at 2× text, and 1440px desktop layouts across light/dark themes;
compact More navigation, actual quick-action route selection, keyboard search,
loading/error/retry, restricted access, local-edit/sync refresh, disconnection,
tap-target semantics and theme persistence. A route-selection test does not
establish that a business form completed its financial lifecycle.

Reproduce images locally without adding a CI job:

```bash
ATLAS_UI_CAPTURE_DIR=/tmp/atlas-team-ui flutter test --no-pub \
  test/edition/team_dashboard_widget_test.dart \
  --plain-name 'capture implemented dashboard using bundled fonts' \
  --reporter expanded --timeout=90s
```

The images are captures of implemented Flutter widgets using synthetic records,
not screenshots of a live customer's connected business. They are separate from
the proposed SVG screen atlas. No screenshots or test data enter production assets.

### Remaining work and release claims at this increment

| Classification | Required next evidence |
| --- | --- |
| BLOCKER-TEAM-RC | Complete the selected SCR-C02 work queues and report-filter drill-through; apply the visual system to the next operational register/detail journeys without changing financial rules. |
| BLOCKER-TEAM-RC | Verify current-user metadata, row/field permissions and server scope across existing search, lists, forms and exports. The existing global search and generic forms are reused; the new dashboard checks are not a security certification of those paths. |
| BLOCKER-TEAM-RC | Run the integrated candidate against the actual pinned backend; qualify onboarding, revocation, retries, concurrent posting and sync/recovery using two users/devices and selected native packages. |
| BLOCKER-TEAM-RC | Complete the selected common trading/stock/accounting fixtures and supported take-on paths in the delivery plan, including independent expected vouchers and current client/backend revision links. |
| PILOT / BLOCKER-TEAM-GA | Observe real operator and accountant tasks, accessibility/device behaviour, month-end reconciliation, restore/upgrade, signing, support and deployment using the declared commercial profile. |
| Deferred Solo | Dedicated plain-language Solo UX, owner observations, pilot and release; preserve its current independent/offline behaviour meanwhile. |

Continue useful implementation within **M3 Team RC**, then pilot/release work in
**M4 Team 1.0**. There is no third milestone, customer-specific product branch,
automatic CI trigger or production cutover associated with this checkpoint.
