# Historical import and continuity

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#gates).** Stage equipment, terms, clocks, open visits, entitlement, custody, work in progress, next cycles, holds, claims and charge allocations with stable identities. Qualify SV55–56 in opening and history modes. Reconcile owning ledgers once and fence automation and sends until release.

**Specification 1.21 · Mandatory Team CRM.** Prove [CRM opening and history](CORE_CRM.md#migration) under CR53–55, with both adoption modes. Preserve original receipt, paid and uncommitted shares, restrictions, owners and deadlines. Activate only approved remaining work. No historical sends on replay or restore.

**M3 · [Payroll continuity](CORE_HR_AND_PAYROLL.md#81-provider-continuity-and-recovery).** Apply HP45 and HP53–56 to both import modes. Use protected H06 with one owner per entitlement interval, confirmed paid state and reconciled remaining shares. Preserve prior cumulative values, contribution weeks, outstanding leave, accepted outputs and applicable 2026 equality history. Compare March after a February opening and again after full history. Freeze restored sends until original external status is resolved.

**Specification 1.19 · [REST API and MCP server](REST_AND_MCP.md#gates) are mandatory for Team M3.** Keep full-history and opening ingestion on the bulk path. RM16 checks committed history and continued work via scoped reads. RM18 measures concurrent traffic. No per-document REST ingestion loop, tool-driven import or disclosure of staging data.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** For HI01–07 include [retail continuity](retail/RETAIL_COMMANDS.md#continuity) in both opening and full history. Preserve series, open shifts, unsettled clearing, last acknowledged operations, value and refund rights and original cost. Quarantine insufficient evidence. Repeat both timed isolated rehearsals under HI08.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-19)** — Include a partially billed job in the shared linked week. Test both import modes, reconcile legacy flags and preserve the remaining two hours, €40 accrual and €160 commitment. Resume without duplicating April earnings. Retain migration priorities and throughput evidence.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-17)** — Qualify both opening-only and full-history modes through the first charge, replacement and close. Preserve original cost, component links, accumulated movements, lives, next due rights and source history. Quarantine ambiguous local journals and avoid loading the same opening twice.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** Test portable opening work and complete production history with operations, original receipts, lot allocations, retained ownership, WIP by book and resumable partials. Reconcile at cutoff before resuming execution.

**Team · Mandatory M3 contract and M4 evidence · Pending verification**

Atlas must bring a business into normal operation with its posted history intact. A user can find a prior delivery from its invoice, inspect the original cost and subsequent adjustments, return the remaining eligible quantity and settle the balance. Existing [F25 and F26](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md), [Q16](WORKED_ACCEPTANCE_CASES.md#q16) and [Q17](WORKED_ACCEPTANCE_CASES.md#q17) apply.

## Where the work belongs

| Owner | Responsibility |
| --- | --- |
| Private deployment team | Confirm rights and access. Extract each authorised source through an isolated adapter, transform to the agreed format and supply independent controls for the same consistent checkpoint. Keep source code, schema mappings, credentials, real records, exceptions, measured volumes, deadlines and switch authorisation private. |
| E · Migration and reconciliation | Publish a versioned package contract. Stage, validate, resume, reconcile and measure it with independent synthetic profiles. The Rust host owns every official effect. Atlas runs without the adapter after migration and on a fresh book. |
| A · Finance | Verify posting ownership, account dimensions, allocations, payments, tax, currencies, close and group results. |
| B · Inventory | Verify positions, [Inventory Profiles](INVENTORY_PROFILES.md), quantities, layer ages, original costs, subsequent adjustments and stock continuity. |
| C · Trading | Verify document links, billing, returns, commitments, deposits and rebate obligations. |
| D · Flutter and distribution | Present scope, preview, progress, quarantine, retry, results and traceability. Keep real packages and support exports outside product repositories. |

Qualify **both opening-only and full-history operation** in M3. Publish the exact capability of each offered adapter separately. No adapter gains approval from a successful generic test. Build product requirements from independently described business outcomes. Use original synthetic fixtures and exclude proprietary implementation material from developer sessions.

## Package and operator workflow

1. **Declare scope.** The manifest names the source instance, partition, companies and books, cutoffs with time zones, package generation, parent checkpoint, schema and mapping versions, profile revisions and supported operations. List all enabled modules and periods, record counts, control totals and file digests. Distinguish an independently verified zero from missing coverage. Reject incompatible versions, expired approvals and unauthorised scopes before mutation.
2. **Preview.** The authorised operator sees mapped companies, opening date, coverage grid, missing references, duplicate candidates, unbalanced groups and affected periods. Show controls beside proposed results. Explain each exclusion. Bind approval to the manifest, target revision and policy versions. A changed input requires a new preview.
3. **Load.** Stage files in bulk. Resolve distinct identities, units, positions and account mappings once per version. Apply set-based checks, then commit bounded groups whose required dependencies are present. Parallelise independent groups. Preserve order within linked costs, fulfilment chains and transfers. Record incomplete cross-company pairs for recovery and block their acceptance.
4. **Review.** Show read, accepted, unchanged, held, blocked and corrected counts by entity, period and family. Give each exception its source key, reason, dependants, owner and permitted action. An isolated error holds only affected work. A coverage gap blocks the affected scope. Drill through to source references, document portions, quantity and value events, settlements and vouchers at the same checkpoint.

### Identity and restart rules

Use an immutable identity comprising source instance, partition, company, record kind, stable record and line keys and deterministic component. Preserve source identifiers losslessly, including leading zeroes and 64-bit values. Store revision and content digest separately so correcting a payload cannot create a second economic effect. Keep source posting, goods, accounting, settlement, recorded and import times distinct. Preserve unknowns. Transport exact decimal strings with explicit units and currencies.

A restricted Rust import command checks the session, import permission, target, manifest and approved scope. Commit facts, identity links, applied revisions, operation result, audit and checkpoint together. Fail a conflicting identity. After uncertain acknowledgement, look up the durable result before retrying. Replaying identical content under a new package or operation ID adds nothing. Suppress historical email, payment collection, fiscal issue, printing, dispatch, scheduler actions and automated earning, including extension hooks. Keep import audit events separate from live dispatch queues.

### Opening and subsequent events

Load the approved opening trial balance once. Link individual residuals, older references, original receipt layers, advances, open orders, work in progress, transit and unbilled goods. Preserve amounts, original age, ownership, custody, restrictions and eligible continuations. A brought-forward voucher already represented in opening cannot post again. A later invoice for opening goods cannot receive the goods twice.

In full history, preserve the original document lines and posted results. Source vouchers own the historical general ledger. Link stock, tax, party and commercial details to those effects. Store individual dated reversals, settlements and value adjustments. Reconcile cumulative fields against detail without adding them again. Avoid applying current prices, tax, allocation rules or costing algorithms to historical documents. Missing history stays visible. Refuse an unsupported subsequent operation until it has an approved basis.

**Worked example.** A receipt adds 100 units at €10. An issue consumes 60. A later €100 charge is attributed by the source as €40 to remaining stock and €60 to cost of sales. The import must show 40 units worth €440 and cumulative cost of sales of €660. The adjustment changes quantity by zero. Its voucher posts once. Repeating the package preserves both totals. A subsequent native issue of one unit from this single remaining layer at €11 leaves 39 units worth €429.

### Incremental import

Compare complete key sets, versions and content against the accepted checkpoint, using a verified change feed or reconciled snapshots. Detect insertions, revisions, reversals, deletions, late costs and settlements between older documents. Date filters alone are insufficient. Preserve the earlier evidence. Rebuild an isolated candidate or use approved linked corrections. Recheck affected positions, later allocations and reporting periods, reopening the baseline if necessary. Invalidate affected approvals and recompute only the impacted dependencies when completeness is provable.

## Acceptance and evidence

Run locally against the pinned Rust, PostgreSQL and native Flutter pair. Record inputs, expected and actual results, revisions, timings, discrepancies, reviewer and decision under existing tasks. Keep deployment evidence private. A synthetic pass cannot close field acceptance.

<a id="hi01"></a>
### HI01 · Portable contract

M3-T32. Exercise two differently configured synthetic businesses and a fresh book. Change IDs and policy assignments. Reject malformed, missing, out-of-scope and stale packages. Demonstrate ordinary operation with no source connection.

<a id="hi02"></a>
### HI02 · Opening continuity

M3-T32. Include an older receipt billed after opening, a partially paid invoice, year-end carry-forward, held goods and a missing required position attribute. Reject the ambiguity, correct it and prove each opening balance and goods receipt occurs once.

<a id="hi03"></a>
### HI03 · Historical ownership

M3-T32. Run the charge example and a partly returned sale with an independent credit. Trace both stock and accounting effects to their original portions. Change the current policy and rerun. Require unchanged history and empty external delivery queues.

<a id="hi04"></a>
### HI04 · Recovery and late changes

M3-T32 and T33. Interrupt staging and lose an acknowledgement after commit. Replay, then deliver a corrected amount, a deleted draft, a reversed payment and a backdated adjustment. Compare the resulting position with an independently rebuilt candidate. Verify superseded evidence remains accessible.

<a id="hi05"></a>
### HI05 · Independent reconciliation

M3-T32. Reconcile every company and period against controls generated independently of the importer. Check source identities and totals, debits and credits separately by account and dimension, trial balance, financial statements, tax, bank, open items by currency, stock by physical position, valuation by pool, remaining layers, interim accounts, margin, assets, production and project balances. Include the standard active profiles and the inactive-company control. Check paired trades, eliminations and consolidation separately. Seed offsetting errors. Require detection and zero unexplained differences or balancing plugs.

<a id="hi06"></a>
### HI06 · Continue after restore

M3-T32–T33. On an isolated restore complete a partial order, settle an invoice, apply a credit, process a return and a late supplier charge, issue from imported layers and close. Confirm pending obligations remain actionable exactly once. M3-T35–T36 require integrated results and independent operational and Finance review.

<a id="hi07"></a>
### HI07 · Populated-book capacity

M3-T34 with T32. Declare hardware, network, concurrency, workload mix, outage and recovery budgets before testing. Benchmark a full period, its successor, a peak period, a late correction and a restart. Record extraction, mapping, transfer, staging, commit, projection rebuild, verification, waits and repair time separately. Time the entire path including overlaps once. Report stock events, lines, backlog and reviewer minutes alongside unique newly reconciled voucher headers per elapsed hour. Count no retries or skipped duplicates.

For planning, test **10,000 reconciled headers per hour** as an engineering objective. This is unmeasured and workload-dependent. A prepared-package rerun excludes extraction and must be labelled separately. Forecast hours using outstanding volume divided by the sustained rate for each workload, adding unmeasured one-off work and a stated recovery reserve. Compare against agreed budgets. Investigate missed targets and repeat without reducing controls.

<a id="hi08"></a>
### HI08 · Field evidence and handover

M4-T01–T06 verify side-effect isolation, permissions, monitoring, restore and recovery on the release configuration. T07 requires actual three-company pilot and month-end evidence. Keep pilot writes separate from production history. T08–T11 require corrected findings, renewed affected approvals, the signed build, operator instructions and two timed rehearsals including recovery.

For deployment, keep the source as sole issuer until the agreed freeze. Capture the final day and all changed older records, reconcile outstanding work and balances, verify numbering and queues, and obtain explicit authority before enabling native writes. If time or controls fail, retain source authority. After activation preserve and reconcile every native write during recovery. Product approval alone cannot authorise a customer switch.
