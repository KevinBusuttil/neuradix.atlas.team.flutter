# Atlas Team desktop workflows

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#flutter).** The desk, dispatch board, assigned visits, maintenance planning and billing review use the native Flutter shell. Preserve focus, keyboard rescheduling, status text, offline evidence and conflict recovery in [J19](USER_FUNCTIONAL_SPECIFICATION.md#service-workflows).

**Specification 1.21 · Mandatory Team CRM.** Use the [native sales queue](USER_FUNCTIONAL_SPECIFICATION.md#crm-workflows) in S01–S08 for F04. CR49–50 and CR57 require both keyboard and pointer access, restricted sales-only use and actual recovery on two physical devices. Preserve a list alternative and focus after drill-down.

**M3 · [HR and payroll](USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows).** Include H01–H08 in desktop, keyboard, accessibility and two-device checks. Grant access to each private pane separately. Clear detail, pending selections and cached exports on lock, revoked access or company change. Recheck before copying, printing, opening a second window or drilling into an authorised record.

**Product specification 1.9 · Screen edition 1.7 · 1 January 2027 · Required, awaiting implementation and acceptance**

[Five proposed desktop views](screens/desktop/README.md) · [User specification](USER_FUNCTIONAL_SPECIFICATION.md#team-desktop) · [Technical contract](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#desktop-technical) · [Existing tasks and evidence](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#desktop-evidence)

Keep native Flutter for Team. Use the same document identities, permissions, Flutter routes and Rust posting authority in every pane and window. The desktop design applies to the 80 Team families where their controls occur. It adds no screen family, product variant, optional module or web client. Solo remains independently usable offline and its dedicated delivery stays deferred.

Keep the modern overview and quick actions on Home. Sales and purchasing favour continuous keyboard entry. Finance, reconciliation and stock use compact analytical tables. Dispatch, warehouse and factory users keep task-specific, touch-friendly layouts on handhelds and tablets. Let a person use a keyboard on any supported size. Preserve quick lookup, barcode input, text scaling and explicit posting confirmation in both themes.

## Interaction and acceptance

DT01–DT14 are acceptance checks inside M3 and M4. The primary M3 owners below supply the shared controls. Each workflow owner demonstrates them on the actual document or report. A grid package, image or passing widget test alone cannot complete a business journey.

<a id="dt01"></a>
### DT01 · Large editable and inquiry grids

**M3-T28/T29/T34.** Share one Flutter grid contract for editable lines, lists, ledgers and reports. Render only visible rows and columns plus a bounded buffer. Preserve a dirty editor by stable line and field identity across scrolling, sorting, page loads and a failed validation. Show the unit, sign, currency and date basis. Use exact tabular amounts, right aligned. Keep headers visible. Allow users to freeze and unfreeze the first three or other chosen columns, resize, reorder and show or hide allowed fields. Keep the active cell in view when the frozen area is wider than the pane. Provide keyboard equivalents to drag.

Prove smooth travel to the middle and end of a 100,000-entry synthetic ledger and back. Record fetched rows and built cells. A longer result must not produce an equal increase in live widgets. Include rapid scroll, horizontal navigation, changed widths, edited rows, disposed tabs and interrupted fetches.

<a id="dt02"></a>
### DT02 · Complete queries and reconciled totals

**M3-T07/T23/T24/T34.** Search the entire authorised result using the authoritative database or a clearly identified permitted offline snapshot. Apply text, status, multiple accounts, dimensions, date range and other typed predicates before paging. Support multi-column sort, stable tie-breaking, grouping, expand/collapse, group subtotals and grand totals. Distinguish selected cells, visible rows and the entire filtered result. Never combine unrelated units or currencies into a plausible total.

Find one match outside the first 200 results. Page both ways across duplicate dates and identical amounts during a concurrent insert. Require no duplicate or lost rows at the frozen checkpoint. Reconcile grouped results and a full filtered export against independent controls. On refresh, retain the anchor by identity or explain why it disappeared. Display loading, empty, unavailable, stale and retry states distinctly.

<a id="dt03"></a>
### DT03 · Excel-compatible copy and paste

**M3-T07/T09/T11/T28.** Select a rectangle by drag or Shift+arrows. Copy permitted values in displayed order as tab-separated cells and newline-separated rows, with optional headers. Permit copying read-only results only with the applicable disclosure rights. Distinguish a copied range from exporting all filtered records. Keep identifiers with leading zeroes, signed quantities, blanks, dates and explicit currencies unambiguous. Treat spreadsheets as untrusted text. Do not execute formulas or external links. Neutralise formula-like text on spreadsheet output without changing genuine negative numbers.

Paste into editable draft cells only. Preview the destination, mappings, row count, append/replace scope and changed totals. Parse decimal/date conventions explicitly. Identify errors by row and column, including locked fields, missing links, excess columns, repeat item lines and ambiguous numbers. Support correction, cancellation and undo before saving. Block the entire paste until valid. Apply once to a draft, then revalidate on save and on the server for official actions. No clipboard operation submits or posts.

<a id="dt04"></a>
### DT04 · Keyboard-first entry

**M3-T09/T10/T11/T13/T28/T29.** Complete a 30-line order, receipt, journal and payment allocation without a mouse. Include a repeated item, an invalid value, lookup selection, correction, add/remove line, save, reopen, review and cancellation of the confirmation. Focus returns to the affected cell after error and to the caller after a dialog. Maintain visible, labelled focus, logical traversal and accessible names for header, cell, row, selection, status and error. Scanning must never turn a trailing Enter into financial confirmation.

| Action | Default desktop interaction |
| --- | --- |
| Move and edit | Arrows move between cells, F2 edits, Enter commits the cell and advances, Tab and Shift+Tab traverse editable cells. Escape cancels the editor first. |
| Lookup and search | Alt+Down opens lookup, arrows select, Enter accepts. Ctrl+K opens global search. Ctrl+F finds in the current register. |
| Select and transfer | Shift+arrows extends, Ctrl+C copies, Ctrl+V previews paste, Ctrl+Z undoes an uncommitted draft edit. |
| Save and navigate | Ctrl+S saves a draft. Ctrl+Enter on a document link opens a tab. Ctrl+Tab and Ctrl+Shift+Tab cycle tabs. Ctrl+W requests close. |
| Actions and guidance | Shift+F10 or the menu key opens the contextual menu. A visible command menu provides shortcuts and keyboard alternatives for resizing, grouping and moving windows. |

Use platform conventions including Command where appropriate on macOS. Resolve OS, input method and assistive-technology conflicts with a documented equivalent. While editing, preserve normal text, cursor, selection, composition and multiline behaviour. Require a deliberate separate confirmation for official actions. No shortcut bypasses review.

<a id="dt05"></a>
### DT05 · Desktop density and scaling

**M3-T29/T34/T36.** Provide Compact and Comfortable settings. A compact ledger may start at 32 logical pixels per row for mouse and keyboard. Comfortable rows start at 48. Grow to fit content and accessibility settings. Touch targets stay at least 44 by 44 logical pixels. Provide a comfortable touch mode on hybrid devices. Never shrink fonts to simulate more space. Store density by user and business.

At 1920 × 1080 with 150% display scaling, only about 1280 × 720 logical pixels remain before window trim. A 228-wide sidebar, a 340-wide list and a divider leave 711 for detail before padding. Collapse side regions first. Provide a full-width grid with pinned keys and horizontal scrolling. An active desktop order must not silently change into stacked cards below 720. Keep totals, errors and confirmation reachable. Allow an explicit touch/card view. Test resize while editing and at 100%, 125%, 150% and 200% display scaling, independently of 200% text, including a split-screen window and both themes.

<a id="dt06"></a>
### DT06 · Document tabs

**M3-T06/T29.** Open a customer, order, delivery, invoice, payment and ledger concurrently. Show type, identifier, unsaved marker and clear active state. Support open in new tab, select existing, cycle, reorder, overflow, close and reopen subject to permission. Focus the existing editor by company, book, type and immutable ID. A second view observes it or explicitly takes ownership. Never run two independent posting attempts. Prompt Save draft, Discard or Cancel on dirty close. Keep pending operations discoverable after closing their tabs. On restart offer only safe, reauthorised restoration.

**Mandatory multi-company workspaces.** After one sign-in switch authorised companies or open another company in a new tab or window. Apply the [company context rules](MULTI_COMPANY.md#workspace). Show the company code and name persistently, with accessible colour cues, scope on confirmations and a labelled book. Keep drafts, editor ownership, offline work and pending submissions bound to the initiating company. Scope search and keyboard actions to the focused pane. Save, leave open, discard deliberately or cancel without transferring any draft.

Test matching document numbers in two companies, different local permissions, unsaved lines and a lost reply. Restore the correct work after restart. A user with a single assignment can go straight to it. A revoked company cannot remain visible in another pane, label, notification or recent list.

<a id="dt07"></a>
### DT07 · Drill down and return

**M3-T17/T22/T23/T24.** Cash tiles carry their account and cutoff context. Open ledger outside a tile supplies an account selector or register. From a posted document open View transactions at This document. Keep Related documents distinct. Show only authorised GL, stock, party, tax, allocations, reversals and adjustments. Expose both allocated share and full voucher where allowed. Identify exact source line and movement. A payment must never acquire a stock event. Explain withheld, missing and genuinely empty results separately.

Back and tab return restore filters, sort, group expansion, page, scroll offset, focused cell, selection, basis, dates, currency and checkpoint. Reauthorise first. A changed or removed source must not silently select a different document. Follow Q03 through delivery, partial billing and payment. For Q06 keep zero-quantity cost rows, before/change/after, contribution and exact GL links.

<a id="dt08"></a>
### DT08 · Personal layouts and saved views

**M3-T07/T24/T28.** Name, duplicate, rename, choose default, reset and delete a private view. Persist column order, visibility, widths, pins, density, filters, sorting, groupings and pane choices per user, business, book, screen and schema. Retain dated versus rolling filter semantics. Do not store record payloads or credentials in settings. Migrate by field identity. On a field or permission change, revalidate and visibly flag removed filters before refreshing. Never silently broaden the result or revive hidden fields, cached totals or inaccessible record titles. Verify isolation between two accounts and two companies after relaunch and upgrade.

<a id="dt09"></a>
### DT09 · Adjustable workspace

**M3-T09/T16/T29.** Collapse and expand navigation, drag or keyboard-resize list, editor and review panes, show or hide the inspector and maximise the document. Offer reset and a visible way to bring back hidden panels. Respect minimum usable widths. Default to collapsing the inspector, then the list and navigation before sacrificing the editing grid. Preserve the active edit and splitter state on resize, compact mode and tab return.

**Sales and inventory workspace · [proposed split](screens/desktop/README.md#split).** On a wide screen offer a labelled navigation rail, global search, open tabs and a layout toolbar. New workspace opens another authorised company and book context or another view of the current context. Split horizontally or vertically, tile open tabs subject to safe minimum sizes, maximise one pane, swap panes, detach or reattach, and return to one document. When tiling would make editing impractical, show the remaining documents in the tab manager. Manage tabs searches, focuses, reorders and closes work. Close all lists dirty and pending items across panes and windows. Permit saving eligible drafts, discarding identified changes or cancelling safely. A pending server action remains recoverable. Keep workspace count, open tabs, active pane, unsaved marker and sync queue distinct. Restore user preferences only within the correct business and book.

Keep an S04 order beside W03 availability. The right pane follows the focused line without stealing keyboard focus. Pin it to compare another item, then resume following. Label the source line and revision. Switch to permitted customer credit or incoming orders without changing the order. Requery on item, variant, unit, quantity, business, warehouse, lot, relevant date or access changes. Ignore late responses. Never change stock, reserve an item, move goods, approve credit or submit just by selecting a row.

Show on hand, allocations and available quantities for the allowed warehouse, bin and lot scope. Show the authorised aggregate with an explicit label. Respect the stock policy and units. Do not double count an existing reservation for the same line. Separate incoming supply from available stock. When offline, show permitted cached scope and last sync or a clear unavailable state, unsaved changes, locally saved drafts, queued work and conflicts. Keep local draft saving distinct from submitting, reserving, transferring and issuing official documents. Require server validation after reconnect. Offer a review of changes. Never automatically convert a draft into an order or a stock reservation. Offline POS keeps its independent controls.

**Worked desktop check under Q02.** In the illustrative unit and policy, allow access to all three warehouses and use no reservations for this draft. Central has 142 on hand and 38 allocated. North has 38 free and East has zero. The aggregate is 180 on hand, 38 allocated, 142 available. A line for 120 at Central leaves a shortage of 16 against its 104 free. No transfer or allocation is implied. Deny North and recheck all counts, totals, messages and output for disclosure. Switch to a second line while the first query is pending, then pin, unpin, resize, go offline, save, reopen and reconnect after a stock change. Require a refreshed check before an official action. Test seven open tabs with a dirty order and a pending result. Cancel Close all and verify no lost edits or repeated command.

**Group comparison.** Show [authorised stock by company](MULTI_COMPANY.md#commercial) beside an active order. Provide a separate read-only group comparison with explicit units, freshness and owner. Keep its header distinct from local availability. A different owner can satisfy demand through paired trade only. Display both document legs and their separate progress in linked panes. Offer group reconciliation and REP29 from Finance with per-source authorisation.

**Transport workspaces.** The [Load Planning Hub](TRANSPORT_PROCESS_AND_ROUTES.md#planning) links a filtered sales line grid to the selected run, vehicle, capacity, stops and readiness. Keep the entered quantity and keyboard focus on a failed check. The [Route Reconciliation Hub](TRANSPORT_PROCESS_AND_ROUTES.md#reconcile) links returned routes to documents, returns, empties, cashier and supervisor checks. Preserve scope when detaching an inspection pane. A scanner terminator cannot approve a discrepancy or confirm dispatch, handover or closure. Preserve dedicated driver and picker touch journeys. Exercise both hubs in Q13.

**Commercial workspaces.** Open [Customer Rebates](USER_FUNCTIONAL_SPECIFICATION.md#commercial-workspace) from the commercial or Finance workspace with one shared record. Keep the claim grid beside the contributing sales, period comparison or authorised statement. Preserve company, cutoff, selection and focus on return from a voucher. In S07 enter account, description, amount, VAT and dimensions by keyboard without an item lookup. Compare the issued charge, credit and remaining balance in linked panes. Mask restricted details consistently in detached views, clipboard, exports and output. A shortcut or paste cannot validate an agreement, adopt a credit, approve a payment or post a draft. Verify Q03 and Q14 on the same native candidate.

<a id="dt10"></a>
### DT10 · Independent native windows

**M3-T06/T29/T34.** Detach an order, register, ledger or transaction inquiry to a separate native window and reattach it. Each window has its own focus, navigation and selection, with a shared signed-in identity, scoped company credentials, one editor lease per fully scoped document and a sync coordinator for each isolated company database. Updates refresh clean readers. Warn dirty readers about conflicting revisions. Closing a secondary window must not close unrelated work. Protect all windows at logout or device lock. On switching, isolate the destination and preserve other authorised contexts. On revocation mask all affected windows, titles, previews, exports and restored tabs. Recheck access after reconnect. Exercise simultaneous edit, lost reply and window close without duplicate effects.

<a id="dt11"></a>
### DT11 · Two monitors

**M3-T29/T34/T36.** Keep an invoice on display 1 and its ledger on display 2. Verify keyboard focus, per-display scaling, resize, move, maximise, reconnect, sleep and removal of the secondary display during a draft. Restore the entire title bar and essential actions on a reachable screen. Provide Move to main display and reattach commands. Test physical monitors with different scaling and record OS, display topology, logical size and scale. Preserve an equivalent tab or split workflow on one screen. A simulated second pane does not qualify independent windows.

<a id="dt12"></a>
### DT12 · Context actions

**M3-T07/T23/T28.** Offer right-click on the relevant cell, row, header and tab. Shift+F10 and a visible menu reach the same permitted commands. Keep selection stable when invoked inside a selected range. Show the target and affected count. Include copy, source, View transactions, open in tab/window, filter, freeze, sort and column actions where relevant. A denied command must also fail at its authority boundary. Restore focus after dismissal. Never post by double click or context click.

<a id="dt13"></a>
### DT13 · Selectable text

**M3-T07/T28/T29.** Support keyboard and pointer selection and copying of permitted visible text across forms, labels, display-only IDs, amounts, errors, dialogs and reports. Keep text selection distinct from range selection, row navigation and edit mode. Do not copy masked, unauthorised or sensitive internal values. Never offer an export bypass via selection, context menus or accessibility semantics. Verify leading zeroes, minus signs, localised dates, currency and multi-line diagnostics.

<a id="dt14"></a>
### DT14 · Print, output and reconciliation

**M3-T07/T24/T28.** Preview the complete authorised report or explicit selection with company, book, period, cutoff, filters, basis, currency, repeat headers, page numbers and totals. Offer PDF and native printing. Distinguish visible columns from the approved report schema and include mandatory fields even when scrolled off screen. Reflow across pages or warn before output. Do not print clipped numbers or expose hidden restricted fields. Validate both themes, wide output, cancel/retry and reconciliation of filtered records, spreadsheet export and print. Reprints of issued documents retain their original approved basis.

## Evidence inside the two milestones

**M3 Team RC.** Record each applicable DT check beside the existing task with its screen ID, user, fixture, exact Flutter and backend revisions, pin, machine, density, display settings, query checkpoint, independent expectation, observed result and remaining defects. Require real Windows and other declared desktop target evidence for claimed support. For each declared target verify the selected native extensions, licences, maintenance and accessibility before adoption. Use focused local tests for the grid, focus, selection, query boundary, permissions, restore and arithmetic. Include negative results. Never infer a successful run from this document.

**M4 Team 1.0.** M4-T06/T07 repeat permission, productivity and month-end checks on the signed candidate with an operator and accountant. Record completion times, errors, assistance, tab and monitor use and reconciled output for the four-week pilot through month-end. M4-T08/T09 verify fixes, upgrades and fallback. M4-T10/T11 publish support limits and shortcuts, resolve blockers and sign off the exact pair. Preserve Q17/Q18, P1–P10, offline POS and dedicated Solo deferral.

Use the [manual CI policy](../CI_POLICY.md). Plan one coordinated hosted validation round for each of M3 and M4. Only failures, changed candidates or missing local evidence justify another run. No per-screen jobs, parallel backlog or additional milestones.
