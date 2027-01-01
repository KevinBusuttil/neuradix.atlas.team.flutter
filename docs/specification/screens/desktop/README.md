# Atlas Team · Proposed desktop workspaces

**Five design previews · 1 January 2027 · Synthetic data · Implementation and device acceptance pending**

[Sales and stock](#split) · [Keyboard entry](#orders) · [General ledger](#ledger) · [Detached inquiry](#windows) · [Stock close](#stock)

Use these views with [DT01–DT14](../../DESKTOP_WORKFLOWS.md), the [functional specification](../../USER_FUNCTIONAL_SPECIFICATION.md#team-desktop), the [technical contract](../../FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#desktop-technical) and the [M3/M4 evidence register](../../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#desktop-evidence). These illustrations describe the intended native Flutter interface. Only the ledger and invoice views share one accounting example. Each image opens at full resolution.

<a id="split"></a>

## 1. Enter an order beside stock availability

[![Proposed Atlas Team split workspace showing an offline order for 120 pieces, 104 available locally and 142 across the permitted warehouses](00-split.png)](00-split.png)

Keep the keyboard in the order grid. The right pane follows line 1 and can be pinned, resized, maximised or detached. The user can also review credit and incoming orders with the appropriate permissions. Split view, Tile all and Manage tabs make the seven open documents accessible.

**Read the shortage locally.** The last sync showed 142 pieces at Central with 38 allocated, leaving 104 available. North held 38 free and East had none. The request for 120 exceeds Central availability by 16. The draft reserves nothing. The five queued drafts are separate from the current unsaved edit. Recheck availability after reconnecting. The illustrative €24,368.80 subtotal plus €4,386.38 example tax gives €28,755.18.

[S04](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-s04) · [W03](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-w03) · [DT09](../../DESKTOP_WORKFLOWS.md#dt09) · [Q02](../../WORKED_ACCEPTANCE_CASES.md#q02) · M3-T09/T16/T29 · M4-T07

<a id="orders"></a>

## 2. Keep the line grid at 150% scaling

[![Compact order entry with an invalid pasted quantity highlighted on row four, three staged rows and an unchanged draft of 86 euros](01-order.png)](01-order.png)

This 1280 × 720 logical layout illustrates a 1920 × 1080 display at 150% before window trim. Collapse adjacent panels and retain keyboard navigation. The third, fourth and fifth lines are a proposed paste. The zero quantity on row 4 is invalid for this sale. Apply remains unavailable until corrected. Cancel leaves the two original rows totalling €86.00.

[S04](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-s04) · [DT03](../../DESKTOP_WORKFLOWS.md#dt03) · [DT05](../../DESKTOP_WORKFLOWS.md#dt05) · M3-T09/T28/T29/T34 · M4-T07/T09

<a id="ledger"></a>

## 3. Copy a selection and reconcile the full register

[![Grouped ledger with eight invoice amount cells selected, a context menu, and separate selection and register totals](02-ledger.png)](02-ledger.png)

The saved view groups delivery DN-1042, invoice SI-1048 and receipt PAY-0038. The four selected invoice rows total €120 on each side. All eight rows total €230 on each side. A right-click, Shift+F10 or the visible actions menu offers permitted commands. Keep selection copying separate from full filtered print and export.

[F04](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-f04) · [F08](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-f08) · [Q03](../../WORKED_ACCEPTANCE_CASES.md#q03) · M3-T07/T23/T24/T28 · M4-T06/T07

<a id="windows"></a>

## 4. Compare a posted invoice with its transactions

[![Proposed invoice on the first display with its direct journal and stock explanation in a detached window on the second display](03-windows.png)](03-windows.png)

The €80 invoice has a €50 allocation and €30 outstanding. Its voucher includes €40 of cost, bringing each journal side to €120. Delivery moved six pieces. Four were billed and two remain unbilled with €20 in interim issue. The invoice adds no stock movement. Switch to Related documents for the separate delivery and receipt. The two-display composition illustrates the intended arrangement. M3 still requires real native-window and monitor-disconnect tests.

[S07](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-s07) · [C04](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-c04) · [DT11](../../DESKTOP_WORKFLOWS.md#dt11) · [Q03](../../WORKED_ACCEPTANCE_CASES.md#q03) · M3-T06/T23/T29/T36 · M4-T07/T09

<a id="stock"></a>

## 5. Inspect a cost close without losing stock history

[![Dark stock ledger with two selected zero-quantity cost adjustments, their sources and the committed inventory change from 116 to 136 euros](04-stock.png)](04-stock.png)

In this separate first-close example the €40 receipt adjustment and −€20 issue adjustment commit together. Both movement unit costs stay blank. The stock balance remains 12 pieces. Inventory rises from €116 to €136, cost of sales from €84 to €104 and gross profit falls from €76 to €56. Source links and a resizable panel connect the entries to their voucher and allocation.

[W11](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-w11) · [W13](../../USER_FUNCTIONAL_SPECIFICATION.md#scr-w13) · [Q06](../../WORKED_ACCEPTANCE_CASES.md#q06) · M3-T22/T23/T24 · M4-T07/T11
