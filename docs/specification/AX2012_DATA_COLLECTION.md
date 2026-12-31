# AX posting settings and actual usage

31 December 2026 · Extract version 1.3 · SQL Server 2012 / AX 2012 R3.

Run [AX2012_Posting_Profile_Extract.sql](../../tool/ax/AX2012_Posting_Profile_Extract.sql)
to supply the evidence needed to select common posting modes and prioritise M3.
It reads AX application tables and writes only session-local temporary tables.
It does not post, update configuration, run a close, create persistent database
objects or change balances. There is no dirty-read hint.

The requested settings columns were checked against the supplied AOT exports.
The script checks live table/column availability before using the core schema,
reports missing optional settings and resolves the ledger's legal entity through
the available AX inheritance layout. The current revisions have been statically checked, **not run
against an AX SQL Server instance by this review**. Earlier user-run results have
been reviewed separately. Missing schema is a result to review, not a
reason to substitute a guessed field or company join.

## First extraction

1. Open a new query in SQL Server Management Studio, connected to the AX
   **application database**. A recent restored copy or stable reporting replica
   gives the most consistent results; normal reads on a busy live database can
   wait for locks and different result sets can observe different commits.
2. Set `@Companies` to a comma-separated list of AX company codes, or use
   `@Company` for a single company. Set only one selector; both `NULL` means all
   legal entities. Matching ignores letter case and trims surrounding spaces.
   Optional `@Partition` and `@LedgerRecId` narrow the selection further. Every
   requested company must resolve to a ledger within those filters; a missing
   company stops the extraction instead of silently omitting it. The accounting
   company comes from the ledger's legal entity, not the source voucher's company.
   Public defaults remain generic; installation values belong in a private copy.
3. Set the date interval. The default is **1 January 2025 through 31 December
   2026**, expressed as `>= '20250101' AND < '20270101'`. Include a complete year
   with inventory and financial closes if possible. It is not a request to change
   the database's posting dates.
4. For the first pass, leave `@IncludeStockUsage = 0` and
   `@IncludeVoucherExamples = 0`. Configured stock posting/model settings and
   actual stock-related GL types are already included. Set stock usage to `1`
   when the additional inventory-origin and dated cost-settlement summaries are
   needed; this performs extra reads of the large inventory tables.
5. Execute the entire script in one session. Retain every numbered result set
   and the **Messages** output, including missing-table/column or truncation
   notices. Do not select only the rows that look familiar.
6. Save each result grid as CSV, using its `ResultSet` value as the filename, then
   package the results together. A text export is also usable if headers and
   complete values are retained. Send the files privately to the project owner
   or the implementation discussion; **do not commit extracts to these public
   product repositories**.

`@MaxSettingsRecordsPerTable` defaults to 5,000. The status result reports total
matching and exported record counts separately. `TRUNCATED_RECORDS` means that
table is incomplete: narrow the company scope or raise the limit deliberately
and repeat that extraction. GL usage is aggregated, with no silent row cap.
An empty result within a limited interval is not proof that a feature is unused.

## Focused follow-up after the first extract

Use [AX2012_Posting_Qualification_Followup.sql](../../tool/ax/AX2012_Posting_Qualification_Followup.sql)
for grouped rebate modes/validity, inventory-origin and dated cost-settlement
usage, plus journal IDs selected from the first usage file. Populate company,
partition and requested journal IDs only in a private copy. It avoids repeating
the full GL usage aggregation and reports missing/oversize voucher requests.
A capped first-record agreement sample can contain old records still valid now;
aggregate the population rather than exporting millions of raw agreements.

Extractor 1.2 renders date/time setting values in ISO format, recognises the
possible cash-discount Percent physical-column alias only when present, and
limits account-map references to bigint ledger-dimension columns. Zero source
and posting classifications are labelled explicitly and require source context. A boolean
whose name contains LedgerDimension is not an account reference. These are
extraction corrections, not changes to AX configuration or application posting.
The original extracts remain usable for the review; no full rerun is required.

Follow-up 1.1 preserves the recorded source-journal owner and reports exact-number
candidates when that owner is blank. It emits candidate company, record ID, match
count and status, including all ambiguous candidates. A unique ownerless match
is still unverified. No fallback silently substitutes the accounting company,
and a missing optional journal link does not invalidate complete voucher lines.
Extractor 1.3 aligns the standard-cost role guidance with the qualification findings;
a settlement role is not automatically an emitted GL role.

The [current qualification handoff](POSTING_QUALIFICATION_FINDINGS.md) uses the
reviewed follow-up outputs to start bounded implementation work. Do not repeat
the broad extracts simply because individual source fixtures remain unfinished.

## Results and decisions

| Result | What it supplies | What it helps decide |
| --- | --- | --- |
| 01 Run info / 02 Ledger scope | Time, filters, legal entities, ledgers and currencies | Exact evidence scope; distinguish company and source-voucher identity |
| 03 Settings status | Missing tables/fields and per-table completeness | Whether an omitted setting is absent, unavailable or truncated |
| 04 Posting settings | 24 source-checked tables: inventory models/profiles, sales/purchase parameters, customer/supplier profiles, journals, payment methods, bank GL links, charges, cash discounts, generic tax and rebate settings | Which physical/financial recognition, account-selection, settlement and commercial modes need qualification |
| 05 Setting account map | Ledger-dimension references resolved to display values and main accounts where applicable | Explain configured posting destinations without guessing account numbers |
| 06 Actual GL usage | Company/month/source category/posting type/main account/currency/layer/correction breakdown, counts, signed amounts, gross magnitude and example journal-entry IDs | Prioritise frequently used modes and identify rare but material closing/correction paths |
| 07 Usage control totals | Header count, account-line count and signed accounting totals per ledger | Detect empty, partial or unexpectedly unbalanced extraction scope |
| 08 Item-model assignments | Current item counts by model group and model-group company | Which configured costing models are attached to items; this is master-data coverage, not transaction frequency |
| 09 / 09B Optional stock usage | Actual inventory-origin activity and separately dated cost settlements | Distinguish goods-origin use from cost adjustments on older movements |
| 10 Extension schema candidates | Metadata for relevant distribution, return, rebate and deposit setup surfaces | Identify a small follow-up extract for installation-specific settings without hardcoding private extension names into the product |
| 11 Optional voucher examples | Every GL line for up to the selected number of representative journal entries | Start a focused source-to-voucher review; this is not yet a full fixture pack |
| 12 Completion | Completion time and settings needing review | Confirm the run reached the end; retain warnings as part of the evidence |

The numeric source-category and posting-type values are always retained, including
values outside the selected common register. Friendly symbols come from the
supplied source baseline. Unmapped values mean **review**, not “no GL”, and do not
automatically become implementation requirements. A region-specific value that
appears in history can remain historical evidence while new country functionality
stays deferred.

## Interpretation limits

- Settings describe the current database snapshot. To explain older vouchers,
  confirm whether profiles, accounts, tax rules or costing settings changed.
- Usage counts are evidence of activity, not the whole business requirement.
  Low-frequency returns, year-end adjustments, write-offs and recovery paths
  may still be necessary. Confirm intended future use as well as history.
- `SignedAccountingAmount` preserves the stored sign. `IsCredit` and
  `IsCorrection` are retained separately; negative corrections must not be
  misclassified by a simplistic positive=debit rule. Gross magnitude counts
  both sides of posting activity and is not sales turnover. Journal-entry and
  distinct-dimension counts within groups are not additive across groups.
- Configuration rows are in field/value form so different tables can be returned
  in one result set. A zero is a value; `NULL` is distinct. A payment account
  can be a dynamic bank/party account rather than an ordinary main-account
  dimension. Resolve it using its account type and bank/profile settings.
- Optional inventory totals contain current cumulative cost fields for rows
  whose financial or physical date is in range. They are **not an as-of stock
  valuation** and the physical/posted/adjustment fields must not simply be added
  as one cost. Dated settlement usage is separate and includes adjustments to
  older movements; posted and cancelled states remain visible.
- The example selector is capped and is not a complete or unbiased sample of
  every mode. After reviewing usage, select exact examples for partials, returns,
  settlements, freight/cost close, rebates and delivery collections. Full parity
  needs source lines, configuration and linked stock/tax/party facts as specified
  in section 13 of the main specification, not GL totals alone.

The fixed settings list omits bank account numbers/IBANs, contact details and
credentials. The results still contain private account mappings, agreement/party
references, actual amounts and installation-specific schema names. Keep them
with the deployment evidence. Only generic decisions and synthetic approved
fixtures belong in the Atlas repositories.

## How this feeds the two milestones

During **M3 Team RC**, use these results to select and qualify the common modes
in the [business priorities](BUSINESS_WORKFLOW_PRIORITIES.csv) and
[common posting register](AX2012_Common_Posting_Coverage_Register.csv). Record
current usage, intended future need, active setup, expected examples and the
resulting implementation scope in the existing Team baseline record. Missing
private configuration blocks a claim of exact parity for that mode; it does not
stop unrelated reusable product implementation.

During **M4 Team 1.0**, confirm the declared commercial profile with the first
live deployment's accountant and operational users, including period-end,
stock/GL, collections and rebate reconciliation. Customer data acceptance is
separate from the product release. This data-gathering step adds no milestone,
no automatic CI and no customer-specific product code or label.
