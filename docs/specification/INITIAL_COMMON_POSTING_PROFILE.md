# Initial common posting profile

1 January 2027 · Qualification addendum to specification v1.4.

**Financial completeness for M3.** Apply [specification 1.9](CORE_FINANCE.md#gates) alongside Q07. Reconcile the approved signed distributions and subledgers for every selected profile through the issued statements, recovery and fiscal close. The synthetic month tests common invariants. It cannot replace an approved comparison fixture for a selected source or promote a prior review status.

**Mandatory Team group qualification.** Apply [J14 and REP29](MULTI_COMPANY.md#trade) to intercompany goods, independent AR/AP, inventory ownership, reciprocal matching and group-only eliminations. Preserve the selected historical voucher evidence and distinguish interunit transfers from legal changes of owner. Require new synthetic and candidate results for the group workflow. Centralised cash settlement remains deferred.

**Current commercial requirements.** Use [commercial requirements](INSIGHT_BUSINESS_WORKFLOWS.md) to qualify Customer Rebates as the primary workflow. Test source-line VAT, customer and payable routes, an adopted credit with no repeat posting and independent free-text open items in Q03 and Q14. Keep the original account-role evidence states below.

Follow [Q07](WORKED_ACCEPTANCE_CASES.md#q07) for the comparison required in M3-T08. The nine source categories and 39 posting roles share vouchers. The 41 output-reviewed and seven aggregate-only rows still require approved source cases and an Atlas run. Reconcile side, signed amount and correction independently. A row is never qualified by matching an enum or by a balancing total. Retain the original evidence states in the CSV.

This profile refines implementation order using a private configuration and
posting-usage review. It contains generic product requirements and standard AX
role identifiers. Actual companies, amounts, accounts, record IDs, mappings and
extracted files remain private. Aggregate usage and current setup do not prove
historical configuration, a complete source-to-voucher rule or Atlas parity.

Use [the role selection](Initial_Common_Posting_Profile.csv) with the broader
[common posting register](AX2012_Common_Posting_Coverage_Register.csv). The first
profile selects early qualification work; it neither implements every AX enum
nor removes the wider ERPNext business target or existing Atlas functionality.

The [follow-up findings](POSTING_QUALIFICATION_FINDINGS.md) refine this profile with complete selected voucher output and stock/settlement/configuration evidence. They are the current implementation handoff; the initial limitations below remain relevant when selecting further fixtures.

## First Team profile

| Work inside M3 | Required qualification | Existing requirement/case mapping |
| --- | --- | --- |
| Trading, money and finance | Direct/staged sales and purchases, ordinary customer/vendor journals, cash/bank and explicit settlement, discounts/charges, generic tax, rounding and realised FX. Qualify transaction currencies independently of accounting currency and preserve correction flags/signs. Start with the current posting layer; other supported layers retain their declared status. | F05–F11; G01–G08/G14; A03–A10/A27–A35 |
| Ordinary returns | Sales return revenue/cost roles, including AX roles 159/160 where selected. They belong to the trading/stock flow; retail or call-centre product activation is not a prerequisite for ordinary return compatibility. Exact account and source-cost treatment still needs approved fixtures. | F06/F14/F15; G02/G09; A07–A10/A26/A41 |
| FIFO and physical/financial recognition | Qualify FIFO with original costs plus dated adjustments. Include physical-GL posting on/off profiles, separate purchase-expenditure/accrual behaviour, and configured physical-revenue/tax options. A company posting parameter alone does not determine the item-model outcome. | F13–F15; G02/G03/G09/G10; A04–A06/A11–A20 |
| Negative inventory policy | Qualify allowed/disallowed physical negative stock separately from financial negative inventory. Enforce the selected policy atomically under concurrency; expected returns still do not create available stock. Avoid one global policy for every item/book. | F14/F15; A09/A20/A34/A38 |
| Standard-cost returnables | Include a bounded standard-cost profile for returnable/container items and relevant variance roles. Determine valuation from the configured model and source facts; never assume every deposit item has zero cost. Keep stock, refundable commercial charge and monetary advance separate. | F14/F15/F28; G09/G10/G22; A09/A12/A20/A26/A41 |
| Rebate deduction and transfer to payables | Qualify the selected customer credit/deduction and payable settlement routes, including agreement/source-sales identity, accrual/credit/transfer/payment ownership, tax and correction rules. A payment-mode name is not proof of the eventual bank instrument. Do not select all rebate variants from a capped configuration sample. | F23/F28; G18; A26/A31/A42 |
| Stock conversion and repacking | Qualify a bounded BOM/stock-conversion input/output flow and associated production issue/receipt roles. Their use in an inventory journal does not prove a full production-order, route-cost, WIP or advanced manufacturing requirement. | F14–F16; G09/G11; A21 at the selected conversion scope |
| Interunit stock balances | Qualify the relevant transfer/interunit receivable/payable effects and period cutoffs. This does not enable central cross-company payment/settlement functionality. | F14/F15; G09/G16; A19/A31 |
| Source/type zero and opening history | Preserve zero-valued source/posting classifications where they exist and resolve their actual source context. Zero is not synonymous with no GL. Native commands remain typed; any configured zero output requires explicit mapping/fixtures. Unknown input cannot silently become a generic no-effect posting. | F11/F25; G01/G14/G21; A02/A03/A30/A36 |

Stock close remains mandatory qualification for the declared profile even when
the first usage extract lacks detailed stock/settlement rows. Retain zero-quantity
adjustments, immutable originals, before/delta/after views, exact cost-source/GL
allocations, retry safety and period/reversal controls. A matching net trial
balance does not establish those behaviours.

## Scope boundaries

Existing moving-average, currency, module and history support stays available.
Lack of use in one reference dataset does not justify deleting it. Standard
assets, wider manufacturing/subcontracting, projects, budgets, POS and quality
remain in the broad product target and are explicitly selected for a candidate.
The bounded conversion and returnable-cost paths above do not automatically
activate every advanced manufacturing or standard-cost branch.

Country implementations and unrelated specialist AX handlers remain deferred.
Installed country-named fields and configuration keys are not evidence of live
use or a reason to implement a country pack. Neither the selected role list nor
the source inventory is a list of independent application modules.

## Evidence collection and current state

The [focused follow-up extractor](../../tool/ax/AX2012_Posting_Qualification_Followup.sql)
aggregates rebate modes and validity across the scoped population, reads inventory
origin and dated cost-settlement usage, and retrieves explicitly selected journal
headers/lines. It does not repeat the full GL usage aggregation. Real input values
and journal IDs belong in a private configured copy.

Use grouped configuration counts when a source table is very large. An arbitrary
first-record cap can select old or unrepresentative agreements, including old
agreements still valid today. Do not infer the active modes or export millions of
full agreements to solve that sampling issue. A missing setting or empty source
table is not proof that the corresponding business operation cannot occur.

Selected complete voucher outputs have now been reviewed; the role-selection CSV records which roles remain aggregate-only. Resolve linked return, rebate, conversion, standard-cost variance and
source/type-zero source inputs before claiming numerical parity. Capture linked source
lines, stock/tax/party facts and expected vouchers as required by specification
section 13. Keep states distinct: configuration/usage reviewed, source rule traced,
fixture approved, implemented, executed and accepted. This addendum establishes
priority; none of those later states is marked complete.

## Delivery remains unchanged

**M3 Team RC → M4 Team 1.0** are the only active product milestones. The profile
items are work within M3; M4 proves the enabled commercial profile with the
multi-user/period-end pilot and deployment/recovery evidence. The first customer
uses the same commercial build as later customers, with separate deployment data
and acceptance. Solo-only delivery remains deferred.

Use the existing Team baseline as the single candidate scope/evidence record.
Reuse A/ACC/N/C cases and one planned coordinated manual CI round per milestone
candidate; do not create a new pipeline or milestone for each role or profile.
