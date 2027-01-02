# Initial common posting profile

**Specification 1.20 · G19.** Include [all payroll posting and non-posting cases](hr/HR_POSTING.csv) in M3 alongside existing profiles. Use a protected employee control and [the March reconciliation](WORKED_ACCEPTANCE_CASES.md#hr-run). External journals and native results must have mutually exclusive scope.

2 January 2027 · Qualification addendum to specification 1.18.

**Financial completeness for M3.** Apply [specification 1.9](CORE_FINANCE.md#gates) alongside Q07. Reconcile the approved signed distributions and subledgers for every selected profile through the issued statements, recovery and fiscal close. The synthetic month tests common invariants. It cannot replace an approved comparison fixture for a selected source or promote a prior review status.

**Mandatory Team group qualification.** Apply [J14 and REP29](MULTI_COMPANY.md#trade) to intercompany goods, independent AR/AP, inventory ownership, reciprocal matching and group-only eliminations. Preserve the selected historical voucher evidence and distinguish interunit transfers from legal changes of owner. Require new synthetic and candidate results for the group workflow. Centralised cash settlement remains deferred.

**Current commercial requirements.** Use [commercial requirements](INSIGHT_BUSINESS_WORKFLOWS.md) to qualify Customer Rebates as the primary workflow. Test source-line VAT, customer and payable routes, an adopted credit with no repeat posting and independent free-text open items in Q03 and Q14. Keep the original account-role evidence states below.

Follow [Q07](WORKED_ACCEPTANCE_CASES.md#q07). Select economic events, recognition stages, account roles and expected distributions independently. Preserve enabled pricing, tax, stock, core finance, conversion, trading, return and settlement coverage. Use approved synthetic cases with original identities. Commercial codes and account maps belong to the business.

The [engineering policy](INDEPENDENT_ENGINEERING.md) supersedes previous instructions to develop from source-role lists. Retain the private history of previous research separately. For any imported result prove traceability to the original source through the [import contract](HISTORICAL_IMPORT.md).

## First Team profile

| Work inside M3 | Required qualification | Existing requirement/case mapping |
| --- | --- | --- |
| Standard projects and costing | Prove [PV01–32](projects/PROJECT_POSTING.csv), time, cost allocation, procurement relief, WIP, billing, recognition, retention, reversals and settlement. Reconcile partial and restored work to REP23 and REP24. | F12/F20/F23, J16, G12/G15, A25/A30/A31, FC32 |
| Standard fixed assets | Trace [AV01–28](assets/ASSET_POSTING.csv), matched and direct acquisition, construction, book charges, movements, measurement, disposal and settlement to independent balances. Include physical custody, a non-posting book and a factory absorption bridge. | F19, J15, G13, A24, FC32, REP22 |
| Trading, money and finance | Direct/staged sales and purchases, ordinary customer/vendor journals, cash/bank and explicit settlement, discounts/charges, generic tax, rounding and realised FX. Qualify transaction currencies independently of accounting currency and preserve correction flags/signs. Start with the current posting layer; other supported layers retain their declared status. | F05–F11; G01–G08/G14; A03–A10/A27–A35 |
| Ordinary returns | Sales return revenue/cost roles, including separate revenue reversal and returned cost where selected. They belong to the trading/stock flow; retail or call-centre product activation is not a prerequisite for ordinary return compatibility. Exact account and source-cost treatment still needs approved fixtures. | F06/F14/F15; G02/G09; A07–A10/A26/A41 |
| FIFO and physical/financial recognition | Qualify FIFO with original costs plus dated adjustments. Include physical-GL posting on/off profiles, separate purchase-expenditure/accrual behaviour, and configured physical-revenue/tax options. A company posting parameter alone does not determine the item-model outcome. | F13–F15; G02/G03/G09/G10; A04–A06/A11–A20 |
| Negative inventory policy | Qualify allowed/disallowed physical negative stock separately from financial negative inventory. Enforce the selected policy atomically under concurrency; expected returns still do not create available stock. Avoid one global policy for every item/book. | F14/F15; A09/A20/A34/A38 |
| Standard-cost returnables | Include a bounded standard-cost profile for returnable/container items and relevant variance roles. Determine valuation from the configured model and source facts; never assume every deposit item has zero cost. Keep stock, refundable commercial charge and monetary advance separate. | F14/F15/F28; G09/G10/G22; A09/A12/A20/A26/A41 |
| Rebate deduction and transfer to payables | Qualify the selected customer credit/deduction and payable settlement routes, including agreement/source-sales identity, accrual/credit/transfer/payment ownership, tax and correction rules. A payment-mode name is not proof of the eventual bank instrument. Do not select all rebate variants from a capped configuration sample. | F23/F28; G18; A26/A31/A42 |
| Stock conversion and repacking | Qualify bounded conversion and reversal while factory planning is disabled. Preserve input and output lineage and the exact charge share. | F14–F16, G09/G11, A11/A20, MP02 |
| Standard factory | Require the [27 value and custody decisions](production/PRODUCTION_POSTING.csv), actual and standard settlement, independent end-of-period WIP and service processing in both directions. | F16–18, G11, A21–23, MP01–57 |
| Interunit stock balances | Qualify the relevant transfer/interunit receivable/payable effects and period cutoffs. This does not enable central cross-company payment/settlement functionality. | F14/F15; G09/G16; A19/A31 |
| Source/type zero and opening history | Preserve zero-valued source/posting classifications where they exist and resolve their actual source context. Zero is not synonymous with no GL. Native commands remain typed; any configured zero output requires explicit mapping/fixtures. Unknown input cannot silently become a generic no-effect posting. | F11/F25; G01/G14/G21; A02/A03/A30/A36 |

Stock close remains mandatory qualification for the declared profile even when
an initial scenario lacks detailed stock or settlement rows. Retain zero-quantity
adjustments, immutable originals, before/delta/after views, exact cost-source/GL
allocations, retry safety and period/reversal controls. A matching net trial
balance does not establish those behaviours.

## Scope boundaries

Existing moving-average, currency, module and history support stays available.
Lack of use in one reference dataset does not justify deleting it. Require [factory posting and settlement](production/PRODUCTION_POSTING.csv) including subcontracting, quality and separate actual and standard examples in M3. Require [asset recognition through disposal](CORE_FIXED_ASSETS.md#gates) in M3. Require [project controls through close](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates) in M3. Require [standard retail and its posting decisions](retail/RETAIL_POSTING.csv) for M3. Wider budgeting remains selectable. Bounded conversion remains independent.

Country implementations outside F27 and unrelated specialist handlers remain deferred.
Installed country-named fields and configuration keys are not evidence of live
use or a reason to implement a country pack. Neither the selected role list nor
the source inventory is a list of independent application modules.

## Evidence collection and current state

Derive expected outcomes before running the build. Include exchange gain, exchange loss, distinct customer revenue, outbound freight, inbound freight, purchase freight surcharges and other purchasing charges. Distinguish a standard-cost revision from settlement rounding. Test a valid zero classification and a truly unknown one, with explicit rejection where a mapping is missing. Require correct accounts, both voucher sides, dimensions, currencies, tax, source shares and independent dated totals.

Previous output reviews alone qualify no feature. Record scope, policy, approved expectations, command, exact revisions, observed result and remaining discrepancies in the Team baseline. Compare real deployment vouchers privately under the same controls. Each activated profile needs an independent acceptance record.

## Delivery remains unchanged

**M3 Team RC → M4 Team 1.0** are the only active product milestones. The profile
items are work within M3; M4 proves the enabled commercial profile with the
multi-user/period-end pilot and deployment/recovery evidence. The first customer
uses the same commercial build as later customers, with separate deployment data
and acceptance. Solo-only delivery remains deferred.

Use the existing Team baseline as the single candidate scope/evidence record.
Reuse A/ACC/N/C cases and one planned coordinated manual CI round per milestone
candidate; do not create a new pipeline or milestone for each role or profile.
