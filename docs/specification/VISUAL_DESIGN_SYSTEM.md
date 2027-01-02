# Atlas visual and interaction design

**Edition 1.18 · H01–H08.** The [HR and payroll layouts](USER_FUNCTIONAL_SPECIFICATION.md#hr-workflows) bring the catalogue to 90 families. Their SVGs adapt to the requested colour scheme. Keep sensitive detail inside a role-specific workspace. Show held amounts and next actions in words, restrict drill-down and clear panes on revocation. Verify keyboard and assistive access, narrow layouts and both themes in native Flutter under HP57.

**Revision 1.2 · 1 January 2027 · Required product direction**

Atlas must have a **modern, original, accessible Atlas interface**. Apply this across Team and Solo, with original Atlas branding, graphics and components. The reference informs the clear hierarchy, prominent balances, quick actions, restrained colour, rounded surfaces and coherent desktop/mobile experience. The product remains an ERP with its full document, stock and financial history.

This document supersedes the neutral visual styling of the edition 1.0 screen wireframes. The original 82 screen-family functional contracts, selected scope and accounting rules remain unchanged. Revision 1.1 provides a new light design for every family and matching dark previews in the HTML catalogue. These are proposed visual designs, not screenshots of implemented Flutter screens.

**Atlas Studio · SCR-A02.** Use the [designer, sales user view and offline walkthrough](ATLAS_STUDIO.md#design) as the current design direction for this workspace. Keep the desktop rail, resizable explorer and inspector, accessible equivalents to drag-and-drop and an unmistakable sandbox boundary. Restrict application controls to authorised users. The earlier A02 illustration is retained for context. Native implementation and human acceptance are pending.

## Visual language

| Element | Required treatment | Purpose |
| --- | --- | --- |
| Overall layout | Calm neutral canvas, white or charcoal cards, generous margins and a clear main action | Make the next business task obvious |
| Typography | Bundled DM Sans or approved metrically compatible fallback; bold page titles and balances, readable regular body text | A polished, consistent appearance without a network font dependency |
| Primary amounts | Large, tabular figures with visible currency, period and meaning | Distinguish cash, sales, outstanding balances and profit |
| Navigation | Persistent compact sidebar on wide screens; focused navigation on compact screens; clear active state | Keep frequent tasks easy to find |
| Actions | Rounded primary button; circular quick actions with text labels; secondary actions visually quieter | Make frequent work fast without accidental financial commands |
| Cards and fields | 20–26 px cards, 12 px fields, light boundaries, consistent padding | Group related work without a wall of boxes |
| Colour | Near-black/near-white for structure, Atlas blue for active controls and links; semantic status colours | Create emphasis with a restrained palette |
| Icons | Consistent original outline icons, usually 20–24 px, paired with accessible labels | Reinforce meaning without requiring icon knowledge |
| Data tables | Clear column hierarchy, right-aligned amounts, tabular digits, persistent filters and source drill-down | Preserve accountant and operator efficiency |
| Detail panels | Related facts and review totals in a side panel on wide screens, stacked on compact screens | Reduce navigation while keeping context |
| Motion | Short approximately 160 ms transitions; respect reduced-motion preference | Give feedback without distracting from work |
| Empty and success states | Plain-language explanation and useful next action | Help users finish the task confidently |

The Atlas mark shown in the designs is an original provisional identity. No reference-product logo, screenshot, branded card artwork or proprietary font is embedded in the Atlas designs.

## Tokens and themes

The machine-readable definitions are in [screens/DESIGN_TOKENS.json](screens/DESIGN_TOKENS.json). Light is the preview default; the original 82 families have dark previews in the HTML catalogue. H01–H08 support light and dark SVG presentation. Theme selection changes presentation, not roles, amounts, posting authority or document states.

| Token | Light | Dark |
| --- | --- | --- |
| Canvas | #F6F7F9 | #101114 |
| Surface | #FFFFFF | #191B20 |
| Raised field/control | #F0F2F5 | #252830 |
| Primary text | #141519 | #F3F4F7 |
| Secondary text | #626B78 | #ABB2BF |
| Accent | #2453D4 | #91AEFF |
| Selected surface | #E9EEFF | #242F50 |
| Border | #E0E4EB | #343944 |
| Primary button | #17191E with white text | #EFF1F6 with dark text |
| Positive status | #126E50 on #E0F5EA | #8DDFB9 on #193B2E |
| Attention status | #8A5C08 on #FFF1D1 | #F1CB85 on #3B2E19 |
| Error status | #AD3545 on #FFE9EE | #FFB0BD on #45242D |

Use a 4/8/12/16/24/32/48 spacing scale. Typical body text is 16 px, labels 13–14 px, section headings 21 px, page titles 30–32 px and primary figures 40–50 px. These are reference sizes; responsive layout and accessibility text scaling may change them. Financial figures use tabular digits and are never truncated to an unexplained abbreviation. A rounded status badge is informational; a touch-enabled chip has at least a 44 px hit target even where its painted badge is smaller.

DM Sans is distributed under the SIL Open Font License. Retain the supplied [font licence](screens/DM_SANS_OFL.txt) with bundled font files. The HTML export embeds its fonts and runs without external font, script or image requests. No runtime font service is required for the proposed Flutter implementation.

## Team experience

The Team manager/finance home shows clear cash and outstanding balances, recent activity and an actionable work queue. Quick actions include invoice creation, money received and supplier payment. An operational role starts with its task queue and relevant operational totals; the illustrated manager cash view must not expose restricted finance data to warehouse or driver roles.

Commercial documents use a clean editing area and a review panel containing totals, outstanding work and the next step. Finance users retain detailed account, dimension, posting-role, currency and source drill-downs. The stock ledger includes value-only rows by default. Closing review places **before / change / after** side by side. Goods returns, commercial credits and money refunds have separate cards and progress; visual simplification must not merge their effects.

Desktop tables provide Compact and Comfortable settings, adjustable columns and keyboard shortcuts. The comfortable layout remains readable on tablets. A selected row opens its related detail without losing filters or scroll position. Bulk actions first show scope and then individual results. No icon, double-click, hover or animation posts a financial event by itself.

### Desktop composition

[Desktop examples](screens/desktop/README.md) take precedence for desktop interaction where the older generic wireframes simplify it. Use [DT01–DT14](DESKTOP_WORKFLOWS.md) for sizing, behaviour and verification. Retain the calm Home overview and task-oriented handheld screens. On wide screens offer a narrow, labelled dark navigation rail with an active marker, global search, distinct primary and linked tabs, a keyboard-operable splitter and a bottom status strip. Keep the queue, draft state, stock scope and last sync legible. Use smaller radii on dense grid surfaces and controls. Reduce ornamental spacing in operational tables. Keep tab labels, active business, connection, primary document, basis, selection and pending state visible. Distinguish focus, selection, frozen boundaries, grouped amounts, pinned totals and validation errors by shape or labels as well as colour.

Use 32 and 48 logical pixels as compact pointer and comfortable row starting heights. Expand rows for large text, never clip amounts, preserve a visible focus outline and use at least 44 × 44 logical pixels for touch. Never switch an active keyboard grid to cards on width alone. Use a splitter grip, maximise control, compact rail and a reversible panel toggle. Detached windows repeat business, title and status and expose reattach. A secondary screen never becomes necessary for a complete task.

## Solo experience

Solo uses the same visual quality with fewer choices. Its primary language is **Make a sale, Record a cost, Money received, Pay a bill, Customers owe you, Bills to pay and Send to accountant**. The first screen prioritises everyday work and actionable reminders. An owner should not encounter chart-of-account, debit/credit or posting-type choices during ordinary work.

The sale screen asks who is buying, what is being sold, whether goods were handed over and whether payment is now or later. A large total and a short “What happens next” panel explain the result. Corrections ask separately about goods returned, a price correction and money back. The accountant pack shows its period, contents and missing receipts, with clear Preview, Save and Share actions. Financial terms remain available in the separate accountant review context.

A stylish interface does not prove usability. Representative non-finance owners must still complete the agreed ordinary journeys without finance assistance, including understanding sales versus money received and returned goods versus refunded money.

## Responsive and interaction rules

| Context | Layout and behaviour |
| --- | --- |
| Wide desktop | Sidebar, primary work area and optional review panel; persistent filters and keyboard navigation |
| Narrow desktop | Collapse, resize or hide side panes. Prioritise editable rows, pinned keys, horizontal scrolling and accessible totals. Keep the desktop grid available at high DPI. |
| Tablet | Collapsible navigation, reflowing cards and review panels, touch targets of at least 44 px |
| Phone / handheld | Focused task view for drivers, warehouse and operators; one obvious next action; no miniature desktop form |
| Dense finance report | Accessible horizontally scrollable table or focused row detail; values, basis and source links remain available |
| Offline or uncertain result | Clear last-confirmed state and pending work; no success animation until the authoritative outcome is known |
| Posting/correction | Named review step, clear amounts and effects, relevant approval and source checks, then explicit confirmation |
| Theme/text preference | Same facts and actions in both themes; text scaling and reduced motion respected |

The SVG designs illustrate layout at a fixed reference size. The HTML viewer can zoom to native size, and the task-screen families illustrate a handheld layout. Scaling a desktop SVG is not evidence that the Flutter application has a responsive implementation.

## Implementation acceptance within M3/M4

| UI check | Acceptance condition |
| --- | --- |
| UI01 Visual consistency | Enabled screens use the shared type, spacing, palette, card, action and navigation system |
| UI02 Role and edition fit | Operators start with tasks; finance detail stays permission-controlled; Solo ordinary tasks use plain language |
| UI03 Financial clarity | Currency, date basis and money/stock meaning are visible; table values align and exact detail is available |
| UI04 Accessibility | Keyboard focus and labels work; ordinary text has at least 4.5:1 contrast, large text 3:1; status is not colour-only |
| UI05 Compact use | Selected tablet/phone tasks work without clipped values, hidden confirmation controls or miniature touch targets |
| UI06 Recovery | Loading, empty, validation, permission, offline, timeout and retry states remain visible and truthful |
| UI07 Theme equivalence | Light and dark show the same values, source links, enabled actions and business status |
| UI08 Feedback | Motion is restrained and removable; success feedback follows a confirmed operation |
| UI09 Practical use | Representative users complete their role journeys; Solo usability observation remains a later edition gate |
| UI10 Contract continuity | Original stock, posting, return/credit/refund, reporting and acceptance contracts continue to pass |
| UI11 Desktop execution | DT01–DT14 pass on claimed desktop platforms with native multi-window and mixed-scale display evidence, a keyboard journey and reconciled report output |

Implement this direction within **M3 Team RC → M4 Team 1.0**. Dedicated Solo interface implementation remains deferred; shared visual components and necessary regressions can be prepared with Team. This adds no milestone and no automatic CI workflow. Use local visual/interaction checks and the existing candidate validation policy.

## Reference and scope

The owner requested Revolut Business as the inspiration. Official reference pages consulted were the [Revolut Business redesign overview](https://www.revolut.com/business/rb5/) and [RB6 product/design update](https://www.revolut.com/blog/post/the-new-standard-for-revolut-business/). They describe simpler navigation, coherent web/mobile experiences and reduced workflow friction. The Atlas layouts, tokens, graphics, examples and ERP behaviours are original design choices for this product.

This revision updates design assets and specification only. It does not claim that the new theme has been implemented in Flutter, verified on real devices, or accepted by business users. No fresh posting or source audit is implied by a visual revision.
