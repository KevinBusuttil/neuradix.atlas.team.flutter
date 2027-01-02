# Atlas Team · Multi-company operations and group reporting

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#records).** Scope owner, site, crew, serial identity, service rights, notifications, attachments, allocation and claim by company. Preserve dated changes. Recheck grants on reconnect or switch. Test the same serial text in unrelated companies and isolated group reporting.

**Specification 1.21 · Mandatory Team CRM.** [CRM local decisions](CORE_CRM.md#identity) require explicit control over shared identity, private messages, site, role, owner, territory and permissions. Prove CR03–12 and CR40 across companies, groups, books, a related supplier and an unrelated tenant.

**M3 · F27.** [Employment and payroll](CORE_HR_AND_PAYROLL.md) belong to the legal employer. Distinguish shared identity, simultaneous employment, secondment and transfer. Date each assignment, reapprove the receiving employer’s terms, tax and bank instructions and reconcile authorised transfers. Leave previous obligations with their owner. Pair a recharge and eliminate reciprocal shares separately from employee pay. Verify HP02–04, HP07, HP50–51 and HV30 with a clean book and three companies.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** For each sale bind one legal issuer, book and active grant. Separate outlet from legal owner. Use linked documents for cross-company effects and deny implicit cross-owner returns or value redemption. Reconcile store, company and group at their respective cutoffs.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-16)** — Match separately authorised internal service legs and reciprocal balances. In the independent staffing example eliminate €400 internal charges once and reconcile group margin €350. Preserve each local company and currency basis.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-15)** — Distinguish a location move from legal sale and acquisition. Link separately authorised legs and reconcile each company, the group basis, internal gain, excess depreciation, exchange differences and reversals. Keep other books and costs private.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** Configure manufacturing per company and site. Cross-company fulfilment requires linked commercial legs. No direct use of another company’s stock, capacity or cost book is implied by visibility.

**Product specification 1.9 · 1 January 2027 · Required Team core · Implementation and acceptance pending**

[Functional and technical specification](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#company-contract) · [Flutter workspaces](USER_FUNCTIONAL_SPECIFICATION.md#company-workspace) · [Worked checks](#examples) · [Evidence and task owners](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#company-evidence)

<a id="scope"></a>

## 1. What ships in Team

One organisation can run one company or a group of companies on the same commercial build. A person can work in several authorised companies at once. Each company owns its books. The group can maintain shared master records, trade between members and issue reconciled consolidated reports.

These capabilities are **mandatory for M3 Team RC and M4 Team 1.0**. A company can keep records private, choose a local credit policy or trade externally only. Those are operating decisions. They cannot remove the obligation to implement and qualify the group capabilities. A one-company setup starts with one book and requires no group administration for everyday work. Preserve Team-first delivery, native Flutter, the Rust/PostgreSQL authority, existing offline POS rules and Solo's independent offline operation.

| Concept | Meaning and control |
| --- | --- |
| Tenant | The organisation's data and administration boundary. An identity can have assignments in different tenants. A group, shared record, intercompany operation and consolidation run each stay within one tenant. |
| Company | A legal entity identified by an immutable key. It has a unique configurable short code within the tenant, display name and accessible colour cue. A branch, warehouse, cost centre or reporting dimension cannot stand in for a company. |
| Group | A named administrative or reporting scope with dated membership. Support nested reporting groups, reject cycles and duplicate company inclusion in a run. Show effective dates, reporting currency and scope. A reporting group grants no right to post to a member. |
| Book | Company-owned accounting context with calendar, periods, currency, chart, posting policy and lock history. Validate the company and book together. A group consolidation version has its own adjustments and cannot serve as a trading book. |
| Person and device | One authenticated person, separate effective roles and restrictions per company. Device registrations, sync credentials and posting grants remain scoped. Group stewardship, comparison, consolidation, approval, export and source drill-through are distinct permissions. |

**Group setup and changes.** Create a company or admit an existing one after approving its ownership, opening date, mappings and local administrators. Preview the effects of adding, moving or retiring a member on access, inherited records, credit, rebates, open pairs and reports. Date and audit approval. Retain the former identity on all prior activity. Assign an owner to resolve outstanding work when a company leaves. Revoking a user or device takes effect independently of that follow-up. A change to the reporting hierarchy cannot itself transfer assets, debt, posting rights or document ownership.

Keep company names, codes, number sequences, tax identifiers, currencies, data sources, industry settings, warehouse mappings, logos, palettes, group sizes and takeover dates configurable. Use synthetic fixtures only. No fixed parent, fixed number of companies, predetermined seller or buyer, industry workflow or customer branch in the product. Three companies are an acceptance example.

<a id="workspace"></a>

## 2. Flutter · Sign in once and work in several companies

1. **Choose a company.** After authentication, list only permitted companies and books with role, short code and name. An eligible user can switch from the header or keyboard without restarting, clearing data, migrating books or routinely signing in again. Recheck access and refresh stale claims. A user with one assignment can go straight to it.
2. **Work side by side.** Offer Open here, Open in new tab and Open in new window. Support different companies in split panes, tiled tabs and detached windows. Each editor, related inquiry, print job, lookup and confirmation remains bound to its starting company and book. Changing focus sets the default for new work in that context only. A window cannot retarget another window's draft, selection, pending reply or queued command.
3. **Make ownership obvious.** Show code and name in the header, code on tabs and window titles, role, sync status and a colour accent with accessible contrast in both themes. Expose text to assistive technology. Include the legal company and document in consequential confirmations, print and export. A colour alone is insufficient. A group comparison shows its group scope and labels every row by owner.
4. **Resume safely.** Save a dirty document to its original company, leave it open there, discard deliberately or cancel the switch. Preserve authorised unfinished work, scroll, filters and layout separately. Never silently discard, copy or relabel work. Clear prior selections, suggestions, notifications and accessible previews from the destination. A pending action remains recoverable only in its original context.
5. **Protect every surface.** Reauthorise deep links, search, attachments, previews, clipboard actions, exports and restored views. Deny a mismatched company or book before loading data. On revocation mask affected windows and remove exposed results, subscriptions and credentials as soon as the client learns of it. Reject subsequent protected requests on the server. Keep independently authorised companies usable. On sign-out or device lock protect all contexts.

Use [DT06–DT11](DESKTOP_WORKFLOWS.md#dt06) for native tabs, keyboard, monitors and independent windows. Handheld screens keep one visibly selected company per activity. Reopening a route, pick or till must restore and verify its original assignment.

<a id="masters"></a>

## 3. Shared master data and local ownership

Start with company-private data. A permitted steward can publish a version to named companies or a group, approve or reject proposed matches and review the local impact before activation. Inheritance is explicit by field. Resolve a valid local override ahead of an approved group default. Reject ties, missing mandatory mappings and incompatible units. Show effective values and origin before committing. A company can opt out of a shared record without losing history.

| Record | Shared capability | Company-controlled facts |
| --- | --- | --- |
| Item, variant, barcode and unit | Stable product identity, selected descriptions, unit definitions, conversion factors and barcode aliases. Detect a barcode pointing to two active products in the same scope. | Activation, local code, permitted field overrides, accounts, taxes, price, cost model, tracking settings and warehouses. Sharing cannot merge stock balances. |
| Customer and supplier | Common party identity, approved name, addresses and contacts with separate customer and supplier roles. | Trading relationship, account, terms, limit, credit status, exemptions, tax treatment, bank authority, statements, open items and payment allocations. |
| Chart and dimensions | Reusable chart template and dated mapping to group accounts and reporting dimensions. | Independent accounts, account status, balances, journals, control accounts, financial dimensions, posting rules and local overrides. Map many local accounts to one group account with traceability. |
| Prices and discounts | Approved group lists and commercial terms with dated applicability and precedence. | Local agreements, overrides, currency, tax and original issued discount evidence. Show the winning rule and evaluated version. |
| Credit control | Authorised group exposure and optional enforcement of a group limit across participating companies. | Each company retains its own limit, due dates, tolerances, holds and one-use releases. A local override cannot waive a group hold. |
| Customer Rebates | Local or group agreement, participating companies, eligible shared party and item keys, accumulation scope and allocation policy. | Source contributions, exclusions, owner, claim, accrual, VAT, credit or payable, payment, corrections and period locks remain attributable to their company. |
| Company-only records | Shared templates may propose defaults during setup. | Registration and VAT identity, local numbering, banks, warehouses, bins, batches, reservations, costs, stock and financial ledgers, statements, originals, approval limits and locked periods. |

Keep identity, company extension, local code, validity, revision, source and approval separately. Detect duplicates during import. Never merge by name or matching invoice number alone. Record aliases, conflicts, change audit, preview, publication and deactivation. Reject group updates that would overwrite protected local overrides. Freeze the resolved record and mappings at issue. A correction must preserve the original facts.

<a id="commercial"></a>

## 4. Stock, credit, pricing and rebates

**Availability.** Compare selected companies by shared item, date, unit, warehouse and tracking dimensions. Show each company's on hand, allocated, reserved, available and in transit, avoiding double subtraction. Show last refresh, conversion and labelled permitted totals. Deny restricted quantities, cost, names and inferred totals. A group comparison is read-only. Availability in a second company never extends the first company's reservation limit. Offer a linked trade request to an authorised party.

**Credit.** Evaluate local exposure separately. When group control is configured, map the party, convert contributions using dated policy rates and combine commitments, delivered unbilled amounts and open balances once per event. Replace prior contributions on fulfilment or allocation. Enforce both policies at the applicable order, dispatch and billing stages. Serialise competing reservations against shared headroom. Require a separate authorised exception at each failing scope. Block an incomplete enforced check. A local user may see a decision and permitted reason without another company's balances.

**Pricing.** The [Trade Agreement Journal](INSIGHT_BUSINESS_WORKFLOWS.md#pricing) publishes approved group versions to permitted companies. Simulate with the same resolver. Retain the winning policy, local exceptions, unit and currency conversion and line discount evidence. A subsequent group price change cannot rewrite a posted invoice, POS receipt or return.

**Customer Rebates.** Keep [Customer Rebates](INSIGHT_BUSINESS_WORKFLOWS.md#rebates) primary. Allow local earning or a pooled threshold with a frozen list of participating companies, rule version, date basis, currency and allocation key. Identify each contribution by originating company, agreement, event and row. Deduplicate representations across Customer Rebate and earlier Trade Incentive terms. Keep distinct independent awards explicit. Specify whether intra-group sales qualify and default them out of external turnover.

For a pooled period, calculate one entitlement, then allocate it back to the companies by the approved signed basis. Use exact decimals, traceable rounding residuals and deterministic tie order. Hold an ambiguous denominator, conflicting ownership or missing rate. Independently validate tax, approval, accrual and settlement for each share. No group view grants settlement authority. Returns and omissions rerate the whole period and create only signed differences per company. Show any blocked participant and outstanding correction. A credit issued by one legal company cannot silently consume another company's claim.

**Transport and optional operations.** Bind each Transport Route, vehicle assignment, pick, container, expense, cashier session, collection, return and original to its company. Keep the existing route process. Where shared logistics resources are configured, detect overlapping bookings without exposing other companies' routes. Preserve direct sale, free-text billing and local stock conversion. For selected tills, capture, AI or integrations scope credentials, budgets, policy and duplicate detection to the owner.

<a id="trade"></a>

## 5. Automated intercompany trading

Configure approved, directional partner relationships with validity, reciprocal customer and supplier, item and unit mappings, shipping and receiving sites, pricing and transfer rules, currency and rates, tax codes, accounts, dimensions, delivery terms, approval thresholds and title-transfer point. A sale or purchase may initiate one paired operation. Require an effective policy before the first transaction. Prevent reciprocal creation loops.

| Event | Selling company | Buying company | Shared control |
| --- | --- | --- | --- |
| Order | Sales order and stable line | Purchase order and stable line | On approval generate or match the counterpart once. Bind revisions, quantities, prices and source line shares. Show failures and remaining quantities. |
| Goods | Pick, dispatch and delivery note | Expected receipt, then accepted goods receipt | Create the expected receipt from dispatched quantities. Require receipt evidence for physical acceptance. Handle partial deliveries, transit ownership, shortages, rejections, batches, serials and split units. |
| Billing | Sales invoice and receivable | Matched purchase invoice and payable | Generate the counterpart from authorised billing shares. Match order, goods and invoice. Respect local tax, currency, number, period and approval. Show a discrepancy before any unsupported posting. |
| Settlement | Receipt and allocation to customer | Payment and allocation to supplier | Link remittance and settlement evidence and reconcile open balances. Keep independent bank and clearing entries. A matching instruction cannot assert that cash moved. |
| Correction | Referenced return, credit, cancellation or replacement | Linked supplier return, credit, cancellation or replacement | Derive the remaining reversible shares. Separate goods, price, tax, settlement and costs. Preserve original terms and follow each local period and approval policy. |

Generate counterpart drafts automatically and post automatically only under a separately authorised policy in the receiving company with its own checks and audit. A user with one company grant may initiate the configured interaction without gaining the partner's permissions. Show the initiating user only the permitted counterpart reference and state. For a transfer inside one legal company retain the ordinary stock workflow. A change of owner across companies requires the paired workflow.

**Progress and recovery.** Keep linked order, goods, invoice, payment and return statuses by line. Distinguish pending, partly matched, blocked, reversed and reconciled. Record a named owner for missing mappings, quantity, price, FX, tax, lock or approval discrepancies. If one side commits and the other fails, preserve that result and expose the incomplete operation. Retry only the missing effect after resolving the blocker. An authorised compensating operation references both originals. Never silently roll back issued history, invent a receipt, bypass a closed period or mark a pair complete while a required side is missing.

<a id="reports"></a>

## 6. Group Finance and consolidation

Provide **REP29 Group statements and reconciliation** in F08. Use the same signed source and as-of access rules as the existing Finance pack.

1. Choose company, authorised subset or dated reporting group, period, accounting cutoff, recorded-through checkpoint, reporting currency, comparative period, consolidation scope and book. Freeze member list, fiscal mapping, source revisions, rates, dimension mapping, policy and approvals. Align differing calendars explicitly.
2. Display the separate company columns, translated values, combined total before eliminations, differences, approved group adjustments, eliminations and consolidated result. Include trial balance, balance sheet, profit and loss, cash flow, detailed and summary receivables and payables, inventory and contribution. Keep local tax and statutory documents with their issuers.
3. Map each local account and dimension to its approved group role. Translate according to the selected dated closing, average, transaction or historical rate. Show rates, rounding and separately explained translation differences. Reject missing or overlapping mappings and missing rates. Do not mix currencies, periods or quantity units silently.
4. Match open balances, invoices, returns, in-transit goods, credits, receipts and payments by company pair, operation and source allocation. Classify timing, quantity, price, FX, tax, cost, missing document and settlement differences. Assign owner, expected action and resolution. A failed side or unresolved material difference blocks issue.
5. Generate a balanced, previewable consolidation journal for reciprocal AR/AP, internal sales and purchases or cost of sales, applicable cash flows, and unrealised margin in remaining stock. Trace downstream resale, returns and cost adjustments to release or revise that margin once. Require separate preparation and approval. Post only to the group reporting layer. Preserve company trial balances, VAT, inventory valuation, open items and audit.
6. Reconcile translated member totals plus signed adjustments and eliminations to the consolidated output. Drill to group entry, company voucher, document, movement and source row subject to permission. Retain issuer, reason, report version and prior issued output. Changes after approval invalidate stale drafts. Reopen or supersede an issued version through controlled reversal and approval. Rerunning the same inputs cannot duplicate an elimination.
7. For partial rights, label authorised subsets and suppress unauthorised members, totals and drill-downs. Never present a partial result as a full group statement. Require explicit full-scope rights, complete evidence and approved differences before issuing consolidated output. Apply the same boundary to attachments, saved views, exports and print.

**Customer and supplier statements.** Start from an approved shared party and choose the authorised companies. Show local account codes, original currencies, invoices, credits, receipts or payments, unapplied amounts and ageing with a company subtotal. Provide open items and all movements as of a selected date. A later allocation or reversal changes the later view only. Show any translated comparison with its rate basis. A combined inquiry cannot net one company's balance against another's. Keep issued statements with their legal issuer.

**Cutoff test.** At month-end a customer owes 100 in one company and 70 in a second, in the same currency. The permitted summary is 170. Apply a receipt of 40 to the first company on the following day. The earlier view stays at 100 and 70. The new view shows 60 and 70. Repeat with supplier payments, a later reversal, restricted rights and export.

Core includes consolidated results and ordinary intercompany eliminations. Centralised cross-company cash settlement, specialist acquisition or minority-interest accounting and country-specific filings remain separate scope decisions. Do not imply those capabilities from a group total.

<a id="authority"></a>

## 7. Implementation contract

### Rust and PostgreSQL

- Retain the current company keys and server authority. Add tenant ownership, effective group membership, book, permission, mapping and policy versions. Enforce scoped keys and relationships in persistent storage. Never infer ownership from a display code, email, item number or the client-selected group.
- Authenticate once, discover only authorised assignments and issue a separately validated context for each company and book. Bind user, device, permitted action, role, record, field, warehouse and expiry to the scope. Validate membership on every protected request. Existing company-bound device credentials cannot be reused for a different company. A group role alone grants no subsidiary posting or unrestricted detail rights.
- Use explicit source and destination scopes in a typed coordination record. Verify grants and effective policy for both sides on each transition. Use separate company transactions for financial effects. Within each, atomically store source allocations, local voucher, stock or tax effect, audit, result and durable outbound event. Persist partner acknowledgement and a unique inbound event receipt. Replays return the original result. Reusing an operation key for changed intent is a conflict.
- A stable pair ID, source document and row, event type, revision, share and target company identify each intended leg independently of delivery attempts. Lock relevant quantities, credit usage and balances in deterministic scope order. Recheck remaining shares at commit. A fresh request ID cannot bypass business uniqueness. Use status lookup after lost replies and controlled retry or compensation across separate databases.
- Publish permission-filtered queries for company discovery, shared master resolution, comparison, credit decisions, counterpart status, reconciliation and consolidation. Use bounded pages, consistent source checkpoints, stable ordering and totals over the same permitted snapshot. Bind query cursors, report jobs and downloadable results to principal and scope. Invalidate stale access before delivering each result.
- Record actor, effective authority, tenant, companies, book, device, correlation, original and revised IDs, reason, time and result. Redact diagnostics. Measure time to switch, isolated sync lag, outstanding counterpart age, stale approvals, blocked quantities and consolidation throughput. Use the existing candidate budget and evidence rules.

### Native Flutter and local databases

Maintain a registry of authorised company contexts for the signed-in person. Use **separate local databases per company** keyed by server identity, tenant and company, with book and user boundaries within each. Partition or isolate each principal's private data, attachment paths, encryption material, drafts, undo, recents, thumbnails, layouts, searches, queued commands, sync cursors and history checkpoints. Use secure platform storage for credentials. Do not retain privileged data in a cache opened by a less privileged user.

Use one sync coordinator per authorised local company store and one editor lease per fully scoped document. Bind each command to the initiating scope at creation. Dispatch replies to that scope using a generation and request ID. Ignore stale views. Never attach a delayed result to the currently focused window. Isolate background tasks and independent reconnects. Closing one window must leave valid work in other companies intact.

Work offline only within the existing authorised local draft and till policy. Label caches with scope, cutoff and freshness. A company with no authorised offline context cannot be opened offline. No offline group posting, final group credit approval, official consolidation or ordinary Team posting. After reconnect, check access, policy and current revisions before replay. Quarantine revoked, ambiguous or mismatched work for controlled recovery. Never move a pending operation to the next active company.

<a id="migration"></a>

## 8. Upgrade, import and recovery

1. Rehearse a supported upgrade from a single-company installation. Back up, verify the existing server identity and book, and bind each legacy company to a private initial tenant and one-company scope unless a verified mapping exists. Never group unrelated companies by shared owner email. Preserve IDs, roles, devices, fiscal history, sequence progress and existing local drafts.
2. Stage the old local store into its verified company database. Accept unscoped legacy rows only with unambiguous single-company provenance. Quarantine conflicting data and stop ambiguous activation. Reconcile document, attachment, allocation, stock, tax, balance and outbox totals before switching. Resume or roll back safely after interruption.
3. Import company books independently with stable source keys. Approve group links, common items, parties, chart mappings and open intercompany pairs separately. Keep source identity, original costs and posted history. Distinguish opening obligations from historical references and avoid repeated sends, earning or postings.
4. Version the protocol and capabilities. An older client can continue only inside its supported isolated scope. Reject writes that cannot carry required context. Test the actual paired client and backend revisions before any pin change.
5. Restore each company and the group coordination records to consistent checkpoints. After an asymmetric restore pause affected processing, compare durable receipts to issued source records, resolve missing outcomes and invalidate stale report versions. Verify device replacement, revocation, queued work and safe retry before resuming. Never replay a payment or recreate a missing side solely from a dashboard status.

<a id="examples"></a>

## 9. Repeatable acceptance examples

The examples use three synthetic companies A, B and C in one tenant, an unrelated tenant and a fresh single-company book. Rotate the relationships and vary the codes, currencies, accounts and company count in a second profile. The labels and numbers below are test inputs only. Capture expected and actual results separately.

| Case | Action and acceptance |
| --- | --- |
| Access and switching | Give a user accounting rights in A, read-only stock in B and no access to C. A second user can reconcile all three. Open identical local document numbers in two windows. Save a draft in A, change focus to B while A is syncing, then close, restart and revoke B. No title, amount, file, queued request or grant crosses scope. A's draft remains recoverable. The first user cannot infer C or issue a group total. |
| Shared item and price | Publish one product and barcode. A and B have different local codes. Group price €10, B override €12. Change the group price to €11. A uses €11 and B keeps €12. Earlier invoices retain their own rates. Block duplicate barcode, invalid unit and unauthorised override. |
| Stock comparison | A has 12 units with 4 reserved. B has 10 with 3 reserved. The permitted comparison shows 8 and 7 free, total 15. A cannot reserve 9 locally. Removing B access leaves only 8 with no hidden total. Test identical warehouse codes, mixed units, transit and stale results. |
| Group credit | An external party owes €600 in A and €300 in B. A has a €1,000 local limit and the enforced group limit is €1,000. A new €150 would put A at €750 and the group at €1,050. Hold the €50 excess. Race two €75 commitments against the €100 remaining group capacity. Only one can succeed without an authorised exception. |
| Pooled rebate | On fresh facts A and B contribute €1,000 each. A full-period 3% award from €1,500 produces €60, allocated €30 per company. A €600 eligible return in A lowers the combined base to €1,400. Reverse €30 per company exactly once. Hold a blocked correction and preserve paid-claim recovery. With local-only terms neither €1,000 alone reaches the threshold. |
| Partial failure | Generate an order pair for ten units. Dispatch six, receive four, trace two in transit under the declared policy and four still to dispatch. Lock the buyer period before billing and lose a reply from the seller. Show one committed sale and a blocked counterpart. After authorised resolution retry only missing work. Reverse a partial quantity and credit its original share once. |
| Translation | In an independent translation fixture map 100 foreign units at 0.90 reporting units per foreign unit to 90. Combine with 50 reporting units for 140. Block a missing rate. A new approved rate of 0.95 gives 145 in a new draft and preserves the earlier issued 140. Test balance sheet and income statement rate bases separately. |

### Consolidation proof for J14 and REP29

Use one currency, no tax, no payments and no other activity. A opens with ten units at €60 cost each and €600 equity. B opens empty. C holds €200 cash with matching equity. A sells all ten units to B at €100 each. B receives and is invoiced for all ten, then sells six externally at €150 each on credit. Reconcile the linked orders, delivery, receipt, both invoices, quantities and local entries before issuing a group result.

| Measure | A | B | C | Combined | Group adjustment | Consolidated |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| Revenue | 1,000 | 900 | 0 | 1,900 | −1,000 | 900 |
| Cost of sales | 600 | 600 | 0 | 1,200 | −840 | 360 |
| Gross profit | 400 | 300 | 0 | 700 | −160 | 540 |
| Closing inventory | 0 | 400 | 0 | 400 | −160 | 240 |
| Receivables | 1,000 | 900 | 0 | 1,900 | −1,000 | 900 |
| Payables | 0 | 1,000 | 0 | 1,000 | −1,000 | 0 |
| Cash | 0 | 0 | 200 | 200 | 0 | 200 |

In the group layer debit internal sales and credit cost of sales €1,000. Debit payables and credit receivables €1,000. Defer the €160 unrealised margin on four units by debiting cost of sales and crediting inventory. Consolidated assets of €1,340 equal opening equity of €800 plus €540 profit. Source trial balances are unchanged. Reissue the same run with no duplicate effects. Sell the remaining four units externally next period and release the €160 once. Separately test a return, a late cost adjustment and a version superseded after approval.

**Specification 1.13 · Trading acceptance.** Use [SP01, SP17–SP18, SP40 and SP49](trading/TRADING_ACCEPTANCE.csv) for the mandatory sales and purchasing decision. Prove local and authorised group exposure, supplier identity by issuer scope, independent partner approvals and linked reversal. In the pilot reconcile every open obligation by company and eliminate internal results in the group only.

<a id="qualification"></a>

## 10. Acceptance within the existing delivery plan

**M3 Team RC.** Deliver the complete group workflow, including consolidation and eliminations, in the existing tasks. Run the synthetic cases on the exact native Flutter and Rust/PostgreSQL pair. Preserve the two independent synthetic business profiles and fresh book. Add a three-company group, an unrelated tenant, a dual-role user and independent approver. Include concurrent windows, identical local keys, late replies, revoked access, closed periods, duplicate events, failed counterpart, migration, restore and load measurements. Keep the existing desktop, offline till, Transport Route, Customer Rebates and free-text billing checks.

**M4 Team 1.0.** Run a three-company business pilot over the existing four weeks through month-end with actual authorised users, independent Finance reconciliation and the same signed candidate. Keep P1–P10. Verify the three local closes, group statements, intercompany matching, elimination journals, exception handling and release of adjustments. Keep destructive fault tests on controlled copies. Separate observed results, synthetic rehearsals and open blockers. A single-company trial alone cannot satisfy group acceptance. A product release never authorises a customer cutover.

Keep evidence in [the Team register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#company-evidence) and the existing execution issues. Use private records for installation-specific evidence. Run focused local checks and one planned coordinated manual hosted validation round for each milestone candidate under the [CI policy](../CI_POLICY.md). No per-company hosted matrix, extra milestone or automatic trigger.
