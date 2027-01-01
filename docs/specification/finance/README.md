# Running the Team finance acceptance checks

**M3 requires a complete financial close on the actual candidate.** Follow the [binding decision rule](../CORE_FINANCE.md#gates) and [authority contract](../FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#finance-authority). Use the existing [M3 and M4 task register](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence) for results. These files supply expected results and test inputs. The [manual CI policy](../../CI_POLICY.md) is unchanged.

## From requirement to evidence

| Input | How to use it |
| --- | --- |
| [FINANCE_ACCEPTANCE.csv](FINANCE_ACCEPTANCE.csv) | Filter 40 checks by existing task. Each record supplies its procedure, required result and M3/M4 boundary. Identifiers refine A01–A43 and Q01–Q18. |
| [FINANCE_COVERAGE.csv](FINANCE_COVERAGE.csv) | Trace 132 Accounts references plus four setup entries to the [screen index](../screens/ERPNext16_Screen_Traceability.csv), expected observations and test owners. Confirm the outcome of each applicable row. A pass of a related check cannot certify the entire list. |
| [CORE_FINANCE_MONTH.json](CORE_FINANCE_MONTH.json) | Follow the 22 source events in order. Compare actual financial facts with expected effects at the source, then reconcile each cutoff and full report. |
| [Worked cases](../WORKED_ACCEPTANCE_CASES.md#finance-month) | Run permission, precision, FX, bank, cost, recovery, fiscal and consolidation exceptions on separate copies. Keep policy variants separate from the fixed monthly totals. |

## Run on a release candidate

1. M3-T04 records scope and independent expectations. Start with FC02–FC05, FC14–FC15, FC20, FC26 and FC28–FC29 alongside source inquiry. Record all applicable M3 checks, including enabled modules. Retain the selected source-profile comparisons from [Q07](../WORKED_ACCEPTANCE_CASES.md#q07).
2. M3-T35 checks the client SHA, actual backend revision and exact pin before execution. Use isolated PostgreSQL and two real client sessions. Post source operations through the same command paths as the approved Flutter workflows. Treat a missing path as blocked. Never load the expected journal rows as application results.
3. Match actual voucher IDs to event IDs in a separate manifest. Compare every signed debit, credit, source share, tax leg, quantity and value. Verify allocations move no money. Record both effective date and recorded-through checkpoint. Compare screens, full exports and immutable issued versions. Exercise withdrawal of rights and restart. Restore and reconcile again.
4. M3-T36 records both users, devices, independent review and decision. Retain one row per check, outcome, profile and attempt with actual values, expected values, variance, evidence location, executable revisions, schema, policy, environment, operation IDs, reviewer and date. Distinguish passed, failed, blocked, unexecuted and approved exclusions. Store sensitive material privately. Keep only sanitised evidence references in the existing tasks and register.
5. For M4 use FC34, signed operational evidence and affected regressions. Verify an independent accountant reconciled all three legal companies and the group during the four-week pilot spanning month-end. Report any simulation separately. Recheck the affected controls whenever the candidate, rules, configuration or inputs change.

FC01–FC33 and FC35–FC40 have M3 obligations. FC34 belongs to M4. The CSV separates controlled M3 checks from M4 service operation. A scope decision for FC32 cannot remove core accounting, required group reporting, basic conversion or the P3 product exercise.

## Recheck the synthetic example

[CORE_FINANCE_MONTH.json](CORE_FINANCE_MONTH.json) contains 22 ordered input events, their expected financial effects and month-end control totals. This is a specification fixture. It has no production identifiers or application import instructions. Use the inputs to drive Atlas on a clean test book and compare the actual outputs with the expected rows. Never import the expected vouchers as the observed solution.

The two scripts require only the Python 3 standard library. Run locally from the repository root.

```sh
python3 -B docs/specification/finance/verify.py
python3 -B docs/specification/finance/negative.py
```

The first script reconciles the supplied ledger, party balances, receipt and delivery controls, tax, inventory, bank statement and financial statements with decimal arithmetic. The second injects 14 single faults into separate in-memory copies and expects the checker to reject all of them. Neither script starts Atlas, connects to a database, uses a network or certifies application behaviour.

## Control amounts

| January checkpoint | EUR |
| --- | ---: |
| Journal debits and credits, each side including opening | 2,442.40 |
| Closing trial balance, each side | 1,642.00 |
| Gross receivables less 20.00 unused cash | 151.00 |
| Supplier payable | 72.40 |
| Statement 1,075.00 less payment awaiting clearance 100.00 | 975.00 |
| Inventory, 22 units | 252.00 |
| Net tax due | 12.60 |
| Net revenue less expenses of 105.00 | 96.00 |
| Assets, equal to 172.00 liabilities plus 1,336.00 equity | 1,508.00 |

In February the remaining 20.00 receipt and a new 151.00 receipt clear the 171.00 open invoices. Bank reaches 1,126.00. Issued January net receivables must remain 151.00. The fixture stops before the fiscal transfer. Exercise year-end, reopening, consolidation and the remaining exceptions on separate copies. All example currencies, rates and accounting policies are synthetic.
