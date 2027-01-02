# Inventory Profiles

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** Bind sale, transfer, collection, return and offline shortage to the effective store and stock profile. Preserve unit, lot or serial, original cost, ownership, quarantine and before/after availability. Never conceal a real issued deficit by changing history.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10)** — Preserve the authorised owner, physical position, serial or lot and original per-book cost layers on project reservation, issue, return and late cost. Protect competing same-location reservations.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-6)** — Keep physical position, selected entitlement, ownership and per-book cost layers on each stock-to-asset issue and return. Protect same-location reservations and other owners. An asset tag alone never establishes sellable stock.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** Carry the position and order claim through staging, consumption, inspection, rework and output. Resolve each book’s pool and layers separately. A same-position stage cannot create extra supply.

**Atlas Team · Required for M3 · Verification pending**

A warehouse can hold 100 units and offer only 55 for sale. A supervisor must be able to explain which units are held or promised, find the records behind that result and release stock safely. Finance must be able to explain the carrying value at the same instant, even when several locations share a cost.

This contract extends [F13–F15](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md), the [warehouse workflows](CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) and [Team commands](stock/STOCK_COMMANDS.md). It specifies native product behaviour. The current item and warehouse aggregate cannot establish this level of control. No private extension is required.

<a id="profiles"></a>

## Define the rules once

In **W01 · Items, variants and units**, assign one effective profile to a stocked variant in each company. Choose a starting point or create a profile in **W02 · Warehouses, locations and inventory dimensions**. Show a plain-language summary and let operators preview a receipt, a sale and a hold before activation.

| Starting point | Storage and tracking | Allocation | Valuation example |
| --- | --- | --- | --- |
| Basic | One warehouse with a default bin, no lot entry | Reserve by warehouse | One item pool per company and book |
| Distribution | Directed bins and optional labelled containers | Claim warehouse stock and scan the bin at pick | Separate warehouse pools |
| Food and beverage | Dated lots, inspection and minimum remaining shelf life | Earliest eligible expiry first | Site FIFO shared across lots |
| Manufacturing | Input and output genealogy, optional serials and work locations | Protect material promised to a work order | Receipt layers per site with conversion links |

These are editable examples. Enabling a feature in the product leaves each company free to choose its own profile. A simple shop can hide unused controls. Show the effective company and profile revision wherever an operator changes stock.

| Decision | Required controls |
| --- | --- |
| **Storage** · Where may goods be kept? | Select sites, warehouses and allowed bin types. Define receipt, staging, inspection and transit destinations, capacity, mixing and valid defaults. Allow labelled handling units such as totes or pallets. |
| **Traceability** · What follows each unit? | Choose variant attributes, lot, serial, production and expiry dates. Declare when each is required on receipt, issue, transfer and return. Distinguish values inherited from an earlier step from values an operator must scan. |
| **Availability** · What can be used? | Define eligible statuses by action, shelf life, inspection and release rights, ownership, custody, safety cover and permitted commitments. Distinguish physical and financial negative-stock rules. |
| **Allocation** · When must the source be selected? | Configure the sequence and scope of reservation decisions, the stage that fixes each dimension, order priority, rotation and tie-break, expiry, partial fulfilment, substitutions and who may override them. |
| **Valuation** · Which units share a cost? | Select the book, method and grouping attributes for each pool. Preview the effect on layer history, adjustments and account mappings. Require independent Finance approval of changes affecting valuation. |

Validate combinations before saving. For example, expiry rotation needs expiry evidence and a requirement to choose a lot at order entry needs a lot-tracked product. Explain the conflicting choices and offer a correction. Enforce required native checks even when the request originates in an application, integration or background job.

<a id="workflow"></a>

## From enquiry to release in Flutter

1. Open **W03 · Availability and reservations** beside a selected sale or production line. Compare owned, present, held, committed, free, expected and projected quantities at one checkpoint. Mark overlapping categories clearly. A draft enquiry makes no claim.
2. Select a date and unit. Filter by authorised company, owner, product, site, warehouse, bin, lot, status, serial or handling unit. Group and reorder columns independently of filters. Save the view by user and scope. On reopen, recheck permissions and disclose unavailable fields. Never silently broaden a restricted query.
3. Expand a subtotal to its positions, claims and tasks. Follow a selected quantity into **W10** for traceability or **W11–W13** for its events, source line, cost layers, voucher and adjustments. Keep the same checkpoint for totals, pages, export and drill-down. Label an unavailable cost explicitly. Where a pool spans several groups, show the value once at pool level and link the groups to it.
4. Reserve a quantity for the selected demand line. Show the eligible quantity, shortage, proposed source and alternatives. **W04** confirms the physical source at the configured step. A handheld scan shows product, pack, location, status and accepted quantity. A stale claim or disconnected draft requires server confirmation before issuing goods.
5. On inspection or return, show the reason for a hold and remaining quantity. An authorised release changes eligibility only for the approved units. Preserve the earlier position and operator history. Make all actions keyboard accessible and give text reasons alongside colour indicators.

<a id="authority"></a>

## Rust authority and persistence

**Identity.** Resolve tenant, company and grants from the authenticated session. Maintain an immutable profile revision, a company-specific assignment with non-overlapping effective dates, and a typed combination of enabled attributes. Reuse an existing combination on exact equality. Include explicit presence states for disabled, validly absent and supplied values. Hold unknown required data outside usable inventory. Enforce database uniqueness using canonical typed keys with explicit absence handling. Display names, concatenated codes and a hash alone cannot identify stock.

A physical position binds company, owner, custodian, released variant, site, warehouse, leaf location, status and enabled tracking references. Keep a stable ID and a changing balance revision. Each serial has at most one active position in its custody chain. A handling unit has its own identity and a versioned manifest of position shares. Splitting, merging or moving contents preserves lot, serial, age, claims and totals. Count each quantity once, including nested packages. Reject cycles and inconsistent parent locations.

**Commitment.** Bind the claim to an exact demand portion. For a broad reservation, protect eligible capacity across overlapping scopes. When selecting a specific source, replace the corresponding share of the broad claim atomically. Deduct claims once while their units remain in eligible stock. Moving claimed units into excluded staging retains their demand link. Block allocation of expired, held or unavailable goods. Never count future supply as physically free.

**Posting.** Use the [versioned command contract](stock/STOCK_COMMANDS.md). Validate operation identity, expected policy and source revisions, quantity, unit, period and actor. Lock overlapping capacity, positions, claims, manifests and relevant financial pools in deterministic order. Recheck eligibility inside the transaction. An exact authorised retry returns the prior result. Changed intent under the same ID conflicts. Reject stale or unauthorised requests without effects.

Write immutable signed quantity events with movement purpose, source portion, effective time, recorded sequence, profile revision and correction links. An internal move has balanced legs. A hold or relocation within an unchanged pool and account scope creates no financial gain or loss. Commit entitled changes, layer allocations, journal shares where required, audit, operation result, projections and outgoing events atomically. Rebuild balances from the events and compare by position and pool.

**Cost.** Derive a separate valuation key by company, economic owner, book, variant and selected attributes. A second book never creates units. Physical selection may differ from cost allocation. Record both links. Use exact decimal transport, checked Rust arithmetic and exact database numerics. Retain the unit conversion and rounding rule. Transfer costs and original ages across pools explicitly. Recalculation and close publish only the remaining adjustment by cost source and affected share. Keep quantity unchanged for value-only entries. Show previous, change and resulting values with links to the original and reversing runs.

<a id="continuity"></a>

## Profile changes and historical continuity

Draft a successor with an effective date. Preview outstanding work, changed keys, split or merged pools, affected layers and balances. Block ambiguous changes until a reviewed conversion resolves them. At a controlled checkpoint, revalidate the preview, reconcile quantity and value, transfer open entitlements once and activate atomically. Earlier facts keep their original policy. A backdated transaction uses the applicable historical revision and requires reassessment of affected later periods.

For a bulk import, resolve each distinct source combination once per company, mapping revision and source version. Preserve each original reference privately and bind historical events to approved native positions. A blank status on a status-controlled item requires a supported historical interpretation. Never default it to saleable. Distinguish unsupported evidence from an intentionally disabled attribute. Preserve the supplied cost basis, settlements and dated adjustments without generating fresh historical business effects. Prove opening quantities, remaining layers, claims, transit, unfinished work and subsequent native activity against independent controls.

<a id="acceptance"></a>

## Mandatory acceptance cases

Use independent synthetic fixtures unless a case names another. Choose an eligible, unclaimed starting position unless a check specifies otherwise. Record input revisions, authorised actors, expected and observed quantities, values, evidence and any refusal. All results remain pending.

| Check | Exercise and required result | Related proof |
| --- | --- | --- |
| <a id="ip01"></a>IP01 | Release Basic and a dated-lot variant. Accept the first without a lot. Reject expiry rotation without dates on the second and identify the conflicting setting. | SW01–03 |
| <a id="ip02"></a>IP02 | Create two combinations with the same joined display text but different component IDs. Keep two positions. Concurrently resolve an identical combination twice and obtain one ID. | SW04, SW51 |
| <a id="ip03"></a>IP03 | Receive two serials in one lot. Refuse a duplicate serial at another bin. Move one, issue it, return it on hold and trace both histories to the receipt. | SW05, SW09 |
| <a id="ip04"></a>IP04 | Own 100 units of which 30 are held and 15 eligible units reserved. Show 55 free. Release ten held units. Show 65 free, 100 owned and unchanged value. | SW08, SW10 |
| <a id="ip05"></a>IP05 | Race two full claims of six against eight free in one bin, one warehouse-wide and one bin-specific. Exactly one succeeds. Narrow to a bin, stage six and retry. Two remain free throughout. | SW11, SW14 |
| <a id="ip06"></a>IP06 | Split a labelled pallet of 24 into six and 18. Scan the six twice with the same operation ID. Move them once. Count 24 in total and reject a stale manifest. | SW07, SW15, SW19 |
| <a id="ip07"></a>IP07 | Receive an older layer at €8 and a newer one at €12, one unit each in a shared FIFO pool. Pick the newer lot because it expires sooner. Expense €8. Trace the older physical lot and €12 remaining cost separately. | SW27, SW31 |
| <a id="ip08"></a>IP08 | Receive five at €10, issue two, then allocate €5 equally across the original units. Raise remaining value from €30 to €33 and expense by €2. Close after recalculation adds zero. Reverse the adjustment once and recover €30. | SW38–39 |
| <a id="ip09"></a>IP09 | Group IP04 after release by status, then by bin. Recover 100 owned and 65 free in both views. Save, reopen and drill at the same cutoff. Hide restricted costs in exports and subtotals. | SW41–42 |
| <a id="ip10"></a>IP10 | Share a barcode across companies. A stores four owned units and two belonging to a third party. B owns eight. With all owned stock eligible, A can promise four. Deny a claim on B and suppress unauthorised totals. | SW04, SW21, SW44 |
| <a id="ip11"></a>IP11 | Require lots for six existing unassigned units with two claimed. Block activation. After approved identification and conversion retain six units, two claimed, unchanged value and the old historical view. | SW36, SW51 |
| <a id="ip12"></a>IP12 | Import a package of 12 units with three missing a required status. Hold three outside usable stock and block acceptance. Resolve to inspection hold, interrupt and resume. Verify 12 owned, nine free and no duplicate cost. Issue one on a restored copy and verify 11 owned and eight free. | SW43, SW45 |

**Delivery.** B leads profiles, stock and costs. A verifies books and reconciliation. C exercises order and return rights. D proves native desktop and handheld workflows. E verifies import, replay, throughput and recovery. Attach IP01–IP12 to the existing [M3 stock decision](CORE_STOCK_AND_WAREHOUSE.md#sw-section-21) on the same candidate. Require independent Warehouse and Finance review. During M4 verify the active profiles through the existing three-company pilot and month-end, then repeat affected evidence after upgrades or fixes. Keep destructive tests on isolated copies and follow [minimal CI](../CI_POLICY.md).
