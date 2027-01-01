# Posting qualification findings and implementation handoff

**Historical evidence only · Superseded for implementation on 2 January 2027.** The text below records prior research. Exclude its instructions, linked extraction scripts, source inventories and numeric role registers from product development, AI context, build inputs, tests and releases. Keep any authorised source work in a separate private adapter. Review earlier materials under [IE01](INDEPENDENT_ENGINEERING.md#checks). Use [Q07](WORKED_ACCEPTANCE_CASES.md#q07) for active posting expectations.

31 December 2026 · Specification v1.3 · Generic requirements from private follow-up evidence.

The private follow-up supplied complete selected vouchers, grouped rebate
configuration, stock-origin usage and dated cost-settlement usage. Selected
vouchers reconcile internally. That advances evidence to **output reviewed**;
source inputs, approved fixtures, Atlas execution and acceptance remain separate.
Only reusable requirements and standard source-role meanings are published here.

Use this with the [initial profile](INITIAL_COMMON_POSTING_PROFILE.md) and
[role selection](Initial_Common_Posting_Profile.csv). The wider ERPNext target,
agreed stock contract and existing capabilities remain intact. No additional
broad extraction is a prerequisite to the first implementation work. Obtain
missing source facts for the bounded case being implemented.

## Requirements clarified by the follow-up

| Area | Functional and technical consequence | Existing requirement/case mapping |
| --- | --- | --- |
| Rebate outcomes | Qualify customer credit/deduction as well as the selected payable route. Preserve invoice-based source-sales/eligibility, accrual, tax, adjustment and settlement identity. A payment-mode name does not select a bank instrument or a loan-management module. Resolve accounts and recipient roles through configuration. | F23/F28; G18; J13; A26/A31/A42 |
| Agreement eligibility | Date validity, validation/approval state and actual qualifying sales are independent inputs. A date-valid agreement is not automatically payable. A configured approval-required flag does not bypass product permissions. | F03/F28; G18; A32/A35/A42 |
| Warehouse work | Retain internal issue/receipt/work links and stock dimensions behind familiar receipts, deliveries, transfers and warehouse tasks. Internal legs do not independently create another trade document or duplicate its GL. Quantity/cost reconciliation uses identity, UOM, dimensions and cutoff, not equal row counts. Efficient history and report queries are part of the selected warehouse profile. | F13–F15; G09; J06; A11/A19/A20/A37/A38 |
| Counts, movements and transfers | Qualify gain/loss, counting, movement, transfer-journal and transfer-order shipment/receipt paths, including transit and reversals. Origin category does not determine the quantity sign or a fixed two-line lifecycle. Date-filtered posted stock usage does not qualify or exclude reservations/open orders. | F13–F15; G09/G16; J06; A11/A19/A20 |
| BOM conversion | Include bounded component consumption/output and the reverse flow in the stock work group. Preserve source line, quantity/UOM, valuation and adjustment lineage. BOM origin and production posting roles do not make all production-order, route/WIP or advanced manufacturing features mandatory. | F14–F16; G09/G11; J06/J08; A19–A21 |
| Cost closing | Distinguish settlement type, run/model, posted/cancelled state, amount and source-to-GL links. A posted flag can exist without a nonzero adjustment posting. Receipt/Issue/CompleteAdjustment settlement types do not identify close versus recalculation runs. Preserve immutable originals and dated adjustments/reversals with before/delta/after views. Never reconstruct historical cancellation from current zeroed fields alone. | F15/F23; G10; J07; A12–A18/A31; ACC-01–ACC-09; C01–C10 |
| Standard-cost variance | Keep change-variance role 210 and rounding-variance role 225 distinct. A settlement role is not automatically an emitted GL role. Resolve the specific movement/variance/settlement/voucher chain before selecting its output rule; do not infer a 225-to-210 mapping from a matching date or magnitude. | F14/F15/F28; G09/G10; A12/A18/A26/A31 |
| Zero classifications | Year-boundary type-zero vouchers are one context; ordinary journals and settlements can also have source category zero. Qualify opening/closing from fiscal/source facts and preserve typed native commands. Zero does not mean no financial effect. | F11/F25; G01/G06/G14/G21; A02/A03/A27/A30/A36 |
| Corrections and currency | Preserve stored signed amounts independently of debit/credit and correction flags. Negative debit corrections and positive credit corrections must not be normalised into different postings. A foreign-currency voucher does not alone qualify exchange gain/loss. | F10/F11; G01/G06/G07; J01/J05/J09; A03/A27/A29/A30 |
| Journal provenance | An empty entry-journal owning-company field or an absent entry-journal reference does not invalidate a complete GL voucher. Report source-specific linkage gaps. Exact-number candidates must carry partition, candidate owner, match count and provenance; do not silently substitute the accounting company or choose among ambiguous matches. | F11/F25; G21; A02/A30/A36 |

## Qualification under specification 1.4

The December findings below retain their original evidence date. Apply [Q07](WORKED_ACCEPTANCE_CASES.md#q07), [the changed retry checks](WORKED_ACCEPTANCE_CASES.md#q08) and [rounding controls](WORKED_ACCEPTANCE_CASES.md#q09) to each applicable enabled case. Link approved expectations to the matching pinned result before claiming compatibility.

## Evidence states and remaining cases

The role-selection CSV distinguishes complete-voucher output reviewed from
aggregate usage only. Neither state means source fixture approved or implemented.
Exchange gain/loss, customer revenue and selected freight/charge outputs still
need their own complete source/voucher fixtures. Ordinary returns and generic
tax remain required; source-line quantities, tax bases, original costs and linked
goods/settlement events must be captured before asserting numerical equivalence.

Rebate mode selection is supported by population-level configuration evidence.
The payable voucher does not establish the calculation or customer-deduction
lifecycle. Qualify those separately using the selected settings and eligible
source sales; retain private deployment account and party mappings.

Stock summaries establish origin use and current states, not as-of stock value,
available quantity, a close-run tie-out or a migration policy. Cost settlement
and actual GL classifications remain separate evidence domains. The bounded
standard-cost role discrepancy and close/recalculation identity require exact
source links; do not turn either into an unsupported accounting correction.

The source journal lookup in the [follow-up tool](../../tool/ax/AX2012_Posting_Qualification_Followup.sql)
reports unresolved ownership and candidate cardinality. A unique number match
without recorded ownership is still a candidate, not an accepted source fixture.
No additional full-table usage export is required to resolve one fixture.

## Work inside the existing milestones

1. Establish the current Team client/backend capability and authority baseline,
   then implement and execute one end-to-end purchase receipt/invoice and sales
   delivery/invoice/return path. Reuse verified functionality and retain the
   independent goods, billing and money states.
2. Complete selected counts/movements, warehouse/transit, conversion/reversal,
   FIFO close and bounded returnable/standard-cost cases in the stock work group.
   Collect missing source facts at that case's implementation boundary.
3. Qualify invoice-based rebate calculation and the selected customer deduction
   and payable outcomes, including corrections and explicit settlement.
4. Record requirement/profile, source evidence, expected/actual output and exact
   revisions in the existing Team baseline. Keep unresolved cases explicit.

These are work within **M3 Team RC**. **M4 Team 1.0** retains the multi-user pilot,
period-end reconciliation, migration, recovery and release evidence. No new
milestone, competing acceptance tracker or CI pipeline is introduced. Use local
checks while working and the existing coordinated manual candidate CI policy.
Solo-only delivery and country implementations remain deferred.
