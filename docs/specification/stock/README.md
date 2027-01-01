# Atlas Team · Stock and warehouse acceptance

**Specification 1.14.** Add [IP01–IP12](../INVENTORY_PROFILES.md#acceptance) and [HI01–HI08](../HISTORICAL_IMPORT.md#acceptance-and-evidence) to the existing linked work. Record exact outcomes at the [M3/M4 decisions](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#independent-evidence).

**Product 1.11 · Screen edition 1.9 · 1 January 2027.** Stock and warehouse completeness is mandatory for M3 alongside finance and the Rust and Flutter framework. All application results remain pending. The [Team baseline](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence) and its issues are the single record of completion.

## Use the same candidate throughout

1. Read the [binding rules and examples](../CORE_STOCK_AND_WAREHOUSE.md), the [authority contract](STOCK_COMMANDS.md) and the [native workflows](../USER_FUNCTIONAL_SPECIFICATION.md#stock-workflows). Preserve company and owner separation, Insight Transport Process and Routes, Customer Rebates, the vanilla book and both independently installed sample applications.
2. Use [the 47 existing task assignments](STOCK_WORKSTREAMS.csv) to locate a lead, contributors, target date and relevant checks. The three closed foundation tasks receive no new work. This file is an ownership index. Update it with any approved changes to the task map. Use the existing issues for status.
3. For each [procedure](STOCK_ACCEPTANCE.csv), run the positive, negative, retry and recovery paths that apply. Record company, book, profile, exact client and pinned server commits, schema, package set, role, device, input, event IDs, cutoff, observed amounts, evidence and reviewer. Keep private results in controlled storage. The CSV captures expected behaviour and the task status at adoption. Preserve independent reviewer and date in the decision record.
4. For each of the [115 outcomes](STOCK_COVERAGE.csv), demonstrate the specific observation, even when multiple rows share a check. The 97 Stock identities comprise 45 document types and 52 reports. The other 18 are linked workflows. The original source classifications are retained. The lead screen refines the existing family mapping. Exercise every core outcome and separately record the approved selection or exclusion of optional variations under M3-T04. A core control cannot be skipped by disabling an option.
5. Apply the [decision rule](../CORE_STOCK_AND_WAREHOUSE.md#gates). T35 collects SW01–SW45 and SW50–SW52 plus SW49 for selected interfaces. T36 completes SW46 with two users, two devices, independent Warehouse and Finance decisions and XF12. M4 repeats the applicable handling on the commercial pair, including live SW49 where enabled, SW47 at the three-company month-end pilot and SW48 for final approval. Preserve P1–P10, FC34 and the signed extension inventory. Dates follow the [five workstreams](../../team/TEAM_FIRST_DELIVERY_PLAN.md#parallel-workstreams).
6. Keep [CI minimal](../../CI_POLICY.md). Use focused local checks, then full candidate qualification and one planned coordinated manual hosted round per milestone. Additional runs are limited to changed candidates, failures or required evidence unavailable locally. No new automated trigger or milestone.

## Offline reference checks

Use [the synthetic inputs](STOCK_SCENARIOS.json) on independent disposable books. Enter input facts and obtain actual effects through Atlas. Never insert the expected vouchers as the observed solution. From the repository root, use Python 3 and the standard library.

~~~sh
python3 -B docs/specification/stock/verify.py
python3 -B docs/specification/stock/negative.py
~~~

The first command verifies references, quantities and selected control amounts using decimal arithmetic. The second injects 24 isolated faults into the supplied examples. These scripts do not start Atlas, prove concurrent behaviour or provide release evidence.

| Independent example | Expected result |
| --- | --- |
| Warehouse run | 11 owned worth €146, six free, four held and one in transit |
| Moving count | Expected 95 at count, observed 93, book 99 before adjustment, final 97 |
| Receipt and bill | €1,080 inventory and €600 GRNI, plus €480 payable |
| Delivery and partial invoice | €40 stock, €20 delivered asset, €40 cost of sales and €30 receivable after cash |
| Cost close | €116 → €136 → €136 on retry → €146 → €136 on reversal, always 12 units |
| Finance month subset | 22 units, €252 stock, €48 GRNI, €20 delivered and €60 cost of sales |

SW52 has 15 checkpoints. Keep the four held units and one transit unit visible at the final checkpoint. Investigate and close the transfer on a separate continuation. SW50 reuses only the five inventory-related events of [FC31](../finance/CORE_FINANCE_MONTH.json). Run the [entire finance suite](../finance/README.md) independently and retain the complete book reconciliation. Do not combine examples across independent books.
