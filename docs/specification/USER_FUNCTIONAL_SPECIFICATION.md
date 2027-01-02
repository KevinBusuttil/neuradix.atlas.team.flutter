# Neuradix Atlas — User Functional Specification and Screens

<a id="profile-workflows"></a>
**M3 · Inventory Profiles and continuity.** Assign the effective [profile](INVENTORY_PROFILES.md#profiles) in W01. In W02 start from a preset or define storage, traceability, availability, allocation and valuation. W03 compares owned and usable stock. W10 traces the package and item. [A04](#scr-a04) previews a neutral package, quarantines discrepancies and resumes a verified checkpoint. These are native workflows. Apply [independent design and evidence controls](INDEPENDENT_ENGINEERING.md) to each screen, import, approval, report and extension. Use the same candidate in the [Team decisions](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#independent-evidence).

**Edition 1.20 · 2 January 2027 · Team first · Native Flutter**

This specification defines the behaviour users should receive, the screens through which they use it, and the evidence required to accept it. It is aligned with the published functional/technical specification v1.22, the agreed stock transaction model and the Team delivery plan. It is a target specification, not a claim that every described feature is already implemented.

It contains **90 screen families including 80 Team and 10 later Solo**, with 67 core Team screens including O10, seven priority distribution/commercial screens and six mandatory factory screens. A screen family includes its list, detail, related tabs and dialogs; it is not a promise of 90 unrelated application routes. Each has a proposed visual design and a functional contract. The designs use synthetic examples and are not screenshots of the current application. Edition 1.20 retains a modern, original Atlas interface as the required product direction, with original Atlas branding, clear typography, rounded surfaces, quick actions and light/dark themes. The detailed screen rules below govern interactions that a fixed-size wireframe cannot show.

**[Customer support, field service and maintenance](#service-workflows) are mandatory in Team M3.** Start in [S02](#scr-s02) for cases or [O10](#scr-o10) for dispatch, repair and maintenance. Require the complete workflow on the paired candidate and prove desk operation when dispatch is disabled. See [F22](CORE_SERVICE.md) and [evidence](service/README.md).

**[CRM completeness](#crm-workflows) is mandatory for M3.** Follow an enquiry to a confirmed sale and customer follow-up in native Flutter. The [CRM decisions](CORE_CRM.md#gates) cover the same candidate as the other required modules.

**[HR and payroll](#hr-workflows) are mandatory in Team M3.** Use H01–H08 for the complete employment journey and native Malta payroll, with EU mobility, privacy and provider controls. The product must work with payroll enabled or inactive. [Approval is pending](CORE_HR_AND_PAYROLL.md#gates).

**[REST and MCP](#integration-workflows) are mandatory in Team M3.** Use the existing native administration screens to configure both interfaces. Keep business access restricted to the approved company, book, role and purpose.

**[Manufacturing and planning completeness](#production-workflows) is mandatory in M3.** Qualify the six factory screens together with sales, procurement, warehouse, finance, quality, administration and recovery. Their proposed wireframes remain illustrations. The behaviour and acceptance rules below govern delivery.

**[Sales and purchasing completeness](CORE_SALES_AND_PURCHASING.md) is mandatory for M3.** Apply the [user workflows](#trading-workflows), [worked transaction](WORKED_ACCEPTANCE_CASES.md#trading-run) and [acceptance register](trading/README.md) to the same native Flutter and backend candidate as finance, warehouse, Atlas Studio and extensions. Core behaviour applies to every company. A profile may enable additional variants.

**[Atlas Studio](ATLAS_STUDIO.md) is mandatory for M3.** Deliver the native Flutter designer and the underlying Rust and Flutter framework on the same candidate. [Design references](ATLAS_STUDIO.md#design) include the offline walkthrough and both mockups. [Acceptance](ATLAS_STUDIO.md#decision) remains pending.

**Stock and warehouse completeness is mandatory for M3.** A warehouse user must be able to account for every unit from receipt to final disposition, while an authorised Finance user can explain its value. Run [the operating journeys](#stock-workflows) and [SW01–SW52 by stage](stock/README.md) with the existing finance and extension checks. Approval is pending.

**The [Rust and Flutter application framework](EXTENSION_FRAMEWORK.md) is mandatory for M3.** A business can extend standard forms and operate its own records, approvals and native screens. Only the applications approved for the active tenant, book and user are available. [Acceptance](#extension-workflows) remains pending.

**Financial completeness is mandatory for M3.** A finance user must be able to issue the member and group books, explain differences and reproduce the signed results after later activity. Use the [finance workspace](#finance-workflows), [binding criteria](CORE_FINANCE.md#gates) and [worked month](WORKED_ACCEPTANCE_CASES.md#finance-month). The original 82 families keep their IDs. H01–H08 extend the Team catalogue.

## 1. Product scope and decisions

Atlas is a business ERP with two complete Flutter applications. Each application incorporates the former Core and Hub responsibilities. Team and Solo share financial/domain contracts and compatible history, while their navigation and daily work differ. They are separate repositories and fixed editions; losing a Team connection never changes Team into Solo.

| Scope | User expectation | Delivery rule |
| --- | --- | --- |
| Common Team core | Setup, permissions, CRM, sales, purchasing, receipts/deliveries/returns, money, stock, costing, GL, reports, imports and operations | Implement and qualify inside M3; stabilise and pilot in M4 |
| Core finance | Enter, preview, approve, post, settle, clear, reconcile, close, reopen and reproduce financial records | M3 requires working financial controls on the pinned candidate. M4 independently verifies the same controls during live operation. |
| Core multi-company operations | Company groups, switching, concurrent workspaces, shared masters, company controls, paired trade and consolidated reporting | Required in M3 and the M4 three-company pilot. Preserve the single-company workflow. |
| Priority commercial workflows | Insight Transport Process and Routes, driver collections, returnables, Customer Rebates and bounded stock conversion | Exercise the distribution profile in M3/M4. Retain direct sales and common financial commands. |
| Standard factory | O03–O08 manufacturing, production planning, subcontracting and quality | Required product proof in M3. Enable by company and site. W09 and warehouse holds remain available independently. |
| Standard fixed assets | Purchase and construction through component books, custody, verification, measurement, retirement and close | Required in M3. Enable by company and retain authorised historical enquiry. |
| Standard projects and costing | Project planning, budgets, cost, commitments, time and materials, fixed fees, internal work, capital projects, billing, recognition and close | Required in M3. Enable by company and keep direct asset construction independent. |
| Standard POS and retail | O11 checkout and O12 shift management through REP26, settlement and month-end | Required for M3. Assign stores, users, devices and methods per active company. |
| Standard HR and payroll | People, time, leave, pay, claims, payments, filings, protected reporting and employee self-service | Complete M3 qualification. Activate by employer, year and authorised case. |
| Required M3 service | Support desk, equipment, agreements, field and depot jobs, maintenance, inspection and release | Deliver standard F22 in full. Retain the desk when a company disables field work. |
| Selected common modules | Wider budgeting and specialist service options beyond F22 | Declare activation and evidence for each selected option. |
| Solo | Guided business-owner workflows, local/offline use and accountant handover | Preserve requirements and shared regressions; dedicated interface delivery follows Team |
| Deferred | Additional country packs, national certification and submissions outside F27, specialist regional branches and advanced process and lean accounting, complex project concessions and specialist certification | No enabled action may imply these are supported |

The ERPNext reference inventory contains 475 objects, comprising 281 non-child DocTypes and 194 reports pinned to v16.64.2. Blanket Order and six consolidated reports are included in common scope. There are 340 common rows, 116 optional common-module rows, nine deferred country rows, seven optional adapter rows and three ancillary rows. The [20 primary mappings](WORKED_ACCEPTANCE_CASES.md#q01) include Company, six consolidated reports and five transport references. Retention defines business outcomes. Runtime acceptance remains pending.

Each posting explains its event, profile revision, winning rule, account, dimensions, signs, currencies, tax, allocations and reversal. Present the imported result separately from native calculations. Users can inspect the original reference without requiring the source application. Keep private mappings and live handover evidence with the deployment owner.

**Precedence:** the agreed stock contract and published financial/technical rules govern financial meaning; this document specifies user behaviour and screen expectations. The candidate profile selects optional capabilities, and the Team delivery plan governs order and release gates. A design inconsistency must be resolved explicitly; a wireframe must never silently change ledger ownership. All new screen contracts start as proposed and awaiting implementation acceptance.

## 2. People, workspaces and permissions

| Person | Starting workspace | Normal actions | Separate authority |
| --- | --- | --- | --- |
| Sales operator | Sales tasks and customers | Quotes, orders, fulfilment status, invoices within policy | Credit overrides, exceptional discounts and financial adjustment approval |
| Sales representative and supervisor | Sales → My follow-up, team queue and opportunities | Capture, qualify, transfer, schedule, review options, prepare offers, follow up cases and explain the forecast | Separate credit and price exceptions. Preserve the actual salesperson and historical owner. |
| Campaign operator and privacy steward | Sales → Audiences, contact rights and message history | Review eligibility, objections, held work, subject requests and retention | An audience list grants no authority to send. Separate rights review and irreversible action. |
| Customer service operator | Sales → Customer history and cases | Record issue, callback, remedy request, escalation and closure | Finance or Operations owns credits, money, goods and service execution. |
| Dispatcher and service supervisor | Service → Dispatch and approvals | Reserve crews, equipment, travel and parts against approved work | Reassess conflicts and excess work before confirmation |
| Technician | Service → My visits | Review assigned scope, record work, readings, proof and exceptions online or offline | Current rights and server approval govern replay and closure |
| Planner and independent inspector | Service → Maintenance and release | Forecast, stop, inspect and return equipment to use | Keep unrelated holds and expired tools blocked |
| Purchasing operator | Requests, orders and supplier exceptions | RFQs, purchase orders, receipt/bill matching | Supplier bank changes and payment approval |
| Warehouse operator | Work to receive, pick, deliver or count | Scan, record actual goods, assign tracking and report differences | Cost visibility, stock write-off approval and finance posting policy |
| Transport planner and dispatcher | Delivery → Load Planning Hub | Plan runs, allocate sales lines, resolve readiness and confirm checked departure | Posting requires document rights. Warehouse shortages and financial exceptions need separate approval. |
| Picker, checker and loader | Picking Hub or handheld tasks → Verify Loading | Claim, scan, record actuals, identify the correct truck | A supervisor approves shortages. |
| Returns receiver and cashier | Delivery → Route Reconciliation Hub | Verify goods and empties or register documents and count handovers according to role | Separate approval of exceptions, finance adjustments and route closure |
| Driver | Assigned route and stops | Delivery evidence, return quantities and collected tender evidence | Global customer accounts, unrelated routes and unrestricted credits |
| Manager/approver | Approvals and operational exceptions | Authorise within limits and review team work | Cannot approve own work where segregation requires another person |
| Employee | My employment · H08 | Own requests, time, statements and corrections | Verified employment and version on every read. A request never changes pay directly. |
| HR and supervisor | People and time · H01–03 | Hire, amend, train, roster, approve and end assignments within role | Limit supervisors to assigned workers and availability. Protect terms, cases and health data separately. |
| Payroll preparer and approver | Pay runs · H02, H04, H06 | Freeze, compare, resolve holds, approve a revision, post and correct | No self-approval, substituted totals or offline commitment. |
| Treasury and filing officer | Payments and close · H05, H07 | Verify obligations, authorise batches, track receipts and reconcile | Separate payment release from preparation and filing. Restrict payee detail to the permitted purpose. |
| Commercial manager | Customer Rebates → Agreements | Create and validate terms, simulate, inspect groups and prepare revisions | Claim authorisation and settlement require separate permissions |
| Rebate Finance and approver | Customer Rebates → Claims and period review → Settlement runs | Investigate holds, authorise a difference, accrue and reconcile claims | Preserve independent approval and exact source evidence |
| Finance/cost accountant | Period tasks and reconciliation | Bills, receipts, settlements, bank matching, journals, cost review and reports | Activation, close and write-off approvals according to limits |
| Group administrator and master data steward | Company setup and shared records | Maintain group membership, shared identities and controlled overrides | No automatic company posting or unrestricted reporting grant |
| Group accountant | Group close and reconciliation | Map, translate, reconcile and prepare eliminations | Issue a signed consolidated version only after independent approval |
| CFO/reviewer | Financial reports and drill-down | Review position, profit, working capital and reconciliation | Viewing does not grant posting or configuration rights |
| Production/service operator | Assigned jobs | Time, materials, output, inspections and service evidence | Rates, margins, unrestricted material substitution and costing policy |
| Administrator | Users, configuration and operations | Access, metadata, integrations, backup and module configuration | Administrator access does not automatically grant finance posting |
| Solo owner | Simple home | Sell, record costs, receive/pay money, check stock and prepare accountant pack | Ordinary tasks require no account codes, debit/credit or posting-type decisions |

Permissions apply at business, record, field and action level. A hidden margin must also be absent from totals, exports, search snippets, attachments and notifications. Approval limits and membership are rechecked when work is committed. A change to a reviewed amount, source or policy invalidates approval where relevant. Revoked access must stop subsequent protected actions, including from an already open screen. Accountant/CFO access is granted deliberately, not inferred from job title.

Team navigation uses **Home, Sales, Purchases, Money, Stock, Delivery, Finance, Reports and Settings**; optional modules appear only when enabled and permitted. Global search respects the active business. Documents open with Overview, Lines, Progress, Related records and History; Stock, Cost and Accounting tabs appear only when applicable and authorised. A breadcrumb and return context preserve the user's list/filter position.

Solo navigation uses **Home, Sales, Costs, Money, Products and More**. The first screen offers Make a sale, Record a cost, Money received, Pay a bill and Send to accountant. Optional stock tasks appear only for a stock-using business. Finance terminology belongs in the separate accountant review pack. The owner sees explanations such as “Customers owe you” and “Bills to pay”; sales, money received and money available are never labelled as if they were the same measure.

### 2.1 Access decisions

Separate financial grants from administration. Make lock, reopen, submit, cancel, approve and export distinct. Disable unavailable actions with an explanation and enforce the decision on the server. An approval displays company, amount, currency, payee, bank details as permitted, delegation, expiry and revision. Material changes require renewed approval. Apply the same restrictions to related records, exported totals, previews, attachment downloads, device caches and direct links. Exercise [Q10](WORKED_ACCEPTANCE_CASES.md#q10) for both permitted and refused actions.

## 3. Shared screen and accessibility contract

Every screen supplies a meaningful loading, empty, ready, validation-error, access-denied and recoverable-failure state. Empty businesses offer the next useful setup/task action; a filtered empty result offers Clear filters. Network loss and stale cached figures show the last confirmed state and refresh time. A spinner cannot conceal an unknown posting outcome.

Desktop and landscape tablet screens support keyboard navigation, visible focus, meaningful labels, quick search and optional barcode input. Compact/mobile screens prioritise one task and move secondary detail into labelled sections. Primary touch controls target at least 44 by 44 logical pixels. Status uses text and icons as well as colour. Text scaling must not hide amounts, actions or error messages. Tables provide accessible row/column labels, horizontal scrolling or a focused row-detail view; printed output never relies on hidden columns. These are acceptance targets, not a claim of accessibility certification.

All lists support permitted search, deterministic sorting, filters, pagination, a visible result scope and saved views where useful. Totals state whether they describe the full filtered result or only selected rows. Exports use the same permission and filter scope. Bulk actions first show affected records and then individual results; completed rows are not repeated on retry. Destructive or financial commands are named specifically, such as Post payment or Reverse credit, and show their effects before confirmation.

Forms preserve safe drafts. Required fields show a marker and an explanation; errors appear next to the relevant field and in a focusable summary. Defaults explain their source when consequential. Entered quantities, prices and currencies retain configured precision; finance calculations use exact decimal/rounding policy, not a screen-specific approximation. Dates display unambiguously, with document, goods, accounting, due and recorded times distinguished. Timezone and date basis are explicit in reports. Changing a displayed format does not change a posted fact.

Attachments retain document, visibility and revision references. Print, download and send are separate explicit actions. Sending shows recipients and files; importing history does not send documents or collections automatically. Print output identifies document status and version, and any copy marking follows policy. A failed print or email leaves the saved transaction intact and permits output retry without reposting it.

The screen field notation is: `*` required for the applicable operation; `[conditional]` required when its condition applies; `[read-only]` derived or historical; `[lookup]` an authorised existing record. Unmarked settings inherit valid defaults and become mandatory only when the chosen workflow requires them. Full contractual field lists are in the screen descriptions; wireframes deliberately show the most important subset.

### 3.1 Required visual and interaction direction

Atlas must use an **original, polished and accessible Atlas interface**. Apply a coherent design system across Team and Solo: neutral canvases, rounded cards, bold page headings and financial figures, restrained Atlas blue, clear status badges, compact navigation and prominent everyday actions. The detailed [visual and interaction design](VISUAL_DESIGN_SYSTEM.md) and [design tokens](screens/DESIGN_TOKENS.json) define the target. Keep the original 82 previews. H01–H08 use colour-scheme-aware designs. Test all 90 families in both themes for their respective editions.

Team combines an approachable operational workspace with readable finance tables and source drill-downs. Its illustrated manager home shows cash, outstanding work and recent activity; operational roles still prioritise their tasks and cannot see restricted finance totals. Solo uses the same visual quality with fewer choices and business language. Its normal sale, cost, payment, correction and accountant-pack flows do not ask the owner to choose finance codes.

Use bundled DM Sans typography, a consistent spacing scale, labelled outline icons, 20–26 px cards, rounded primary actions and at least 44 px touch targets. Values remain exact and distinguish cash, sales, customer debt, supplier bills and profit. Before/change/after cost review and separate return/credit/refund cards remain explicit. Colour and animation never replace status text, source evidence or posting confirmation.

Responsive Flutter implementation must reflow content for tablets and handheld tasks, preserve keyboard access and text scaling, and respect reduced motion. Ordinary text contrast targets 4.5:1 in both themes. The SVGs are fixed-size design references; a scaled preview is not device acceptance. These UI checks belong inside the existing M3/M4 evidence record and add no milestone or automatic CI.

<a id="team-desktop"></a>

### 3.2 Working at a desktop

Use [DT01–DT14](DESKTOP_WORKFLOWS.md) across the applicable Team screens. [View five proposed layouts](screens/desktop/README.md). These views extend the existing screen families. They use synthetic values and carry no acceptance status.

| When I want to… | What I can do in Atlas Team |
| --- | --- |
| Check stock while quoting | Open the [sales and inventory split view](screens/desktop/README.md#split). Keep typing on the left while the right pane follows the selected line. Pin an item, check customer credit or incoming orders and compare warehouse, bin and lot availability with the requested quantity. The example shows a 16-piece shortage at Central even though other sites have stock. |
| Manage a busy workspace | Split, tile, resize, maximise or detach open tabs. Use Manage tabs to find a document. Review unsaved work before Close all. Switch back to a single grid on a smaller screen without losing position. |
| Work through a network outage | See when availability was last confirmed. Save an allowed local draft and distinguish it from queued work and a submitted order. Recheck availability and credit on reconnect before submitting. |
| Enter a long order | Switch to Compact, collapse navigation and the record list, resize panes and keep the line grid visible even on a scaled laptop. Tab through editable fields, open a lookup, correct an error and save without reaching for the mouse. A separate review and explicit confirmation are still required to post. |
| Work with Excel | Select a range, copy permitted cells and preview a paste into a draft. Inspect row errors and the proposed changes before applying the entire valid range. Undo without affecting posted history. |
| Find and compare movements | Search all authorised rows, filter multiple accounts and dates, resize and freeze columns, group with subtotals, and compare the selected range with the filtered total. Save my view and restore the default whenever needed. |
| Follow an invoice | Keep the customer and order open in tabs. Open This document, then Related documents. Detach the inquiry to the other monitor. Return to the same source line, filter, scroll position and keyboard focus. A second window cannot submit the same operation twice. |
| Review or share information | Select permitted text, including references and errors. Right-click, use Shift+F10 or open the visible actions menu. Preview or print the authorised result, including columns outside the viewport. A restricted field remains restricted everywhere. |
| Recover my place | Reattach a window, unplug a display or return after an interruption. Find unsaved work and pending actions safely. Another company or user must never inherit my data. |

Use the same business rules on desktop, tablet and phone. A compact desktop window should provide a way to maximise the grid before offering a card layout. Touch-first and handheld workflows keep large targets, focused tasks and explicit status. The dashboard retains the original Atlas visual direction.

<a id="transport-workspace"></a>

### 3.3 Transport operations in Atlas Team

Use the [Insight Transport Process and Routes](TRANSPORT_PROCESS_AND_ROUTES.md). **One Transport Route represents one run.** A Transport Plan groups the day's runs by operating scope. Use a second route for a second trip by the same vehicle. Direct sales, internal warehouse tasks and deliveries outside the route process remain available. No separate additional warehouse load or work screen is required.

| Where I work | What I can do |
| --- | --- |
| [Load Planning Hub](#scr-d01) | Filter unallocated sales lines beside the selected run. Enter cases and loose units, split quantities across runs, group stops by address, attach pickups and see the next action, responsible role and all blockers. Compare a proposed plan before applying or continue manually. |
| [Picking Hub](#scr-w04) and [Verify Loading](#scr-w05) | Release remaining work, scan actual stock, get approval for a shortage and verify the vehicle. Generate authorised documents, print the current manifest and confirm departure separately. |
| [Driver route and stop](#scr-d02) | Record quantities, signature, photo, returnables and split tenders with an offline queue. Declare the vehicle back. A finished last stop leaves reconciliation open. |
| [Route Reconciliation Hub](#scr-d03) | Follow the same run through returned documents, warehouse counts, [empties](#scr-d04), cash and cheque handover, posting and sync. Inspect each difference and its owner. A supervisor closes the returned route once all controls pass. Late evidence goes to review. |

Keep both hubs reachable from Delivery with the selected company, date, run and tab restored after drill-through. Support the [desktop split view](DESKTOP_WORKFLOWS.md#dt09), adjustable columns and keyboard scanning. Use a focused handheld screen for picking and driving. Use role-specific actions. A locked cashier, credit or cost field must stay protected in linked panes, lists, print and offline copies.

<a id="commercial-workspace"></a>

### 3.4 Customer Rebates and billing in Atlas Team

Open **Customer Rebates** from Commercial or Finance. Both entry points show the same records with actions appropriate to your role. Keep [selling prices](#scr-s05) and earned rebates separate. Use the existing [Flutter desktop](DESKTOP_WORKFLOWS.md#dt09) grids, linked panes, keyboard commands and role restrictions.

| Workspace | What the operator can do |
| --- | --- |
| [Agreements](#scr-r01) | Choose a contract, save and validate a Customer Rebate Agreement. See who earns on which sale, review exclusions, simulate, copy and revise. Inspect earlier Trade Incentive Agreements and their effective owner without creating a duplicate. |
| [Claims and period review](#scr-r02) | Open an invoice beside the claim. See why a row was held or earned zero. Compare the entire period before and after a missed customer, item or rate band. Submit evidence and obtain approval for the difference. |
| [Settlement runs](#scr-r03) | Preview approval and accrual, match a qualifying existing credit, inspect VAT and beneficiary, then confirm the remaining customer or payable amounts. Resume interrupted groups and review any carry, forfeiture or cancellation. |
| [Customer billing](#scr-s07) | Select Free Text Invoice or Free Text Credit Note. Enter descriptions, income accounts, tax and dimensions directly. Inspect the PDF and voucher. Use [matching](#scr-m02) to settle or undo an allocation. |
| [Reports](#scr-f08) | Drill from REP20 and contribution to source rows, statements, credits, payables, receipts and holds. Reconcile monthly balances and follow up on differences. |

See the [commercial workflow rules](INSIGHT_BUSINESS_WORKFLOWS.md#decision) for included and selected capabilities. A second TIA editor, specialist grants and loan principal processing require an explicit product decision. Optional screens and imported references must identify their status.

<a id="company-workspace"></a>

### 3.5 Working across companies in Atlas Team

Use [multi-company operations](MULTI_COMPANY.md) from the existing Flutter workspaces. The same application supports a single business and a group of any configured size. Each tab, panel, window and posting confirmation identifies its own company. The [desktop rules](DESKTOP_WORKFLOWS.md#dt06) also apply to simultaneous work in different companies.

| I want to | How I work |
| --- | --- |
| Change company or keep two open | [Choose company](#scr-c01) once signed in. Switch from the header or keyboard. Open another authorised company and book beside the first. Verify the short code, name and colour. Work left open stays with its original company and resumes there. |
| Organise companies | In [setup](#scr-a04) create a group, set dates, choose company codes and colours and map the chart. Assign different [permissions](#scr-a01) for each person and company. |
| Maintain shared records | Share approved [products and barcodes](#scr-w01), [customers](#scr-s01), [suppliers](#scr-p01) and [account templates](#scr-f02). Review field origins and company exceptions. Each company's taxes, bank details, inventory, ledger and number series remain independent. |
| Check another company's stock | [Compare permitted quantities](#scr-w03) by owner, unit and warehouse. Reserve locally or initiate linked trade. Review local and group [credit decisions](#scr-s06), [prices](#scr-s05) and [Customer Rebates](#scr-r01) with appropriate rights. |
| Sell to or buy from a group member | Open a [sales order](#scr-s04) or [purchase order](#scr-p03). Follow the paired documents, delivered and received quantities, invoices, credits and open balances. A blocked counterpart shows the reason and next permitted action. |
| Close and report | From [Finance](#scr-f01) reconcile each book and internal difference. Compare [group statements](#scr-f08) before and after translated values and approved eliminations. Follow an amount to its company voucher if permitted. |

<a id="studio-workflows"></a>

### Atlas Studio in Administration

Open **Administration → Atlas Studio** or **Customise this form** from an authorised record. Keep a single [SCR-A02](#scr-a02) workspace. The [complete workflow](ATLAS_STUDIO.md#workspace) includes design, code navigation, access, testing and releases. Keep the active application, version, environment, organisation and book visible. Preserve a clear route back to unsaved work.

| Person | Required outcome |
| --- | --- |
| Configurator | Find an object in its owning application. Add a linked DocType and child rows or extend a form. Reorder fields using drag-and-drop or keyboard, change properties, undo, save, reopen and compare the draft. Resolve conflicts explicitly. |
| Developer | Inspect the binding to Rust or Flutter, find references, create a local handler, open the exact source in VS Code, run local checks and inspect scoped results. Preview permitted synthetic roles, phone and desktop and compare against vanilla. |
| Administrator or support user | Review the change, impact, permissions and required release type. Distinguish metadata publication, a signed Rust package and a signed Flutter build. Activate or recover only with the appropriate grants. |
| Operator or approver | Receive a normal invoice with the credit action or a stock movement with the inspection action. No Studio controls or role switching appear solely because an application is active. Preserve the draft on rejection. |

Use [the designer and operator examples](ATLAS_STUDIO.md#design) with the [existing extension journeys](#extension-workflows). An earlier wireframe remains available for context. Follow the written contract where a prototype interaction is simulated.

<a id="extension-workflows"></a>

### Application workflows in Team

Use the existing design, workspace and record screens. The following journeys are required in M3. They do not add a screen family or change the standard workflow for an installation with no applications.

| Role and entry | Action | Expected result and recovery |
| --- | --- | --- |
| Application administrator · [A02](#scr-a02) | Inspect publisher, signature, versions, permissions and dependencies. Select tenant and companies, preview migration and confirm activation. | Show affected books and users, conflicts, progress, active version and audit. Refuse an incompatible package before any change. Show the prior working revision and next safe action. |
| Configurator · A02 and A03 | Add a linked DocType and child rows, extend a standard form, set required fields, layout, workflow and roles, preview and publish. | The second authorised device receives the version without rebuilding. Lists, import, reports and printed output respect the same rights. Renames retain existing values. |
| Operator and approver · C03–C06 | Enter an invoice requiring review. Open its native panel, submit reasons, have a permitted reviewer decide and retry. | Display the exact field and reason on refusal. Preserve the draft. Recheck approval after a material change. Show one issued result and its source transactions on success. |
| Warehouse user · native application page | Open a lot inspection from an authorised stock action. Inspect the selected lot and return to the movement. | A missing or mismatched approval blocks the issue. A valid approval permits one ordinary movement. Preserve keyboard focus and the selected book. |
| Mobile or desktop operator | Switch book, lose access or reconnect with an old draft. | Remove foreign pages, search results and actions. Explain required refresh, review or client upgrade. Preserve unsent work only under its original scope. No offline workaround can grant official posting rights. |
| Support administrator · A02 | Preview upgrade or disable, review dependencies and unresolved work, restore or re-enable when safe. | Explain blocked actions. Retain issued documents, linked history and permitted export. Show redacted diagnostics and version history. An unrelated book remains available. |

Developers can register a custom native page or controller in a separate Flutter package. A compiled component requires an approved build. A configurator can arrange and enable compatible components without editing application code. The Rust host enforces the same rules even if a screen is bypassed.

## 4. Common records, dates and calculations

| Record area | Required functional information | Behaviour |
| --- | --- | --- |
| Identity | Business, type, stable document/line identity, human number, revision and source reference | Repeated items retain separate line identities; numbers and IDs survive retry, history import and restore |
| Dates | Document date, actual goods date, accounting/effective date, due date, recorded timestamp and applicable service period | Different meanings remain separate; backdating checks period and costing policy |
| Party | Customer/supplier, address/contact snapshot, currency, terms, tax treatment and business dimensions | Posted snapshots remain reproducible after master changes |
| Line | Item/service, signed quantity, transaction/stock UOM and conversion, warehouse/owner/tracking, unit price, discount, tax and charges | Service lines create no fictitious stock; no netting of gross mixed-order operations |
| Value | Net, discount, tax, charges, gross, currency rate and accounting/reporting amounts | Rounding differences are explicit under the declared policy; never hidden plug values |
| Progress | Ordered, reserved, picked, delivered/received, billed/credited, paid/refunded and allocated, plus cost stage | Separate quantities/amounts at each stage; no single completion flag erases unfinished work |
| Policy and authority | Posting-profile version, resolved accounts/dimensions, approval/reason, permission and input revision | Historical resolution remains inspectable; stale previews must be refreshed |
| Evidence | Source allocations, related documents, attachments, operation status and append-only audit | Detail traces through consolidated postings; missing imported provenance is disclosed |

An ordinary line calculates quantity times unit price less declared discounts, plus allocated charges and tax under the effective policy. Inclusive tax is extracted according to its template. Discount stacking, tax base, exchange-rate date, rounding unit and allocation basis are configured and explained. The document total is the sum of the defined rounded components; the interface must reproduce the authoritative calculation. An owner may accept a valid default without learning the accounting mechanics.

Remaining-to-deliver, remaining-to-bill and remaining-to-return are separate source allocations. A return limit is not a credit limit, and neither is a refund/settlement limit. Open customer/supplier balances at a historical date use transactions and settlement/reversal events effective at that date, not today's residual balance. Foreign amounts cannot be summed as one currency without a disclosed translation basis.

## 5. Document lifecycle and recovery

The business lifecycle is Draft → Reviewed/approved where required → Confirmed/posted → Linked correction or reversal. Rejected work returns to a retained draft. Cancellation may close an unperformed remainder; it must not delete completed facts. Posted quantities, amounts and accounts are immutable. Corrections add dated, authorised events linked to the original and show downstream consequences before commitment.

Goods, billing, money and costing each have their own progress. An invoice can be fully billed but unpaid; goods may be partly delivered; a return may be received while its credit or refund is still pending. Payment received may remain unallocated. A cost close may change stock and COGS without changing quantities, invoices or customer balances. Status chips and work queues must show these differences.

| User action | Before commitment | Confirmed result | Failure/retry behaviour |
| --- | --- | --- | --- |
| Save draft | Validate editable structure and revision | Draft revision saved | Retain entered data; resolve a conflicting revision explicitly |
| Approve | Show exact revision, limits and effect | Approval tied to that revision | No approval inferred from timeout or acknowledgement |
| Post source document | Validate authority, dates, sources, balances, profile and any preview | One authoritative result with stock, GL and subledger effects together where atomicity is required | Unknown outcome queries the original operation; retry reuses it |
| Allocate payment/credit | Show eligible source balances and chosen amount | Dated allocation history | Concurrent distinct requests still cannot over-allocate |
| Reverse/correct | Show original effects, dependencies and allowed dates | New linked reversal/correction | Original remains visible; blocked dependencies are explained |
| Run close/import/load | Show scope, checkpoints and expected child operations | Progress with committed units and reconciled totals | Resume only incomplete units; never label a partial run complete |

Team's server is the posting authority. Offline general Team work may retain allowed drafts and permitted cached views, but cannot claim server-confirmed financial results. Driver offline capture stores evidence pending synchronisation. POS offline activity follows its separately qualified bounded contract, including device limits, durable operation identities, stock/tender restrictions and reconciliation. It is not a general Team fallback. Solo's supported ordinary workflows and exports work locally offline under the same business invariants.

Atomic cost batches become visible as a whole; their individual rows may be expanded for explanation. A large run may contain several committed atomic batches with a recoverable run status, but never a half-posted batch. A stale input/profile/period invalidates a preview. Missing accounts, unsupported events and invalid arithmetic stop the command before financial effects; the UI names the blocker and the responsible next action.

### 5.1 View transactions

Open a posted delivery, receipt, invoice, credit, payment, stock document or journal. **View transactions** opens **This document** first. Choose a line or all lines and one permitted view. **Related documents** keeps upstream and downstream effects separate. The user can open the exact source and return without losing filters.

| View | What the user can verify |
| --- | --- |
| Accounting | Posting date, book, voucher, dimensions, purpose, original side, signed amounts, currencies, correction and allocated share of a grouped line |
| Goods and costs | Gross movement, storage location, source line, batch, original cost, adjustment, before and after, and permitted close or reversal links |
| Customer or supplier | Original, credited, allocated, outstanding and unapplied amounts at the selected date, including dated undo |
| Tax and related activity | Tax basis and amount, linked dispatch, invoice, payment, adjustment and reversal with their individual states |

Explain expected absence in plain language, for example “This payment did not move any goods”. Keep policy with no journal, pending confirmation, restricted access, missing history and stale offline information distinct. Never show an unknown balance as zero. A denied user receives no sensitive totals. A pending action offers **Check status** before any retry. See [Q02](WORKED_ACCEPTANCE_CASES.md#q02) and the [six-delivered, four-billed example](WORKED_ACCEPTANCE_CASES.md#q03).

## 6. End-to-end user journeys

Screen references use `SCR-` to distinguish them from requirements: **SCR-F01 is a screen; REQ-F01 is business setup**. J01–J19 and A01–A43 retain the IDs in the published technical specification. Each journey inherits permissions, dates, partial progress, correction and retry rules above.

| Journey and prerequisites | Screen route and normal work | Partial/error path and acceptance |
| --- | --- | --- |
| J01 Direct sale: active customer/items, price/tax/stock profile | S01 → S07 → M01/M02 → C06. Review sale, whether goods go now, and optional payment; issue/print explicitly | Delayed goods and unpaid amounts remain tasks; services produce no stock; retry creates one sale. A04/A34 |
| J02 Enquiry and order to cash | S02/S01 → S03/S04 → W03/W04 → W05 → S06/S07 → M01/M02 → S08/S02. Qualify, agree, release, reserve, deliver, bill, collect and follow up. Allow approved direct orders. | Retain activity and exact accepted line identity. Reconcile partial deliveries and remaining promises. No duplicate billing or assumed returns. A04–07, A34–35 and [CR01–57](crm/CRM_ACCEPTANCE.csv). |
| J03 Buy to pay: approved supplier/order and receipt policy | P02/P03 → P04 → P05 → M04/M01/M02. Receive actual accepted/rejected goods, match billed portions and pay | Quantity/price exceptions require resolution; bill-first and receipt-first follow the selected profile; accrual clears only matched portions. A05/A06/A11 |
| J04 Customer exchange: original return eligibility or authorised unreferenced policy | S04 → W05/W06 → S07 → M02/M01. Keep new sale and return lines, receive/ship actual goods, issue financial documents and settle/refund | Goods-first, credit-first and combined paths use separate limits; zero-net exchange still performs gross work. A07–A10 |
| J05 Supplier return: eligible goods/source and authorised disposition | P06/W07 → P06 → M02/M01. Dispatch return, receive credit and allocate or recover money | Carrying-value/credit differences and fees remain explicit; missing credit stays in the queue. A08–A10 |
| J06 Stock count: defined locations, ownership and count cutoff | W08 → W11/F04. Count, review differences and intervening movements, approve and post | Unaffected layers keep their value; a stale count requires reconciliation, not overwrite. A17 |
| J07 Cost review: recorded eligible cost, open policy date and cost permissions | P05/P06 → W12/W13 → W11/F04/F08. Select unallocated sources, preview before/delta/after, approve and post | Fully consumed goods can send cost to COGS; source reuse is prevented across runs; reversal respects dependencies. A12–A18 |
| J08 Manufacture with an approved method and eligible resources | O03/O04 → O05/O06 ↔ O07/O08 → W11/W13 → F08. Plan, schedule, firm, reserve, consume, inspect, complete partially, sell and settle | Prove two cutoffs, subcontracting, protected input, correction, receipt recovery and lot recall. A21–23 and MP01–57 |
| J09 Period review: finance permissions and declared report cutoffs | F01 → M03/S08/P05/W13/F05 → F04/F08 → F07. Reconcile, adjust, issue reports and lock | Stock close, fiscal lock and year-end are distinct; unresolved differences block the relevant approval. A15/A27/A29/A30/A31 [FC31](WORKED_ACCEPTANCE_CASES.md#finance-month), fiscal correction, independent member and group reconciliation are required before RC. |
| J10 Solo accountant handover: ordinary owner data recorded | L02 → L08, with L03–L07 for missing work. Choose period, resolve missing receipts, preview and save/share pack | Offline export works; disclosed exceptions remain visible; owner needs no finance vocabulary. A31/A39 |
| J11 Take on existing business: approved opening/history scope and mappings | A04 → F03/W10/M02 → F08/A07. Preview, import resumably, reconcile and approve handover | History plus opening cannot double count; pending goods, credits and money remain actionable; no automatic historical sends. A36/A43 |
| J12 Transport Process and Routes | S04/S06 → D01 → W03/W04/W05 → D02 → D03/D04 → W06/S07/M01/M02. Allocate, release, verify, dispatch, declare return and reconcile | Child failures and unresolved goods, custody or technical differences block closure. Acknowledging a handover cannot duplicate settlement. [Q13](WORKED_ACCEPTANCE_CASES.md#q13) · A26/A28/A41 |
| J13 Customer Rebates | R01 → R02 → R03 → S07 or payable → M02/M01 → F08. Validate terms, calculate claims, review, approve, accrue and settle | Preserve legacy owners, prior credits and signed adjustments. Never consume a share twice. [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · A26/A42 |
| J14 Multi-company operations | C01/A04/A01 → S04/P03 → W05/P04 → S07/P05 → M02 → F01/F08. Work across companies, trade and consolidate | Preserve local rights, reconcile partial legs and qualify [group controls](MULTI_COMPANY.md#examples) · A19/A30/A31/A35/A38/A43 |
| J15 Fixed asset lifecycle | P03/P04/P05 or W07 → O02 → F03/F04 → O02/S07 → M01/M02 → F08. Commission, charge, verify, replace and dispose | Resolve ownership and every source share once. Reconcile REP22 to each book and its postings. Preserve signed history and recovery. |
| J16 Project to close | S03 → O09/O01 → P03/P04/P05, W07 and O05 → O09/S07 → F03/F04 → M01/M02 → F08. Plan, approve, cost, invoice, settle and close | Reconcile source shares, postings and remaining claims once. Keep capital work linked to O02 and job usage to O10. Resume a partially billed job after restore. |
| J17 Store to bank | A08 → O12 → O11 → W06 and M01 → O12 → M03/M04 → F08. Issue, reconcile, close, bank and return next day | Trace payment and inventory once. Compare the receipt, drawer, Z, payout, liabilities and return against REP26 and both ledgers. |
| J18 Employment to statutory close | A08 → H01/H02 → H03 → H04 → H05/H08 → H07. Use A04 → H06 for opening, provider or full history. | Trace the approved result, employee and statutory controls, delivery, bank and correction. Revoke access without losing outstanding pay or earlier evidence. |
| J19 Request or trigger to service close | S02 or O02 → O10 → S03, H03 and W03 → W07, O08 and O04 → S07 or O09 → F08. Resolve directly or plan work, settle and follow up. | Trace the approved work to actuals, release, residual promises, charge, recovery, stock and cost. Prove an internal order without a customer. |

Fixed assets, project management and project costing are mandatory for M3. Standard POS and retail are also required in M3. Enable by company. Both subcontract directions are required in the standard factory. Access to history survives deactivation.

<a id="service-workflows"></a>

### From a request or equipment fault to closure in Flutter

**Mandatory M3 · F22 and J19.** Use [the service workspace](#scr-o10) with the [assignment and access rules](CORE_SERVICE.md#flutter). Keep the company, selected unit, current owner, clock, active hold and next action visible. Provide keyboard alternatives to drag, status text alongside colour, accessible zoom, light and dark themes and a compact assigned-visit layout. Keep network status and pending operations visible after restart.

| Operator | Work in Flutter | Required feedback |
| --- | --- | --- |
| Support agent | Log phone, inbox or portal contact. Match the customer and site. Relate duplicate reports, choose priority and assign a queue. Search reviewed knowledge, reply, escalate, resolve or reopen. | Show the original receipt, permitted conversation, waiting reason and expiry, human response, arrival, restoration and resolution targets. Copying a reply leaves it due. An ambiguous send stays held. |
| Service supervisor | Open the installed unit, previous owner and component timeline. Compare warranty, contract allowance and time-and-materials terms. Obtain an accepted estimate or variation. | Show covered, excluded and customer shares by line. Explain any missing authority. Convert once, open the same job after a retry and preserve rejected cases. |
| Dispatcher | Select an authorised job. Fit one or more visits to people, travel, tools, parts, qualifications, shifts and local dates. Reserve or move the whole booking. | Preview conflicts and alternatives. If the move fails keep the old slot, explain who must act and suppress the replacement notice. Show overnight work on both days. |
| Technician or depot operator | Acknowledge, travel, arrive, check custody and perform the checklist. Record actual time, van issues, unused returns, exchange or loan. Capture evidence and sign-off or refusal. | Distinguish forecast from actual. Show offline, pending, conflict and accepted states separately. No-access and follow-up visits keep the job open. Release only the approved report to the right recipient. |
| Maintenance planner | Open an internal fault without inventing a customer. Forecast by calendar, meter or condition, reserve shutdown, inspect and request release. | Show the previous and current reading, due reason, deferred or missed cycle, affected production, restrictions and independent clearance. An unrelated hold remains active. |
| Billing and finance | Review actuals and cost, supplier repair, payer split, cap, draft reservation, credit, claim and cash. Open stock and ledger detail and complete the operational handover. | Show unresolved amounts separately from technical completion. Prevent repeated collection through visit, job or project. Preserve original and later cost, tax, balance and margin. |

Use [the worked day](WORKED_ACCEPTANCE_CASES.md#service-run) with [46 screen families](service/SERVICE_SCREENS.csv). In A08 activate a full service company and a support-only company. In the latter, keep S02 active and suppress new disabled work across clients, imports and background jobs. Resolve outstanding work or approve controlled continuation before switch-off. Retain protected read access to history.

<a id="crm-workflows"></a>

### From first enquiry to customer follow-up in Flutter

**Mandatory M3 · F04, J02 and REP33–35.** Start in Sales with the [follow-up queue](#scr-s02) or [customer overview](#scr-s01). Use [the complete CRM requirements](CORE_CRM.md) and [the same worked evidence](WORKED_ACCEPTANCE_CASES.md#crm-run) for a sales-only user, manager, service operator and finance reviewer. Keep private details hidden across views. Each company can control which users and connectors are active.

| Work to do | What the operator must be able to do | What to see before continuing |
| --- | --- | --- |
| Take an enquiry | Capture a person, a company without a named contact or a direct request from an existing buyer. Review possible matches and ambiguous inbox replies. | Original time and source, response due time, responsible queue, current owner and reason for any hold. No automatic credit. |
| Plan the day | Filter team or personal tasks by promise, priority, unanswered, stale, overdue, due today or approaching expiry. Open a shared timeline, log a call or visit and book a resource. | After transfer the same promise and deadline appear once under the new owner. A copied reminder remains due. A booking conflict offers a valid alternative. |
| Qualify or nurture | Record an independent need, quantity, options, expected value and currency, target close, probability and next step. Move stages with keyboard or pointer. | Show one selected forecast basis, missing rates and protected notes. Require a dated reason for loss. Reopen using remaining scope and retain original response and loss history. |
| Prepare and agree | Follow [S03](#scr-s03) through approval, exact issue, expiry, partial decision and order. Reuse an approved local account or keep a prospect. Recover a lost reply. | See issued terms, allowed recipient, decision, committed amount, free accepted and undecided quantities. A booking is a confirmed order or binding award. A draft cannot count as a win. |
| Keep in touch | Review campaign audience, purpose, sender, costs and suppressed contacts. View replies and pending provider states. Record an objection. | Personalise only where permitted. Show blocked reasons, prepared and accepted handoffs, delivery, failure and unknown outcome separately. |
| Resolve and retain | Open the complete account timeline, order, delivery, credit and cash links, complaints, owner, escalation and renewal reminders. | A case can be acknowledged and resolved without O10. A remedy request links to a separate authorised return, credit, job or refund. |
| Explain results | Review the nine reports, targets and attribution through REP33–35. Choose effective and knowledge cutoffs. Open an authorised contributing row. | The original and restated views are reproducible. Hide unauthorised names, values, counts, notes and payroll details. |

**Desktop behaviour.** Provide keyboard traversal and a list equivalent to the board. Preserve focus, company and position after a drill-down. Include loading, empty, due, offline draft, stale, reconnected, conflict and denied states with a remedy. Preserve light and dark themes. No delivery, final decision, reservation or campaign release from an offline CRM draft. Capture actual native evidence for a restricted user and a manager on the paired build.

<a id="hr-workflows"></a>

### HR and payroll in native Flutter

1. **Start with the legal employer.** From [A08](#scr-a08) choose inactive, provider or native ownership. Confirm the approved scope in [Pay terms](#scr-h02). An employee at two employers sees each engagement separately. From [A04](#scr-a04) open [Adoption](#scr-h06) with a new access check.
2. **Prepare the person and period.** Use [People](#scr-h01) to approve the position, hire, onboard, record development and end employment. Compare the effective terms and declaration before accepting a change. Approve the roster, time, leave and allocations in [Time](#scr-h03). Follow held items back to their owner.
3. **Review pay.** [Pay run](#scr-h04) shows expected and missing workers, changes since last pay, each component and the reason for a hold. Select a line for its source, basis, rule, rounding and cost share. A different authorised user approves the precise version. Reconnect by original operation reference after a lost reply.
4. **Issue and settle.** Staff use [My employment](#scr-h08) for private statements, expenses, disputes or verified changes. Treasury uses [Payments](#scr-h05) to track the original instruction through uncertain status, rejection, return and replacement. [Close](#scr-h07) reconciles pay, liabilities, bank and statutory evidence separately.
5. **Correct and recover.** Show before, after and signed differences with original service dates, authorised book period and amended outputs. Never overwrite issued evidence. Return focus to the selected row after a drill. On lock, revocation or employer change, clear sensitive panes, cached detail, search and pending actions. Recheck authority before reopening.

Use keyboard navigation, readable focus, screen-reader status, large text, light and dark themes and narrow-device recovery. Only a permitted attendance draft may be queued offline. Require [HP57](hr/HR_ACCEPTANCE.csv) on two physical devices. Wireframes are synthetic layouts. Actual signed-in roles determine the available actions.

<a id="integration-workflows"></a>

### Connect an application or a read-only assistant

**F24 · SCR-A01, A02, A05, A07 · M3 required.** In A05 choose REST application or MCP client. Show the effective company and book above every result. An administrator can enable one interface without enabling the other. Keep both off until approved. Make the difference between a draft change, a business command and a read obvious before granting access.

| Person | Native workflow | Required behaviour |
| --- | --- | --- |
| Security administrator | Choose an enrolled client, purpose, service or delegated user, expiry and allowed company and book. Select data, fields and actions in A01. | Show effective access after role restrictions. Flag excessive grants. Deny unauthorised delegation. An MCP grant cannot include writes. Confirm before enabling and store secrets outside business records. |
| Studio developer | In A02 compare the active record with a proposed field, linked child or custom DocType. Preview exposure for an approved test identity. | Show the schema change and affected clients. A preview grants nothing. Require normal publication and a separate exposure decision. Verify the unrelated book stays unchanged. |
| Integration developer | Discover the permitted schema and version in A05. Try a read against synthetic data. Follow the REST sample to prepare an order and edit one line. | Show a draft, its revision, validation feedback and permitted next actions. For an uncertain reply, recover by operation identity. For a stale edit, reload and compare before retry. No silent overwrite. |
| Operator | Ask a scoped client which invoice remains open or what quantity is available. Follow a returned identifier in native enquiry. | Return the permitted record, units or currency and checkpoint. Withhold cost for a quantity-only role. Requests to pay, post, export everything or switch books have no effect. Any subsequent action needs a new, authorised native decision. |
| Support and auditor | Find a request by time, client or correlation ID in A07. Pause one channel, rotate credentials, revoke a grant and repeat a previous request. | Show actor, decision, time, operation status and safe remedy. No token, private payload or hidden field appears. A previous cursor, tool or receipt cannot restore permission. |

Test keyboard and screen-reader access, scaled text, empty results, expired grants, unsupported versions, throttling, interrupted connections and a disabled service. Offer a safe next step. Do not retry a command with new intent or fall back to local authority when offline. Use the [worked example](WORKED_ACCEPTANCE_CASES.md#rest-mcp-run) and [candidate decisions](REST_AND_MCP.md#gates).

<a id="retail-workflows"></a>

### POS and retail management · mandatory M3

Use [J17 and the store-to-bank contract](CORE_POS_AND_RETAIL.md#gates) and [the two-day example](WORKED_ACCEPTANCE_CASES.md#retail-run). Product acceptance requires both active and inactive companies. Earlier layout illustrations show placement only. Follow these controls and [RT01–60](retail/RETAIL_ACCEPTANCE.csv) for behaviour.

| Person and task | Native Flutter workflow | Decision or exception |
| --- | --- | --- |
| Administrator and supervisor | Choose company, store, business date, inventory, till, device, series, terminal and operator. Bind rates, permissions, risk and price revision. Verify float and open O12. | Refuse revoked, expired or conflicting grants. Show incomplete work before handover or retirement. An inactive company can continue ordinary trade and inspect history. |
| Cashier | In O11 scan by keyboard, touch or scanner, select unit, customer and offers, compare label and accepted price. Suspend one basket, start another cleanly and resume exactly once. | Keep identity, quote revision, discount allocation and VAT visible. Confirm changes explicitly. Protect customer data on lock and switch. |
| Cashier and customer | Compare the total, payment per method, amount presented, change, remaining due and confirmation. Issue once. Show local receipt, sync and printer status separately. | Check uncertain terminal status before retry. Recover a failed print from the issued version and label copies. Keep the next scan in focus. Never ask for a second payment to print. |
| Service desk and stock operator | Locate source receipt and units, inspect original discounts, remaining refundable tender, returns, exchange difference and stock disposition. Trace pickup, transfers and replenishment. | Block a second claim. Escalate exceptions with reason and approval. Reconcile rejected stock, deposits, coupon, points and credit separately. |
| Cashier and store manager | Track top-ups, paid-outs and sealed transfers. Count blind in O12. Resolve missing numbers, pending receipts and variances. Review X, submit, approve and obtain server-confirmed Z. | Show a separate waiting state while disconnected. Keep prior Z immutable. A corrected count or later payout must remain traceable. |
| Accountant | In REP26 compare tender, expected and actual cash, gift and credit liabilities, fees, deposits and bank settlement. Drill to the original receipt, voucher and stock cost and back. | Check business date, time zone and book across stores. Preserve open clearing at close. Resolve late, disputed and partial payments without duplicating sales. |

Use accessible keyboard navigation and visible focus, touch targets, responsive desktop panes and guarded switching. Keep device, training and offline state visible without relying on colour. Qualify actual input, display, print and payment devices for each supported configuration. Record the two-till exercise and the live outlet separately.

<a id="project-workflows"></a>

### Project management and costing

Use [Projects](#scr-o09) with [Budgets](#scr-o01) in native Flutter. A company can leave projects inactive. Team must qualify all four profiles under [J16](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-6). Show the company, project, activity, book, currency, cutoff, current baseline and pending approvals. Preserve the selected task and return location when opening an invoice, source or voucher.

| Role | Daily work | Required result |
| --- | --- | --- |
| Estimator and manager | Turn an accepted [quotation](#scr-s03) into authorised work. Version cost and price, break the job into phases and activities and compare approved changes side by side. | Keep every original award share, responsible person, risk, planned margin, scope and forecast. Prevent repeat conversion. |
| Planner | Use the dependency list or timeline. Compare float, milestones, leave, shifts, crew and machine conflicts with shop-floor reservations. | Show which work can move, the effect on finish and budget, and who approved each revision. Never silently displace confirmed work. |
| Contributor and reviewer | Capture time, materials and expenses on mobile or desktop. Return one entry, approve the rest and review amended work. | Reject overlaps and wrong tasks. Explain pending sync, a closed activity or stale approval. Hide pay rates from unauthorised users. |
| Buyer and storekeeper | Inspect funding beside a partial receipt, stock issue or return. Split approved quantities across costed activities. | Distinguish a reservation or site move from consumption. Show the remaining order, accrual, cost layer, unassigned amount and late adjustment. |
| Billing officer | Display eligible work beside a versioned proposal. Select part of a line, explain a waived rate, apply a ceiling or deposit, review tax and release an abandoned draft. | Show available, held, billed and explicitly reopened quantities with payer and expiry. A posted receipt must precede the billed flag. A lost reply reopens that receipt. |
| Controller | Compare net billing, earned revenue, actual cost, WIP, contract position, cash, retention, remaining cost and projected margin. Open [reports](#scr-f08) and follow each amount back to its source. | Reconcile before close, preserve the original report after corrections and display every blocker with an owner. Distinguish operational completion from final financial close. |

Keep a paged project list beside the activity, budget, time, billing and financial views. Support resizable panes, tabs, remembered columns, keyboard actions, focus return and an accessible list alternative to schedule bars. On mobile preserve drafts across interruptions. Reauthorise every queued action. Apply identical access to totals, search, attachments, exports, Studio fields and print. Follow the [screen contract](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) and [two-period example](WORKED_ACCEPTANCE_CASES.md#project-run).

<a id="asset-workflows"></a>

### Fixed assets from purchase to close

Open [Assets](#scr-o02) in native Flutter. Keep the company, owner, site, book, effective date, last confirmed server result and outstanding decisions visible. Retain the current module until the user can safely complete or resolve its work. The product must qualify the standard profile even when an individual company leaves it inactive.

| User | Work in the existing screens | Decision and evidence |
| --- | --- | --- |
| Buyer and receiving clerk | From [receipt](#scr-p04) or [bill](#scr-p05) allocate one line across components, construction and expense. Link serials, issue owned stock and correct a supplier credit. | Compare eligible, used and remaining amounts, currency, recoverable tax and clearing. Refuse a second claim on the same share. |
| Asset accountant | In O02 review construction costs, approve readiness, commission parts, compare books and preview a run. Reopen the job after a lost reply. | See each due interval, basis, allocation, rounding, prior charge, refusal and original receipt. Retry only unresolved work. A pending row stays visibly pending. |
| Custodian and verifier | On a phone or tablet scan a tag, inspect condition, acknowledge handover or record a blind count. Record a missing, moved, unknown or duplicate tag for review. | Show an offline observation as waiting for confirmation. Resolve competing custody or stale assignment on reconnect. Keep cost hidden without Finance rights. No count can write off an asset. |
| Operations and approver | Review downtime, service cost and a proposed replacement beside the old part. Separate repairs from capital improvements. | Confirm the retired share, new part, remaining schedule, expense, approval and impact on the factory. Preserve the old tag and history. |
| Finance and sales | Approve a change of estimate, impairment, recovery, revaluation, sale or scrap. Follow the [invoice](#scr-s07), collection and settlement. | Compare before and after by book. Show unposted intervals, reserve, tax, gross removal, accumulated balances, gain or loss and linked reversal. |
| Controller | In [reports](#scr-f08) reconcile REP22 by class and book to GL and group balances. Drill from the close exception to the affected component and exact voucher allocation. | Restore the prior filters on return. Preserve frozen results and label later corrections. Show who can resolve each blocker before close. |

On desktop keep a searchable, paged register beside the selected record, with tabs for source, parts, books, charges, custody, service, valuation and history. Support keyboard navigation, column sizing, named filters, accessible status text, resizable panes and safe tab closure. On narrow devices switch to one task at a time and preserve the return location. Recheck permissions before printing, exporting or revealing totals. Follow [the screen controls](CORE_FIXED_ASSETS.md#fa-section-19) and [the worked journey](WORKED_ACCEPTANCE_CASES.md#asset-run).

<a id="production-workflows"></a>

### Manufacturing and production planning

Use the [standard factory](CORE_MANUFACTURING_AND_PLANNING.md) in native Flutter. Keep the company, site, book, revision, effective date and acknowledgement visible. A distributor can still convert stock in [W09](#scr-w09) without planner or work-order setup.

| Role and screen | What the user can do | What the user must see |
| --- | --- | --- |
| Engineer · [O03](#scr-o03) | Compare a bill of materials, recipe or route against the current version. Preview where a substitution applies and approve its effective dates. | Batch basis, yield, loss, resources, cost and affected orders. Released work retains its frozen version. |
| Planner · [O04](#scr-o04) | Compare the demand plan and master production schedule. Drill from shortage to customer need and dated supply. Move an operation on a finite-capacity timeline or use the keyboard equivalent. | Firm and simulated supply, planned purchases, transfers and jobs, blockers, bottlenecks, alternative dates and a before/after comparison. Stale approvals are refused. |
| Supervisor · [O05](#scr-o05) | Firm a share once. Release, reserve, stage, pause, substitute with authority and inspect open work. | Material, time, output, losses and remaining work. Same-position staging preserves the reservation. A held output is ineligible. |
| Operator · [O06](#scr-o06) | Scan lots, record work and downtime, submit measured inputs, report a partial and recover a lost response. | Large tablet controls, job revision, automatic consumption remaining, local queue, conflict details and definitive server receipt. |
| Buyer or service desk · [O07](#scr-o07) | Reconcile processing in either direction and drill to receipt, bill, credit and return. | Ownership, quantity in custody, losses, unused returns and the exact service share charged. |
| Inspector · [O08](#scr-o08) | Record readings, isolate failures, release approved quantities, send for rework or recall affected lots. | Downstream customers, active work and shipments, linked quality costs, corrective actions and the approving role. |
| Accountant · [F08](#scr-f08) | Trace WIP by order to [W11](#scr-w11), [W13](#scr-w13), vouchers and sale. | Opening value, period additions, output relief, losses, late adjustments, settlement and closing balance. Denied costs stay hidden in exports and previews. |

Open demand and schedule side by side or keep work and protected stock in separate panes. Preserve focus, filters, selected row, drafts and company on return. Offer keyboard entry, scan and accessible alternatives to dragging. Confirm changes with quantities and dates, explain refusals and prevent duplicate submissions. Test [one complete order](WORKED_ACCEPTANCE_CASES.md#production-run) and the [failure paths](production/README.md).

<a id="trading-workflows"></a>
### 6.1 Sales and purchasing from the operator’s desk

| Person and task | What the user can see and do | What prevents a mistaken action |
| --- | --- | --- |
| Sales representative · SP01–08 | Find the party and site, qualify a lead, record permission and next action, issue a versioned quotation and convert part of an accepted offer. | Show expired, replaced and unconverted quantities. Never create two orders from the same acceptance. |
| Sales manager · SP09–19 | Explain the selected price, eligible discounts, charges, bundles and agreement balance. Compare requested and promised dates, supply and customer or group headroom. | Expose the hold owner and reason. Recheck approval, credit and remaining commitment when amending, releasing or short-closing. |
| Dispatch and billing · SP20–25 | Follow reservation through picking, collection, delivery and route feedback. Select unbilled delivery lines or certified service periods. Preview taxes, instalments, invoice group and original output. | Show failed stops and residuals. Explain incompatible groups. Keep cash, delivery, invoice and free-text effects distinct. |
| After-sales and credit control · SP26–31 | Authorise an exchange, inspect goods, create or allocate credit and request a refund. Trace Customer Rebates, returns, commissions, contribution, reprints and corrections. | Show what has already been returned, claimed, credited and paid. Flag a duplicate or an unsupported reversal before commitment. |
| Requester and buyer · SP32–37 | Trace demand through approval, comparable supplier offers, split award, purchase releases, confirmation and date changes. | Explain eligibility, pack rounding, capacity, budget, total commitment and any exception to the preferred offer. |
| Receiving and accounts payable · SP38–48 | Certify services or receive and inspect goods. Match a bill across receipt lines, review tolerances and disputes, track supplier returns, late charges, payment and performance. | Show original receipt value and residual by line. Resolve duplicate identities, missing evidence and beneficiary changes before release. |
| Controller and administrator · SP49–56 | Drill from open sales or supply to paired companies, stock layers, interim accounts, tax, settlements and original approvals. Reconcile imports, upgrade and recovery. | Preserve company rights and original cutoff, including under Studio customisation. Show pending and unknown results and recover using the original operation. |

Use [linked desktop panes](DESKTOP_WORKFLOWS.md) with full keyboard operation. Retain the current company, book, draft, filters, scroll and selected row when opening stock, credit or receipt evidence. Demonstrate a 30-line order, including repeated products at different prices, and a multi-receipt bill. Reconcile remaining quantities and values by source line after partial posting. Reopen either document after restart and show the authoritative outcome.

[Detailed operating rules](CORE_SALES_AND_PURCHASING.md#sp-section-5) apply across screen families. Reuse Transport Process and Routes for enabled distribution and Customer Rebates for ordinary rebate processing. Preserve approved historical agreements. A client-specific script must never be needed for core behaviour.

## 7. Stock and cost experience

Users work with receipts, deliveries, invoices, credit notes, payments, counts, conversions and cost adjustments. Atlas retains detailed stock transactions, cost layers, allocations and GL linkage internally. An order or reservation is a commitment; an invoice is billing; a payment is money. None automatically creates a second goods movement when the physical event was already recorded.

The stock ledger shows actual quantity events and dated value-only adjustments together. It distinguishes provisional physical value, original financial value and later adjustment value. Zero-quantity cost entries appear by default and have blank movement unit cost. Users may deliberately select a movement-only view, with a visible warning that value adjustments are excluded. Running values have a stated date, cost pool, currency and ownership basis. Sorting or filtering must not fabricate a meaningful unit cost by combining incompatible units or currencies.

Customer exchanges preserve separate positive and negative order lines, even for the same item. A sale of ten and return of two is a delivery of ten plus a receipt of two, not a stock issue of eight. Each return retains original source/cost where available and applicable. Expected returns are not available stock. Credit and refund can happen before or after actual goods according to policy, with independent entitlement checks. Damaged goods can return into quarantine without being available for sale.

<a id="stock-workflows"></a>

### Required stock journeys in native Flutter

Work from the assigned queue on handheld or use side-by-side documents, stock and cost inquiries on desktop. Show the company, site, task owner, active unit and time of the last confirmed state. Keep a scanned draft visible until the server confirms the operation. Offer an authorised refresh, alternative or review when a task, role, period or position changes. A disconnected draft or expected return cannot promise new stock.

| Role and journey | Work on screen | Acceptance at the same checkpoint |
| --- | --- | --- |
| Storekeeper · J03 | Receive against the exact PO row in [P04](#scr-p04), separate supplier custody and inspection holds, confirm the destination using [W04](#scr-w04) and release eligible goods in [W10](#scr-w10). | Explain each unit at dock, held, stored or awaiting handback. A second scan under the same ID creates no new receipt. |
| Planner · J02 and J14 | Compare local, remote and group supply in [W03](#scr-w03). Inspect lot, expiry, owner, unit, shortfall and dated promise. Request replenishment or an authorised split. | A comparison cannot authorise cross-owner stock. A local shortage remains visible until an eligible supply exists. |
| Picker and dispatcher · J12 | From [D01](#scr-d01) release only new quantities. Claim, scan, pick, record approved shorts and verify packages against the actual truck. Submit the authorised issue via [W05](#scr-w05). | A direct sale cannot spend a routed share. An invalid seal or changed manifest blocks departure. Loading, printing and proof never issue twice. |
| Returns and route supervisor · J04–J05 and J12 | Verify actual goods, condition, source movement and costs separately from credit or replacement. Reconcile returnables, custody, cashier sessions and missing evidence before sealing [D03](#scr-d03). | Open the specific blocker and actor. A final driver stop cannot close the route. Show pending handback without adding to free stock. |
| Counter and approver · J06 | Save blind observations in [W08](#scr-w08). Identify unvisited, zero, pending and disputed lines. Order an independent recount. Authorise a difference against the observation checkpoint. | Keep stock moving only where ordering is reliable. Explain 100, issue five, count 93, receive four, post −2 and end at 97. |
| Warehouse supervisor · J06 and J11 | Compare direct and transit movements in [W07](#scr-w07), investigate missing stock, and trace a component into finished goods through [W09](#scr-w09). | One owner per unit in transit. Follow actual lots both ways. Native hold, recall and bounded repack remain available without a private application or full production. |
| Inventory accountant · J07 and J09 | Open [W11](#scr-w11) from a source, inspect layers and matching in [W12](#scr-w12), and run [W13](#scr-w13). Compare previous, effective and latest results before issue. | Reconcile every unexplained difference by book, account and dimension. A warehouse-only login cannot infer costs from totals or exports. |

Run [the warehouse sequence](WORKED_ACCEPTANCE_CASES.md#stock-run) and [finance bridge](WORKED_ACCEPTANCE_CASES.md#finance-month) separately. Include the same enabled inspection rule through Flutter and the Rust API. Show who can resolve a refusal and keep the committed balance unchanged. Screen controls and application packages cannot overrule the [authoritative commands](stock/STOCK_COMMANDS.md).

### Agreed synthetic example

EUR, no tax, one open period. Receive 20 units at 10; deliver ten units; receive two older-source returned units at their original cost of eight. A new freight cost of 40 is already recorded as a supplier liability against Freight awaiting allocation. Allocate that cost only to the eligible new receipt and its downstream issue. The older-source return does not inherit it.

| Event | Quantity change | Value change | Resulting quantity | Value / batch interpretation |
| --- | --- | --- | --- | --- |
| Receipt: 20 at 10 | +20 | +200 | 20 | 200 |
| Delivery: 10 at 10 | −10 | −100 | 10 | 100 |
| Older-source return: 2 at 8 | +2 | +16 | 12 | 116 |
| Close: receipt freight allocation | 0 | +40 | 12 | Component inside the atomic close |
| Close: issued share to COGS | 0 | −20 | 12 | Atomic close finishes at 136 |

Both zero-quantity rows belong to one visible atomic batch. A mathematical running subtotal of 156 inside that batch is not a separately committed inventory balance. The batch debits Inventory 40/credits Freight awaiting allocation 40, then debits COGS 20/credits Inventory 20. The already-recorded supplier liability is not created again.

| Measure | Before | Change | After |
| --- | --- | --- | --- |
| Stock quantity | 12 | 0 | 12 |
| Stock value | 116 | +20 | 136 |
| COGS | 84 | +20 | 104 |
| Net sales | 160 | 0 | 160 |
| Contribution in this example | 76 | −20 | 56 |
| Customer outstanding | 0 | 0 | 0 |

Original movement values remain +200, −100 and +16. Latest attributed values are +240, −120 and +16. Reports support original, effective-as-of, previously issued and latest-attributed views without rewriting original history. Replaying the same close adds zero. A second genuinely new freight charge of 20 adds ten to inventory and ten to COGS, producing 146 and 114. A new run ID cannot reuse the first charge.

Other mandatory fixtures include a count of 100 to 98 at cost ten producing −2 quantity/−20 value/20 shortage, and a receipt of 100 at provisional ten with 40 units invoiced at twelve producing total receipt valuation 1,080. The latter must not add 480 on top of the full provisional 1,000. Negative-stock, backdated, zero-on-hand, write-down and different costing methods require their own selected-profile evidence.

## 8. Finance and posting experience

Finance users can open an explanatory accounting preview from an eligible source and see main account, dimensions, debit/credit, transaction/accounting/reporting currencies, rate/date, tax, posting role, source line and the rule that selected the account. The preview has no financial effect. Posting revalidates the same inputs and effective policy; a changed revision is presented for fresh review rather than silently using an obsolete preview.

| Source family | Expected user-visible ownership | Required drill-down |
| --- | --- | --- |
| Customer sale/service/credit | Revenue, discount/charges, generic tax, receivable; stock/COGS only for owned goods events and declared recognition policy | Customer and source lines → delivery/return → invoice/credit → voucher → settlement |
| Purchase/service/credit | Receipt accrual, expense/asset/inventory, recoverable/nonrecoverable tax and payable under the selected profile | Order/receipt/bill portions, variance and charge allocation, payable settlement |
| Money and settlement | Cash/bank/clearing movement separate from allocation; explicit fees, discounts, write-off and FX | Tender/payment → allocation/reversal → invoice/advance → bank match |
| Inventory and cost | Actual movements, transfer/transit, counts, conversion, cost allocation, close and write-down | Quantity event → original/value adjustment → cost source/pool → exact GL allocation |
| Journals and periods | Controlled journals, accrual/deferral schedules, revaluation, opening and year-end | Template/schedule/run → voucher → report basis and approval |
| Standard factory | Material, time, external processing, WIP and settlement | Order and receipt → stock and cost → vouchers and sales contribution |
| Fixed assets | Cost allocation, commissioning, recurring charges, valuation, custody and retirement | Recoverable Team decision → source shares, asset book and linked voucher where applicable → REP22 and reconciliation |
| Standard projects | Award, budget, schedule, labour and materials, commitment relief, recognition, retention and billing | Approved source → exact cost and billing shares → official effects or non-posting reference → REP23 and REP24 |
| Retail and related effects | Required POS, returnable and rebate effects | Operational source and ownership → common financial commands and reconciliation |
| HR and payroll | Gross, deductions, employer charges, reimbursements, accrued labour and settlement | H04 → private obligations → aggregate GL and labour clearing → H05 bank and H07 statutory reconciliation. Separate protected detail from supplier ageing. |

Show the winning specific, group or default rule. Block missing accounts and unresolved ties. Explain rounding and standard-cost changes separately through the source allocations. Finance must be able to follow either to its own voucher.

Generic tax includes inclusive/exclusive pricing, exemptions, recoverability, adjustments and selected withholding. Tax reports expose basis, rates, amounts and source documents. F27 includes Malta payroll forms and controlled submission. Other national forms, submissions and certification remain deferred. Existing historical country data may be retained and reported without enabling an unsupported live event. Periodic stock-to-GL accounting, if selected, is a separate profile; it cannot duplicate the perpetual inventory effects of the same book.

<a id="finance-workflows"></a>

### 8.1 Complete a financial period in native Flutter

The operator starts with a source document. The accountant follows the same event through its posting, the effect on stock or a party, and the final statements. The controller authorises protected decisions. Keep company, book, currency, cutoff and the status of each result in view across tabs, split panes, native windows and authorised exports.

| User task | Where and what the user sees | Expected recovery or completion |
| --- | --- | --- |
| Open a book | A04 → F02 → F03. Inspect opening items and their prior allocations, dimension restrictions, active mappings and preview. | Stop on a missing mapping or control difference. Re-import a checked batch without repeating any obligation. |
| Post or correct | S07, P05 or F04 → F03 → C04. Compare original and proposed signed sides, tax, currencies, allocations and source shares. | If the policy or balance changed, show the affected row and request renewed review. On timeout, find the existing outcome before trying again. |
| Apply a receipt or payment | M01 → M02 → S08 or P05. Distinguish cash, applied amount, amount still open, unused credit and net balance at the selected date. | For an invoice of 100, a receipt of 60 and an undo of 20, show 60 open and 20 unused with 40 net due. The earlier statement remains unchanged. |
| Reconcile the bank | M03 and M04. Compare statement, cash book, proposed shares, unmatched legs, timing items and provider fees. | Split, group, reject or undo a match. Keep unknown bank outcomes pending until confirmed. A statement line cannot create another payment for a posted cash leg. |
| Finish reviews | F01 → F04–F06, W13, D03, R03 and M03. Review schedules, unbilled stock, expense obligations, route custody, rebates, provisions, FX and tax. | Assign discrepancies and inspect original entries. Leave issue blocked until required controls reconcile and timing items are explained. |
| Issue and correct reports | F07 → F08. Distinguish fiscal transfer, period lock and inventory close. Select as issued, revised or latest figures explicitly. | Preserve the original approval, reason and versions when reopening. A further expense of 6 changes the example fiscal result from 96 to 90 with one net carry-forward. |
| Prove the group | F01 → F08 → REP29. Review matched members, exchange basis, eliminations, outstanding pairs and any reporting restrictions. | Identify the failing member or missing input within the user's rights. Prevent an incomplete or restricted result being issued as the full group. |

**What counts as complete.** The preparer and independent reviewer trace the [worked month](CORE_FINANCE.md#month) from real application entries to the full trial balance, statements and signed outputs. A work queue must distinguish missing, stale, pending review, blocked and approved evidence. Show the difference, original source, owner and permitted next action. Re-evaluate the checklist if its underlying checkpoint changes. Keep affected approvals separate from unaffected published history.

## 9. Reports and outputs

All reports state business/book, filters, effective period, recorded cutoff or report version, currency, grouping and data freshness. Financial totals drill to sources and exact allocations. An accountant can reproduce an issued report even if a later close changes latest-attributed cost. CSV/data exports preserve numeric precision and explicit identifiers; PDF output is readable and paginated. Permissions apply equally to screen, download and scheduled/exported output.

| ID / output | Measures and date basis | Entry screen and required drill-down |
| --- | --- | --- |
| REP01 GL and voucher detail | Debit, credit and balances by accounting date/book/currency/dimensions | F04/F08 → source allocations and reversal history |
| REP02 Trial balance | Opening, movement and closing by account/dimensions | F08 → REP01; totals reconcile by book |
| REP03 Profit and loss | Revenue, costs, contribution and profit for declared periods/template | F08 → accounts → vouchers/sources |
| REP04 Balance sheet and working capital | Assets, liabilities and equity at cutoff. Current assets less current liabilities gives working capital. | F08 → trial balance and mapped accounts with exclusions and retained earnings policy |
| REP05 Cash flow and forecast | Actual cash movements by classification. Separate forecast by horizon and scenario with confirmed opening plus expected receipts less planned payments. | F08 → bank entries, open items and payment commitments with dates and exclusions |
| REP06 Customer statement and ageing | Invoices, credits, payments, allocations and outstanding as of date | S08/F08 → original documents and dated settlement/undo |
| REP07 Supplier statement and ageing | Bills, credits, payments and outstanding as of date | P05/M02/F08 → original documents and allocation history |
| REP08 Bank reconciliation | Statement, book, matched, outstanding and differences at cutoff | M03 → imported line and existing/created cash event |
| REP09 Generic tax review | Taxable base, tax, recoverability and adjustments by policy date | F05/F08 → code/rate/document; no statutory return claim |
| REP10 Stock availability | On hand, reserved, available, in transit and expected, separately | W03 → dimension/owner/source commitments |
| REP11 Stock ledger | Quantity/value events and zero-quantity adjustments by effective date | W11 → goods, cost and GL source allocations |
| REP12 Stock valuation and ageing | Quantity, original/provisional/adjusted cost by item/pool/location | W11/W12/F08 → layers and dated allocations |
| REP13 Stock-to-GL bridge | Ledger value, inventory-control GL and explained differences | W13/F08 → exact source/value/GL allocations |
| REP14 Goods/billing exceptions | Delivered-not-billed, received-not-billed, bill-before-goods and uncredited returns | S06/P05/W06 → remaining source quantities and amounts |
| REP15 Sales and contribution | Gross less discounts, returns, earned rebates and selected cost. Show original, as-of, latest and imported evidence separately. | S08/F08 → source, recognition dates, rebates and adjustment history |
| REP16 Purchase/landed cost analysis | Ordered/received/billed quantities, price differences and allocated/unallocated charges | P05/P06/W12 → receipt, bill and cost source |
| REP17 Close comparison | Before/delta/after, previous close and cancellation/restart | W13 → atomic batches and source consumption |
| REP18 Returns and returnables | Physical returns, credits, refunds and container obligations separately | W06/D04 → original goods/charge/payment sources |
| REP19 Routes and collections | Demand, allocations, picked and loaded quantities, manifest, outcomes, registered documents, returns, cashier, clearing, blockers, exceptions and late adjustments | D01/D03 → stop, release, movement, Feedback, session, child operation and voucher. Reconcile with REP18. |
| REP20 Customer Rebates | Eligible sales, exclusions, holds, prior award, period difference, accrual, credit, payable, paid, disposal and open amounts | R02/R03 → contract, dated owner, contributing rows, statement, run, allocation and voucher. Reconcile to REP15 and the Finance pack. |
| REP21 Production and WIP | Planned/actual materials, time, outputs, scrap and cost/variance | O04–O06/F08 → work order, reservations and cost allocations |
| REP22 Assets | At the selected company, site, class, book, effective cutoff and recorded checkpoint show opening, additions, CWIP, transfers, replacements, remeasurement, depreciation, retirements, proceeds, gain or loss and closing balances. Show physical exceptions and ledger differences. | F08 ↔ O02 ↔ source allocation, component schedule, approval, voucher, settlement and reversal. Keep non-posting books separate and apply identical access to export. |
| REP23 Project/service profitability | Show actual and forecast cost, incurred versus recognised expense, net invoiced, approved unbilled, earned, WIP, contract balances, retention, cash and margin by company, book, currency, activity, customer, manager and cutoff. | F08 ↔ O09/O10 ↔ original approvals, signed allocations, cost, invoice, GL, settlement, credit and reversal. Suppress restricted margin. Retain the issued version. |
| REP24 Budget and commitment | Compare original, approved and forecast by period, activity and cost category. Explain request replacement, remaining commitment, accrued receipt, actual, available amount, exception and approved transfer. | O01/O09/F08 ↔ supply, acceptance, cost, variance and funding. Show remaining forecast basis and prevent duplicated commitments. |
| REP25 Quality/traceability | Inspection, hold, batch/serial path, rejection and corrective actions | W10/O08 → source/target movement and inspection evidence |
| REP26 POS shift | Company, store, shift, drawer and operator. Gross and net trade, returns, methods, change, count, variance, exceptions, liability, clearing, fees and payout by cutoff | O11/O12 → receipt, source line, sync, movement, Z, voucher, settlement and bank. Reconcile local and group results. Restrict exports and blind counts by role. |
| REP27 Accountant handover | Sales/credits, costs, money, outstanding, applicable stock/tax and attachments | L08 → same dated local facts with disclosed missing information |
| REP28 Audit and recovery | User/action/revision, import exceptions, queues, restore checkpoints and access scope | A04–A07 → authorised source and operation detail |
| REP29 Group statements and reconciliation | Local and translated trial balance, financial statements, cash flows, AR/AP, inventory and contribution, matched balances and eliminations | F08 → group adjustments, mapping, operation pair, member voucher and source shares. [Acceptance](WORKED_ACCEPTANCE_CASES.md#q15) |
| REP30 Workforce and equality | Dated headcount, movement, FTE, vacancies, skills expiry, absence, leave, job value and pay transparency | H01/H03/H07 → authorised cohort or case. Guard small groups and identifiable comparators. |
| REP31 Pay and labour | Pay register, variance, YTD, contribution weeks, outstanding claims and loans, employer cost and labour allocation | H04/H07 → source and cost shares, payroll controls, project or WIP. F08 receives only authorised aggregates. |
| REP32 Payments and statutory close | Reserved, rejected, returned, settled and overdue items, monthly and annual declarations, remittances and amendments | H05/H07 → bank status, evidence, submission receipt and corrected version. |
| REP33 Opportunities and forecast | Effective stage, gross and weighted open amounts, alternative basis, missing rates and movement since publication | S02 → need, activity and issue history. Check against S03/S04 and REP15 separately. |
| REP34 Response and conversion | First human response, unanswered, qualification elapsed and business times, historical owner, unique losses, loss events, engaged prospects and lead detail | S02 → S01 and dated source trail. Reopen without resetting the receipt clock. |
| REP35 Commercial outcomes | Acquisition, repeat and dormant customers, campaigns, credited net sales, targets, returns, original splits and separate costs | S01/S02 → S07/S08 and permitted contribution. No payroll or supplier details in CRM. |
| REP36 Support and response | Incoming, unanswered, ownership, age, status, waits, breaches, resolution and reopening by received cohort | S02/O10 → original clock and policy intervals, permitted conversation and remedy |
| REP37 Field service and margin | Bookings, visits, first-time completion, travel, parts, actuals, recovery, outstanding work, posted amounts and original or revised margin | O10 → W11/W12, S07/S08, O09, REP23, vouchers and receipts |
| REP38 Maintenance and reliability | Due cycles, missed plans, meter resets, inspection, downtime, availability, repair time and operating time per failure | O10 → O02/O04/O08, incident, stop intervals, approval and remaining holds |

For every required or selected output show the formula, dates, currency basis, exclusions, source links, data freshness and permission scope. Export the same selection and preserve issued versions. [Q15](WORKED_ACCEPTANCE_CASES.md#q15) includes a dated settlement undo, supplier mirror, revaluation, contribution, forecast and working capital checks.

**Financial report acceptance.** Apply [dated reporting](CORE_FINANCE.md#reports) and [analytical controls](CORE_FINANCE.md#reference) to REP01–REP09, REP11–REP20, REP28 and REP29 and the applicable module reports. The [finance coverage matrix](finance/FINANCE_COVERAGE.csv) records the distinct expectations for 52 report references. Display the full authorised result, including unclassified items, the calculation basis, report version and a source link. Never sum unrelated transaction currencies or infer a historical open amount from today's balance.

**Warehouse reporting.** For REP10–REP19 use the [report contract](CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) and [individual source outcomes](stock/STOCK_COVERAGE.csv). Keep one query checkpoint for the desktop, handheld, export, print and authorised drill-down. Explain unknown or withheld detail. Compare posted originals, effective balances, issued versions and current attributed values. Flag the first divergent event even when opposing discrepancies cancel at group level.

**Service report acceptance.** Apply [dated reporting and formulas](CORE_SERVICE.md#reports) to REP36–38. Compare the screen, export and source at the same effective and known-at cutoffs with the same rights. Show undefined ratios explicitly when exposure or completed samples are absent. Prove the pending claim, late part cost and overlapping shutdown examples.

**CRM report acceptance.** Apply [all nine report definitions and management measures](CORE_CRM.md#reports) under CR27–28 and CR42–48. Check row, drill-down, total, export and visibility at the same business and knowledge cutoffs.

## 10. Exceptions and user recovery

| Situation | What the user sees | Permitted next action |
| --- | --- | --- |
| Required item, party, tracking or rate missing | Field-level error explaining the missing fact | Supply it or save a draft; no partial posting |
| Missing/conflicting posting rule | Business event and configuration blocker, with finance detail restricted | Refer to authorised profile administrator; re-preview after correction |
| Closed date | Which date/action is blocked and allowed alternatives | Choose an allowed date or request authorised reopening |
| Another user changed the record | Current revision and meaningful differences | Reload/reapply safe edits and review again |
| Preview or approval became stale | Changed input/profile and review required | Refresh preview and obtain new approval if needed |
| Timeout after Post | Outcome unknown, original operation reference and Check status | Query original status; retry the same operation if appropriate |
| Return, credit or allocation exceeds entitlement | Separate available goods, credit and money limits | Reduce the relevant amount or resolve source history |
| Insufficient/held/expired stock | Location, ownership and restriction with eligible alternatives | Choose eligible stock, request release or retain work pending |
| Duplicate bank/import/source record | Existing record and matching basis | Link/skip or resolve a genuine distinct event explicitly |
| Partial load/import failure | Successful child operations and remaining failures | Resume unresolved work; do not repost successful children |
| Cost source already consumed | Prior allocation/run and remaining eligible amount | Use only the remainder or reverse through supported dependencies |
| Historical source detail unavailable | Explicit unavailable provenance, not fabricated linkage | Use authorised mapping/manual review and retain limitation |
| Offline Team device | Last confirmed state and queued draft/evidence | Continue allowed capture or reconnect; no false posting success |
| Access revoked or field restricted | Access denied without leaking protected detail | Stop protected action and contact the business administrator |
| Print/export/send failed | Saved document remains confirmed; output failure shown separately | Retry the output operation without reposting |
| Posted correction has dependencies | Related goods, allocations, later closes and locked periods | Use the supported correction order; preserve original facts |
| Invalid customisation or import mapping | Version/field rule and affected records | Correct the draft mapping; canonical posting rules remain enforced |
| Restore or integration recovery | Restored checkpoint, paused external work and reconciliation tasks | Verify state, then explicitly resume external processing |

## 11. Solo usability contract

Solo is intended for owners who understand their business but need no finance training to run the application. Setup asks what the business sells, whether it keeps stock, normal payment methods and applicable tax defaults in plain language. Qualified templates supply accounting policy. Ordinary sales, costs, payments, corrections and report preparation must not depend on asking an accountant which account or posting type to choose.

| Owner wording | Meaning retained internally | Explain only when needed |
| --- | --- | --- |
| Customers owe you | Receivables at a stated date after applicable allocations | Which invoices remain unpaid and when due |
| Bills to pay | Payables at a stated date | Supplier, due date and amount still owed |
| Money received / Money paid | Cash/bank movement | May relate to earlier invoices or remain unassigned |
| Goods handed over / Goods returned | Separate physical issue/receipt | Does not by itself mean paid, credited or refunded |
| Fix this sale | Guided linked correction | Choose goods returned, price correction or money back separately |
| Stock value changed | Dated value adjustment | Quantity may be unchanged; show the reason and before/after |
| Send to accountant | Period export and optional explicit sharing | Show files, coverage and missing evidence before sharing |

A representative non-finance owner must, without finance assistance, create a customer/product, record a pay-now and pay-later sale, record a bill and payment, find unpaid work, handle a return/refund, count stock where applicable, and prepare the accountant pack. They must be able to explain sales versus money received and goods returned versus money refunded using the interface. Observe mistakes, abandoned steps and required prompts; developer tests alone do not prove this acceptance. Dedicated Solo testing and interface delivery remain later than Team.

The [Solo observation cards](../release/USABILITY_TEST_PROTOCOL.md) have distinct identifiers. Backup and **J10 accountant handover** are separate tasks. Starting from a blank business without help, the owner must also prepare and save the complete period pack while offline, see any missing receipts and explain what the accountant will receive. Keep A39 deferred until after Team.

## 12. Delivery and acceptance

**Service · F22 and J19.** #37 requires [SV01–56, SE01–24 and SF01–28](service/README.md). #38 requires SV57 on the identical candidate with two real users on two physical devices. Missing core behaviour blocks M3. SV58–60 operate and requalify the accepted product in M4.

**CRM · F04 and J02.** Require [CR01–56, CE01–20, CF01–28 and the full CRM outcome map](crm/README.md) under #37, followed by CR57 on the identical pair with two actual users and two physical devices under #38. No incomplete core workflow, unexplained difference, unauthorised disclosure or repeated effect permits M3 approval. Run CR58–60 for service operation, pilot and release. Keep all existing gates.

**POS and retail management** · [RT01–56 and RV01–32](retail/README.md) require a reconciled J17 on the full M3 candidate. Require RT57 with two operators on two real tills including at least one hour offline, failed print, lost acknowledgement and competing claims. Require RT58–60 for services, genuine retail month-end and signed release. Preserve independent P3 evidence.

**Project management and costing** · [PJ01–56 and PV01–32](projects/README.md) require a reconciled J16 on the full M3 candidate. Require PJ57 with two actual users on two physical devices and independent Project Management, contributor, Purchasing, Warehouse, Billing and Finance decisions. The shared migration week includes a partially billed job. PJ58–60 cover pilot entry, genuine project work through month-end and retests on the signed pair.

**Fixed assets** · [FA01–56 and AV01–28](assets/README.md) require a reconciled J15 on the full M3 candidate. Require FA57 with two users and two physical devices on that pair and signed Finance, Purchasing, Custody, Warehouse and Operations decisions. FA58–60 cover readiness, a real owner through the four-week three-company close and final retest on the signed pair. Keep every earlier gate.

M3-T35 requires MP01–56 and resolution of all 28 manufacturing findings for the candidate. M3-T36 requires MP57 with planning, production, quality, warehouse and finance decisions on the same pair as the other gates. M4 requires MP58–60 including a factory operating through month-end. A missing factory workflow keeps M3 open.

For trading, M3-T35 resolves all 28 findings, classifies 145 reference outcomes and proves every core and selected case through SP56. M3-T36 requires SP57 on two physical devices with two real users, independent Sales and Purchasing decisions and separate Warehouse and Finance reconciliations. M4 proves live operation, four weeks across three companies through actual month-end and affected retests before release. Keep failed or missing evidence open.

| Milestone | Work and evidence | Completion boundary |
| --- | --- | --- |
| M3 — Team Release Candidate | Require [complete service](CORE_SERVICE.md#gates) through SV57 and SE01–24. Require [all core CRM](CORE_CRM.md#gates) through CR57 including CE01–20. Baseline current app/backend; declare enabled profile; implement missing common and selected priority journeys; connect screens to authoritative commands/reports; qualify posting, stock, recovery, permissions, imports and selected native/device use | Exact candidate revisions, requirement/screen/fixture mapping, reconciled outputs and no blocking financial differences; no production authorisation. [Retail RT01–57](CORE_POS_AND_RETAIL.md#gates), [projects PJ01–57](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#gates), [fixed assets FA01–57](CORE_FIXED_ASSETS.md#gates), [manufacturing MP01–57](CORE_MANUFACTURING_AND_PLANNING.md#gates), [Sales and purchasing SP01–57](CORE_SALES_AND_PURCHASING.md#gates), [Finance](CORE_FINANCE.md#gates), [stock and warehouse completeness](CORE_STOCK_AND_WAREHOUSE.md#gates), [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance) and [Studio STU01–STU12](ATLAS_STUDIO.md#acceptance) are mandatory under M3-T35 and T36 on one candidate. |
| M4 — Team 1.0 | Require accepted M3 service and SV58–60. Reopen M3 for a core failure. Prove CR58–60 on accepted CRM. Resolve pilot findings; prove multi-user operation, period review, upgrade/restore/support and release pairing | Accepted product and pilot evidence; record customer migration and cutover acceptance separately. Verify RT58–60, PJ58–60, FA58–60, MP58–60, SP58–60, STU13–STU15, SW47 and SW48, signed extensions, recovery, affected retests and independent warehouse and accountant reconciliation for each company and the group, with affected checks repeated after changes. |

M3 requires connected workflows across CRM, trading, POS and retail, production, planning, stock, fixed assets, projects and costing, finance, administration and distribution. M4 proves sustained use and release readiness. The Factory label requires product qualification in M3. Companies can run W09 independently. The Selected label denotes additional qualified modules. Disabling a mode preserves authorised historical enquiry.

For each enabled screen/journey, record the implementation revision, command/report endpoints, fields/states covered, selected source/profile fixture, local result, remaining blocker and reviewer. All 43 existing acceptance families remain applicable according to the selected scope; screen-specific checks add usability evidence and do not replace accounting/recovery tests. Screen status is Proposed → Implemented awaiting verification → Qualified for candidate; visual completion alone cannot advance financial acceptance.

CI stays manual-only. Run focused local checks while working, and plan one coordinated hosted validation round for each milestone candidate. Additional runs need a changed candidate, failure or evidence unavailable locally. Do not add push/PR/scheduled workflows or duplicate hosted checks for individual screens. This documentation publication does not require hosted CI or change application behaviour.

M3 includes keyboard-only order and purchase entry, two-user access checks, full-result search, spreadsheet transfer, tab recovery and native dual-display qualification. M4 uses the same desktop journeys in the signed upgrade and four-week pilot through month-end. Check outputs against independent totals. Keep desktop evidence in [the existing register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#desktop-evidence).

**Studio acceptance.** M3-T35 requires STU01–STU11 and T36 requires STU12 on the approved native candidate. M4 qualifies actual operating rights, release safety, the existing pilot and retests under STU13–STU15. [Record results here](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence).

**Stock acceptance.** M3-T35 requires executed [stock procedures](stock/README.md) on the paired build. T36 completes SW46 with two real users on two devices, independent Warehouse and Finance review and all existing native and human checks. Use SW47 and SW48 in the M4 pilot and final decision. [The existing register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#stock-evidence) holds actual evidence.

**Extension acceptance.** Demonstrate both [sample applications](EXTENSION_FRAMEWORK.md#acceptance) and vanilla on the same release. A working form alone cannot demonstrate server enforcement. M4 verifies approved applications and operating evidence during the four-week pilot through month-end. Rehearse disruptive cases on isolated copies.

**Finance acceptance.** Record the [M3 tests](finance/README.md) under the [existing tasks](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#finance-evidence). Pending screens, a balanced demonstration journal or a successful arithmetic check do not establish financial sign-off. M4 uses the same controls on the signed build, with operational evidence and live month-end sign-off.

**Group acceptance.** M3 includes the entire J14 journey and REP29. M4 uses the same signed native candidate in a three-company pilot over four weeks through month-end. Reconcile local statements, both sides of each transfer of ownership, group results and approved eliminations. [Required checks](MULTI_COMPANY.md#qualification) preserve all prior release gates.

## 13. Evidence, limitations and document map

This edition applies [product specification 1.22](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md), the stock agreement and the [worked cases](WORKED_ACCEPTANCE_CASES.md). Source inventory and screen mappings were checked against the pinned references. Runtime, customer configuration and approved comparison evidence are still required for enabled behaviours. Obtain missing facts per case.

The reference ERPNext pin is v16.64.2, commit `0ff50b0e620615441e7af81eafc6be14661f6bbf`. The existing register retains exact primary source paths and URLs. The screen crosswalk retains every source object. Blanket Order has moved to common commercial agreements. See [Q01](WORKED_ACCEPTANCE_CASES.md#q01) for the refined primary workflows. A country-deferred row has no enabled screen. Optional and adapter rows remain subject to activation/adapter qualification. Mapping a source object to a screen does not prove every source field or report calculation is implemented.

| Artefact | Purpose |
| --- | --- |
| USER_FUNCTIONAL_SPECIFICATION.md | Complete user contract, screen catalogue, journeys and acceptance mapping |
| FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md | Canonical financial, stock, architecture, command and acceptance contracts |
| screens/SCREEN_CATALOG.json | Structured screen fields, actions, rules, states, effects and acceptance |
| screens/SCREEN_REGISTER.csv | Screen inventory, scope, requirement and related-screen references |
| screens/ERPNext16_Screen_Traceability.csv | 475 reference objects with scope, primary routes for the 20 reviewed rows and screen-family references |
| VISUAL_DESIGN_SYSTEM.md / screens/DESIGN_TOKENS.json | Required modern visual direction, both themes, components and UI acceptance |
| [Desktop tasks](DESKTOP_WORKFLOWS.md) and [snapshots](screens/desktop/README.md) | Detailed keyboard, grid, enquiry, window and output interactions for the existing Team families |
| screens/wireframes/*.svg | Original Atlas visual designs using synthetic examples |
| WORKED_ACCEPTANCE_CASES.md | Q01–Q18 expected Team outcomes and Q19 later Solo observations |
| PDF export | Earlier exports are snapshots. Check the edition against this document. |
| HTML screen atlas | Self-contained searchable screen catalogue and functional overview; works locally without network |

The Team repository is canonical; Solo contains the same specification and design files. The backend links the screen contract and owns Team command/report/permission enforcement. Private deployment data is not part of this publication. The remaining production-specific decisions concern selected costing/posting modes, exact source fixtures, role limits, enabled optional modules, workloads/platforms and pilot acceptance; defaults shown in a wireframe are not decisions about a real installation.


## 14. Screen register

Screen IDs carry the SCR- prefix in references; requirement IDs carry REQ-. Core/priority screen design does not establish implementation status. All wireframes use synthetic data.

| Screen | Purpose | Edition / scope | Requirement families |
| --- | --- | --- | --- |
| [SCR-C01](#scr-c01) | Sign in and choose business | Team / Core | REQ-F01, REQ-F03 |
| [SCR-C02](#scr-c02) | Team home and work queues | Team / Core | REQ-F03, REQ-F23 |
| [SCR-C03](#scr-c03) | Search, lists and saved views | Team / Core | REQ-F02, REQ-F03, REQ-F23 |
| [SCR-C04](#scr-c04) | Document detail and linked history | Team / Core | REQ-F02, REQ-F11, REQ-F14, REQ-F25 |
| [SCR-C05](#scr-c05) | Approvals, alerts and work inbox | Team / Core | REQ-F02, REQ-F03 |
| [SCR-C06](#scr-c06) | Attachments, output and operation status | Team / Core | REQ-F02, REQ-F24, REQ-F26 |
| [SCR-S01](#scr-s01) | Customers and contacts | Team / Core | REQ-F01, REQ-F04, REQ-F05, REQ-F06 |
| [SCR-S02](#scr-s02) | CRM pipeline and activities | Team / Core | REQ-F04 |
| [SCR-S03](#scr-s03) | Quotation and pricing review | Team / Core | REQ-F04, REQ-F05 |
| [SCR-S04](#scr-s04) | Sales order and mixed exchange | Team / Core | REQ-F04, REQ-F05, REQ-F14 |
| [SCR-S05](#scr-s05) | Prices, discounts and sales agreements | Team / Core | REQ-F04, REQ-F05 |
| [SCR-S06](#scr-s06) | Credit control and fulfilment/billing queue | Team / Core | REQ-F04, REQ-F05, REQ-F06, REQ-F14 |
| [SCR-S07](#scr-s07) | Customer invoice, cash sale and credit | Team / Core | REQ-F04, REQ-F06, REQ-F10, REQ-F14 |
| [SCR-S08](#scr-s08) | Customer account, recurring billing and collections | Team / Core | REQ-F04, REQ-F06, REQ-F09, REQ-F23 |
| [SCR-P01](#scr-p01) | Suppliers and purchasing defaults | Team / Core | REQ-F01, REQ-F07, REQ-F08 |
| [SCR-P02](#scr-p02) | Requests, RFQs and supplier comparison | Team / Core | REQ-F07 |
| [SCR-P03](#scr-p03) | Purchase order | Team / Core | REQ-F07, REQ-F08 |
| [SCR-P04](#scr-p04) | Goods receipt and service acceptance | Team / Core | REQ-F07, REQ-F08, REQ-F14 |
| [SCR-P05](#scr-p05) | Supplier bill and receipt matching | Team / Core | REQ-F08, REQ-F10, REQ-F15 |
| [SCR-P06](#scr-p06) | Supplier return, credit and landed costs | Team / Core | REQ-F08, REQ-F14, REQ-F15 |
| [SCR-M01](#scr-m01) | Money received and payments | Team / Core | REQ-F09, REQ-F10 |
| [SCR-M02](#scr-m02) | Match payments, credits and advances | Team / Core | REQ-F09, REQ-F06, REQ-F08 |
| [SCR-M03](#scr-m03) | Bank import and reconciliation | Team / Core | REQ-F09, REQ-F23, REQ-F24 |
| [SCR-M04](#scr-m04) | Payment runs, deposits and cash transfers | Team / Core | REQ-F09, REQ-F03 |
| [SCR-W01](#scr-w01) | Items, variants and units | Team / Core | REQ-F13, REQ-F15 |
| [SCR-W02](#scr-w02) | Warehouses, locations and inventory dimensions | Team / Core | REQ-F01, REQ-F13, REQ-F14 |
| [SCR-W03](#scr-w03) | Availability and reservations | Team / Core | REQ-F14, REQ-F05, REQ-F07 |
| [SCR-W04](#scr-w04) | Picking, putaway and warehouse tasks | Team / Core | REQ-F14 |
| [SCR-W05](#scr-w05) | Delivery and dispatch | Team / Core | REQ-F05, REQ-F14 |
| [SCR-W06](#scr-w06) | Returns, exchanges and disposition | Team / Core | REQ-F06, REQ-F08, REQ-F14, REQ-F15, REQ-F28 |
| [SCR-W07](#scr-w07) | Stock movement and transfer | Team / Core | REQ-F14, REQ-F15 |
| [SCR-W08](#scr-w08) | Stock count and reconciliation | Team / Core | REQ-F14, REQ-F15 |
| [SCR-W09](#scr-w09) | Convert stock and repack | Team / Core | REQ-F14, REQ-F15, REQ-F16 |
| [SCR-W10](#scr-w10) | Batch, serial, quality hold and traceability | Team / Core | REQ-F13, REQ-F14, REQ-F18 |
| [SCR-W11](#scr-w11) | Stock ledger | Team / Core | REQ-F14, REQ-F15, REQ-F23 |
| [SCR-W12](#scr-w12) | Movement cost and landed-cost history | Team / Core | REQ-F15, REQ-F23 |
| [SCR-W13](#scr-w13) | Cost close, adjustments and write-downs | Team / Core | REQ-F15, REQ-F23 |
| [SCR-D01](#scr-d01) | Load Planning Hub | Team / Priority | REQ-F05, REQ-F14, REQ-F28 |
| [SCR-D02](#scr-d02) | Driver route and stop | Team / Priority | REQ-F09, REQ-F14, REQ-F28 |
| [SCR-D03](#scr-d03) | Route Reconciliation Hub | Team / Priority | REQ-F09, REQ-F14, REQ-F28 |
| [SCR-D04](#scr-d04) | Returnable containers and charges | Team / Priority | REQ-F14, REQ-F15, REQ-F28 |
| [SCR-R01](#scr-r01) | Customer Rebates · Agreements | Team / Priority | REQ-F23, REQ-F28 |
| [SCR-R02](#scr-r02) | Customer Rebates · Claims and period review | Team / Priority | REQ-F23, REQ-F28 |
| [SCR-R03](#scr-r03) | Customer Rebates · Settlement runs | Team / Priority | REQ-F09, REQ-F28 |
| [SCR-F01](#scr-f01) | Finance workspace and period checklist | Team / Core | REQ-F11, REQ-F23 |
| [SCR-F02](#scr-f02) | Accounts, dimensions and books | Team / Core | REQ-F01, REQ-F11 |
| [SCR-F03](#scr-f03) | Posting profiles and accounting preview | Team / Core | REQ-F01, REQ-F10, REQ-F11, REQ-F15 |
| [SCR-F04](#scr-f04) | Journals, vouchers and allocations | Team / Core | REQ-F11, REQ-F23 |
| [SCR-F05](#scr-f05) | Generic tax setup and review | Team / Core | REQ-F10, REQ-F23 |
| [SCR-F06](#scr-f06) | Exchange rates and revaluation | Team / Core | REQ-F09, REQ-F11 |
| [SCR-F07](#scr-f07) | Period lock and financial year end | Team / Core | REQ-F11, REQ-F23 |
| [SCR-F08](#scr-f08) | Reports, statements and contribution | Team / Core | REQ-F06, REQ-F08, REQ-F09, REQ-F10, REQ-F11, REQ-F12, REQ-F14, REQ-F15, REQ-F16, REQ-F17, REQ-F18, REQ-F19, REQ-F20, REQ-F21, REQ-F22, REQ-F23 |
| [SCR-O01](#scr-o01) | Budgets and commitments | Team / Core | REQ-F12, REQ-F20, REQ-F23 |
| [SCR-O02](#scr-o02) | Assets, depreciation and disposal | Team / Core | REQ-F19, REQ-F23 |
| [SCR-O03](#scr-o03) | BOMs, routings and production resources | Team / Factory | REQ-F16 |
| [SCR-O04](#scr-o04) | Demand, MRP and production planning | Team / Factory | REQ-F16, REQ-F07, REQ-F14 |
| [SCR-O05](#scr-o05) | Work orders and WIP | Team / Factory | REQ-F16, REQ-F14, REQ-F15 |
| [SCR-O06](#scr-o06) | Operator job and output tablet | Team / Factory | REQ-F16, REQ-F18 |
| [SCR-O07](#scr-o07) | Subcontract processing and custody | Team / Factory | REQ-F17, REQ-F14, REQ-F15 |
| [SCR-O08](#scr-o08) | Quality inspections and nonconformance | Team / Factory | REQ-F18, REQ-F14 |
| [SCR-O09](#scr-o09) | Projects, tasks, time and service billing | Team / Core | REQ-F12, REQ-F20, REQ-F23 |
| [SCR-O10](#scr-o10) | Support, warranty and maintenance | Team / Core | REQ-F22, REQ-F18, REQ-F19 |
| [SCR-O11](#scr-o11) | POS sale, return and tenders | Team / Core | REQ-F21, REQ-F06, REQ-F09 |
| [SCR-O12](#scr-o12) | POS shift and cash-up | Team / Core | REQ-F21, REQ-F09, REQ-F23 |
| [SCR-A01](#scr-a01) | Users, roles, devices and approvals | Team / Core | REQ-F03, REQ-F21, REQ-F26 |
| [SCR-A02](#scr-a02) | Atlas Studio — Forms, fields and workflow designer | Team / Core | REQ-F02, REQ-F03 |
| [SCR-A03](#scr-a03) | Print formats, reports and workspace configuration | Team / Core | REQ-F02, REQ-F23 |
| [SCR-A04](#scr-a04) | Business setup, opening and history import | Team / Core | REQ-F01, REQ-F25, REQ-F27 |
| [SCR-A05](#scr-a05) | Integrations and durable job queues | Team / Core | REQ-F24, REQ-F25, REQ-F26 |
| [SCR-A06](#scr-a06) | Backup, restore and upgrade | Team / Core | REQ-F26, REQ-F25 |
| [SCR-A07](#scr-a07) | Audit, diagnostics and data health | Team / Core | REQ-F03, REQ-F26, REQ-F23 |
| [SCR-A08](#scr-a08) | Module and commercial profile selection | Team / Core | REQ-F01, REQ-F03, REQ-F16, REQ-F17, REQ-F18, REQ-F19, REQ-F20, REQ-F21, REQ-F22, REQ-F27, REQ-F28 |
| [SCR-H01](#scr-h01) | People and employment | Team / Core | REQ-F27 |
| [SCR-H02](#scr-h02) | Pay terms and declarations | Team / Core | REQ-F27 |
| [SCR-H03](#scr-h03) | Time, rosters and leave | Team / Core | REQ-F27 |
| [SCR-H04](#scr-h04) | Pay run review | Team / Core | REQ-F27 |
| [SCR-H05](#scr-h05) | Payroll payments | Team / Core | REQ-F27 |
| [SCR-H06](#scr-h06) | Payroll adoption | Team / Core | REQ-F27 |
| [SCR-H07](#scr-h07) | Payroll close and reports | Team / Core | REQ-F27 |
| [SCR-H08](#scr-h08) | My employment | Team / Core | REQ-F27 |
| [SCR-L01](#scr-l01) | Solo welcome and guided setup | Solo / Solo later | REQ-F01, REQ-F03 |
| [SCR-L02](#scr-l02) | Solo home | Solo / Solo later | REQ-F06, REQ-F09, REQ-F14, REQ-F23 |
| [SCR-L03](#scr-l03) | Solo sale and invoice | Solo / Solo later | REQ-F05, REQ-F06, REQ-F10, REQ-F14 |
| [SCR-L04](#scr-l04) | Solo costs, purchases and bills | Solo / Solo later | REQ-F07, REQ-F08, REQ-F10 |
| [SCR-L05](#scr-l05) | Solo money and what is unpaid | Solo / Solo later | REQ-F06, REQ-F08, REQ-F09, REQ-F23 |
| [SCR-L06](#scr-l06) | Solo products and stock check | Solo / Solo later | REQ-F13, REQ-F14, REQ-F15 |
| [SCR-L07](#scr-l07) | Solo fix a sale, return or refund | Solo / Solo later | REQ-F06, REQ-F08, REQ-F09, REQ-F14 |
| [SCR-L08](#scr-l08) | Solo send to accountant | Solo / Solo later | REQ-F23, REQ-F25 |
| [SCR-L09](#scr-l09) | Solo customers, suppliers and products | Solo / Solo later | REQ-F01, REQ-F05, REQ-F07, REQ-F13 |
| [SCR-L10](#scr-l10) | Solo backup, device and help | Solo / Solo later | REQ-F26, REQ-F03 |

## 15. Detailed screens and proposed visual designs

<a id="scr-c01"></a>

### SCR-C01 — Sign in and choose business

**Team · Workspace · Core · Proposed design**

Sign in once and choose an authorised company and book. Work in several companies without mixing drafts, rights or balances.

![Proposed screen C01: Sign in and choose business](screens/wireframes/C01.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#workspace)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-5) · [SP01](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP01, MP48](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-5) · [FA01–02, FA48](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-6) · [PJ01, PJ41, PJ48](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT02, RT17, RT45](retail/RETAIL_ACCEPTANCE.csv)

**Users:** All Team users.

**Fields:** *Service address [address]; *Sign-in method [choice]; *Credentials [protected]; Verification [conditional]; *Business [authorised lookup]; Workspace [role choice]; Tenant, company code and name, colour, book and effective permissions [authorised context].

**Actions:** Sign in; Verify; Choose business; Recover access; Sign out; Switch company; Open company in new tab; Open company in new window; Resume approved draft.

**Rules:** Only assigned businesses appear after authentication; Failed sign-in has a recoverable generic message; Session revocation takes effect on the next protected request; Sign in once and discover permitted assignments only; Preserve unfinished work in its original company and keep the destination clean; Show the active company in text and colour; Protect affected contexts on revocation.

**States:** Signed out; Verifying; Business selection; Active; Expired; Access denied.

**Effects:** No business or accounting entries.

**Acceptance:** Switch between two companies while work is pending and verify the original result. A third inaccessible company cannot appear in search, reporting, previews or exports. Revoke one grant without affecting another (A35/A38/A43).

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q16](WORKED_ACCEPTANCE_CASES.md#q16)

**Requirements:** REQ-F01, REQ-F03. **Related screens:** [SCR-C02](#scr-c02), [SCR-A01](#scr-a01), [SCR-A04](#scr-a04), [SCR-F08](#scr-f08).

<a id="scr-c02"></a>

### SCR-C02 — Team home and work queues

**Team · Workspace · Core · Proposed design**

See today’s work, exceptions and business position with a role-specific starting page.

![Proposed screen C02: Team home and work queues](screens/wireframes/C02.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#workspace)

**CRM · F04** · [Checks CR11, CR19–20, CR47, CR49](crm/CRM_ACCEPTANCE.csv) · Show unanswered enquiries, overdue promises, transferred work and the next escalation. Return to the same authorised selection.

**Users:** Operators; Manager; Finance; CFO.

**Fields:** *Business [read-only]; Date range [filter]; Workspace [choice]; Tasks [read-only]; Due approvals [read-only]; Cash/stock indicators [permission filtered]; Data updated [timestamp]; Company code, name, book and connection state [persistent].

**Actions:** Open task; Create document; Review exception; Open report; Change workspace; Refresh; Open ledger; Change company from header; Open group comparison.

**Rules:** Operators see actionable work before finance totals; CFO tiles open reports with identical filters; Restricted cost or margin is not exposed through totals or tooltips; Cached figures display their age and connection state; Keep business, book, currency, due window, effective cutoff and refresh checkpoint in drill-down; Each tab and window keeps its own scope; Retain separate cached records, layouts and drafts.

**States:** Loading; Ready; No tasks; Partly unavailable; Offline read-only.

**Effects:** Navigation only; task actions use the owning document command.

**Acceptance:** Cash, outstanding customer and due-bill tiles open totals with matching filters. General ledger opens a usable register or account picker (A31/A35).

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10)

**Service · F22** · [Checks SV01, SV38](service/SERVICE_ACCEPTANCE.csv) · Show unowned cases, expiring waits, unresolved handovers, overdue cycles and the next responsible person.

**Requirements:** REQ-F03, REQ-F23. **Related screens:** [SCR-C03](#scr-c03), [SCR-C05](#scr-c05), [SCR-F01](#scr-f01), [SCR-F08](#scr-f08), [SCR-C01](#scr-c01).

<a id="scr-c03"></a>

### SCR-C03 — Search, lists and saved views

**Team · Workspace · Core · Proposed design**

Find records quickly and manage consistent filtered lists across all enabled modules.

![Proposed screen C03: Search, lists and saved views](screens/wireframes/C03.svg)

**Desktop example** · [Saved register layout and contextual actions](screens/desktop/README.md#ledger). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#workspace)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-19) · [FA49](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-7) · [PJ04, PJ49](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT47](retail/RETAIL_ACCEPTANCE.csv)

**Users:** All authorised users.

**Fields:** Search [text/barcode]; Business [read-only]; Status/date/owner [filters]; Module fields [filters]; Columns [choice]; Saved view [name]; Selection [record set]; Active company or authorised group [search scope].

**Actions:** Search; Filter; Sort; Save view; Open record; Create; Export; Run allowed bulk action; Filter by permitted company.

**Rules:** Pagination and totals use the whole permitted result set; Bulk actions preview affected records and report per-record failure; Export repeats screen permissions and filters; No global delete or post is implied by selecting rows; Distinguish matching numbers by owner; No hidden company values in counts, suggestions or exports.

**States:** Loading; Results; No matching records; Empty business; Failed; Partial bulk completion.

**Effects:** Read-only except explicit authorised bulk commands.

**Acceptance:** A filtered export equals the visible query and bulk retry does not repeat completed operations (A35/A40).

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10)

**Service · F22** · [Checks SV07, SV51](service/SERVICE_ACCEPTANCE.csv) · Filter by permitted site, equipment and fault. Search only released knowledge and authorised case text.

**Requirements:** REQ-F02, REQ-F03, REQ-F23. **Related screens:** [SCR-C04](#scr-c04), [SCR-C06](#scr-c06), [SCR-A02](#scr-a02).

<a id="scr-c04"></a>

### SCR-C04 — Document detail and linked history

**Team · Workspace · Core · Proposed design**

Understand a document and its related goods, billing, money and cost events.

**Customise this form** opens [Atlas Studio](#studio-workflows) at the active field for authorised roles only. Return to this document with draft, scope and focus preserved. Ordinary operators see only the business form.

![Proposed screen C04: Document detail and linked history](screens/wireframes/C04.svg)

**Desktop example** · [Direct and related effects in independent windows](screens/desktop/README.md#windows). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Finance** · [Required controls](CORE_FINANCE.md#reports) · [FC03, FC29, FC31](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP22, SP42, SP51](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP31, MP37, MP45, MP47, MP49](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-16) · [FA28, FA42, FA44, FA46, FA49](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ26, PJ42](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT47](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Document users; Finance.

**Fields:** Number/type [read-only]; Business [read-only]; Document/accounting/goods dates [distinct]; Revision [read-only]; Goods progress [read-only]; Billing progress [read-only]; Money progress [read-only]; Related documents [links]; Audit [read-only]; Source line and attributed share [filter/detail]; This document or Related documents [choice]; Effective date and freshness [read-only]; Company, pair, share and counterpart state [linked history]; Direct voucher, related operations, signed source shares, reversal and report checkpoint.

**Actions:** Open source; View line history; View stock; View accounting; Attach; Print; Request correction; View transactions; Switch scope; Open exact voucher or movement; Open authorised counterpart; Inspect outstanding leg; Compare direct and related effects; Trace original share.

**Rules:** Posted fields are immutable; Repeated item lines keep separate identities; A zero or unknown source code does not hide a real event; Cost/accounting tabs require permissions; Correction shows dependent documents before proceeding; Start with direct effects and separate related history; Only display permitted amounts and totals; Payments alone create no goods event; A linked document grants no access by itself; Show pending outcomes and authorised resolution without repeating a posting; Preserve the originating book, row and scope on every link.

**States:** Draft; Awaiting approval; Confirmed; Part fulfilled; Completed; Reversed; Correction pending; No movement; No journal by policy; Waiting for confirmation; Restricted; Historical detail unavailable; Last confirmed offline; Restricted source.

**Effects:** Viewing creates no posting; corrections add linked authorised events.

**Acceptance:** Trace partial delivery, invoice and payment lines without duplicate stock or hidden cost leakage. Preserve filters on return (A05/A15/A27/A31/A35). A pure match links both items and adds no direct journal or stock movement.

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q08](WORKED_ACCEPTANCE_CASES.md#q08)

**Service · F22** · [Checks SV09, SV36](service/SERVICE_ACCEPTANCE.csv) · Trace the case, job, visits, issue, invoice, cost change and reversal in both directions.

**Requirements:** REQ-F02, REQ-F11, REQ-F14, REQ-F25. **Related screens:** [SCR-W11](#scr-w11), [SCR-W12](#scr-w12), [SCR-F04](#scr-f04), [SCR-M02](#scr-m02), [SCR-C06](#scr-c06), [SCR-W13](#scr-w13), [SCR-M01](#scr-m01), [SCR-S07](#scr-s07), [SCR-P05](#scr-p05), [SCR-P03](#scr-p03), [SCR-S04](#scr-s04), [SCR-F08](#scr-f08).

<a id="scr-c05"></a>

### SCR-C05 — Approvals, alerts and work inbox

**Team · Workspace · Core · Proposed design**

Resolve work requiring a decision and see why a document cannot progress.

![Proposed screen C05: Approvals, alerts and work inbox](screens/wireframes/C05.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#authority)

**Finance** · [Required controls](CORE_FINANCE.md#posting) · [FC03, FC05, FC28](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP03, SP05–06, SP15, SP18, SP37, SP43, SP50, SP54](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP03, MP21](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-9) · [FA05, FA13, FA19, FA31–32, FA50, FA57](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-9) · [PJ02–03, PJ05, PJ08, PJ10, PJ13–14, PJ25, PJ28, PJ31, PJ51, PJ57](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT03, RT16, RT17, RT30, RT37, RT47, RT57](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Approver; Manager; Document owner.

**Fields:** Type [filter]; Priority [filter]; Assigned user [lookup]; Due date [date]; Document/revision [read-only]; Exception [read-only]; *Decision reason [conditional]; Delegation [permission]; Company, delegated scope and affected revision [decision]; Protected action, approval band, prior revision and delegated authority expiry.

**Actions:** Open request; Approve; Reject; Request changes; Reassign; Acknowledge alert; Review paired exception or group adjustment; Compare approved facts; Request renewed approval.

**Rules:** Approval is bound to the reviewed revision; Changes affecting approval invalidate it; Maker/checker and amount limits apply at action time; An alert acknowledgement is not financial approval; Rejection retains the draft and reason; Invalidate protected approval on amount, allocation, payee, bank, currency or rule change; Recheck authority at approval; A group role cannot confer local finance rights; Recheck segregation and current grants after any material change.

**States:** Open; In review; Approved; Rejected; Returned; Superseded; Approval stale.

**Effects:** Approval changes authority to proceed; posting remains an explicit owning operation.

**Acceptance:** Changing a supplier amount after approval requires fresh approval where policy says so (A32/A33/A35). A preparer cannot self-approve a protected posting or reopen with lock rights alone.

**Worked checks** · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10)

**Service · F22** · [Checks SV03–04, SV13, SV21, SV24–26, SV46](service/SERVICE_ACCEPTANCE.csv) · Show escalation, estimate limit, exception owner, work release and reviewer independence.

**Requirements:** REQ-F02, REQ-F03. **Related screens:** [SCR-C04](#scr-c04), [SCR-A01](#scr-a01), [SCR-A02](#scr-a02).

<a id="scr-c06"></a>

### SCR-C06 — Attachments, output and operation status

**Team · Workspace · Core · Proposed design**

Manage evidence and printable documents and recover safely from uncertain operations.

![Proposed screen C06: Attachments, output and operation status](screens/wireframes/C06.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#documents)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#workspace)

**Finance** · [Required controls](CORE_FINANCE.md#reference) · [FC03, FC40](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP02, SP06–07, SP31, SP33, SP58](trading/TRADING_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ08, PJ33, PJ52](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT26, RT55](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR07, CR10, CR19, CR21–22, CR31–32, CR37, CR50, CR55, CR58](crm/CRM_ACCEPTANCE.csv) · Display only the permitted issued snapshot and its delivery history. Separate preview, clipboard copy, acceptance by provider, delivery and unknown outcome.

**Users:** All permitted users.

**Fields:** Attachment [file]; Description [text]; Visibility [scope]; Print template [choice]; Recipient [conditional]; Output version [read-only]; Operation/reference [read-only]; Last confirmed state [read-only]; Issued PDF, source and digest [version]; Legal issuer, company and book or reporting scope [output]; Recipient, statement version, cutoff, issue record and delivery outcome.

**Actions:** Upload; Preview; Print; Export; Send approved output; Check status; Retry same operation; Download diagnostics; Check operation status; Retrieve original; Print marked copy; Check output ownership; Inspect delivery status; Reproduce issued copy.

**Rules:** Sending is an explicit action with recipients visible; Reprints identify version/copy according to document policy; Uncertain timeout checks the original operation before retry; Diagnostic export excludes credentials and unrelated records; File errors do not silently discard the saved document; Check operation before retry and reject changed intent under the same key; Preserve issued data and layout across customer edits; Identify imported copies separately; Bind layout, addresses, files, previews and original delivery to the issuing scope; Reconcile an unknown outcome before sending again.

**States:** Queued; Working; Confirmed; Failed; Outcome unknown; Retry available; Confirmation pending.

**Effects:** Output and recovery status do not independently repost the business document.

**Acceptance:** A lost reply recovers the first result. Reusing the key for €81 after €80 reports a conflict. Retain the original number and draft changes for review (A33/A34/A37). A retry after lost acknowledgement delivers the approved version at most once without reposting.

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Service · F22** · [Checks SV05–06, SV08, SV22, SV26–27, SV45, SV51, SV54, SV57–58](service/SERVICE_ACCEPTANCE.csv) · Separate private evidence from the released report. Show scan, upload, signer, supersession and refusal.

**Requirements:** REQ-F02, REQ-F24, REQ-F26. **Related screens:** [SCR-C04](#scr-c04), [SCR-A05](#scr-a05), [SCR-A07](#scr-a07).

<a id="scr-s01"></a>

### SCR-S01 — Customers and contacts

**Team · Sales · Core · Proposed design**

Maintain customer identity, contacts, addresses, commercial terms and credit defaults.

![Proposed screen S01: Customers and contacts](screens/wireframes/S01.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#masters)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-5) · [SP01–02, SP04, SP30](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-8) · [RT12, RT34](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR03–09, CR13, CR19, CR25, CR29, CR39–42, CR48–49, CR53, CR56–57, CR59–60](crm/CRM_ACCEPTANCE.csv) · Review person-to-party relationships, aliases and local role activation. Show one customer timeline with privacy actions, company and historical site context.

**Users:** Sales; Finance.

**Fields:** *Customer name [text] · Account code [generated/editable before use] · Contacts/addresses [list] · Currency [default] · Price list [lookup] · Payment terms [lookup] · Credit limit [money] · Tax treatment [profile] · Account group/dimensions [finance] · Active/block [status] · Sales pool, sales group, delivery mode, Incoterm and shipping rule [defaults] · Critical date policy and Exclude from payment days [credit] · Group party, company extension and local terms [identity] · Sold-to, bill-to, payer, delivery site, effective address and party version · Relationship purpose, site validity, approved aliases, privacy state and account timeline.

**Actions:** Create · Edit · Add contact/address · Review balance · Place/release hold · Open statement · Review inherited and overridden defaults · Compare local overrides · Propose shared identity · Verify a proposed match and release a site for this company · Review or undo a link, inspect a shared contact and open case history.

**Rules:** Duplicate identity is reviewed rather than silently merged · Historical documents keep their posted names/addresses/profile snapshots · Credit overrides need authority and reason · Deactivation preserves history and open obligations · Payment-days exemption retains the monetary limit · Local credit, accounts and tax remain independent · A shared identity grants no access to another company balance · Check each role, tax and credit setting before use and retain the issued snapshot · Unlink only authorised relationships and preserve shared data and holds.

**States:** Prospect; Active; On hold; Inactive; Site held or superseded.

**Effects:** Master data only; credit limits do not create ledger entries.

**Acceptance:** An address or price-list change affects new eligible documents without rewriting an issued invoice (A32/A35). A new address does not rewrite a confirmed order, output or historic contribution. Two buyers sharing a mailbox remain distinct. Resolving a privacy request leaves the other buyer’s contact and historical documents intact.

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV01, SV11–12](service/SERVICE_ACCEPTANCE.csv) · Resolve reporter, billed party, site, owner, custodian and dated equipment rights separately.

**Requirements:** REQ-F01, REQ-F04, REQ-F05, REQ-F06. **Related screens:** [SCR-S03](#scr-s03), [SCR-S04](#scr-s04), [SCR-S08](#scr-s08), [SCR-F03](#scr-f03), [SCR-P01](#scr-p01), [SCR-S02](#scr-s02).

<a id="scr-s02"></a>

### SCR-S02 — CRM pipeline and activities

**Team · Sales · Core · Proposed design**

Manage enquiries, people, deals, follow-up, customer cases, campaigns and forecasts. Follow each promise to a result.

![Proposed screen S02: CRM pipeline and activities](screens/wireframes/S02.svg)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-5) · [SP02, SP04–05](trading/TRADING_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR01–03, CR05, CR08–30, CR38, CR41–60](crm/CRM_ACCEPTANCE.csv) · Use one native queue with linked pipeline, calendar, inbox, cases, campaigns and historical reports. Keep unattended work visible.

**Users:** Sales · Sales manager · Service operator · Campaign operator · Privacy steward.

**Fields:** Person or organisation and source · Contact, relationship, site and channel permission · Original receipt, responsible queue and owner · Deal type, needs, items and alternatives · Stage, probability, expected close, net value, currency and rate · Next action, appointment and response deadline · Activity, thread, case, campaign and evidence · Loss reason, competitor and reopen history · Issued version, accepted, committed and undecided quantities.

**Actions:** Capture, review matches, qualify or nurture · Assign, transfer or escalate · Schedule, log a call or resolve a case · Review contacts, interests and objections · Prepare campaign and reconcile response · Move stage, record loss or reopen · Create a linked quotation or activate an approved role · Inspect dated forecast and customer history.

**Rules:** Preserve the first valid receipt and original activity · Qualifying a deal never grants credit or a win · Review same-name buyers and shared inboxes · Only binding commitments count as wins · Value each open need once · Recheck objections and grants before release · No duplicate after replay.

**States:** New or assigned · Working · Qualified · Nurture · Disqualified or duplicate · Proposal or negotiation · Partially awarded · Won · Lost or reopened · Overdue or blocked · Offline draft or conflict.

**Effects:** No stock, revenue, GL, receivable or supply demand from pipeline changes. Hand off authorised commercial actions once.

**Acceptance:** Retry the same qualified handover from a second device. One approved customer link, one requested draft and the original timeline survive. A clipboard copy stays due. Suppress a queued message after objection. Reconcile one partial win and the remaining forecast at both cutoffs (A34–35).

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV01–03, SV05, SV07, SV09](service/SERVICE_ACCEPTANCE.csv) · Retain the shared case, correspondence, clocks, resolution and reopening when field dispatch is disabled.

**Requirements:** REQ-F04. **Related screens:** [SCR-S01](#scr-s01), [SCR-S03](#scr-s03), [SCR-F08](#scr-f08), [SCR-S04](#scr-s04), [SCR-S08](#scr-s08), [SCR-A05](#scr-a05), [SCR-C06](#scr-c06), [SCR-O10](#scr-o10).

<a id="scr-s03"></a>

### SCR-S03 — Quotation and pricing review

**Team · Sales · Core · Proposed design**

Prepare a priced offer with options, delivery terms and controlled discounting.

![Proposed screen S03: Quotation and pricing review](screens/wireframes/S03.svg)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-6) · [SP04, SP06–10](trading/TRADING_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-3) · [PJ02, PJ05, PJ09](projects/PROJECT_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR06, CR10, CR14, CR17–18, CR29–35, CR37, CR49–51, CR53, CR56–57, CR59](crm/CRM_ACCEPTANCE.csv) · Bind recipient decisions to the issued revision. Display booked, claimed, free accepted and undecided amounts separately.

**Users:** Sales; Approver.

**Fields:** *Customer/prospect [lookup] · *Quote date/valid until [dates] · Currency/rate [money basis] · *Items/services [lines] · Quantity/UOM [decimal] · Unit price/discount [decimal] · Tax/charges [profile] · Alternatives [optional lines] · Delivery/payment terms [choices] · Issued revision, expiry, currency, quantities accepted and still convertible, outcome channel · Original need, issue digest, recipient authority, option, committed, free accepted and undecided shares.

**Actions:** Save draft; Compare prices; Request approval; Issue quote; Revise; Convert selected lines to order; Issue, supersede, record a decision, convert a remaining share or produce a pro forma.

**Rules:** Expired offers require deliberate revision · Discounts and minimum margin overrides require relevant permission · Alternatives are not duplicated on conversion · Quotation expiry and conversion retain revision history · Accept only the current valid revision and consume each accepted share once · Revalidate the granted issue at server time including direct reads and link retries.

**States:** Draft; Approval required; Issued; Accepted; Expired; Superseded; Lost; Expired, partially converted or replaced.

**Effects:** Commercial commitment only; no actual stock or ordinary GL.

**Acceptance:** Accepted lines convert once with agreed price and lineage; no stock moves at quotation stage (J02/A04). Race acceptance on two channels and block conversion above the accepted amount. A pro forma posts nothing. No customer sees a draft. After acceptance of six from ten and an order for four, two remain available and four undecided. Reject a further three.

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV17–18](service/SERVICE_ACCEPTANCE.csv) · Record the issued revision, authorised scope, payer, limit, validity and approved variation.

**Requirements:** REQ-F04, REQ-F05. **Related screens:** [SCR-S02](#scr-s02), [SCR-S04](#scr-s04), [SCR-S05](#scr-s05), [SCR-C05](#scr-c05).

<a id="scr-s04"></a>

### SCR-S04 — Sales order and mixed exchange

**Team · Sales · Core · Proposed design**

Control partial fulfilment, repeated items and positive sale/negative return lines on one order.

![Proposed screen S04: Sales order and mixed exchange](screens/wireframes/S04.svg)

**Desktop example** · [Compact order entry and spreadsheet validation](screens/desktop/README.md#orders). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Linked workspace** · [Sales order and stock availability](screens/desktop/README.md#split). [Follow the selected line, pin the item or recover a draft](DESKTOP_WORKFLOWS.md#dt09).

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#planning)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-7) · [SW10, SW13–14, SW30](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-8) · [SP02, SP08, SP12–17, SP19, SP26, SP37, SP49, SP52, SP55, SP59](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-7) · [MP10–12, MP16, MP18](production/PRODUCTION_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-8) · [RT43](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR06, CR18, CR33–34, CR36, CR39, CR54, CR57](crm/CRM_ACCEPTANCE.csv) · Allocate only accepted shares or an authorised exception. Recheck concurrent claims, identical items on different lines and already binding awards.

**Users:** Sales; Warehouse; Manager.

**Fields:** *Customer [lookup]; *Order/date [identity]; Currency/payment terms [defaults]; *Signed quantity/UOM [line]; *Item/service [line]; Price/discount/tax [line]; Delivery/return warehouse [conditional]; Original return source [conditional]; Delivery schedule [dates]; Goods/billing/money progress [read-only]; Inherited delivery and sales fields [override history]; Published price version and line eligibility [terms]; Selling and buying company, partner rule, pair and remaining share [intercompany]; Gross ordered, assigned, picked and open shares by immutable line ID; Source share, ordered and base units, schedule, requested and confirmed date, reserved, delivered and open quantities.

**Actions:** Save; Confirm; Reserve; Release to warehouse; Receive return; Create invoice/credit; Cancel remainder; Allocate eligible lines to a Transport Route; Inspect end discount and document layout; Generate or view paired purchase order; Review partner status; Compare site promises and request a split with authority; Recheck supply and credit, amend remaining demand, split schedules or short-close with reason.

**Rules:** Keep +10 and -2 as separate lines and physical operations · Expected returns cannot provide available stock · Cancellation only closes unperformed portions · Apply approved policy to blanket releases and selected drop shipment. Linked intercompany sales are core · Mixed billing follows one configured invoice/credit representation · A blanket release consumes the remaining agreement once and a cancellation restores only the eligible unused quantity · Show remaining demand after all active allocations and holds · Direct delivery cannot consume quantities already committed to another route · Retain deliberate overrides and reporting dimensions · Resolve conflicting order layouts before combined billing · Generate once per approved source share · Link partial shipments, invoices and amendments without reciprocal loops · Never distribute prior fulfilment greedily across identical lines or consume another owner’s balance · Reapprove material changes and release only unused commitments · Allocate only accepted shares or an authorised exception. Recheck concurrent claims, identical items on different lines and already binding awards.

**States:** Draft; Confirmed; On hold; Part fulfilled; Part billed; Completed; Remainder cancelled; Short at selected site; Short, rescheduled or partially fulfilled.

**Effects:** Order/reservation commitments stay distinct from actual goods and invoice effects.

**Acceptance:** Same-item +10 and −2 net to +8. The separate +3 and −3 exchange at equal prices nets to zero. Both retain independent delivery and return tasks and costs (J02/J04/A07). Deliver three from the second of two five-unit lines. Keep five and two open after row reordering. Two rows for the same item at different prices retain independent promises, billing and balances through amendments.

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F04, REQ-F05, REQ-F14. **Related screens:** [SCR-W03](#scr-w03), [SCR-W04](#scr-w04), [SCR-W05](#scr-w05), [SCR-W06](#scr-w06), [SCR-S07](#scr-s07), [SCR-M02](#scr-m02), [SCR-D01](#scr-d01), [SCR-P03](#scr-p03), [SCR-P04](#scr-p04), [SCR-S02](#scr-s02).

<a id="scr-s05"></a>

### SCR-S05 — Prices, discounts and sales agreements

**Team · Sales · Core · Proposed design**

Maintain effective price lists, item/customer relations, promotions, charges and blanket terms.

![Proposed screen S05: Prices, discounts and sales agreements](screens/wireframes/S05.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) · [SW02–03](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-7) · [SP09–12, SP14, SP36](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP16](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-9) · [PJ15](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-8) · [RT06, RT11, RT12, RT15, RT34, RT35](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR35, CR37–38](crm/CRM_ACCEPTANCE.csv) · Retain signed terms, release consumption, representative attribution and one renewal review per eligible notice window.

**Users:** Sales manager; Finance.

**Fields:** *Rule/name [text]; *Valid dates [range]; Customer/group [relation]; Item/group/variant [relation]; Currency/UOM [basis]; Quantity breaks [decimal]; Price/discount [decimal]; Priority/combinability [policy]; Exclusions [relations]; Approval limit [money]; Agreement ceiling, released and available [quantities]; Valid dates and priority [policy]; Trade Agreement Journal and matrix [revision]; End discount eligibility [row]; Group applicability, effective version and company override [terms]; Effective version, eligible price candidates, priority, concession, promotion usage and agreement balance.

**Actions:** Create version; Simulate price; Review conflicts; Approve; Activate; Expire; Review blanket releases; Explain rejected price; Simulate matrix; Approve journal; Publish complete version; Simulate across permitted companies; Explain the price waterfall, preview a release and publish with approval.

**Rules:** Specific/group/default precedence is explicit · Stacking and rounding have a declared policy · Existing confirmed price commitments require explicit repricing · Rebate eligibility is separate from invoice discounting · Resolve price and discount precedence, currency, validity and rounding before freezing the accepted revision · Use the posting evaluator · Apply the end discount to eligible discounted lines with per-line rounding · Preserve original terms for credits and offline sales · Show the winning version per company · Protect issued prices when a group list changes · Distinguish blank and authorised zero, cap combined discounts and preserve rounding shares · Retain signed terms, release consumption, representative attribution and one renewal review per eligible notice window.

**States:** Draft; Approved; Scheduled; Active; Expired; Superseded; Publication blocked; Conflicting price or exhausted agreement.

**Effects:** Configuration only until a document uses the resolved version.

**Acceptance:** A simulation explains the selected price and rejected competing rules and reproduces the order total (F05/A32). Reproduce the net and tax basis from the approved version after a price change.

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV13, SV17](service/SERVICE_ACCEPTANCE.csv) · Explain warranty and agreement precedence, units remaining and review of a revised term.

**Requirements:** REQ-F04, REQ-F05. **Related screens:** [SCR-S03](#scr-s03), [SCR-S04](#scr-s04), [SCR-R01](#scr-r01), [SCR-F03](#scr-f03), [SCR-O11](#scr-o11), [SCR-S02](#scr-s02).

<a id="scr-s06"></a>

### SCR-S06 — Credit control and fulfilment/billing queue

**Team · Sales · Core · Proposed design**

Review credit exposure and convert eligible delivery portions into invoices without duplicate work.

![Proposed screen S06: Credit control and fulfilment/billing queue](screens/wireframes/S06.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#planning)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#credit)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-9) · [SP16–18, SP21–22, SP57](trading/TRADING_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR36, CR40](crm/CRM_ACCEPTANCE.csv) · Show the credit hold and promise without adding open forecast. Refresh site, exposure, due terms and available supply before release.

**Users:** Sales manager; Finance; Sales.

**Fields:** Customer/date/status [filters]; Credit limit/exposure [read-only]; Due/overdue/ordered/delivered [separate measures]; Ready lines [selection]; Billing quantity [decimal]; Hold reason [text]; Override [permission]; Consolidation basis [choice]; Due and critical dates, invoice tolerance and days exemption [policy]; Exposure, rule, stage, scope and release expiry [decision]; Local limit, group decision, rate and commitment [credit]; Exposure by stage, oldest overdue, local and shared limits, grace, exceptions and hold owner.

**Actions:** Review hold; Approve release; Open order; Select delivery portions; Preview invoice; Create invoice; Send reminder; Open readiness for the selected route; Compare proposed policy; Grant one-use release; Recheck free-text billing; Compare authorised group exposure; Compare policy, submit or approve a bounded release and inspect outstanding demand.

**Rules:** Exposure components and treatment of unbilled deliveries are profile-defined · Revalidate available-to-bill quantity at commit · Consolidation preserves every original line · Credit release is not stock allocation · Reminders show selected recipients and content · When billing already exposed goods replace the corresponding unbilled exposure without counting it twice · Refresh route readiness after a credit decision · Recheck each eligible billing share before generation · Check order, dispatch and billing separately · A days exemption never bypasses the limit · Reject changed or consumed releases · Enforce both policies when configured and reserve headroom atomically · A local exception cannot release a group hold · Recheck exposure when progressing a line and consume an override once · Show the credit hold and promise without adding open forecast. Refresh site, exposure, due terms and available supply before release.

**States:** Ready; Credit hold; Awaiting goods; Part billed; Exception; Cleared; Comparison only; Release consumed; Held, expired release or awaiting supply.

**Effects:** Queue selection alone has no effect; invoice creation uses the canonical billing operation.

**Acceptance:** Two users cannot bill the same remaining delivery portion twice, even with separate requests (A05/A09/A34). Race two releases at one limit. Only authorised demand proceeds and every hold has an owner.

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F04, REQ-F05, REQ-F06, REQ-F14. **Related screens:** [SCR-S04](#scr-s04), [SCR-W05](#scr-w05), [SCR-S07](#scr-s07), [SCR-S08](#scr-s08), [SCR-D01](#scr-d01), [SCR-S02](#scr-s02).

<a id="scr-s07"></a>

### SCR-S07 — Customer invoice, cash sale and credit

**Team · Sales · Core · Proposed design**

Issue invoices, cash sales and credits, including free-text billing with a separate income account and VAT choice on each line.

**Studio example** · [Sales user with credit review](studio/Atlas_Sales_User.png). The linked decision appears within the authorised invoice. The developer controls stay in [Atlas Studio](#scr-a02).

![Proposed screen S07: Customer invoice, cash sale and credit](screens/wireframes/S07.svg)

**Desktop example** · [Invoice beside its detached transaction inquiry](screens/desktop/README.md#windows). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#billing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Finance** · [Required controls](CORE_FINANCE.md#trading) · [FC09, FC10, FC12](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW16, SW28, SW33](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP11, SP13, SP18, SP21–26, SP31, SP54, SP56–57](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP37, MP39](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-13) · [FA36–39, FA56](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ25–33, PJ39, PJ41, PJ54, PJ56](projects/PROJECT_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR28, CR39, CR43–44](crm/CRM_ACCEPTANCE.csv) · Link the original commissioned and attributed sale to posted corrections using its original split. Exclude unrelated payment and rebate amounts.

**Users:** Sales; Finance; Cashier where enabled.

**Fields:** *Customer [lookup]; *Document kind [stock, service, cash, credit or free text]; *Accounting/document dates [dates]; *Lines [source allocations or direct]; Signed quantity/price [decimals]; Tax/discount/charges [details]; Goods action [conditional]; Original invoice/reason [credit]; Payment now [optional]; Totals/progress [read-only]; Description, income account and dimensions [free text]; Rate, discount, tax code and inclusive flag [per line]; Receivable, due date, external reference and original row [links]; Unapplied credit and live outstanding [balance]; Issuing company, supplier bill share and pair [intercompany]; Source invoice row, undelivered or unbilled share, creditable tax and original value; Original delivery share and interim balance by line; Delivered and unbilled share, service period, tax split, instalments, invoice issuer and original reference.

**Actions:** Save draft; Preview; Post invoice; Post credit; Record payment; Print/send; Open correction; View transactions; New Free Text Invoice; New Free Text Credit Note; Allocate or undo; Request small-balance write-off; View owned voucher; Retrieve issued PDF; Inspect linked bill and correction; Compare credit basis; Trace settlement; Inspect billed share and issue owner; Split or consolidate eligible deliveries, bill a service, issue a linked partial credit or trace the original.

**Rules:** Already delivered goods are not issued again · Price-only credit has no goods action · A paid invoice credit becomes available credit until allocated/refunded · Combined sale/payment uses one recoverable operation · Mixed invoice or linked credit follows the chosen document policy exactly once · Free-text mode requires no item, order or delivery · No stock, COGS or automatic ordinary rebate on item-free rows · Use one balanced voucher and one independent customer open item · Validate remaining net and tax under lock · An original reference alone does not settle a credit · Resolve downstream links before cancellation · Validate tax, periods and numbering in the issuer · Keep free-text and goods evidence separate · Keep price-only and item-free credits separate from physical returns · Already delivered goods are never issued a second time. Free-text credits have no stock effect · Keep free-text entries item-free and separate invoicing, goods acceptance, payment and refund · Link the original commissioned and attributed sale to posted corrections using its original split. Exclude unrelated payment and rebate amounts.

**States:** Draft; Approval required; Posting; Issued; Part paid; Paid; Credit available; Reversed; Unallocated credit; Written off; Amended; Over-credit blocked; Awaiting remaining delivery; Part billed, disputed or corrected.

**Effects:** Post income, tax and AR once. Keep authorised goods and payment operations separate. Free-text charges never move stock.

**Acceptance:** Verify direct and staged billing without repeat stock. Post a €168 free-text invoice. Apply €59 credit and €100 receipt for €9 due. Undo only the receipt allocation and verify €109 due plus €100 unapplied (Q03/Q05/A26). A 59 credit against the Q03 free-text invoice reverses 50 income and 9 tax with no stock movement. Bill four of six delivered at €10 cost and leave €20 delivered unbilled. Bill identical items from different deliveries at their own agreed prices. Reconcile interim, tax, cost and receivables.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV18, SV31–34, SV39, SV57](service/SERVICE_ACCEPTANCE.csv) · Use only approved, unclaimed quantities and preserve zero rate. Do not issue stock twice.

**Requirements:** REQ-F04, REQ-F06, REQ-F10, REQ-F14. **Related screens:** [SCR-S04](#scr-s04), [SCR-W06](#scr-w06), [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-C04](#scr-c04), [SCR-S06](#scr-s06), [SCR-C06](#scr-c06), [SCR-F04](#scr-f04), [SCR-P05](#scr-p05), [SCR-S02](#scr-s02).

<a id="scr-s08"></a>

### SCR-S08 — Customer account, recurring billing and collections

**Team · Sales · Core · Proposed design**

View dated outstanding balances, subscriptions/recurring schedules and collections history.

![Proposed screen S08: Customer account, recurring billing and collections](screens/wireframes/S08.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#billing)

**Finance** · [Required controls](CORE_FINANCE.md#reference) · [FC15, FC19, FC38, FC40](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP13, SP24, SP27, SP30, SP51](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-8) · [RT32, RT45](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR39–40, CR59](crm/CRM_ACCEPTANCE.csv) · Open the authorised customer timeline at the requested cutoff. Link promises, credits, receipts and disputed balances without offsetting supplier amounts.

**Users:** Sales; Finance.

**Fields:** *Customer [lookup]; *As-of date [date]; Due-date basis [choice]; Invoices/credits/advances [read-only]; Recurring schedule [frequency/date]; Terms/instalments [schedule]; Reminder history [read-only]; Disputed amounts [reason]; Free-text balances and unused credit [account]; Service interval, rate revision, billing date, dispute, unused credit and reminder status; Schedule version, billed interval, due share, unapplied credit, rebate and refund reference.

**Actions:** Open statement; Match receipt/credit; Create reminder; Generate due recurring draft; Pause schedule; Export statement; View original and credit allocations; Review proration; Recheck reminder; Preview an as-of statement, retry a run, allocate or request a refund.

**Rules:** Historical outstanding reverses the effect of settlements after the cutoff · Recurring jobs use period/source identity to avoid duplicates · Disputes do not silently change the ledger · Reminder and billing recipients are explicit · Explain any difference between invoice due and net customer position · Recheck current eligibility at delivery without rewriting the issued statement · Protect period uniqueness and show credits and later allocations separately · Open the authorised customer timeline at the requested cutoff. Link promises, credits, receipts and disputed balances without offsetting supplier amounts.

**States:** Current; Overdue; Disputed; Credit available; Schedule active; Paused; Generation failed; Reminder suppressed; Paused, unapplied or partially settled.

**Effects:** Statements are views; generated billing/payment/settlement effects use their owning commands.

**Acceptance:** An invoice paid after the selected date still appears outstanding at that date and a repeated recurring run creates no second invoice (A27/A34). Billing 10 days of a 30-day cycle at 90 produces exactly one 30 charge even after interruption. A lost reply cannot rebill an interval. Later receipts do not change the earlier statement.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Service · F22** · [Checks SV14, SV33](service/SERVICE_ACCEPTANCE.csv) · Distinguish deposits, posted service charges, recovery and unpaid customer balances by cut-off.

**Requirements:** REQ-F04, REQ-F06, REQ-F09, REQ-F23. **Related screens:** [SCR-S07](#scr-s07), [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-F08](#scr-f08), [SCR-S02](#scr-s02).

<a id="scr-p01"></a>

### SCR-P01 — Suppliers and purchasing defaults

**Team · Purchasing · Core · Proposed design**

Maintain supplier identities, contacts, ordering terms and payable defaults.

![Proposed screen P01: Suppliers and purchasing defaults](screens/wireframes/P01.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#masters)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-5) · [SP01, SP03, SP43, SP48](trading/TRADING_ACCEPTANCE.csv)

**Users:** Purchasing; Finance.

**Fields:** *Supplier name [text]; Supplier code [identity]; Addresses/contacts [lists]; Currency/terms [defaults]; Tax treatment [profile]; Payment details [restricted]; Item/vendor references [relations]; Approval/block status [choice]; Account group [finance]; Shared party identity, reciprocal customer and company overrides [relationship]; Approved categories, compliance status, settlement currency, beneficiary version and performance window.

**Actions:** Create; Edit; Validate payment detail change; Review performance; Open payable statement; Review supplier extension; Qualify a source, request a payee change or inspect a score.

**Rules:** Bank detail changes are audited and independently approved where configured; Historical bills retain posted snapshots; Blocked suppliers retain open balances; Duplicate supplier identities are reviewed; A change of bank details requires fresh approval of affected payments; Local bank changes, control accounts and settlement rights require local authority; Require independent verification and stop affected payments after a change.

**States:** Draft; Active; On hold; Inactive; Unverified payee or suspended supplier.

**Effects:** No financial posting from master changes.

**Acceptance:** An unauthorised purchaser cannot alter payment details or view restricted finance fields (A35). A changed beneficiary invalidates an earlier proposal. Performance measures drill to eligible events.

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Requirements:** REQ-F01, REQ-F07, REQ-F08. **Related screens:** [SCR-P02](#scr-p02), [SCR-P03](#scr-p03), [SCR-P05](#scr-p05), [SCR-M04](#scr-m04), [SCR-S01](#scr-s01).

<a id="scr-p02"></a>

### SCR-P02 — Requests, RFQs and supplier comparison

**Team · Purchasing · Core · Proposed design**

Turn demand into approved buying decisions and compare equivalent supplier offers.

![Proposed screen P02: Requests, RFQs and supplier comparison](screens/wireframes/P02.svg)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-7) · [SW06, SW12, SW19](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-12) · [SP19, SP32–35, SP48, SP57](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-8) · [MP14–15, MP17, MP26](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA05](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ10–11](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Requester; Purchasing; Approver.

**Fields:** *Request purpose [choice]; *Needed date [date]; *Items/services and quantities [lines]; Warehouse/project [conditional]; Budget [read-only]; Suppliers [list]; Quote currency/UOM/lead time [comparables]; Approval reason [text]; Demand and budget reference, invitation version, quote validity, comparable cost, pack, capacity and award shares.

**Actions:** Submit request; Approve; Send RFQ; Record quote; Compare normalised offers; Award; Create purchase order; Open purchase demand; Request, invite, normalise offers, split an award and release unused funds.

**Rules:** Comparison exposes currency/UOM assumptions; Partial awards cannot exceed unfulfilled approved demand without authority; Sending requests does not commit stock or payables; Supplier scores retain calculation basis; Transfer and issue demand uses W07. Planning and subcontract routes are required for factory qualification; Protect sealed responses and recheck aggregate commitments and limits.

**States:** Draft; Submitted; Approved; RFQ sent; Offers received; Part awarded; Closed; Awaiting response, incomparable or partly awarded.

**Effects:** Demand/commitment only; actual GL depends on separately activated commitment policy.

**Acceptance:** Compare converted offers, split approved demand and retry the award without duplicate commitments. Trace the winning supplier, amounts and units (F07/F12/A05/A34). Compare offers in different units and currencies. Block excess award and duplicate purchase creation.

**Worked checks** · [Q01](WORKED_ACCEPTANCE_CASES.md#q01) · [Q04](WORKED_ACCEPTANCE_CASES.md#q04)

**Requirements:** REQ-F07. **Related screens:** [SCR-P01](#scr-p01), [SCR-P03](#scr-p03), [SCR-O01](#scr-o01), [SCR-W07](#scr-w07).

<a id="scr-p03"></a>

### SCR-P03 — Purchase order

**Team · Purchasing · Core · Proposed design**

Order stock, services or assets with staged receipts, approvals and matching tolerances.

![Proposed screen P03: Purchase order](screens/wireframes/P03.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-6) · [SW06, SW13, SW32](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-13) · [SP15–16, SP35–37, SP49, SP52, SP55](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP18](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA05](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ10–11, PJ20](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-12) · [RT10](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Purchasing; Approver.

**Fields:** *Supplier [lookup]; *Dates/currency [basis]; *Item/service/asset lines [type]; *Quantity/UOM [decimal]; Price/discount/charges [decimal]; Receiving warehouse [conditional]; Receipt/invoice tolerances [profile]; Requested delivery [schedule]; Goods/billing/payment [read-only]; Supplier agreement and unused limit [conditional]; Partner, order pair, transfer price, unit, FX and ownership point [policy]; Supplier agreement and remaining commitment, acknowledged quantities, schedule, delivery site and revision.

**Actions:** Save; Approve; Confirm/send; Receive; Match bill; Change remaining schedule; Cancel remainder; Release against supplier agreement; Generate or match sales order; Open linked demand; Release, confirm supply, revise a remainder, expedite or short-close.

**Rules:** Received or billed portions cannot be erased by editing the order; Service acceptance and asset destination are explicit; Charge debit/credit treatment comes from configured policy; Excess receipts and price overrides require reason/authority; Check expiry, concurrent releases and original limit on release and cancellation; A buyer can initiate the same pair without creating a second order cycle; Reapprove material changes without changing received or invoiced shares.

**States:** Draft; Awaiting approval; Ordered; Part received; Part billed; Complete; Closed remainder; Awaiting confirmation, changed or overdue.

**Effects:** Purchase commitments stay separate from actual receipt, cost, payable and payment events.

**Acceptance:** One order supports two receipts and a partial supplier invoice while retaining exact remaining quantities (J03/A05). Show the original and revised promise. A repeated confirmation consumes the agreement once.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Service · F22** · [Checks SV20, SV44](service/SERVICE_ACCEPTANCE.csv) · Authorise subcontract work against a job and approved limit. Track custody separately.

**Requirements:** REQ-F07, REQ-F08. **Related screens:** [SCR-P04](#scr-p04), [SCR-P05](#scr-p05), [SCR-P06](#scr-p06), [SCR-W01](#scr-w01), [SCR-S04](#scr-s04).

<a id="scr-p04"></a>

### SCR-P04 — Goods receipt and service acceptance

**Team · Purchasing · Core · Proposed design**

Record actual accepted/rejected receipts and service acceptance against orders or authorised direct receipts.

![Proposed screen P04: Goods receipt and service acceptance](screens/wireframes/P04.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-6) · [SW06–08, SW21, SW32](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-14) · [SP38–39, SP44](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP15, MP38](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA06, FA08](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ11, PJ20](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-12) · [RT10](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse; Purchasing; Quality.

**Fields:** *Supplier/source [lookup]; *Goods date [date]; *Received quantity/UOM [line]; Accepted/rejected quantity [line]; Warehouse/location/status [dimensions]; Batch/serial/expiry [conditional]; Provisional unit cost [policy/default]; Supplier reference [text]; Inspection [conditional]; Partner dispatch, transit owner, lot and remaining quantity [receipt]; Supplier custody, acceptance split, title event and unresolved dock quantity; Received, held, accepted and rejected quantities, ownership, lot and service milestone.

**Actions:** Scan/select; Split accepted/rejected; Record receipt; Create inspection; Print receipt; Open matching bill; View transactions; Compare expected and received goods; Record accepted, held and rejected goods separately; Record a split receipt, send for inspection or certify a service.

**Rules:** Rejected goods remain physically traceable in an ineligible location/status; Receipt can create configured accounting before an invoice; Received quantities are revalidated concurrently; Service acceptance creates no fictitious item stock; Record the original provisional amount against each accepted receipt line independently of the bill; Require physical receipt evidence; Track transit and shortages by paired line; Unowned rejections create no acquisition. Block over-receipt without authorised tolerance; Respect cumulative tolerances and require independent acceptance for services.

**States:** Draft; Needs inspection; Part accepted; Received; Reversal requested; Awaiting handback; Awaiting inspection, rejected or certified.

**Effects:** Actual stock/acceptance once, plus configured provisional valuation and accrual entries.

**Acceptance:** Receive 100 at provisional 10 and later bill 40 at 12: value becomes 1,080, not 1,480 (A06/A11). Of 82 arriving on an order of 100, own 80, leave 20 open and track two supplier-owned rejects. Rejected shares cannot be paid as accepted goods. A service certificate creates no stock.

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Service · F22** · [Checks SV20, SV44](service/SERVICE_ACCEPTANCE.csv) · Accept the actual repair quantity and condition. Keep a disputed balance open.

**Requirements:** REQ-F07, REQ-F08, REQ-F14. **Related screens:** [SCR-P03](#scr-p03), [SCR-P05](#scr-p05), [SCR-W02](#scr-w02), [SCR-W10](#scr-w10), [SCR-O08](#scr-o08), [SCR-C04](#scr-c04), [SCR-W05](#scr-w05).

<a id="scr-p05"></a>

### SCR-P05 — Supplier bill and receipt matching

**Team · Purchasing · Core · Proposed design**

Match supplier invoices to one or more receipts, or record direct service/asset/stock bills.

![Proposed screen P05: Supplier bill and receipt matching](screens/wireframes/P05.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#controls)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Finance** · [Required controls](CORE_FINANCE.md#trading) · [FC11, FC14, FC15, FC25](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW32–33, SW50](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-15) · [SP16, SP39–44, SP47, SP49, SP51, SP54, SP56–57, SP59](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-19) · [MP38, MP44](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA06–08, FA12, FA26–27, FA39–40, FA56](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ11, PJ17, PJ20, PJ22, PJ39–41, PJ56](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Finance; Purchasing with permission.

**Fields:** *Supplier/reference [lookup/text]; *Document/accounting/due dates [dates]; *Currency/rate [basis]; Receipt portions [allocations]; Quantity/unit price [lines]; Tax/recoverability [profile]; Freight/other charges [lines]; Capitalise/expense basis [configured]; Differences [read-only]; Supplier rule and attachment duplicate [capture]; Beneficiary and source VAT [rebate payable]; Partner invoice, matched share and discrepancy [intercompany]; Original receipt share, bill reference, settled amount, supplier statement balance and difference; Original unrelieved quantity and amount by receipt line; External identity, source receipt or certificate, accrued value, prior matches, remaining quantity, tolerance and held amount.

**Actions:** Capture bill; Select receipts; Review tolerance; Preview accounting; Post; Schedule payment; Link cost source; View transactions; Route capture for review; Inspect origin of payable; Match approved counterpart; Resume a blocked bill; Trace original accrual; Compare supplier statement; Explain the price difference and its destinations; Allocate across receipts, inspect the variance, park, dispute and release an approved share.

**Rules:** Supplier/reference duplicate checks allow explicit reviewed exceptions; Matching goods does not receive them twice; Only billed portions relieve receipt accrual; Invoice-before-goods uses an explicitly enabled policy; Separate recoverable tax from inventory cost; Match supplier identity and reference across both imports and entry; Separate amount cleared from bill value, variance, tolerance, residual and exceptional approval; Human approval before posting; Do not duplicate a supplier obligation on retry; Preserve local invoice numbering, tax, locks and AP; Show a blocked counterpart without repeating the sale; Unpaid approved expenses create a settleable item with one owner; Release the attributable accrual and assign the final rounding balance once; Clear each original accrual proportionally and split cost changes between remaining stock and expense.

**States:** Draft; Matching; Difference approval; Ready; Posted; Part paid; Paid; Reversed; Unmatched supplier item; Quantity mismatch; Unmatched, part disputed or awaiting goods.

**Effects:** Payable/tax and configured expense, accrual relief or value adjustments with receipt allocations.

**Acceptance:** A bill spanning two receipts clears only matched accrual and explains any price and charge differences (J03/A05/A06). A 480 bill clears 400 original receipt accrual and adds 80 to value under the agreed policy. A €480 bill on 40 of 100 at provisional €10 clears €400, increases value €80 and leaves €600 GRNI. For 100 received at 10 and 40 billed at 12, leave 600 accrued and stock worth 1,080 before sales. A duplicate cannot post twice.

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q14](WORKED_ACCEPTANCE_CASES.md#q14)

**Service · F22** · [Checks SV44](service/SERVICE_ACCEPTANCE.csv) · Match the supplier charge to the accepted repair. Exclude duplicate technician cost.

**Requirements:** REQ-F08, REQ-F10, REQ-F15. **Related screens:** [SCR-P04](#scr-p04), [SCR-P06](#scr-p06), [SCR-M01](#scr-m01), [SCR-M04](#scr-m04), [SCR-W12](#scr-w12), [SCR-C04](#scr-c04), [SCR-R03](#scr-r03), [SCR-A05](#scr-a05), [SCR-S07](#scr-s07).

<a id="scr-p06"></a>

### SCR-P06 — Supplier return, credit and landed costs

**Team · Purchasing · Core · Proposed design**

Handle goods sent back, supplier credits and late cost allocation as related but independent operations.

![Proposed screen P06: Supplier return, credit and landed costs](screens/wireframes/P06.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Finance** · [Required controls](CORE_FINANCE.md#trading) · [FC11, FC12, FC16](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW29, SW37](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP45–46](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA09](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ20](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Purchasing; Warehouse; Finance.

**Fields:** *Action [return/credit/cost]; *Supplier/source [lookup]; Eligible return quantity [read-only]; Actual quantity/location [conditional]; Credit amount/reason [conditional]; Cost-source amount [conditional]; Receipt allocation basis [quantity/value/weight/manual]; Already allocated [read-only]; Original paired share, remaining amount and quantity [correction]; Source cost share, prior credited amount, recoverable tax and separate refund; Return cost, supplier credit, carrier charge and consumed share; Original lot and layer, expected credit, cost allocation basis, rejected share and recovery state.

**Actions:** Dispatch return; Record credit; Allocate credit/refund; Allocate landed cost; Preview differences; Post authorised action; View transactions; Reconcile linked return and commercial credit; Show unallocated credit; Trace return cost; Reconcile shipment value to supplier credit and variance; Return goods, request or apply a debit, reconcile supplier credit and allocate a late charge.

**Rules:** Return carrying value can differ from supplier credit; Cost already allocated cannot be consumed again under another run; Fully sold stock can receive later cost in COGS; Supplier credit does not imply goods returned or cash refunded; Manual allocations must conserve the source total; Check outstanding goods and money independently in both companies; A supplier credit does not imply a cash refund or a physical return; Supplier handback of unowned rejects clears custody only; Separate physical return, financial correction and settlement and preserve the closed-period trail.

**States:** Draft; Goods returned; Awaiting credit; Credit available; Cost partly allocated; Complete; Refund remains open; Credit difference open; Awaiting credit or partially recovered.

**Effects:** Separate authorised goods, credit, settlement/refund and value-only cost events.

**Acceptance:** A restocking fee is explained separately and a repeated freight allocation adds no second cost (J05/J07/A12/A27). Reversing a credit restores the eligible source share once and keeps the bank unchanged. Two units costing €24 and a €22 supplier credit leave €2 in the configured variance account. Reconcile supplier credit and return in either order. Trace a late charge to inventory and sold units.

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05)

**Service · F22** · [Checks SV16](service/SERVICE_ACCEPTANCE.csv) · Link an external return or supplier credit to its receipt, unit and recovery claim.

**Requirements:** REQ-F08, REQ-F14, REQ-F15. **Related screens:** [SCR-P05](#scr-p05), [SCR-W06](#scr-w06), [SCR-W12](#scr-w12), [SCR-M02](#scr-m02), [SCR-C04](#scr-c04).

<a id="scr-m01"></a>

### SCR-M01 — Money received and payments

**Team · Money · Core · Proposed design**

Record receipts, supplier payments, advances, refunds and split payment methods.

![Proposed screen M01: Money received and payments](screens/wireframes/M01.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#billing)

**Finance** · [Required controls](CORE_FINANCE.md#items) · [FC04, FC14, FC16, FC17, FC22, FC23](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP21, SP23, SP27](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-13) · [FA33, FA36](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ32](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-16) · [RT20, RT31, RT33, RT36](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance; Cashier; Collections operator.

**Fields:** *Direction/type [choice]; *Party or authorised account [lookup]; *Date [date]; *Amount/currency [decimal]; *Cash/bank/clearing source [lookup]; Method/reference [text]; Allocations [optional]; Fees/discounts [conditional]; Available credit [read-only]; Free-text open item and owned voucher [payment target]; Party type, cash leg, original obligation, applicable credit, method and amount available.

**Actions:** Record receipt; Record payment; Record advance; Refund available credit; Preview; Print acknowledgement; View transactions; Refresh amount due; Check settlement eligibility; Inspect pending result.

**Rules:** Money movement and allocation are separate; Overpayments remain unapplied unless allocated explicitly; Refund limits consider prior refunds and credits under concurrency; A credit note alone is not a bank payment; Split tenders sum to the confirmed amount; A receipt and a later bank match cannot create a second collection; Reject a second receipt against a settled balance; A combined payment and allocation is atomic and only server-supported targets may be selected.

**States:** Draft; Approval required; Confirmed; Unapplied; Part allocated; Allocated; Reversed; Payment outcome unknown.

**Effects:** Cash/bank/clearing and party/account entries, plus only explicitly selected settlement effects.

**Acceptance:** Two concurrent refunds cannot consume the same available credit; retries create one money event (A08/A09/A27). A failed combined request creates no orphan receipt. Previously received cash remains available after a failed match.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03)

**Service · F22** · [Checks SV34](service/SERVICE_ACCEPTANCE.csv) · Allocate each receipt or payment to the right customer, supplier or recovery balance.

**Requirements:** REQ-F09, REQ-F10. **Related screens:** [SCR-M02](#scr-m02), [SCR-M03](#scr-m03), [SCR-S08](#scr-s08), [SCR-P05](#scr-p05), [SCR-D03](#scr-d03), [SCR-C04](#scr-c04).

<a id="scr-m02"></a>

### SCR-M02 — Match payments, credits and advances

**Team · Money · Core · Proposed design**

Allocate balances to invoices and undo allocations with dated history.

![Proposed screen M02: Match payments, credits and advances](screens/wireframes/M02.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#billing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Finance** · [Required controls](CORE_FINANCE.md#items) · [FC04, FC14–FC19, FC36](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW28](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP13, SP25, SP27, SP46–47, SP56](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-13) · [FA38](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-11) · [PJ17, PJ30, PJ32, PJ40](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-16) · [RT27, RT31, RT32, RT41](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance; Collections operator.

**Fields:** *Party [lookup]; *Settlement date [date]; Open invoices/credits/advances [selection]; *Allocated amount [per target]; Currency/rate [basis]; Discount/write-off [permission]; Remaining/unapplied [read-only]; Reason [conditional]; Credit reason and allocated amount [separate]; Partner receipt, payment and unmatched amount [reconciliation]; Instalment, due date, signed match, amount still applied, unused cash, hold, effective date and recorded sequence.

**Actions:** Suggest matches; Allocate; Apply advance; Preview discount/FX; Undo selected allocation; Open statement; Undo allocation without reversing cash; Inspect rebate statement link; Match reciprocal open items; Undo part of match; Inspect historical balance.

**Rules:** Remaining balance is rechecked at commit; Allocation has no stock effect; Different currencies require the configured conversion/FX policy; Undo respects dependent allocations and period restrictions; Historic balances include settlements only when effective; Include only allocations and reversals effective at the selected cutoff, with separate unapplied amounts; Match free-text open items directly; Adoption of an issued rebate credit and allocation of customer AR are distinct; Cross-company matching never creates cash or transfers a settlement to another book; Undo cannot exceed its live share or move cash. Separate amounts open from amounts due net of credits.

**States:** Unallocated; Part allocated; Settled; Undo pending; Reversed allocation; Residual changed.

**Effects:** Dated settlement links and applicable FX/discount/tax/write-off entries; no duplicate cash posting.

**Acceptance:** Historical outstanding is correct before and after a dated allocation and its later reversal (A27/A31). Apply 60 to 100 and undo 20. Show 60 open, 20 unused and 40 net for both sales and purchases.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Service · F22** · [Checks SV16, SV33–34](service/SERVICE_ACCEPTANCE.csv) · Reconcile partial settlement and reversal back to the original service document.

**Requirements:** REQ-F09, REQ-F06, REQ-F08. **Related screens:** [SCR-M01](#scr-m01), [SCR-S08](#scr-s08), [SCR-P05](#scr-p05), [SCR-F06](#scr-f06).

<a id="scr-m03"></a>

### SCR-M03 — Bank import and reconciliation

**Team · Money · Core · Proposed design**

Compare statement and book transactions and resolve unmatched money without duplicate booking.

![Proposed screen M03: Bank import and reconciliation](screens/wireframes/M03.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#finance)

**Finance** · [Required controls](CORE_FINANCE.md#bank) · [FC20–FC23](finance/FINANCE_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-16) · [RT41, RT42, RT49, RT50, RT56, RT59](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance.

**Fields:** *Bank account [lookup]; *Statement/date range [file/scope]; Opening/closing balance [money]; Imported reference [read-only]; Book candidates [selection]; Match amounts [decimal]; Fee/adjustment [conditional]; Reconciliation difference [read-only]; Worksheet transfer ID [where selected]; Book cash leg, statement version, source identity, bank date, split amount and uncleared item.

**Actions:** Import; Review duplicate lines; Suggest match; Split/multi-match; Create missing receipt/payment; Reconcile; Undo match; Match posted transfer; Group and split matches; Reopen reconciliation.

**Rules:** Import identity prevents duplicate statements/lines; Matching existing entries does not post money again; Rule suggestions need review under policy; Reconciliation preserves statement provenance and cutoff; Difference cannot be hidden with an unexplained balancing line; Matching an existing worksheet entry must never post it again; Include every qualifying cash GL leg and never post twice from a bank import.

**States:** Imported; Unmatched; Suggested; Part matched; Reconciled; Exception; Unexplained difference.

**Effects:** Match links only unless a distinct authorised missing-transaction command is selected.

**Acceptance:** Reimporting the same statement and matching a posted receipt leaves cash and GL unchanged (A28/A31). A statement of 1,075 less a pending 100 payment agrees with 975 in the book after duplicate import.

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F09, REQ-F23, REQ-F24. **Related screens:** [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-M04](#scr-m04), [SCR-F08](#scr-f08).

<a id="scr-m04"></a>

### SCR-M04 — Payment runs, deposits and cash transfers

**Team · Money · Core · Proposed design**

Prepare due payments, cash deposits, ordinary cheque tracking and bank/cash transfers.

![Proposed screen M04: Payment runs, deposits and cash transfers](screens/wireframes/M04.svg)

**Finance** · [Required controls](CORE_FINANCE.md#bank) · [FC16, FC17, FC21, FC22, FC37, FC40](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP03, SP43, SP47, SP58–59](trading/TRADING_ACCEPTANCE.csv)

**Users:** Finance; Payment approver.

**Fields:** *Operation [payment run/deposit/transfer]; *Date/source account [basis]; Destination account/payee [conditional]; Due documents [selection]; *Amount/currency [decimal]; Method/bank details [restricted]; Approval [status]; Instrument/reference [conditional]; Guarantee issuer, beneficiary and reference [conditional]; Amount, currency, dates, reminder and release evidence [conditional]; Approved beneficiary version, instrument, transfer in transit, financing liability and external status.

**Actions:** Propose payments; Review payees; Approve batch; Generate supported payment file; Confirm execution; Deposit; Transfer; Cancel unexecuted instruction; Register guarantee; Review expiry; Release guarantee; Reconcile unknown result; Trace instrument replacement.

**Rules:** A payment instruction/file is not confirmation of bank execution; Maker/checker and bank-detail controls apply; Deposit clears the selected cash/driver balance without recollecting it; Cross-company central settlement and specialist negotiable instruments are deferred; Guarantee reference is unique in the business; Tracking and authorised release have no cash or journal effect; Sending, printing and expiry cannot alone create money. A beneficiary change requires renewed approval.

**States:** Proposed; Approved; Submitted; Execution uncertain; Executed; Rejected; Reversed; Active guarantee; Expiring guarantee; Expired guarantee; Released guarantee; Uncertain instruction.

**Effects:** Approved execution posts cash/bank/clearing once; proposals and files alone do not.

**Acceptance:** A failed/retried batch and a later bank import reconcile to one payment per intended instruction (A28/A34). A duplicate 80 assignment fails. Separate 80 repayment and 2 fee from the original invoice collection.

**Worked checks** · [Q01](WORKED_ACCEPTANCE_CASES.md#q01) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F09, REQ-F03. **Related screens:** [SCR-M01](#scr-m01), [SCR-M03](#scr-m03), [SCR-A01](#scr-a01), [SCR-D03](#scr-d03).

<a id="scr-w01"></a>

### SCR-W01 — Items, variants and units

**Team · Stock · Core · Proposed design**

Define items and services, their tracking, commercial units and valuation defaults.

![Proposed screen W01: Items, variants and units](screens/wireframes/W01.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#masters)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) · [SW01–03, SW25, SW35, SW41, SW46](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-7) · [SP10, SP34](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Inventory Profiles](INVENTORY_PROFILES.md#workflow)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP05–06](production/PRODUCTION_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT06, RT07, RT08, RT54](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Stock administrator; Purchasing; Finance.

**Fields:** *Item code/name [identity]; *Stock/service/asset kind [choice]; Group/brand/variant [relations]; *Stock UOM [lookup]; Alternative UOM conversions [decimal]; Barcodes [unique list]; Batch/serial/expiry policy [choice]; Valuation method/cost pool [finance]; Negative-stock policy [profile]; Prices/suppliers [relations]; Linked item defaults and charge eligibility [policy]; Shared product, barcode, unit and local overrides [identity]; Pack barcode, exact base factor, effective variant, substitute consent and owner override. Effective Inventory Profile, company, variant and revision.

**Actions:** Create; Add variant/barcode; Set UOM; Review model; Activate; Deactivate; Open transactions; Inspect linked item suggestions; Compare group and local versions; Test a pack scan and inspect the posted conversion. Assign a dated profile and compare overrides.

**Rules:** Posted UOM conversions and valuation scope remain historical facts; Cost and tracking dimensions are distinct; Method changes require qualified transition; Physical and financial negative-stock policies are separate; Standard-cost returnables are not assumed to have zero value; A linked template alone creates no charge or container custody; Reject barcode collisions within scope; Preserve local lots, cost and tracking policy; Ambiguous codes, unsupported precision and silent unit fallback block confirmation. Preserve the posted revision and block an ambiguous conversion.

**States:** Draft; Active; Blocked for trade; Inactive; Revision conflict.

**Effects:** Configuration only; revaluation is a separate authorised process.

**Acceptance:** A service invoice creates no stock, and an item’s conversion change does not rewrite posted quantities (A11/A20/A32). Two cases of 12 at €120 each add 24 units at €10. Changing the factor preserves the posted quantity. Release the same variant under two profiles and prove independence (IP01, IP10).

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11) · [Q12](WORKED_ACCEPTANCE_CASES.md#q12) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F13, REQ-F15. **Related screens:** [SCR-W02](#scr-w02), [SCR-W03](#scr-w03), [SCR-W11](#scr-w11), [SCR-F03](#scr-f03).

<a id="scr-w02"></a>

### SCR-W02 — Warehouses, locations and inventory dimensions

**Team · Stock · Core · Proposed design**

Configure storage, transit, quarantine and ownership scopes with appropriate accounting mappings.

![Proposed screen W02: Warehouses, locations and inventory dimensions](screens/wireframes/W02.svg)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-5) · [SW01, SW04, SW07, SW34, SW51](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-14) · [SP38](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Inventory Profiles](INVENTORY_PROFILES.md#workflow)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP48](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA31](assets/ASSET_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT06, RT09](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse manager; Finance; Admin.

**Fields:** *Warehouse/name [identity]; Parent/site [lookup]; Location hierarchy [list]; Eligible stock status [choice]; Ownership/custody [choice]; Active dimensions [configuration]; Financial dimensions/cost pool [finance]; Capacity/rules [optional]; Leaf location, owner, custodian, capacity, mixing rule and type. Storage, traceability, availability, allocation stages, handling units and book-level valuation.

**Actions:** Create location; Configure status; Review account mapping; Set warehouse defaults; Retire unused location; Inspect capacity, live work and closure blockers. Copy a preset, preview the impact and approve a dated change.

**Rules:** Custody does not imply ownership; Quarantine status affects eligibility independently of quantity; Referenced dimensions cannot be destructively removed; Internal bin moves do not automatically change ownership or create P&L; Only compatible active leaves can receive goods. One physical unit has one economic owner. Resolve open claims, unidentified quantities and layer changes before activation.

**States:** Draft; Active; Restricted; Retired; Capacity reserved.

**Effects:** Setup only; actual moves occur through stock commands.

**Acceptance:** Moving goods to quarantine retains their quantity and trace while removing them from normal availability (A10/A19). Race two operators for the final slot. A stale allocation must replan or leave work on the dock. Reject an unsafe change and retain historical balances after migration (IP02, IP11).

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Requirements:** REQ-F01, REQ-F13, REQ-F14. **Related screens:** [SCR-W03](#scr-w03), [SCR-W07](#scr-w07), [SCR-W10](#scr-w10), [SCR-F03](#scr-f03).

<a id="scr-w03"></a>

### SCR-W03 — Availability and reservations

**Team · Stock · Core · Proposed design**

See truthful on-hand, eligible, reserved and expected quantities and reserve the right source.

![Proposed screen W03: Availability and reservations](screens/wireframes/W03.svg)

**Linked workspace** · [Sales order and stock availability](screens/desktop/README.md#split). [Follow the selected line, pin the item or recover a draft](DESKTOP_WORKFLOWS.md#dt09).

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#warehouse)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-7) · [SW02, SW04–05, SW10–14, SW19, SW26, SW34, SW42, SW44–45, SW51–52](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-8) · [SP12, SP19, SP32](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Inventory Profiles](INVENTORY_PROFILES.md#workflow)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-12) · [MP12–13, MP16, MP21–22](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT09, RT10, RT43](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Sales; Warehouse; Production.

**Fields:** *Item/UOM [lookup]; Warehouse/dimensions [filters]; As-of/current basis [choice]; On hand/eligible/reserved [read-only]; Expected supply/returns [separate]; Source demand [lookup]; *Reserve quantity [decimal]; Reservation priority [policy]; Owning company, authorised warehouse, comparable unit and freshness [comparison]; Physical, owned, held, staged, loaded, transit, free and projected amounts by horizon. Saved grouping, selected dimensions, units, cutoff and eligibility reason.

**Actions:** Check availability; Reserve; Release reservation; Reassign with authority; Open supply/demand; Inspect route allocations and pick limits; Compare stock across companies; Request paired trade; Explain promise date, replenish a pick face or request a transfer. Regroup, explain a shortage, refine an existing claim and drill into a position.

**Rules:** Expected returns and orders do not count as available on hand; Reservations are atomic against the selected policy; Work-order ownership is preserved even in shared warehouses; Negative stock limits are profile-specific, not a global screen toggle; Demand available to plan and physical stock available to pick remain distinct; Group availability is read-only; Reserve only in the owning company; Suppress restricted quantities and cost; Deduct each active claim once. Staged units cannot be freed by ordinary expiry. Filter permissions before grouping and count each claim once.

**States:** Available; Part available; Reserved; Shortage; Awaiting supply; Stale view; Unstage required.

**Effects:** Commitment/availability allocation only; no artificial value or GL row.

**Acceptance:** Concurrent reservations cannot allocate the same last units under a no-negative profile (A09/A20/A22). With six free plus four confirmed inbound and seven unreserved due, show projected three and suggest 12 once at target 15. Group by status then bin, retain the same 65 free units after release and test concurrent claims (IP04, IP05, IP09).

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q12](WORKED_ACCEPTANCE_CASES.md#q12) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Service · F22** · [Checks SV19, SV24, SV29, SV39–40](service/SERVICE_ACCEPTANCE.csv) · Check available kits and trace each reservation by job, visit, location and expiry.

**Requirements:** REQ-F14, REQ-F05, REQ-F07. **Related screens:** [SCR-S04](#scr-s04), [SCR-W04](#scr-w04), [SCR-O05](#scr-o05), [SCR-O06](#scr-o06), [SCR-D01](#scr-d01), [SCR-P03](#scr-p03).

<a id="scr-w04"></a>

### SCR-W04 — Picking, putaway and warehouse tasks

**Team · Stock · Core · Proposed design**

Execute scan-friendly warehouse work with source and destination traceability.

![Proposed screen W04: Picking, putaway and warehouse tasks](screens/wireframes/W04.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#warehouse)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-6) · [SW03, SW05–07, SW11, SW14, SW42, SW47, SW49, SW52](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP23](production/PRODUCTION_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT10](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse operator; Warehouse manager.

**Fields:** *Task/source [lookup]; *Item/barcode [scan]; *Quantity/UOM [decimal]; From/to location [dimensions]; Batch/serial/status [conditional]; Tote/container [optional]; Exception/reason [conditional]; Remaining work [read-only]; Transport Route, load line and release [where routed]; Case factor, loose count and short reason [actuals]; Release delta, zone, tote, bin priority, remaining capacity and scan ID.

**Actions:** Start; Scan; Confirm pick/putaway; Split task; Report shortage; Reassign; Complete; Claim Pick List; Print remaining work; Request or approve a short pick within authority; Claim, split putaway, pick, unpick, replenish and record short work.

**Rules:** Ordinary picking changes task/location/availability, not automatic COGS; Internal issue/receipt legs retain one work identity; Scans validate item and destination before confirmation; Partial tasks remain visible; Retry does not repeat a move; Support Picking Hub and handheld scans; Release only the delta; Identify actual lots and serials; Supervisor approval returns the shortage to open demand once; Never release more than the remaining order share; Validate location, actual pack, lot, shelf life and outstanding quantity before confirming.

**States:** Ready; Assigned; In progress; Part done; Exception; Completed; Reversed; Short pending approval; Replan remaining quantity.

**Effects:** Operational location/status events; valuation only where a distinct qualified economic event applies.

**Acceptance:** A pick and subsequent delivery produce one economic stock issue while internal work remains traceable (A11/A19/A34). Put away eight as five plus three. Pick six, issue four and account for the two committed units without another claim.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F14. **Related screens:** [SCR-W03](#scr-w03), [SCR-W05](#scr-w05), [SCR-D01](#scr-d01).

<a id="scr-w05"></a>

### SCR-W05 — Delivery and dispatch

**Team · Stock · Core · Proposed design**

Confirm actual outbound goods, including partial deliveries and direct sales.

![Proposed screen W05: Delivery and dispatch](screens/wireframes/W05.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#warehouse)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-8) · [SW13, SW15–17, SW30, SW33–34, SW41, SW50, SW52](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20–21](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT43](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse; Dispatch; Sales.

**Fields:** *Customer/source lines [lookup]; *Goods date [date]; *Quantity/UOM [line]; Warehouse/batch/serial [dimensions]; Picked quantities [read-only]; Delivery address [snapshot]; Carrier and Transport Route [where routed]; Proof/reference [attachment]; Verified vehicle, load scan and manifest revision [route]; Title rule, selling company, partner receipt and shipped share [dispatch]; Issue owner, package seal, route revision, vehicle and exact source portion.

**Actions:** Select eligible lines; Confirm dispatch; Print delivery note; Open Transport Route; Invoice delivered portion; Request reversal; View transactions; Verify vehicle and load; Generate authorised documents; Print manifest; Trace expected receipt; Verify cargo separately from documents and resume failed children.

**Rules:** Revalidate remaining quantity and stock at commit; Dispatch and invoice dates remain distinct; Direct invoice may combine goods and billing through the same rules; Cost visibility is role-based; A printed note alone is not a second dispatch; Expose the original movement and the precise delivered share billed by each invoice; For routed deliveries the dispatcher confirms departure after verified loading and documents; Reject wrong truck, excess, duplicate scan and open amendment; Direct delivery remains available outside allocated work; A delivery does not certify buyer acceptance or create a second economic issue; Direct delivery cannot consume routed units. Only the selected goods document issues stock.

**States:** Draft; Ready; Dispatched; Part delivered; Proof pending; Complete; Correction required; Loading invalidated.

**Effects:** One actual issue and applicable interim accounting under the selected goods policy. Invoice, departure and proof cannot repeat the movement.

**Acceptance:** Partial dispatch followed by invoice changes physical stock only once (J02/A04/A05). From 24 planned pick 18, release the approved short six and issue only 18 despite billing and retry.

**Worked checks** · [Q03](WORKED_ACCEPTANCE_CASES.md#q03) · [Q12](WORKED_ACCEPTANCE_CASES.md#q12) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F05, REQ-F14. **Related screens:** [SCR-S04](#scr-s04), [SCR-S06](#scr-s06), [SCR-S07](#scr-s07), [SCR-D01](#scr-d01), [SCR-W11](#scr-w11), [SCR-C04](#scr-c04), [SCR-P04](#scr-p04).

<a id="scr-w06"></a>

### SCR-W06 — Returns, exchanges and disposition

**Team · Stock · Core · Proposed design**

Coordinate goods, credit and cash independently for customer and supplier returns.

![Proposed screen W06: Returns, exchanges and disposition](screens/wireframes/W06.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#reconcile)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW08, SW17–18, SW27–30, SW44](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP26, SP46](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT27, RT28, RT29, RT30, RT44](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Sales; Purchasing; Warehouse; Finance.

**Fields:** *Party/direction [choice]; Original movement [lookup or permitted exception]; Original invoice [independent lookup]; *Return quantity/UOM [decimal]; *Reason/disposition [choice]; Warehouse/batch/serial [conditional]; Credit requested [money]; Refund requested [separate]; Remaining rights [read-only]; Transport Route, stop, planned collection and original row [where applicable]; Exact issue, returnable share, attribution, disposition and separate credit right.

**Actions:** Authorise return; Receive/dispatch goods; Inspect; Issue/request credit; Allocate credit; Refund; Open dependent history; View transactions; Verify warehouse receipt against driver evidence; Select the original movement and inspect dependent credits and later costs.

**Rules:** Separate returnable quantity, creditable amount and refundable balance limits; Damaged goods do not become saleable automatically; Price-only credit creates no stock; Source-linked return cost is distinct from credit price; Unreferenced returns require permitted valuation/tax basis; Return against the exact eligible original movement and allocation. Reject ambiguity even for the same item and warehouse; Separate undelivered goods, subsequent returns, redelivery and unlinked quarantine; Container custody remains separate from customer credit; Block conflicting return claims under lock. Held returns stay unavailable.

**States:** Requested; Authorised; Goods pending; Goods received/sent; Credit pending; Credit available; Refund pending; Complete; Unverified custody.

**Effects:** Explicit linked goods, billing and money commands; no automatic inference that all three happened.

**Acceptance:** A 40 credit and 16 stock return value remain distinct; concurrent returns/credits/refunds cannot exceed their own limits (J04/J05/A08–A10). Select the second identical item row to restore €12 even if the first costs €8. A price-only credit moves no goods.

**Worked checks** · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Service · F22** · [Checks SV02, SV15, SV30](service/SERVICE_ACCEPTANCE.csv) · Record depot receipt, loan, exchange, unused return and the return of a replacement core by custody.

**Requirements:** REQ-F06, REQ-F08, REQ-F14, REQ-F15, REQ-F28. **Related screens:** [SCR-S07](#scr-s07), [SCR-P06](#scr-p06), [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-W10](#scr-w10), [SCR-W12](#scr-w12), [SCR-C04](#scr-c04), [SCR-D03](#scr-d03).

<a id="scr-w07"></a>

### SCR-W07 — Stock movement and transfer

**Team · Stock · Core · Proposed design**

Move stock between locations/sites and record approved gains, losses and in-transit transfers.

![Proposed screen W07: Stock movement and transfer](screens/wireframes/W07.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#trade)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-10) · [SW12, SW19–21, SW24–25](stock/STOCK_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP15](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA10](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT10](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse; Warehouse manager.

**Fields:** *Movement type [choice]; *Item/quantity/UOM [lines]; From/to warehouse/location [dimensions]; *Effective date [date]; Transit location [conditional]; Ownership/interunit basis [profile]; Reason/approval [conditional]; Shipped/received/reversed [read-only]; Source and destination owner [transfer check]; Transfer legs, transit owner, original age, receiving difference and balancing segments.

**Actions:** Move locally; Ship transfer; Receive transfer; Record gain/loss; Report transit difference; Reverse eligible portion; View transactions; Route a change of legal owner to paired trade; Receive a partial shipment and investigate loss or damage.

**Rules:** Transfer shipment and receipt are separate where transit is enabled; Equal row counts are not quantity reconciliation; Same-account transfer does not invent an expense; Interunit and ownership accounting follow profile; Intercompany trade uses explicit linked commercial documents; An intra-company warehouse transfer cannot substitute for intercompany commercial documents; Separate retained transit from an accepted shortage. Use paired trade for an ownership change across companies.

**States:** Draft; Approved; Shipped; Part received; In transit; Received; Difference; Reversed; Awaiting transit investigation.

**Effects:** Actual movements and applicable transfer/interunit or gain/loss accounting.

**Acceptance:** A partial transit transfer reconciles source, transit and destination at each cutoff with no fictitious purchase (A19). Ship six at €10, receive four and show two worth €20 in accountable transit until resolved.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Service · F22** · [Checks SV29–30, SV40](service/SERVICE_ACCEPTANCE.csv) · Transfer stock through transit to the van. Record the actual issue and unused return separately.

**Requirements:** REQ-F14, REQ-F15. **Related screens:** [SCR-W02](#scr-w02), [SCR-W03](#scr-w03), [SCR-W11](#scr-w11), [SCR-F03](#scr-f03), [SCR-C04](#scr-c04), [SCR-S04](#scr-s04), [SCR-P03](#scr-p03).

<a id="scr-w08"></a>

### SCR-W08 — Stock count and reconciliation

**Team · Stock · Core · Proposed design**

Record physical counts and post explained quantity differences without resetting unaffected costs.

![Proposed screen W08: Stock count and reconciliation](screens/wireframes/W08.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#inventory)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-11) · [SW22–24, SW47, SW52](stock/STOCK_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-11) · [FA32](assets/ASSET_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT11](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse counter; Warehouse manager; Finance.

**Fields:** *Count scope/cutoff [selection]; Count mode [blind/frozen/reconciled]; Item/dimensions [lines]; *Observed quantity/UOM [decimal]; Book quantity [restricted until review]; Intervening movements [read-only]; Difference/reason [line]; Approval [status]; Count, valuation or opening purpose [classification]; Roster revision, observation sequence, measured zero, late work and independent recount.

**Actions:** Start count; Assign counters; Scan/enter; Recount; Reconcile movements; Review difference; Post adjustment; View transactions; Check imported origin; Freeze scope or reconcile intervening moves and submit for approval.

**Rules:** Blind count does not leak book quantity to counters; Freeze or movement reconciliation is explicit; Posting uses current eligible revisions; Only differences affect quantity/value; Cost of unaffected layers is preserved; Source classifications are protected; A blank or invalid entry cannot default to the book quantity. Rebase uncertain timing.

**States:** Planned; Counting; Recount; Review; Approved; Posted; Superseded; Observation order uncertain.

**Effects:** Approved quantity difference and corresponding valuation/GL, not whole-stock replacement.

**Acceptance:** 100 book units counted as 98 at cost 10 produce -2 quantity/-20 value and a 20 shortage (J06/A17). For 100 less five issued, count 93 then receive four. Post −2 once to end with 97.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Requirements:** REQ-F14, REQ-F15. **Related screens:** [SCR-W03](#scr-w03), [SCR-W07](#scr-w07), [SCR-W11](#scr-w11), [SCR-F04](#scr-f04), [SCR-C04](#scr-c04).

<a id="scr-w09"></a>

### SCR-W09 — Convert stock and repack

**Team · Stock · Core · Proposed design**

Consume defined components to create output items, packs or returnable conversions with linked costs.

![Proposed screen W09: Convert stock and repack](screens/wireframes/W09.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#inventory)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-12) · [SW09, SW25–26, SW49](stock/STOCK_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP02, MP25](production/PRODUCTION_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT07](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse; Production; Approver.

**Fields:** *Conversion/BOM version [lookup]; *Output item/quantity/UOM [decimal]; *Components/actual consumption [lines]; Warehouse/batch [dimensions]; Additional costs [source]; Yield/scrap [decimal]; Effective date [date]; Reversal source [conditional]; Duty addition, packaging, batches and carrying value [recipe]; Recipe revision, actual trace, yield, scrap and remaining charge.

**Actions:** Choose recipe; Calculate requirements; Record actuals; Preview cost; Confirm conversion; Reverse eligible conversion; View transactions; Preview duty conversion; Preview hamper assembly; Preview input and output shares, trace ancestry and inspect reversal dependencies.

**Rules:** No fictitious raw-material cost item is required for monetary charges; Components/output retain source lineage; Reversal checks downstream consumption and substitutions; Bounded conversion does not activate route/WIP production automatically; Quantity and cost differences require reason; Amendment invalidates preview; Apply one charge only; Return to duty-free at carrying value without automatic duty recovery; W09 remains usable when full manufacturing is disabled. A virtual kit consumes parts only.

**States:** Draft; Short components; Ready; Confirmed; Part reversed; Reversal blocked; Dependent issue blocks undo.

**Effects:** Linked input/output quantity/value and applicable conversion/variance accounting.

**Acceptance:** With production off consume €12 components and €3 charges once into €15 output. Retry and reverse, blocking a blind reversal after sale (A11/A20/A34). Convert €100 plus €12 once and convert back at €112 with no automatic duty recovery. A produced hamper carries €15.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Requirements:** REQ-F14, REQ-F15, REQ-F16. **Related screens:** [SCR-W01](#scr-w01), [SCR-W03](#scr-w03), [SCR-O03](#scr-o03), [SCR-W12](#scr-w12), [SCR-C04](#scr-c04).

<a id="scr-w10"></a>

### SCR-W10 — Batch, serial, quality hold and traceability

**Team · Stock · Core · Proposed design**

Trace lots/serials from origin to use and control expiry, quarantine, disposition and recalls.

**Studio example** · [Lot inspection](ATLAS_STUDIO.md#acceptance) must respect standard quality holds, traceability, reservations and posted costs. A custom decision cannot release a separate warehouse hold.

![Proposed screen W10: Batch, serial, quality hold and traceability](screens/wireframes/W10.svg)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-12) · [SW05, SW08–09, SW11, SW19, SW22, SW34, SW40, SW49, SW51](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-14) · [SP38, SP54](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Inventory Profiles](INVENTORY_PROFILES.md#workflow)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-15) · [MP02, MP23, MP30, MP32, MP34, MP36–37](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-11) · [FA10](assets/ASSET_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT07, RT11, RT30](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse; Quality; Service.

**Fields:** *Item/batch/serial [lookup]; Expiry/manufacture dates [conditional]; Warehouse/status/ownership [read-only]; Source and downstream links [read-only]; Inspection result [reference]; *Disposition/reason [conditional]; Recall scope [selection]; Sample results, remaining shelf life, serial chain, recall case and unresolved units. Handling unit, label, parent, contents and custody history.

**Actions:** Trace backward/forward; Place hold; Release after approval; Create inspection; Move to quarantine; Initiate recall; Propose disposal; Trace in both directions, isolate a lot and review affected picks, stops and customers. Split, repack, scan and trace contents in both directions.

**Rules:** A hold changes eligibility without deleting stock; Disposal/write-down is separately authorised; Serial quantities and uniqueness follow item policy; Missing historical trace is marked unknown rather than invented; Return disposition is independent of credit issuance; Native trace and holds persist independently of installed packages. One serial has one current owner and location. Enforce one live serial position and prevent cycles or double counting.

**States:** Available; Held; Quarantined; Released; Expired; Recalled; Disposed; Recall in progress.

**Effects:** Trace/status changes plus only explicit movement/disposal/value commands.

**Acceptance:** A returned quarantined batch remains visible but cannot satisfy an ordinary sales reservation (A10/A19). Trace an input through conversion, transfer, dispatch and return. Reconcile XF06 refusal and the €20 to €12 to €20 sequence. Replay a six-unit pallet split and reconcile all 24 units (IP03, IP06).

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Service · F22** · [Checks SV11, SV15, SV29, SV41](service/SERVICE_ACCEPTANCE.csv) · Follow the serial and component from commissioning through transfer, inspection, replacement and return.

**Requirements:** REQ-F13, REQ-F14, REQ-F18. **Related screens:** [SCR-W06](#scr-w06), [SCR-W07](#scr-w07), [SCR-O08](#scr-o08), [SCR-W13](#scr-w13).

<a id="scr-w11"></a>

### SCR-W11 — Stock ledger

**Team · Stock · Core · Proposed design**

Explain every quantity or stock-value change, including zero-quantity closing entries by default.

![Proposed screen W11: Stock ledger](screens/wireframes/W11.svg)

**Desktop example** · [Stock ledger with a cost adjustment inspector](screens/desktop/README.md#stock). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#inventory)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW23–25, SW31, SW36, SW38–39, SW41–45, SW48, SW50–51](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-20) · [SP57](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-12) · [MP22, MP24, MP30–31, MP38–40, MP45, MP47, MP53, MP56](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-6) · [FA10–11, FA42, FA56](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ18–19, PJ21–22, PJ56](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT09, RT22, RT46, RT56](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Warehouse with cost permission; Finance; CFO.

**Fields:** *Item/business [scope]; Warehouse/dimensions/UOM [filters]; *As-of/effective date [basis]; Recorded/report version [optional cutoff]; Movement/value entries [table]; Running quantity/value [read-only]; Cost/GL source [links]; Movement-only filter [explicit exclusion]; Purpose, original voucher and reversed event [history]; Owner, purpose, sequence, signed value, recorded cutoff and report version.

**Actions:** Filter; Expand atomic batch; Open source line; Open cost history; Open GL allocation; Compare close; Export; Filter counts, valuation, opening, original cost, recalculation, close and reversal; Compare original, as-issued and latest values and drill to the first divergence.

**Rules:** Zero-quantity adjustments are visible by default and have blank movement unit cost; Orders/picks/payments without stock effects stay in related history; Batch subtotals are not separately committed balances; Never combine incompatible UOM/currencies into a unit cost; Show effective and execution dates separately; Include value-only entries. A movement-only filter must identify omitted amounts.

**States:** Loading; Complete result; Filter excludes adjustments; Restricted cost; Historical detail unavailable; Rebuild required.

**Effects:** Read-only view of canonical stock/value entries and exact source/GL allocations.

**Acceptance:** The agreed five-row example shows quantity 12 and value 136 after the close, including both zero-quantity rows (A13–A15/A31). Reconcile 12 units at €136 and identify the exact €20 difference if an inconsistent report shows €156.

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q06](WORKED_ACCEPTANCE_CASES.md#q06) · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Service · F22** · [Checks SV29–31, SV36, SV55, SV57, SV59](service/SERVICE_ACCEPTANCE.csv) · Show stock direction, customer custody and van variance against actual consumption.

**Requirements:** REQ-F14, REQ-F15, REQ-F23. **Related screens:** [SCR-C04](#scr-c04), [SCR-W12](#scr-w12), [SCR-W13](#scr-w13), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08).

<a id="scr-w12"></a>

### SCR-W12 — Movement cost and landed-cost history

**Team · Stock · Core · Proposed design**

Explain original, provisional, financial and later attributed cost of a movement and its allocations.

![Proposed screen W12: Movement cost and landed-cost history](screens/wireframes/W12.svg)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-15) · [SW05, SW19, SW25, SW27, SW31–38, SW41, SW43, SW50–51](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-15) · [SP41–42, SP45, SP56](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-19) · [MP02, MP09, MP33, MP43–44](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ19](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT22, RT28](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance; Cost accountant; CFO.

**Fields:** *Movement/source line [lookup]; Valuation method/scope [read-only]; Original cost [read-only]; Financial recognition [allocations]; Previous adjustments [dated list]; Cost source [links]; As-of/latest basis [choice]; Remaining/sold/returned attribution [read-only]; Original layer age, remaining accrual, source charge, pool and attributed balance.

**Actions:** Open receipt/issue allocation; Compare original and adjusted; Trace charge; View consumed entitlement; Open close run; Export explanation; Inspect the cost waterfall by receipt, issue, bill, return and later changes.

**Rules:** Zero cost and not-yet-financially-recognised are different states; Invoice replaces provisional basis for its allocated portion; Late costs can reach COGS after all units sell; Source-linked older returns do not inherit unrelated new-receipt freight; Imported historical cost is labelled separately; Relieve original interim amounts by quantity and show separately allocated price changes and residuals; Keep stock rotation distinct from financial valuation. Preserve the final exact residual.

**States:** Provisional; Part financially recognised; Financial; Adjusted; Reversed adjustment; Incomplete legacy detail; Cost allocation pending.

**Effects:** Analysis only; adjustments are posted through the declared cost-source or close command.

**Acceptance:** Original +200/-100/+16 stays visible while attributed cost becomes +240/-120/+16 in the agreed example (A11–A15). Issuing all three units costing €10, €11 and €11 removes exactly €32. Match the proper interim amount on partial billing.

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q05](WORKED_ACCEPTANCE_CASES.md#q05) · [Q06](WORKED_ACCEPTANCE_CASES.md#q06)

**Service · F22** · [Checks SV35–36](service/SERVICE_ACCEPTANCE.csv) · Trace an additional part cost to the original issue and revised margin.

**Requirements:** REQ-F15, REQ-F23. **Related screens:** [SCR-P05](#scr-p05), [SCR-P06](#scr-p06), [SCR-W06](#scr-w06), [SCR-W11](#scr-w11), [SCR-W13](#scr-w13).

<a id="scr-w13"></a>

### SCR-W13 — Cost close, adjustments and write-downs

**Team · Stock · Core · Proposed design**

Preview and post remaining cost allocations or approved valuation changes with before/after evidence.

![Proposed screen W13: Cost close, adjustments and write-downs](screens/wireframes/W13.svg)

**Desktop example** · [Closing allocation and value-only entries](screens/desktop/README.md#stock). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Finance** · [Required controls](CORE_FINANCE.md#close) · [FC12, FC28](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-17) · [SW24, SW36, SW38–40, SW45–46, SW48](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-16) · [SP45](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-18) · [MP42, MP44, MP46](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ19](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-7) · [RT11, RT22, RT28, RT46](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Cost accountant; Finance approver.

**Fields:** *Run kind [close/recalculation/adjustment/write-down]; *Business/book/date [scope]; Item/cost-pool filters [selection]; Eligible sources [read-only]; Policy/input revisions [read-only]; Before/delta/after [table]; Posting batch [read-only]; *Reason/approval [conditional]; Pending value-only batches, before and after values, control variance and dependent periods; Locked input revisions, remaining source, GL shares, prior run and reversal scope.

**Actions:** Preview; Resolve blockers; Approve; Post batch; Check progress; Compare run; Reverse with dependencies; Issue reconciliation; Trace valuation difference; Review close dependencies; Preview, restart, inspect committed changes and reverse eligible allocations.

**Rules:** Do not reallocate already consumed cost sources; Close with no new cost adds no entries; Posted/cancelled settlement flags alone do not prove GL; Standard-cost change and rounding roles stay distinct pending exact mapping; Reversal adds dated entries; Write-down/limited reversal tracks allowance and later disposal; Reconcile every consumed cost across runs and recovery. No partial batch balance may be presented as confirmed; Open cost exceptions prevent financial issue under the selected close policy; Zero-quantity cost changes carry an amount and no movement rate. A second run cannot allocate the same source twice.

**States:** Draft; Analysing; Blocked; Preview ready; Approved; Posting; Complete; Partial/recoverable; Reversed; Dependent close blocked; Preview expired.

**Effects:** Atomic value-only entries with exact allocations/GL links; quantity remains unchanged for cost adjustments.

**Acceptance:** Stock 116 becomes 136 and COGS 84 becomes 104; a second new charge yields 146/114, while replay adds zero (J07/A12–A18). The Q06 replay stays at 136 and only a genuinely new eligible charge takes stock to 146. Reproduce €116 to €136, unchanged on retry, then €146 and reversal to €136. Old issued output remains reproducible.

**Worked checks** · [Q06](WORKED_ACCEPTANCE_CASES.md#q06)

**Service · F22** · [Checks SV30, SV36](service/SERVICE_ACCEPTANCE.csv) · Reconcile late valuation, close, controlled reversal and historical service cost.

**Requirements:** REQ-F15, REQ-F23. **Related screens:** [SCR-W11](#scr-w11), [SCR-W12](#scr-w12), [SCR-F04](#scr-f04), [SCR-F07](#scr-f07).

<a id="scr-d01"></a>

### SCR-D01 — Load Planning Hub

**Team · Distribution · Priority · Proposed design**

Create a Transport Plan and allocate outstanding sales order quantities to vehicle runs before picking and dispatch.

![Proposed screen D01: Load Planning Hub](screens/wireframes/D01.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#planning)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#documents)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-8) · [SW09, SW14–17](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP17–18, SP20](trading/TRADING_ACCEPTANCE.csv)

**Users:** Transport planner; Dispatcher; Warehouse manager.

**Fields:** *Company, operating date and warehouse [scope]; Transport Route and run label [identity]; Vehicle, driver and helpers [resources]; Order row, ship-to and visit [source]; Demand, allocations, available stock and pack conversion [quantity]; Stop sequence and time window [schedule]; Capacity and weight [limits]; Credit, readiness and owner [stage]; Expected containers and planned collections [links]; Planning notes and optional proposal [review]; Outstanding pickups by customer, address and visit [collection]; Missing documents and responsible role [pack]; Operating company, crew and resource scope [route]; Open release delta, bay, cargo verification and package revision.

**Actions:** New route; Allocate or split lines; Assign vehicle and crew; Attach collection; Check readiness; Review and apply optional AI Plan; Release for picking; Open picking; Verify loading; Request amendment; Generate documents; Print manifest; Confirm dispatch; Open reconciliation; Cancel with reason; Create Collection Note; Review route print pack; Review counterpart delivery status; Revalidate readiness after amendment and resume missing documents.

**Rules:** One route per vehicle run, with distinct stops by address or visit; Prevent overlapping bookings and double allocation across runs; Expose unknown capacity and itemised credit, address, crew, unit, stock and pick blockers; Recheck eligibility for each stage; Manual planning remains available; Applying a proposal only changes the plan; Release additions once and preserve existing picks; Only verified and documented runs may depart; Reserve each pickup share once; Show omissions and block missing mandatory documents; Keep each route with one owner; Detect conflicting shared resource assignments without disclosing another route; A repeated release has no effect. Paperwork alone cannot prove loading.

**States:** Planning; Released; Picking; Picked; Loading; Loaded; Dispatched; Returned; Closed; Cancelled; Awaiting re-verification.

**Effects:** Route allocations and pick work have no automatic economic posting. Use linked goods and billing commands exactly once.

**Acceptance:** Split an order across two runs, race the final allocation and approve a short pick. Reject stale, blocked and duplicate release. Verify vehicle, manifest and documents before departure (Q13/A35/A41). Reject the wrong truck and an excess piece. Retain the successful stop across partial failure.

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Service · F22** · [Checks SV20](service/SERVICE_ACCEPTANCE.csv) · Allow for travel and vehicle capacity. Distinguish field visits from delivery stops.

**Requirements:** REQ-F05, REQ-F14, REQ-F28. **Related screens:** [SCR-S04](#scr-s04), [SCR-S06](#scr-s06), [SCR-W03](#scr-w03), [SCR-W04](#scr-w04), [SCR-W05](#scr-w05), [SCR-D02](#scr-d02), [SCR-D03](#scr-d03).

<a id="scr-d02"></a>

### SCR-D02 — Driver route and stop

**Team · Distribution · Priority · Proposed design**

Record delivery outcomes, returns, returnables, proof and tenders at a stop with simple mobile controls.

![Proposed screen D02: Driver route and stop](screens/wireframes/D02.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#driver)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW17](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20](trading/TRADING_ACCEPTANCE.csv)

**Users:** Driver; Route supervisor.

**Fields:** *Assigned stop [lookup]; Delivered/undelivered quantities [lines]; Return reason/quantity [conditional]; Containers in/out [lines]; Money collected/method [decimal]; Signature/photo [optional evidence]; Timestamp [read-only]; Connection/server status [read-only]; Assignment revision, event identity and outbox state [sync]; Planned pickups and empties [quantity]; Pending captures by assignment and declared return time.

**Actions:** Start stop; Scan; Record outcome; Add return; Record tender; Capture proof; Submit; Resume pending capture; Declare vehicle return; Review pending or rejected events; Report undelivered, customer-returned and damaged goods separately.

**Rules:** Only assigned stops and permitted contact data are shown; Offline capture is pending evidence, never server-confirmed stock/payment/settlement; Goods, returnables and tenders remain gross facts; Duplicate submission uses original operation identity; Driver cannot silently write off differences; Reassignment removes protected route access and requires offline submissions to be checked again; The dispatcher controls departure; A terminal stop never closes the route; Offline captures retain stable IDs; Late or reassigned events need review; No terminal stop changes disposition, confirms warehouse receipt or seals Feedback.

**States:** Assigned; Arrived; Captured locally; Awaiting server; Confirmed; Exception; Reconciliation pending; Return declared; Needs review; Reassignment review.

**Effects:** Server-authorised child operations after validation; local evidence does not grant financial authority.

**Acceptance:** Reconnect after a lost reply. Verify one confirmed result, rejected portions and controlled reassignment. Resolve the last stop and declare return separately without closing the route (A34/A38/A41). A failed final stop and repeated offline evidence leave closure for independent reconciliation.

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F09, REQ-F14, REQ-F28. **Related screens:** [SCR-D01](#scr-d01), [SCR-D03](#scr-d03), [SCR-W06](#scr-w06), [SCR-M01](#scr-m01), [SCR-D04](#scr-d04).

<a id="scr-d03"></a>

### SCR-D03 — Route Reconciliation Hub

**Team · Distribution · Priority · Proposed design**

Review one Transport Route Feedback record and close the returned route only when all four checks pass.

![Proposed screen D03: Route Reconciliation Hub](screens/wireframes/D03.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#reconcile)

**Finance** · [Required controls](CORE_FINANCE.md#bank) · [FC13, FC22](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW17–18, SW46–47](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT43, RT45](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Returns receiver; Cashier; Route supervisor; Finance; Approver.

**Fields:** *Transport Route and Feedback [identity]; Expected and registered documents [manifest]; Dispatched, delivered, returned and verified goods [gross]; Returnables, credits and deposits [links]; Cash, cheque instruments, card and bank [tenders]; Session, counted amounts and driver clearing [custody]; Outbox and child status [sync]; Variance, reason and exception authority [decision]; Unremitted funds, tender clearing, cashier handover and bank deposit; Inbound custody, unresolved child postings, counts and handover attribution.

**Actions:** Register document; Verify goods and empties; Review stop and source allocations; Post authorised returns and credits; Capture or allocate receipt; Open cashier session; Count and confirm handover; Print receipt or session reading; Review failed children and retry; Decide scoped exception; Close returned route; Review late adjustment; Trace custody to bank; Inspect unsettled amount; Reconcile documents, physical returns, money and pending evidence before sealing.

**Rules:** Keep registration, goods, money and technical checks distinct; A cashier handles only an authorised open session; Each child has source identity and retry status; No second customer receipt on custody transfer or bank deposit; A failed posting or unmatched clearing cannot be waived; Exceptions require another approver and explicit acceptance; Late changes leave sealed Feedback immutable; A handover cannot be another customer receipt; A variance approval cannot hide a failed posting or a ledger discrepancy.

**States:** Not started; Awaiting registration; Registration complete; Ready to close; Closed; Cash in custody; Late evidence under review.

**Effects:** Reconcile authorised goods, credit, payment and settlement results. Preserve child progress, exceptions and closure snapshot.

**Acceptance:** Keep a failed credit visible after collection, retry only the credit and leave the customer settled during a driver shortfall. Deny early closure and self-approval. Apply a late receipt separately (J12/Q13/A41). Trace cash 40 and card 60 from the original collection into separate clearing accounts. Distinguish €2 still with the driver from €2 missing at the cashier. Never post another receipt.

**Worked checks** · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Requirements:** REQ-F09, REQ-F14, REQ-F28. **Related screens:** [SCR-D01](#scr-d01), [SCR-D02](#scr-d02), [SCR-D04](#scr-d04), [SCR-W06](#scr-w06), [SCR-S07](#scr-s07), [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-M04](#scr-m04), [SCR-C04](#scr-c04).

<a id="scr-d04"></a>

### SCR-D04 — Returnable containers and charges

**Team · Distribution · Priority · Proposed design**

Track containers with customers and explain related refundable charges independently of stock cost.

![Proposed screen D04: Returnable containers and charges](screens/wireframes/D04.svg)

**Transport workflow** · [Process and controls](TRANSPORT_PROCESS_AND_ROUTES.md#reconcile)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-9) · [SW18, SW35](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP20](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT44](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Sales; Warehouse; Finance; Returns receiver.

**Fields:** *Customer/item [lookup]; Container type/UOM [lookup]; Delivered/returned/lost [quantities]; Custody balance [read-only]; Charge/credit balance [money]; Valuation model [permission]; Source documents [links]; Loss/replacement reason [conditional]; Route, stop, declared quantities and verified receipt [custody]; Owned quantity, customer custody, cost layer and charge remaining.

**Actions:** Issue container; Receive container; Review balance; Create linked charge/credit; Record approved loss; Open statement; Verify route empties; Inspect the distinct credit, refund and stock histories.

**Rules:** Container quantity, commercial charge and monetary advance are distinct; Value derives from the item model, not the word deposit; Charge price is not the container cost; Returns cannot exceed applicable custody/credit limits without authorised exception; Distinguish good stock, custody, credit eligibility, charge balance and actual refund; Count empties independently of invoices and tenders; Container custody, goods returns and refundable charges retain separate event IDs; No inferred recovery of cash or automatic credit from custody alone.

**States:** With customer; Part returned; Charge outstanding; Credit available; Lost/damaged; Settled; Loss awaiting approval.

**Effects:** Explicit stock and commercial charge/credit operations with configured valuation.

**Acceptance:** Returning a container can restore quantity while its charge credit and cash refund remain pending independently (A09/A26/A41). Four of ten good returns restore €12 of cost under the stock-return policy. Six remain with €30 charge after credit.

**Worked checks** · [Q13](WORKED_ACCEPTANCE_CASES.md#q13)

**Service · F22** · [Checks SV02](service/SERVICE_ACCEPTANCE.csv) · Keep loan equipment, exchange cores and any authorised deposit separately accountable.

**Requirements:** REQ-F14, REQ-F15, REQ-F28. **Related screens:** [SCR-W06](#scr-w06), [SCR-W12](#scr-w12), [SCR-S07](#scr-s07), [SCR-M02](#scr-m02), [SCR-D03](#scr-d03).

<a id="scr-r01"></a>

### SCR-R01 — Customer Rebates · Agreements

**Team · Customer Rebates · Priority · Proposed design**

Maintain a contract and validated Customer Rebate Agreements. Check who earns, which sales qualify and when the terms change.

![Proposed screen R01: Customer Rebates · Agreements](screens/wireframes/R01.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#rebates)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP28](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT34, RT35](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Commercial manager; Finance; Approver.

**Fields:** *Agreement/version [identity]; *Valid dates [range]; Customer/group [relations]; Item/group inclusions [relations]; Exclusions [relations]; Rate/threshold/basis [decimal/policy]; Cumulation [invoice/selected period]; Tax treatment [profile]; Settlement route [customer deduction/payable]; Validation/approval [separate]; Rebate Contract, type and scheme [linked]; Owner, effective interval and source [read-only]; Group or selected items and dated exclusions [scope]; Eligibility date, units and currency [basis]; Priority and rate bands [terms]; Cash-discount change policy [company]; Local or group agreement, membership dates, currency and allocation key [scope].

**Actions:** Create revision; Simulate eligibility; Validate; Request approval; Activate; Expire; Review source sales; New Customer Rebate Agreement; Remove Validation with reason; Copy and Revise; Preview bulk changes; Inspect legacy terms; Preview participating companies.

**Rules:** Date-valid is not automatically validated, approved or payable; Exclusions have explicit precedence; Eligibility retains invoice/line and agreement version; Payment-mode names do not prove bank instrument; Activate only qualified commercial routes; Use Customer Rebates as the primary entry; Only one effective owner per entitlement; Reject incomplete or overlapping bands; Separate validation of terms from approval of claims; Freeze earned terms and retain revision history; Distinguish ordinary, line and grant exclusions; Each source contribution has one effective owner; Explicitly control internal sale eligibility.

**States:** Draft; Invalid; Validated; Approval pending; Scheduled; Active; Expired; Superseded; Validation removed; Ownership conflict.

**Effects:** Agreement configuration only; no accrual, credit or payable from activation alone.

**Acceptance:** Exclude a named item even when its group qualifies. Reject invalid terms. Copy an earned agreement, test both sides of transfer and preserve every prior claim. Preview bulk expiry and discount changes with per-record results (Q14/Q16/A42).

**Worked checks** · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q16](WORKED_ACCEPTANCE_CASES.md#q16)

**Requirements:** REQ-F23, REQ-F28. **Related screens:** [SCR-S05](#scr-s05), [SCR-R02](#scr-r02), [SCR-R03](#scr-r03), [SCR-C05](#scr-c05), [SCR-A04](#scr-a04), [SCR-A08](#scr-a08).

<a id="scr-r02"></a>

### SCR-R02 — Customer Rebates · Claims and period review

**Team · Customer Rebates · Priority · Proposed design**

Explain earned claims and holds. Review an omission or future change over the complete period and record the approved difference.

![Proposed screen R02: Customer Rebates · Claims and period review](screens/wireframes/R02.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#review)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP28–29, SP54](trading/TRADING_ACCEPTANCE.csv)

**Users:** Commercial manager; Finance; Finance approver; Authorised auditor.

**Fields:** *Agreement/period [scope]; Source invoices/returns [read-only]; Eligible basis [read-only]; Rate/tier [resolved]; Prior entitlement/accrual [read-only]; Proposed amount/tax [read-only]; Excluded rows/reason [detail]; Adjustment reason [conditional]; Source owner, band, units and reductions [explanation]; Zero contributions and holds [period]; Omission or prospective change [reason]; Effective window, cutoff and supporting evidence [review]; Prior, proposed, forecast and difference [read-only]; Statement version and approval [history]; Eligible turnover and prior, revised and allocated amounts by company [review].

**Actions:** Calculate; Explain line; Compare prior run; Review exclusions; Export calculation; Simulate; Review full period; Submit evidence; Approve review; Record difference; Open statement; Open accrual in R03; Recalculate a pooled period.

**Rules:** Returns/corrections affect only linked entitlement under policy; An entitlement cannot consume a source share twice. A distinct agreement may also earn; Input revisions and agreement version are checked before posting; Adjustment history is retained; Invoice discount and rebate are not counted twice; Show version and tier decisions. Recalculate the whole affected period and record only the difference; Include all contributions in a cumulative period; Hold uncertain ownership or conversion; Invalidate stale approval; A prospective change cannot be backdated; Restrict the technical trace; No voucher from review; Calculate a pooled threshold once and explain signed differences and rounding by company.

**States:** Draft; Calculating; Review; Source changed; Approved; Accrued; Adjusted; Reversed; Held; Approval invalidated; Difference recorded.

**Effects:** Simulation and review have no ledger effect. Record a linked difference claim. R03 controls accrual and settlement.

**Acceptance:** Reach €60 on €2,000, rerun unchanged and reduce to zero after a €600 return. Reject a stale omission review. Record only the authorised difference (J13/Q14/A42).

**Worked checks** · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Requirements:** REQ-F23, REQ-F28. **Related screens:** [SCR-R01](#scr-r01), [SCR-R03](#scr-r03), [SCR-S07](#scr-s07), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08), [SCR-C05](#scr-c05).

<a id="scr-r03"></a>

### SCR-R03 — Customer Rebates · Settlement runs

**Team · Customer Rebates · Priority · Proposed design**

Approve claims, accrue, reconcile earlier credits and settle the balance with the customer or an authorised supplier.

![Proposed screen R03: Customer Rebates · Settlement runs](screens/wireframes/R03.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#settlement)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#commercial)

**Finance** · [Required controls](CORE_FINANCE.md#trading) · [FC13, FC31](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP29–30, SP59](trading/TRADING_ACCEPTANCE.csv)

**Users:** Finance; Approver.

**Fields:** *Approved entitlement [selection]; *Route [qualified choice]; Recipient/party relation [lookup]; Amount/tax [resolved]; Accrual/offset profile [read-only]; Credit/payable reference [linked]; Allocation/payment [separate]; Remaining entitlement [read-only]; Statement and existing credit rows [match]; Posting date, group and beneficiary [run]; Source VAT evidence [per claim]; Turnover cap and remaining action [policy]; Completed, excluded and failed groups [progress]; Owning company, share, prior settlement and blocked corrections [run]; Approved claim share, existing credit, accrued liability, tax basis and remaining entitlement.

**Actions:** Preview route; Issue customer credit; Transfer to payable; Allocate credit; Schedule payment; Reverse eligible outcome; Approve eligible claims; Preview accrual; Post accrual; Match previously issued credit; Preview run; Confirm run; Resume incomplete groups; Review carry, forfeit or cancel; Reconcile company allocations; Reconcile accrual; Inspect original settlement.

**Rules:** Consume each entitlement once across both routes; A rebate does not create returned goods; Recipient and account mapping are configurable; A payable transfer is not proof cash was paid; Reversal checks downstream credit allocation/payment and periods; One entitlement share cannot support both a credit and payable. Link corrections after payment to the original settlement; Check source tax evidence including explicit zero; Credit adoption creates no second voucher; Exclude free-text credits from manual rebate adoption; Freeze selected groups and reject stale inputs; A zero cap pays nothing; Finish payments before disposing of any remainder; A credit cannot consume a claim in a different legal company; Resume only unprocessed shares; The same claim share can settle by credit or payable only once.

**States:** Approved entitlement; Credit created; Payable created; Part settled; Settled; Reversal blocked; Calculated; Accrued; Reserved; Run incomplete; Carried; Forfeited; Cancelled; Settlement share consumed.

**Effects:** Link the accrual and each settlement to exact claim shares. Allocation, cash and balance disposal remain separate.

**Acceptance:** Match €40 once against €100. Allow only €60 more across both routes. Confirm the €32.30 mixed-rate payable and resume an interrupted run without repeated payment (A26/A27/A42). The example accrual of 9 reduces revenue once. Settlement consumes the liability without reducing revenue again.

**Worked checks** · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Requirements:** REQ-F09, REQ-F28. **Related screens:** [SCR-R02](#scr-r02), [SCR-S07](#scr-s07), [SCR-M01](#scr-m01), [SCR-M02](#scr-m02), [SCR-M04](#scr-m04), [SCR-P05](#scr-p05), [SCR-F08](#scr-f08), [SCR-F04](#scr-f04).

<a id="scr-f01"></a>

### SCR-F01 — Finance workspace and period checklist

**Team · Finance · Core · Proposed design**

Monitor books, reconciliation exceptions and the actions needed to issue period reports.

![Proposed screen F01: Finance workspace and period checklist](screens/wireframes/F01.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#reports)

**Finance** · [Required controls](CORE_FINANCE.md#close) · [FC20, FC28, FC30, FC31, FC35](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-17) · [SW01](stock/STOCK_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-16) · [FA43](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ37, PJ43](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Accountant; Controller; CFO.

**Fields:** *Business/book/period [scope]; Trial balance [summary]; AR/AP/bank/stock differences [indicators]; Pending close/approval [tasks]; Report version [read-only]; Owner/due date [work items]; Local close, open intercompany exceptions and group checkpoints [period]; Effective and recorded cutoffs, control totals, unreconciled amounts and reviewer.

**Actions:** Open exception; Review voucher; Reconcile subledger; Run report; Review close; Lock authorised period; Prepare group close; Review outstanding pairs; Inspect signed differences; Refresh the close checklist.

**Rules:** Every indicator states cutoff and currency; Different books or companies are not silently mixed; A green checklist is based on current revisions; Read-only CFO access does not imply posting rights; A complete group close requires independent local controls and authorised issue; Show missing and excess amounts separately even if their net is zero.

**States:** Open period; Review; Exceptions; Ready for approval; Locked; Review out of date.

**Effects:** Navigation/checklist only; close and posting remain explicit commands.

**Acceptance:** Stock and AR/AP differences drill to their contributing records and reappear if later eligible postings change the basis (A31/A32). A missing 7 and an unrelated extra 7 block issue until both have a traceable resolution.

**Worked checks** · [Q15](WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Requirements:** REQ-F11, REQ-F23. **Related screens:** [SCR-F04](#scr-f04), [SCR-F07](#scr-f07), [SCR-F08](#scr-f08), [SCR-W13](#scr-w13), [SCR-M03](#scr-m03).

<a id="scr-f02"></a>

### SCR-F02 — Accounts, dimensions and books

**Team · Finance · Core · Proposed design**

Maintain the chart, dimension structures, books and accounting defaults used by documents.

![Proposed screen F02: Accounts, dimensions and books](screens/wireframes/F02.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#masters)

**Finance** · [Required controls](CORE_FINANCE.md#posting) · [FC01, FC02, FC06, FC36](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-17) · [SP01](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP48](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-5) · [FA02–04, FA16](assets/ASSET_ACCEPTANCE.csv)

**Users:** Finance administrator; Controller.

**Fields:** *Account code/name [identity]; *Account category [choice]; Control/offset role [policy]; Allowed dimensions [structure]; Active dates [range]; Posting restrictions [rules]; Book/currencies [configuration]; Reporting mapping [relation]; Chart template, legal book and group account and dimension mappings [versions]; Dated account alias, control role, permitted dimensions, currency scale and effective book.

**Actions:** Create; Validate structure; Map report line; Restrict posting; Retire unused code; View usage; Map local accounts to group roles; Compare mappings; Preview an alias.

**Rules:** Referenced accounts/dimensions cannot be deleted from history; Control-account direct posting is restricted; Different books retain separate policy; Chart changes do not rewrite previous vouchers; Generic tax and country compliance are distinct; A template cannot pool accounts or rewrite historical journals; Reject group accounts, incompatible merges and unapproved direct postings to controls.

**States:** Draft; Active; Restricted; Retired; Invalid combination.

**Effects:** Configuration only; reclassification requires a dated authorised journal.

**Acceptance:** An invalid dimension combination fails before any source effects commit, with the missing setup identified (A32/A33). A dated change leaves original vouchers and their historical classifications available.

**Worked checks** · [Q01](WORKED_ACCEPTANCE_CASES.md#q01) · [Q07](WORKED_ACCEPTANCE_CASES.md#q07) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Requirements:** REQ-F01, REQ-F11. **Related screens:** [SCR-F03](#scr-f03), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08), [SCR-A04](#scr-a04).

<a id="scr-f03"></a>

### SCR-F03 — Posting profiles and accounting preview

**Team · Finance · Core · Proposed design**

Configure versioned account resolution for qualified common business events and explain expected output.

![Proposed screen F03: Posting profiles and accounting preview](screens/wireframes/F03.svg)

**Finance** · [Required controls](CORE_FINANCE.md#posting) · [FC02, FC03, FC05, FC06](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-15) · [SP23, SP41, SP44, SP50](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-17) · [MP01, MP09, MP41, MP43](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-9) · [FA03, FA07, FA15, FA18–19, FA25, FA29–30, FA34–35](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-12) · [PJ15–16, PJ23, PJ34–36, PJ38](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT19](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance administrator; Cost accountant; Approver.

**Fields:** *Profile/version/effective date [identity]; *Business/book/event [scope]; Specific/group/default relations [precedence]; Account/dimension rules [mapping]; Physical/financial options [policy]; Valuation/rounding [policy]; Tax/recognition [policy]; Example input [synthetic fixture]; Approved intent, source revisions, rounding basis, exact signed allocations and residual recipient.

**Actions:** Create version; Validate missing/conflicting rules; Preview event; Compare expected lines; Approve activation; View historic resolution; Explain amount; Refresh stale preview.

**Rules:** Unknown event or missing account blocks posting rather than using suspense silently; Source category, stock origin and posting role are distinct; Previews bind to input/profile revisions; Old postings retain their resolution snapshot; Distinguish settlement rounding from standard-cost changes using the original allocation; Preserve source sign, debit or credit side and correction flag independently in every applicable currency; Revalidate every winning rule and grant at commit.

**States:** Draft; Invalid; Previewed; Approved; Effective; Superseded; Approval invalidated.

**Effects:** Configuration/preview only until a source command posts under the activated version.

**Acceptance:** The same economic inputs reproduce approved accounts, dimensions, signs, currencies and source allocations for the selected profile (A02/A32/A33). Reordered lines retain the 3.33, 3.33 and 3.34 split. Changing an approved 80 to 81 under the same key is rejected.

**Worked checks** · [Q07](WORKED_ACCEPTANCE_CASES.md#q07) · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q09](WORKED_ACCEPTANCE_CASES.md#q09)

**Service · F22** · [Checks SV32, SV49](service/SERVICE_ACCEPTANCE.csv) · Preview routine expense, covered cost, billable work and approved improvement under separate rules.

**Requirements:** REQ-F01, REQ-F10, REQ-F11, REQ-F15. **Related screens:** [SCR-F02](#scr-f02), [SCR-F04](#scr-f04), [SCR-W13](#scr-w13), [SCR-A08](#scr-a08).

<a id="scr-f04"></a>

### SCR-F04 — Journals, vouchers and allocations

**Team · Finance · Core · Proposed design**

Create authorised journals and inspect lossless accounting output from every supported source.

![Proposed screen F04: Journals, vouchers and allocations](screens/wireframes/F04.svg)

**Desktop example** · [Voucher groups and accounting drill-down](screens/desktop/README.md#ledger). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#finance)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#reports)

**Finance** · [Required controls](CORE_FINANCE.md#journals) · [FC06–FC08, FC35–FC37](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-16) · [SW20, SW33, SW39, SW50](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-10) · [SP21](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-18) · [MP40, MP42](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-18) · [FA06, FA09, FA11, FA13, FA20–21, FA24, FA27–28, FA36–38, FA42, FA51, FA54, FA56–57](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-15) · [PJ16, PJ24, PJ29, PJ34, PJ38–39, PJ42, PJ47, PJ56–57](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT05, RT13, RT18, RT19, RT23, RT33, RT34, RT36, RT39, RT40, RT41, RT44, RT46, RT50, RT56](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Accountant; Finance approver; Auditor.

**Fields:** *Journal/type/date/book [scope]; *Account/dimensions [lines]; *Signed amounts/currency [decimal]; Debit/credit/correction [separate]; Source/attachment [reference]; Recurring/accrual schedule [conditional]; Allocation basis [conditional]; Reversal date/reason [conditional]; Bank transfer CSV, source reference, VAT and dimensions [optional worksheet]; Reporting layer, member vouchers and elimination ID [restricted]; Schedule, service period, distribution basis, source control, reversal and remaining share.

**Actions:** Save journal; Balance/validate; Preview; Approve/post; Generate recurring/accrual; Allocate; Reverse; Drill to source; View transactions; Stage worksheet; Approve valid rows; Open voucher or reversal; Review group adjustment; Reverse with reason; Preview release; Trace reversal.

**Rules:** Balanced journals and open-period rules apply; Control accounts cannot bypass subledger policy; Negative debit corrections retain their stored signs; Source-generated vouchers are read-only; Consolidated GL lines retain exact source allocations; Recurring/reversal identity prevents duplicate runs; Block duplicate transfers across files and bank matching; A group journal cannot change a local voucher or open item; Post each occurrence once through Team and preserve every original share.

**States:** Draft; Unbalanced; Awaiting approval; Posted; Part reversed; Reversed; Source-linked read-only; Blocked dependency.

**Effects:** Authorised GL only with explicit links to any relevant subledger; never silent balancing plugs.

**Acceptance:** A consolidated voucher drills to every contributing source amount and reversal preserves original signs and history (A03/A30/A31/A34). An accrual of 30 reversed before a 34 bill leaves the second period with 4 expense. Trace the two entries independently.

**Worked checks** · [Q02](WORKED_ACCEPTANCE_CASES.md#q02) · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q07](WORKED_ACCEPTANCE_CASES.md#q07) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Service · F22** · [Checks SV34, SV43, SV49–50](service/SERVICE_ACCEPTANCE.csv) · Open the original entry, claim, signed correction, service allocation and source references.

**Requirements:** REQ-F11, REQ-F23. **Related screens:** [SCR-F03](#scr-f03), [SCR-F07](#scr-f07), [SCR-F08](#scr-f08), [SCR-C04](#scr-c04).

<a id="scr-f05"></a>

### SCR-F05 — Generic tax setup and review

**Team · Finance · Core · Proposed design**

Configure generic tax treatments and reconcile tax bases, recovery and corrections.

![Proposed screen F05: Generic tax setup and review](screens/wireframes/F05.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#finance)

**Finance** · [Required controls](CORE_FINANCE.md#tax) · [FC24, FC25](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP09, SP11, SP13, SP25, SP45](trading/TRADING_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-14) · [PJ17, PJ30](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT08, RT13, RT14, RT15, RT29, RT33, RT42](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Tax accountant; Finance administrator.

**Fields:** *Tax code/template [identity]; *Rate/effective date [decimal/date]; Inclusive/exclusive [choice]; Recovery percentage [decimal]; Tax point [policy]; Accounts/dimensions [mapping]; Withholding [optional qualified mode]; Source correction basis [policy]; Period/book [report scope]; Company, direction, group, code and effective dates [selected approval]; Net basis, recovery percentage, tax point, recognition, withholding and remittance reference.

**Actions:** Configure version; Simulate document; Review tax register; Drill to source; Reconcile GL; Post permitted adjustment; Approve classification; Inspect source VAT row; Explain recovery; Reconcile return.

**Rules:** Rounding and inclusive price basis are explicit; Nonrecoverable tax follows selected expense/capitalisation policy; Credits retain original applicable tax basis; Country returns outside F27, fiscal certification and national e-invoicing are deferred; No compliance claim is implied by a generic report; Material changes revoke approval; Explicit zero and missing VAT are distinct; Retain original credit shares and distinguish explicit zero from missing evidence.

**States:** Draft setup; Validated; Active; Period exceptions; Reconciled; Unrecognised tax.

**Effects:** Setup/report only except explicit qualified tax adjustment/settlement commands.

**Acceptance:** Invoice and credit tax bases/amounts reconcile by code and account without duplicate recognition (A29/A31). On 100 plus 20 tax with 60% recovery, show 12 recoverable, 108 cost and 120 payable.

**Worked checks** · [Q09](WORKED_ACCEPTANCE_CASES.md#q09) · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Service · F22** · [Checks SV18, SV32](service/SERVICE_ACCEPTANCE.csv) · Determine tax for each charge and credit from the applicable posting policy.

**Requirements:** REQ-F10, REQ-F23. **Related screens:** [SCR-F03](#scr-f03), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08), [SCR-S07](#scr-s07), [SCR-P05](#scr-p05).

<a id="scr-f06"></a>

### SCR-F06 — Exchange rates and revaluation

**Team · Finance · Core · Proposed design**

Maintain rates and qualify realised/unrealised currency differences with reproducible dates.

![Proposed screen F06: Exchange rates and revaluation](screens/wireframes/F06.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#reports)

**Finance** · [Required controls](CORE_FINANCE.md#fx) · [FC26, FC40](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP34](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-15) · [FA40](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-16) · [PJ40](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT42](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance; Controller.

**Fields:** *Currency pair/date [identity]; *Rate/source [decimal/reference]; Rate type [choice]; Business/book/cutoff [scope]; Eligible balances [read-only]; Previous valuation [read-only]; Proposed gain/loss [read-only]; Reversal policy [choice]; Reporting currency, rate type, date and direction [translation]; Pair direction, expiry, carrying value, face amount, valuation release, realised result and fee.

**Actions:** Maintain rate; Preview revaluation; Explain balance; Approve/post; Reverse where required; Open realised FX; Inspect translation difference; Explain conversion; Trace revaluation release.

**Rules:** Transaction, accounting and reporting currency are separate; Revaluation does not settle party balances or change stock quantity; Duplicate valuation is prevented by source/cutoff identity; A foreign-currency invoice alone is not evidence that FX gain/loss is qualified; Separate realised gain and prior revaluation. Retain rate date and frozen document rate; Reject absent or conflicting rates and preserve issued rate snapshots; A missing, expired or inverted rate blocks posting.

**States:** Missing rate; Ready; Previewed; Approved; Posted; Reversed; Rate unavailable.

**Effects:** Configured gain/loss and reversal entries; rates alone create no postings.

**Acceptance:** A later payment and prior revaluation reconcile without recognising the same FX difference twice (A20/A27/A30). A USD 40 settlement after revaluation leaves USD 60 carried at EUR 55.20. Show bank fees separately.

**Worked checks** · [Q07](WORKED_ACCEPTANCE_CASES.md#q07) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15)

**Requirements:** REQ-F09, REQ-F11. **Related screens:** [SCR-M02](#scr-m02), [SCR-F04](#scr-f04), [SCR-F07](#scr-f07), [SCR-F08](#scr-f08).

<a id="scr-f07"></a>

### SCR-F07 — Period lock and financial year end

**Team · Finance · Core · Proposed design**

Close fiscal work, issue reports and lock or reopen periods separately from inventory cost closing.

![Proposed screen F07: Period lock and financial year end](screens/wireframes/F07.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#reports)

**Finance** · [Required controls](CORE_FINANCE.md#close) · [FC05, FC28, FC30, FC31](finance/FINANCE_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-16) · [FA14, FA24–25, FA35, FA43–44, FA55, FA59](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ03, PJ43–44, PJ55, PJ59](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT24, RT38, RT39, RT59](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Controller; Finance approver.

**Fields:** *Business/book/period [scope]; Subledger/stock/tax checks [checklist]; Unfinished transactions [read-only]; Retained earnings mapping [year-end]; Report snapshot [reference]; Lock/reopen reason [conditional]; Effective transfer date [conditional]; Company locks, group cutoff and outstanding exceptions [close]; Last lock, signed report version, fiscal transfer ID, prior issue, affected dependencies and reason.

**Actions:** Review checklist; Issue reports; Lock period; Request reopen; Preview year-end transfer; Post transfer; Review opening; Check group readiness; Compare close versions; Reconcile carry-forward.

**Rules:** Inventory close, fiscal lock and year-end transfer are distinct; Backdating requires permitted period and recorded-time history; Opening/closing classification comes from fiscal/source facts, not source-category zero alone; Reopening requires authority and audit; Unfinished work remains visible; Reopen requires an explicit grant separate from locking, an expected prior lock and a recorded reason; One company lock leaves unrelated books unchanged; An incomplete partner transaction stays visible; Require independent authority for protected changes and preserve each issued version.

**States:** Open; Review; Ready; Locked; Reopen requested; Reopened; Year transfer posted; Reclose required.

**Effects:** Period controls and explicit year-end/opening entries; no forced monthly inventory posting.

**Acceptance:** A prior issued report is reproducible after an authorised backdated correction and year-end does not duplicate opening balances (J09/A15/A30/A36). A prior 96 transfer and an approved later expense of 6 leave 90 cumulative after reclose with a single opening.

**Worked checks** · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15) · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Service · F22** · [Checks SV34, SV50](service/SERVICE_ACCEPTANCE.csv) · Block unapproved backdating. Show unsettled service costs and controlled period corrections.

**Requirements:** REQ-F11, REQ-F23. **Related screens:** [SCR-F01](#scr-f01), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08), [SCR-W13](#scr-w13), [SCR-A04](#scr-a04).

<a id="scr-f08"></a>

### SCR-F08 — Reports, statements and contribution

**Team · Finance · Core · Proposed design**

Run reconciled operational and financial reports with understandable basis and exact drill-down.

![Proposed screen F08: Reports, statements and contribution](screens/wireframes/F08.svg)

**Desktop example** · [General ledger and range selection](screens/desktop/README.md#ledger). [Workflow and acceptance](DESKTOP_WORKFLOWS.md).

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#finance)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#reports)

**Finance** · [Required controls](CORE_FINANCE.md#reports) · [FC15, FC19, FC29–FC31, FC39, FC40](finance/FINANCE_ACCEPTANCE.csv)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW21, SW41, SW46–48](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP28–30, SP48–49, SP51–52, SP56–57, SP59–60](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP10, MP24, MP27–28, MP34–35, MP39–40, MP43, MP46–47, MP51–53, MP56–57, MP59–60](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-16) · [FA04, FA12, FA17–18, FA23, FA29–30, FA34, FA39, FA41–45, FA48–49, FA53, FA55–57, FA59–60](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-20) · [PJ12, PJ19, PJ35–37, PJ41–46, PJ48–49, PJ53, PJ56–57, PJ59–60](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-20) · [RT14, RT35, RT37, RT40, RT45, RT46, RT51, RT54, RT56, RT57, RT59](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Finance; CFO; Permitted operators; Group reviewer.

**Fields:** *Report [catalogue]; *Business/book/currency [scope]; *Effective cutoff/period [dates]; Recorded/report-version cutoff [optional]; Dimensions/party/item [filters]; Original/as-of/latest cost [choice]; Comparative/budget [optional]; Detail/subtotals [options]; Projection horizon, scenario and opening checkpoint [conditional]; Working capital mapping and cost basis [conditional]; Agreement, statement, claim, hold and consumption [rebates]; Source row, original cost and dated adjustment [history]; Company, reporting group, member columns, mappings, FX, eliminations and issue version [REP29]; As issued or revised, recorded-through checkpoint, functional currency, gross open, unused cash and net; Warehouse reconciliation, valuation basis, historical group and posting checkpoint.

**Actions:** Run; Explain measure; Drill to source/allocations; Save view; Export PDF/CSV; Issue versioned report; Compare periods; Compare actual cash and forecast; Explain working capital; Reconcile REP20; Open monthly Finance pack; Assign variance owner; Run consolidated statements; Reconcile internal balances; Trace unrealised margin; Submit group version for approval; Reproduce previous issue; Compare report versions; Trace each unresolved stock difference to its GL line, source and cost version.

**Rules:** Report headers declare basis and exclusions; Use only settlement and undo effects through the cutoff. Show later settlements separately; Latest-attributed cost is labelled and does not rewrite issued financial reports; Legacy profitability remains labelled evidence; Every export obeys field/record permissions; Group views cannot overwrite subsidiary books; Include earned rebates once in contribution and keep imported profitability separate from posted values; Reconcile earned benefit once; Distinguish imported as-of cost from booked and latest cost; Separate combined from consolidated results; A restricted subset cannot be issued as a full group; Preserve standalone trial balances; Full authorised totals must reconcile before paging and export; Offsetting warehouse or account discrepancies cannot disappear in a total.

**States:** Parameters; Running; Complete; Partial/incomplete basis; Saved snapshot; Failed/resumable; Snapshot superseded; Warehouse review required.

**Effects:** Read-only reports; drill-down never posts another adjustment.

**Acceptance:** GL/stock/party totals agree with their source allocations and visible/exported filters; contribution distinguishes original and adjusted cost (A15/A27/A31/A40). Reconcile REP29 to €540 group profit and €240 closing inventory with no change to member books (J14/Q15). February settlement clears current AR while the issued January report retains 151. USD 100 at 0.90 plus EUR 50 shows EUR 140. FC31 and SW50 show 22 units at €252, GRNI €48, delivered asset €20 and cost of sales €60.

**Worked checks** · [Q14](WORKED_ACCEPTANCE_CASES.md#q14) · [Q15](WORKED_ACCEPTANCE_CASES.md#q15) · [Q16](WORKED_ACCEPTANCE_CASES.md#q16) · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Service · F22** · [Checks SV04, SV35–36, SV48, SV50, SV59](service/SERVICE_ACCEPTANCE.csv) · Filter REP36–38, explain denominators, open authorised sources and reproduce the export.

**Requirements:** REQ-F06, REQ-F08, REQ-F09, REQ-F10, REQ-F11, REQ-F12, REQ-F14, REQ-F15, REQ-F16, REQ-F17, REQ-F18, REQ-F19, REQ-F20, REQ-F21, REQ-F22, REQ-F23. **Related screens:** [SCR-C03](#scr-c03), [SCR-C04](#scr-c04), [SCR-W11](#scr-w11), [SCR-W12](#scr-w12), [SCR-F04](#scr-f04), [SCR-A03](#scr-a03), [SCR-R02](#scr-r02), [SCR-R03](#scr-r03), [SCR-F01](#scr-f01), [SCR-F02](#scr-f02), [SCR-F06](#scr-f06), [SCR-F07](#scr-f07).

<a id="scr-o01"></a>

### SCR-O01 — Budgets and commitments

**Team · Projects and costing · Core · Proposed design**

Control mandatory project budgets, approved changes, commitments, actuals and remaining forecasts. Preserve wider optional budgets.

The earlier wireframe illustrates layout only. Apply the current fields, actions and [project workflows](#project-workflows) below and in J16.

![Proposed screen O01: Budgets and commitments](screens/wireframes/O01.svg)

**Finance** · [Required controls](CORE_FINANCE.md#gates) · [FC32](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP32](trading/TRADING_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-8) · [PJ05, PJ09–12, PJ49, PJ55](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Budget owner; Controller; Approver; Project manager.

**Fields:** *Budget/version/year [identity]; *Dimension/project/account [scope]; Period amounts [decimal]; Distribution [policy]; Warning/stop thresholds [decimal]; Commitments [read-only]; Actuals/variance [read-only]; Revision reason [text]; Commitment released, remaining commitment and actual cost; Activity, original baseline and authorised changes; Available to commit and forecast basis.

**Actions:** Create; Distribute; Submit/approve; Revise; Review commitment; Explain variance; Trace replacement; Compare plan to actual; Reserve funds; Examine concurrent requests; Transfer funding; Measure forecast headroom.

**Rules:** Request, order and actual expenditure are not summed twice; Warning versus stop policy is explicit; Budget revision retains previous version; Public-sector encumbrance engines remain deferred; Prevent duplicate consumption across commitment and expense; Retain the original commitment through proportional relief; Include an existing order only once in the remaining forecast.

**States:** Draft; Approved; Active; Revised; Closed; Unresolved allocation; Blocked by limit; Override pending.

**Effects:** Budget/commitment records; actual GL only under explicitly activated supported policy.

**Acceptance:** Require project controls in M3. A €100 commitment accepted and matched for €40 leaves €60 open and €40 actual. Prove simultaneous spend protection, €290 available and €200 forecast headroom in REP24 (A25/A30).

**Requirements:** REQ-F12, REQ-F20, REQ-F23. **Related screens:** [SCR-P02](#scr-p02), [SCR-P03](#scr-p03), [SCR-F08](#scr-f08), [SCR-O09](#scr-o09).

<a id="scr-o02"></a>

### SCR-O02 — Assets, depreciation and disposal

**Team · Fixed assets · Core · Proposed design**

Maintain asset custody and books from acquisition/CWIP to depreciation, maintenance and disposal.

![Proposed screen O02: Assets, depreciation and disposal](screens/wireframes/O02.svg)

**Finance** · [Required controls](CORE_FINANCE.md#gates) · [FC32](finance/FINANCE_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-19) · [FA01–43, FA45–59](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-13) · [PJ22](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Asset accountant; Custodian; Approver.

**Fields:** *Asset/category [identity]; Acquisition source/date [reference]; Cost/CWIP components [allocations]; *Book/method/life [policy]; Custodian/location [lookup]; Depreciation schedule [read-only]; Impairment/revaluation [permission]; Disposal proceeds/date [conditional]; Book, opening value, transfer share, depreciation, disposal and gain or loss; Owner, site, tag and component; Readiness and retirement dates; Source shares and remaining rights; Book purpose, version and next charge; Verification status and official receipt.

**Actions:** Create from purchase; Capitalise; Assign/move custody; Preview depreciation run; Post adjustment; Sell/scrap; Open book history; Trace scheduled posting; Reconcile closing value; Commission components; Verify or transfer a tag; Resume a run; Replace or split; Remeasure; Retire a share; Reverse with evidence; Reconcile REP22.

**Rules:** Purchasing/inventory acquisition is capitalised once; Book schedules and accumulated depreciation reconcile independently; Custody movement is not a second acquisition; Disposal accounts for carrying value and gain/loss; Country-specific depreciation variants are deferred; Each occurrence posts once for the enabled book; Revalidate access, owner, approved version and period; A charge needs its official decision and cannot repeat after rescheduling; Hide value from unauthorised custody roles; Preserve history on disposal, transfer and deactivation.

**States:** CWIP; Ready; In service; Held; Fully depreciated; Disposed; Book difference; Awaiting acceptance; Pending server receipt; Needs review; Part retired; Reversed; Held for sale.

**Effects:** Authorised component and book events with durable links to each posting, non-financial observation and reversal.

**Acceptance:** Acquisition, depreciation and disposal tie to GL by book without capitalising the same invoice twice (A24/A31). Tie each selected book to acquisition, depreciation, disposal and closing GL controls. Prove FA01–57, including a lost reply, physical verification and trace from REP22 to the exact approved amount and back.

**Service · F22** · [Checks SV11, SV16, SV41–43, SV45, SV48–50, SV55, SV59](service/SERVICE_ACCEPTANCE.csv) · Link internal equipment to its asset or component. Separate upkeep from approved improvement.

**Requirements:** REQ-F19, REQ-F23. **Related screens:** [SCR-P05](#scr-p05), [SCR-F04](#scr-f04), [SCR-F08](#scr-f08), [SCR-O10](#scr-o10).

<a id="scr-o03"></a>

### SCR-O03 — BOMs, routings and production resources

**Team · Manufacturing · Factory · Proposed design**

Define versioned recipes, operations, workstations and planned material/labour/overhead costs.

![Proposed screen O03: BOMs, routings and production resources](screens/wireframes/O03.svg)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-5) · [MP03–09, MP14, MP19, MP26–28, MP41, MP56](production/PRODUCTION_ACCEPTANCE.csv)

**Users:** Production planner; Cost accountant.

**Fields:** *Output item/version [identity]; *Components/UOM/yield [lines]; Effective dates [range]; Operations/workstations [optional route]; Planned time/rates [decimal]; Scrap/co-output [qualified mode]; Cost estimate [read-only]; Approval [status]; Batch basis, effectivity, yield, scrap basis, approved substitutes, calendar, alternate capacity and rate revision.

**Actions:** Create version; Compare versions; Estimate cost; Validate cycles/UOM; Approve; Activate; Compare affected parents, simulate a revision and approve with an effective interval.

**Rules:** A released work order keeps its BOM/route snapshot; Cyclic BOM and invalid UOM block activation; Bounded stock conversion can use a simple BOM without activating full routing/WIP; Specialist process/lean variants stay deferred; Reject ambiguous or cyclic methods and unavailable calendars. Freeze approved units, formulas, rates and operations at release.

**States:** Draft; Invalid; Approved; Active; Superseded; Change awaiting approval.

**Effects:** Production definitions and estimates only.

**Acceptance:** A BOM revision changes future eligible work without rewriting an existing released order (A21/A32). Show why a method applies and which released jobs retain the old revision. Prove a multi-level estimate with one yield adjustment.

**Service · F22** · [Checks SV47](service/SERVICE_ACCEPTANCE.csv) · Freeze the service kit revision. Compare planned lines, substitutes, issues and unused returns.

**Requirements:** REQ-F16. **Related screens:** [SCR-W09](#scr-w09), [SCR-O04](#scr-o04), [SCR-O05](#scr-o05).

<a id="scr-o04"></a>

### SCR-O04 — Demand, MRP and production planning

**Team · Manufacturing · Factory · Proposed design**

Turn demand and forecast into reviewable production and purchase proposals.

![Proposed screen O04: Demand, MRP and production planning](screens/wireframes/O04.svg)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-8) · [MP05, MP07–08, MP10–20, MP28, MP51–52, MP55–57, MP59](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-7) · [PJ06–07](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Production planner; Purchasing.

**Fields:** *Planning horizon [dates]; Demand sources [selection]; Stock/reservations [snapshot]; BOM versions [resolved]; Lead times/calendars [settings]; Capacity [constraints]; Proposed orders [read-only]; Exception messages [read-only]; Plan cutoff, forecast consumption, safety target, dated balances, demand links, lot rules, fences and finite resource load.

**Actions:** Run plan; Explain shortage; Adjust proposal; Approve selected proposals; Create purchase/work orders; Replan; Compare simulations, trace a shortage, reschedule, split and firm a share.

**Rules:** Forecast and plan suggestions do not create actual stock or GL; Existing firm supply is not ordered twice; Plan basis/revision is visible; Capacity conflicts and missing BOM/lead times are explicit; Explain protected demand and any infeasible dates. Revalidate the source and capacity on approval. Reject a stale plan.

**States:** Draft inputs; Calculating; Exceptions; Proposals ready; Part released; Superseded; Stale, frozen or capacity constrained.

**Effects:** Proposals and explicitly released commitments only.

**Acceptance:** Rerunning unchanged demand does not duplicate released work/purchase orders (A21/A34/A40). Show how a late receipt changes the buy proposal and prevent two planners from booking the same interval.

**Service · F22** · [Checks SV47](service/SERVICE_ACCEPTANCE.csv) · Reserve downtime and recalculate affected capacity without subtracting overlapping stops twice.

**Requirements:** REQ-F16, REQ-F07, REQ-F14. **Related screens:** [SCR-O03](#scr-o03), [SCR-O05](#scr-o05), [SCR-P02](#scr-p02), [SCR-P03](#scr-p03), [SCR-W03](#scr-w03).

<a id="scr-o05"></a>

### SCR-O05 — Work orders and WIP

**Team · Manufacturing · Factory · Proposed design**

Control material, work, partial/SFG/FG output and final costs for the standard factory.

![Proposed screen O05: Work orders and WIP](screens/wireframes/O05.svg)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-11) · [MP04, MP17, MP21–26, MP30, MP32–33, MP35, MP40–48, MP50–51, MP53, MP56–57, MP59](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-15) · [FA11, FA41](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ07, PJ21, PJ23](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Production planner; Supervisor; Cost accountant.

**Fields:** *Work order/BOM/version [identity]; *Target quantity/UOM [decimal]; Source/WIP/output warehouses [dimensions]; Reservations [links]; Materials/operations [progress]; Partial outputs/scrap [lines]; WIP/estimated/actual cost [permission]; Completion date [date]; Order snapshot, claimed lots, WIP by book, open input, scrap, held output, cost to complete and variance.

**Actions:** Release; Reserve/transfer; Start work; Record consumption; Record partial output; Review WIP; Finish/settle; Correct; Release, stage, pause, return unused inputs, reverse a share, settle or close.

**Rules:** Reservations remain owned by the correct work order even when source and WIP warehouse coincide; Output does not duplicate earlier consumption; Unused material and scrap have explicit disposition; Finishing checks unresolved quantities and cost sources; Keep operational completion separate from financial settlement. Block closure on unprocessed events, unresolved holds or unexplained value.

**States:** Draft; Released; In progress; Part output; Ready to finish; Finished; Correction pending; On hold, completed awaiting settlement or settled.

**Effects:** Qualified material/WIP/work/output/settlement operations with exact lineage.

**Acceptance:** Material, labour, overhead, partial output and final variance reconcile without consuming another work order’s reservation (A21/A22). Recover repeated partials, display before and after costs and follow the sold quantity into contribution.

**Service · F22** · [Checks SV43, SV47](service/SERVICE_ACCEPTANCE.csv) · Keep the maintenance order distinct from production WIP and show blocked operations.

**Requirements:** REQ-F16, REQ-F14, REQ-F15. **Related screens:** [SCR-O03](#scr-o03), [SCR-O06](#scr-o06), [SCR-W03](#scr-w03), [SCR-W12](#scr-w12), [SCR-F08](#scr-f08).

<a id="scr-o06"></a>

### SCR-O06 — Operator job and output tablet

**Team · Manufacturing · Factory · Proposed design**

Capture simple shop-floor starts, consumption, time, inspection and output at the workstation.

![Proposed screen O06: Operator job and output tablet](screens/wireframes/O06.svg)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-14) · [MP07, MP20, MP24–25, MP27–36, MP41, MP48–49, MP54–59](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ21](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Operator; Production supervisor.

**Fields:** *Assigned work/job [lookup]; Operation/workstation [read-only]; *Quantity/UOM [decimal]; Batch/serial [conditional]; Start/stop/time [capture]; Scrap/rework reason [conditional]; Inspection result [reference]; Server confirmation [read-only]; Operation, assignment, shift, accepted time, downtime, measured inputs, uncovered requirement, lot, output split and server receipt.

**Actions:** Start/pause; Scan material; Record time; Record output; Report scrap/rework; Request help; Submit; Start, pause, resume, scan, submit a partial, query receipt and request correction.

**Rules:** Large controls support gloves/tablets; Permissions and work-order state revalidate at submit; Pending local capture is not official Team posting; Partial/SFG/FG output is explicitly identified; Failed submit preserves entered facts; Show measured and automatic quantities before confirmation. Count only acknowledged output and preserve unacknowledged facts across restart.

**States:** Assigned; Working; Paused; Captured; Awaiting confirmation; Confirmed; Exception; Queued, awaiting receipt, conflict or rejected.

**Effects:** Confirmed production/time/quality events under server authority; no local financial fallback.

**Acceptance:** Submitting the same partial output after a connection loss produces one accepted output event (A21/A34/A38). Enter five measured inputs and report four at two each. Apply three more once, even after losing the reply.

**Requirements:** REQ-F16, REQ-F18. **Related screens:** [SCR-O05](#scr-o05), [SCR-O08](#scr-o08), [SCR-C06](#scr-c06).

<a id="scr-o07"></a>

### SCR-O07 — Subcontract processing and custody

**Team · Manufacturing · Factory · Proposed design**

Manage supplier-held materials and inward work on customer-owned materials.

![Proposed screen O07: Subcontract processing and custody](screens/wireframes/O07.svg)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP55](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-16) · [MP38–39, MP56](production/PRODUCTION_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ20](projects/PROJECT_ACCEPTANCE.csv)

**Users:** Purchasing; Warehouse; Production; Finance.

**Fields:** *Direction/customer/supplier [choice]; *Processing order [identity]; Material owner [read-only]; Supplied/consumed/returned [quantities]; Service rate/charges [decimal]; Partial outputs [lines]; Custody locations [dimensions]; Billing source [links]; Direction, material owner, processor, issued lot, quantities with processor, returned, consumed and lost, service charge and linked receipt.

**Actions:** Send/receive materials; Record consumption; Receive/issue output; Return unused materials; Match service bill; Review custody; Send, receive partially, compare custody, match service, bill, return or correct.

**Rules:** Ownership is distinct from custody; Customer-owned material is not company inventory value; Service charges and output valuation link once; Partial processing and unused returns preserve source identity; Block excess returns and reconcile remaining custody separately from owned value and billed quantities.

**States:** Ordered; Materials pending; In process; Part output; Billing pending; Complete; With processor, partially returned or awaiting service match.

**Effects:** Qualified custody, material/output and service-cost/billing effects without fictitious ownership.

**Acceptance:** Inward subcontract material remains customer-owned through processing while the service invoice is billed correctly (A23). Reconcile output, scrap and unused material at the supplier. Credit a service once and confirm no duplicate inventory.

**Requirements:** REQ-F17, REQ-F14, REQ-F15. **Related screens:** [SCR-P03](#scr-p03), [SCR-P04](#scr-p04), [SCR-P05](#scr-p05), [SCR-W07](#scr-w07), [SCR-O05](#scr-o05).

<a id="scr-o08"></a>

### SCR-O08 — Quality inspections and nonconformance

**Team · Manufacturing · Factory · Proposed design**

Record incoming, in-process and outgoing results and control permitted disposition.

![Proposed screen O08: Quality inspections and nonconformance](screens/wireframes/O08.svg)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-15) · [MP34–37, MP50–51, MP56](production/PRODUCTION_ACCEPTANCE.csv)

**Users:** Quality inspector; Quality manager.

**Fields:** *Source/item/batch [lookup]; *Inspection template/version [lookup]; Sample size [decimal]; *Readings/pass criteria [typed]; Accepted/rejected quantity [decimal]; Nonconformance/cause [text]; Corrective action/owner [task]; Disposition approval [status]; Sampling rule, reading, tolerance, held lot, nonconformance, supervisor, disposition, affected shipments and quality cost.

**Actions:** Inspect; Record reading; Accept/reject; Open nonconformance; Assign action; Approve release/disposal; Review trend; Quarantine, release a share, reject, rework, start a recall and confirm corrective action.

**Rules:** Required readings cannot be skipped; Quality release requires authorised disposition; Rejection does not delete quantity or automatically expense goods; Template changes preserve past result interpretation; Held balances cannot be promised, consumed or shipped. Preserve the genealogy of split and reworked lots.

**States:** Required; In progress; Passed; Failed; Quarantined; Action open; Released/closed; Awaiting inspection, held, released in part, under recall or resolved.

**Effects:** Quality/eligibility records; stock/value changes only through explicit linked commands.

**Acceptance:** Rejected receipts remain traceable and unavailable until an approved disposition command completes (A10/A23). Trace a suspect input to affected outputs, deliveries and returns. Prove that a different authorised user controls release.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12)

**Service · F22** · [Checks SV15, SV45–46](service/SERVICE_ACCEPTANCE.csv) · Record limits, reading, tool and certificate. Route exceptions to independent release.

**Requirements:** REQ-F18, REQ-F14. **Related screens:** [SCR-P04](#scr-p04), [SCR-W10](#scr-w10), [SCR-O06](#scr-o06), [SCR-O10](#scr-o10).

<a id="scr-o09"></a>

### SCR-O09 — Projects, tasks, time and service billing

**Team · Projects and costing · Core · Proposed design**

Plan and cost work from award to close, with controlled partial billing and acceptance.

The earlier wireframe illustrates layout only. Apply the current fields, actions and [project workflows](#project-workflows) below and in J16.

![Proposed screen O09: Projects, tasks, time and service billing](screens/wireframes/O09.svg)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP39](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-7) · [FA12](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ01–09, PJ12–18, PJ21–60](projects/PROJECT_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR34](crm/CRM_ACCEPTANCE.csv) · A binding project award consumes the same accepted share once. A later order against that award cannot generate a second win.

**Users:** Project manager; Contributor; Finance; Billing.

**Fields:** *Project, company, book, profile and owner; Customer and contract where required; Activity, baseline, dependency and capacity; Progress and change evidence; Time, expense, stock and service shares; Pricing and cost policy; Commitment, cost and forecast; Available, held, billed and reopened quantities; Recognition, retention and margin subject to access.

**Actions:** Plan and baseline; Approve changes; Allocate resources and cost; Record and approve work; Reserve or release a proposal; Post through Team; Review performance; Issue linked correction; Reconcile, close and reopen.

**Rules:** Preserve signed versions and actual scope; Time alone has no automatic GL effect; Cost belongs to one source share; Treat a waived fee separately from a missing rate; Only approved eligible work may be held; Consume rights on official posting; Keep earnings, billing, cash and cost separate; Require controlled retention and WIP decisions.

**States:** Draft; Estimated; Approved; Active; On hold; Pending approval; Reserved; Part billed; Operationally complete; Financially closed; Reopened; Cancelled; Sync conflict.

**Effects:** Authorised plan, allocation, billing right, contract position and referenced financial effects with immutable corrections.

**Acceptance:** Prove J16, PJ01–57 and A25/A31. Restore a partially billed project and charge only the remaining work. Reconcile REP23 to €100 March profit and €96 cumulative April profit.

**Service · F22** · [Checks SV33, SV35](service/SERVICE_ACCEPTANCE.csv) · Share one entitlement and billing allocation across time, work, visits and project invoicing.

**Requirements:** REQ-F12, REQ-F20, REQ-F23. **Related screens:** [SCR-S07](#scr-s07), [SCR-P05](#scr-p05), [SCR-W07](#scr-w07), [SCR-O01](#scr-o01), [SCR-F08](#scr-f08), [SCR-F04](#scr-f04), [SCR-O02](#scr-o02), [SCR-O05](#scr-o05).

<a id="scr-o10"></a>

### SCR-O10 — Support, warranty and maintenance

**Team · Service management · Core · Proposed design**

Resolve a request, repair equipment or return a stopped asset to use. Review work, costs, commitments and settlement separately.

![Proposed screen O10: Support, warranty and maintenance](screens/wireframes/O10.svg)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-11) · [FA26, FA33](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-10) · [PJ21, PJ24](projects/PROJECT_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR38, CR41](crm/CRM_ACCEPTANCE.csv) · Only where enabled, receive a controlled case-to-job link. Keep intake, escalation, response and closure in S02 even when field service is disabled.

**Users:** Support agent · Service supervisor · Dispatcher · Technician · Maintenance planner · Quality reviewer · Billing reviewer.

**Fields:** Company, requester, site, owner, queue, priority and clock policy · Equipment, component, serial, custody and service history · Fault, coverage split, entitlement, estimate revision, payer and limit · Work order, visits, skills, crew, tools, timezone, travel and parts · Calendar, meter epoch, threshold, due cycle, shutdown and holds · Planned kit and time beside actual units, hours, rate, location and lot · Inspection, limits, certificate, evidence, refusal, next owner and due date · Approved, held, billed, recovered, adjusted and open amounts.

**Actions:** Receive, relate, assign or escalate · Assess cover and request authority · Open job, book or move visits · Check in, record actuals, return or exchange · Inspect, capture proof or flag a refusal · Stop, plan, generate, defer or release · Approve costs, invoice share or recovery · Reconcile, close or reopen.

**Rules:** Keep the desk available without dispatch · Require an active authorised request for conversion or an independent internal order · Check every resource and entitlement atomically · Distinguish planning from approved actuals · Hold unresolved offline work for review · Respect independent inspection and release · Bill an approved source only once.

**States:** Case received, waiting, breached, resolved, closed or reopened · Job approved, ready, active, on hold, reviewed or closed · Visit booked, travelling, working, failed or complete · Evidence local, pending, accepted or disputed · Cycle forecast, due, deferred, missed or fulfilled · Charge held, posted, partly settled or reversed.

**Effects:** Explicit stock, time, cost, recovery, asset and fiscal decisions under SE01–24. Closing a case or visit creates no automatic charge or write-off.

**Acceptance:** Prove the desk without dispatch, mixed repairs, internal breakdown and scheduled work, offline and competing changes, original and revised margin and capacity under J19 and A31.

**Worked checks** · [Q12](WORKED_ACCEPTANCE_CASES.md#q12) · [J19](WORKED_ACCEPTANCE_CASES.md#service-run)

**Service · F22** · [Checks SV01–29, SV31–33, SV35, SV37–49, SV51–60](service/SERVICE_ACCEPTANCE.csv) · Coordinate work across case, equipment, visits, depot, actuals, plans and financial review. Keep each decision independently visible.

**Requirements:** REQ-F22, REQ-F18, REQ-F19. **Related screens:** [SCR-W10](#scr-w10), [SCR-O02](#scr-o02), [SCR-S03](#scr-s03), [SCR-S07](#scr-s07), [SCR-W06](#scr-w06), [SCR-S02](#scr-s02), [SCR-C05](#scr-c05), [SCR-C06](#scr-c06), [SCR-W03](#scr-w03), [SCR-W07](#scr-w07), [SCR-O04](#scr-o04), [SCR-O08](#scr-o08), [SCR-O09](#scr-o09), [SCR-H03](#scr-h03), [SCR-F08](#scr-f08), [SCR-A05](#scr-a05), [SCR-A08](#scr-a08).

<a id="scr-o11"></a>

### SCR-O11 — POS sale, return and tenders

**Team · POS and retail · Core · Proposed design**

Issue a priced sale or linked return once, with a clear payment, output and synchronisation outcome.

![Proposed screen O11: POS sale, return and tenders](screens/wireframes/O11.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#pricing)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP12, SP55](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-13) · [RT01, RT02, RT03, RT04, RT05, RT06, RT07, RT08, RT09, RT11, RT12, RT13, RT14, RT15, RT16, RT17, RT18, RT19, RT20, RT21, RT22, RT23, RT24, RT25, RT26, RT27, RT28, RT29, RT30, RT31, RT32, RT33, RT34, RT35, RT43, RT44, RT45, RT47, RT48, RT49, RT51, RT52, RT53, RT54, RT55, RT56, RT57, RT58, RT59, RT60](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Cashier; POS supervisor.

**Fields:** *Register/shift [read-only]; Customer [optional policy]; *Scanned items/quantity [lines]; Price/discount [permission]; Original receipt [return]; *Tenders [split amounts]; Loyalty/coupon [qualified]; Receipt/confirmation status [read-only]; Published commercial terms [version]; Issuer/store/cashier/device/series [assigned]; Unit, label and tax allocation [quote]; Presented, retained, change and clearing [by method]; Terminal status and remaining rights [read-only].

**Actions:** Scan; Hold cart; Apply permitted discount; Take payment; Return item; Print receipt; View sync status; Compare grid, basket and checkout prices; Resume exclusively; Exchange; Check terminal result; Recover output or print marked copy; Review residual value.

**Rules:** Offline POS follows its explicit device/stock/credit/numbering limits; Pending receipts are visibly distinct from server-confirmed outcomes; Loyalty and coupons cannot be consumed twice; Sync uses original receipt/operation identity; Fiscal certification remains deferred; Use original receipt terms on returns and preserve offline price evidence; One accepted amount across display, payment and receipt; Unknown external results wait for inquiry; Reserve shared claims and retain original cost and tender limits.

**States:** Cart; Held; Tendering; Outcome unknown; Locally recorded; Pending sync; Confirmed; Output pending; Conflict needing review; Partly returned; Returned.

**Effects:** One linked sale or credit with stock, tax, liability and tender allocations. Preserve the governed offline exception.

**Acceptance:** A €23.60 sale retains €8.60 cash and €15 card. Reconnect and reprint without duplicate effects. Race two partial returns against the original balance (A28/A31/A34/A38).

**Worked checks** · [Q11](WORKED_ACCEPTANCE_CASES.md#q11) · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Requirements:** REQ-F21, REQ-F06, REQ-F09. **Related screens:** [SCR-O12](#scr-o12), [SCR-W06](#scr-w06), [SCR-M01](#scr-m01), [SCR-A01](#scr-a01), [SCR-C06](#scr-c06).

<a id="scr-o12"></a>

### SCR-O12 — POS shift and cash-up

**Team · POS and retail · Core · Proposed design**

Control drawer custody, blind count, independent approval and final server close. Trace unresolved payment and bank items.

![Proposed screen O12: POS shift and cash-up](screens/wireframes/O12.svg)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-5) · [RT01, RT03, RT05, RT18, RT19, RT25, RT36, RT37, RT38, RT39, RT40, RT41, RT42, RT46, RT47, RT49, RT50, RT51, RT52, RT53, RT54, RT56, RT57, RT58, RT59, RT60](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Cashier; POS supervisor; Finance.

**Fields:** *Register/cashier/shift [identity]; Opening float [money]; Expected tender totals [read-only]; *Counted cash/tenders [decimal]; Drops/payouts [links]; Unconfirmed receipts [read-only]; Difference/reason [conditional]; Approval [status]; Company/store/device/series/cutoff [assigned]; Pending operations and receipt gaps [read-only]; Bag and transfer references [custody]; X, Z and correction links [read-only].

**Actions:** Open shift; Record authorised cash movement; Count; Review pending sync; Submit cash-up; Approve difference; Deposit; Handover; Review X; Request server close; View Z; Link correction; Trace payout.

**Rules:** Consolidation does not repost already recognised sales or payments; Pending sync is visible and affects completeness; Cash differences need explicit authorised treatment; Shift and bank settlement remain different events; Hide expectations until blind count is submitted; Require independent approval and resolved sequence gaps before final Z; Append corrections without rewriting a closed shift.

**States:** Opening; Open; Closing count; Sync pending; Difference review; Awaiting confirmation; Closed; Correction linked.

**Effects:** One immutable server close with custody and variance decisions. Carry unsettled methods into clearing without duplicating receipts.

**Acceptance:** Compare €73 counted against €73.60 expected. Obtain independent shortage approval and the same Z after a lost reply. Trace the €15 to €14.55 bank and €0.45 fee (A28/A31).

**Worked checks** · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Requirements:** REQ-F21, REQ-F09, REQ-F23. **Related screens:** [SCR-O11](#scr-o11), [SCR-M03](#scr-m03), [SCR-M04](#scr-m04), [SCR-F08](#scr-f08).

<a id="scr-a01"></a>

### SCR-A01 — Users, roles, devices and approvals

**Team · Administration · Core · Proposed design**

Grant scoped capabilities and revoke access without making system administration financial authority.

![Proposed screen A01: Users, roles, devices and approvals](screens/wireframes/A01.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#authority)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP50](trading/TRADING_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-18) · [FA48](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ14, PJ48](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT02, RT03, RT04, RT21, RT24, RT55](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR09–10, CR25–26, CR52](crm/CRM_ACCEPTANCE.csv) · Enforce actual-user and territory grants on appointments, notes, campaign releases and access after transfer. Separate relationship from authority.

**Users:** Security administrator; Authorised approver.

**Fields:** *User/device [identity]; *Business membership [scope]; Roles [selection]; Record/field/export policy [rules]; Approval limits/maker-checker [policy]; Session/device status [read-only]; Offline POS allowance [qualified]; Revocation reason [conditional]; Dated company assignments, group rights, device and book scope [membership].

**Actions:** Invite/create user; Assign role; Preview effective access; Register device; Revoke session/device; Review access audit; Grant or revoke one company; Inspect group reporting permission.

**Rules:** Default deny applies beyond granted scope; Administrative access does not automatically grant posting/approval; Revocation applies on the next protected request; Offline POS has bounded permitted behaviour; Audit captures who changed access and when; Separate administration, financial posting, approval, cancellation, lock, reopen and sensitive export grants; Enforce effective permissions independently on each protected read and write.

**States:** Invited; Active; Suspended; Device trusted; Revoked; Expired.

**Effects:** Access and device policy only.

**Acceptance:** A revoked operator cannot post or export through an old session, even if a screen remains cached (A35/A38).

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10)

**Service · F22** · [Checks SV08, SV28, SV46, SV51–52](service/SERVICE_ACCEPTANCE.csv) · Apply current company, crew, skill, site, technician and recipient rights to every action.

**Requirements:** REQ-F03, REQ-F21, REQ-F26. **Related screens:** [SCR-C01](#scr-c01), [SCR-C05](#scr-c05), [SCR-O11](#scr-o11), [SCR-A07](#scr-a07).

<a id="scr-a02"></a>

### SCR-A02 — Atlas Studio — Forms, fields and workflow designer

**Team · Administration · Core · Proposed design**

Design private applications in the native workspace, extend standard DocTypes and manage releases under separate installation and activation permissions. Follow the [mandatory workflows](#studio-workflows) and [role boundaries](ATLAS_STUDIO.md#roles).

![Atlas Studio designer with a scoped invoice extension and field inspector](studio/Atlas_Studio_Designer.png)

[Interactive prototype](studio/Atlas_Studio.html) · [Sales user mockup](studio/Atlas_Sales_User.png) · [Walkthrough and limits](ATLAS_STUDIO.md#design) · [Earlier A02 wireframe](screens/wireframes/A02.svg)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP54](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP50](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-19) · [FA50](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17) · [PJ50](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT48](retail/RETAIL_ACCEPTANCE.csv)

**CRM · F04** · [Checks CR52](crm/CRM_ACCEPTANCE.csv) · Preview the published stage, reason and evidence rules. An extension cannot bypass a permission decision or release an unissued offer.

**Users** include the system configurator, module owner, application developer, application administrator and authorised support user. Each sees only permitted tools.

**Workspace** · Application and environment selector, object explorer, responsive canvas, property inspector, Rust and Flutter source references, access, local tests and release diff. Use drag-and-drop and keyboard alternatives. Support undo, redo, conflict review and sandbox comparison with vanilla.

**Fields:** *Entity/field/workflow [identity]; Field type/required/default [definition]; Layout/visibility [rules]; Validation [safe rule]; Role access [scope]; Transition/action [qualified]; Version/migration [read-only]; Preview sample [synthetic].

**Actions** include adding a field or DocType, arranging forms, defining workflows, previewing by role, publishing and safely retiring a version. Authorised application managers inspect the package, preview grants and migrations, install, enable, upgrade, disable, recover and export.

**Rules:** Customisation cannot edit posted facts or call arbitrary posting effects; Required custom fields appear in import and screen validation; Renames preserve stored identity; Workflow permissions revalidate at commit; Metadata rollback requires compatible migration.

**States** include draft, invalid, conflict, preview, ready for review, approval invalidated, published and superseded definitions. Show staged, active, incompatible, recovery required and disabled applications separately.

**Effects:** Versioned presentation/data definitions; financial commands remain protected.

**Acceptance:** A required custom field behaves consistently on screen and import, and hiding a field cannot bypass authority (F02/A32/A35). Prove [XF01–XF03, XF07 and XF10](EXTENSION_FRAMEWORK.md#acceptance) with activated and excluded books. Require [Studio acceptance](ATLAS_STUDIO.md#decision) on the actual native build, including the external editor handoff, isolated role preview and two-device evidence.

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10)

**Service · F22** · [Checks SV07, SV53–54](service/SERVICE_ACCEPTANCE.csv) · Preview and version work templates without bypassing admission, approval or posting.

**Requirements:** REQ-F02, REQ-F03. **Related screens:** [SCR-C03](#scr-c03), [SCR-C04](#scr-c04), [SCR-C05](#scr-c05), [SCR-A03](#scr-a03), [SCR-A04](#scr-a04).

<a id="scr-a03"></a>

### SCR-A03 — Print formats, reports and workspace configuration

**Team · Administration · Core · Proposed design**

Maintain reusable document outputs, report templates and role workspaces.

![Proposed screen A03: Print formats, reports and workspace configuration](screens/wireframes/A03.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#documents)

**Stock and warehouse** · [Required controls](CORE_STOCK_AND_WAREHOUSE.md#sw-section-18) · [SW43](stock/STOCK_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-11) · [SP31](trading/TRADING_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT26, RT48](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Configurator; Finance report owner.

**Fields:** *Template/type/version [identity]; Layout/sections [definition]; Permitted fields [selection]; Group/formula basis [report]; Branding [configured]; Locale/number format [choice]; Delivery defaults [optional]; Preview [synthetic]; Customer layout and source order [version].

**Actions:** Design; Preview; Validate totals/permissions; Publish; Assign to role/document; Restore prior version; Resolve conflicting layouts.

**Rules:** Printed/exported amounts use canonical calculations; Hidden costs remain hidden in outputs; Issued outputs retain version identity; Country fiscal layouts are not claimed certified; Workspace shortcuts do not grant new permissions; Freeze template and data at issue.

**States:** Draft; Validated; Published; Superseded.

**Effects:** Presentation/configuration only.

**Acceptance:** A report and its PDF/CSV match totals and access restrictions for the same scope (A31/A35).

**Worked checks** · [Q10](WORKED_ACCEPTANCE_CASES.md#q10) · [Q11](WORKED_ACCEPTANCE_CASES.md#q11)

**Requirements:** REQ-F02, REQ-F23. **Related screens:** [SCR-C02](#scr-c02), [SCR-C06](#scr-c06), [SCR-F08](#scr-f08), [SCR-A02](#scr-a02).

<a id="scr-a04"></a>

### SCR-A04 — Business setup, opening and history import

**Team · Administration · Core · Proposed design**

Set up a fresh business or import opening/full history while preserving pending work and provenance.

![Proposed screen A04: Business setup, opening and history import](screens/wireframes/A04.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#migration)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#migration)

**Finance** · [Required controls](CORE_FINANCE.md#close) · [FC27, FC36](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-19) · [SP52](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Import contract](HISTORICAL_IMPORT.md)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-22) · [MP53](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-17) · [FA45–47](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-19) · [PJ45–46, PJ54](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-19) · [RT01, RT02, RT49, RT50, RT51, RT52](retail/RETAIL_ACCEPTANCE.csv)

**HR and payroll** · Open the protected employer package in [H06](#scr-h06). Choose opening, history, provider or comparison. Require HP45 and HP53.

**CRM · F04** · [Checks CR53–55, CR60](crm/CRM_ACCEPTANCE.csv) · Compare live versus inert historical CRM records, permission evidence, unapplied work, rejected keys and signed quote residuals before activation.

**Users:** Implementation administrator; Finance approver; Group administrator.

**Fields:** *Business/profile [identity]; Fiscal years/currencies [settings]; Masters/accounts/tax [mappings]; *Opening or history scope [choice]; Source/date/key [file metadata]; Stock layers/open AR/AP [datasets]; External payroll journal [optional batch]; Exceptions/control totals [read-only]; Import destination, live mode, owner dates and cutoff [rebates]; Tenant, company code, name, colour, hierarchy, dates and reporting currency [organisation]; Historic paid amount, remaining item, source key, original due date and control comparison. Package revision, scope, coverage, checkpoints, controls and quarantined groups.

**Actions:** Configure business; Upload/map; Preview; Reconcile; Import resumably; Continue pending work; Approve handover; Compare agreements; Check unconverted terms; Verify unpaid opening obligations; Create group or single company; Map shared masters; Migrate a verified local book; Compare opening with history; Review duplicates. Preview openings or full history, resume, inspect a delta and reconcile.

**Rules:** Opening and history overlap cannot be counted twice; Imported IDs/dates and unknown fields retain provenance; Import does not send historical messages, collect money or dispatch goods; External payroll import is not native payroll; Cutover is separately authorised; Show available history, reversible actions and the approved continuation basis for each opening or full-history route; Reimport preserves source identity; Distinguish reference history from collectible or payable amounts; Reject group cycles, duplicate members and ambiguous legacy records; Never infer a tenant from email; Disallow overlapping opening and history effects. Require same-view controls and isolate unresolved facts before accepting any affected period.

**States:** Setup; Mapping; Preview exceptions; Ready; Importing; Partial/resumable; Reconciled; Approved; Opening discrepancy.

**Effects:** Reconciled master/history/opening commands under one declared authority and scope.

**Acceptance:** Reimport adds no duplicates and an imported part-received order can continue correctly (J11/A36/A43). A migrated 100 obligation with 70 already paid opens at 30 without another invoice or delivery. Load two periods, retry, resolve a late adjustment and continue a migrated invoice on a restored copy (HI01–HI06).

**Worked checks** · [Q01](WORKED_ACCEPTANCE_CASES.md#q01) · [Q16](WORKED_ACCEPTANCE_CASES.md#q16)

**Service · F22** · [Checks SV12, SV55, SV60](service/SERVICE_ACCEPTANCE.csv) · Set calendars, shifts, service policies, job types, coverage, import mappings and release controls.

**Requirements:** REQ-F01, REQ-F25, REQ-F27. **Related screens:** [SCR-F02](#scr-f02), [SCR-F03](#scr-f03), [SCR-A05](#scr-a05), [SCR-A06](#scr-a06), [SCR-F08](#scr-f08), [SCR-R01](#scr-r01), [SCR-C01](#scr-c01), [SCR-H06](#scr-h06).

<a id="scr-a05"></a>

### SCR-A05 — Integrations and durable job queues

**Team · Administration · Core · Proposed design**

Manage the [mandatory REST API and read-only MCP server](#integration-workflows), configure selected adapters and reconcile external requests, callbacks and jobs.

**Connection detail · M3.** Display channel, client, purpose, identity, company, book, grant, expiry, version, status and last safe diagnostic. Show declared limits and the grant preview before activation. Test with synthetic reads, suspend or resume, rotate credentials and revoke. Show disabled, pending approval, active, restricted, expired, throttled and unavailable states in words. Link to scoped audit and operation recovery. Require RM02, RM19 and RM21.

![Proposed screen A05: Integrations and durable job queues](screens/wireframes/A05.svg)

**Commercial workflow** · [Requirements and controls](INSIGHT_BUSINESS_WORKFLOWS.md#controls)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#authority)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP05, SP07, SP24, SP40, SP53, SP58](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Import contract](HISTORICAL_IMPORT.md)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP29, MP31, MP49, MP54, MP58](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-9) · [FA20–23, FA51–52, FA58](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ27, PJ47, PJ50–52, PJ58](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT20, RT40, RT48, RT49, RT58](retail/RETAIL_ACCEPTANCE.csv)

**HR and payroll** · Prevent private payroll discovery and generic mutation. Verify safe projections and revocation under HP04, HP52 and HP58.

**CRM · F04** · [Checks CR02, CR08–09, CR21, CR24–27, CR51–55, CR58, CR60](crm/CRM_ACCEPTANCE.csv) · Track campaign and offer operations, held replies and unresolved delivery attempts. Reauthorise every manual release and reconcile before retry.

**Users:** Integration administrator, Support, Security administrator and Integration developer.

**Fields:** *Adapter/purpose [choice]; Source/destination ownership [contract]; Credentials [secret input]; Mapping/version [reference]; Idempotency/reference [read-only]; Queue/state [read-only]; Failure details [redacted]; Retry policy [bounded]; Supplier policy, budget and actual usage [when enabled]; Pair, issuing company, target, child key and recovery state [job]. Historical mode, side-effect audit and source checkpoint.

**Actions:** Configure/test connection; Enable; Pause; Inspect payload safely; Retry same job; Reconcile duplicate; Rotate secret; Review capture routing; Inspect AI usage and failure; Inspect blocked counterpart; Resolve prior outcome. Inspect blocked sends and recover uncertain outcomes.

**Rules:** Document ownership prevents two systems posting the same event; Secrets never appear in ordinary exports; Callbacks and retries retain source identity; Restored systems start integrations paused; Unsupported country/specialist adapters remain disabled; Meter once per authorised company request; Manual workflows remain available; Each job resumes in its originating context; Reject a changed payload on retry. Imported transactions cannot emit new documents, collections or outbound events.

**States:** Disabled; Configured; Healthy; Queued; Failed; Quarantined; Paused.

**Effects:** Only declared adapter-owned commands; job delivery itself is not a new business event.

**Acceptance:** Duplicate callbacks create one result and retry after restore does not resend a completed external action (A34/A36/A37). Prove replay adds zero side effects and new live work emits once (HI03–HI04).

**Worked checks** · [Q04](WORKED_ACCEPTANCE_CASES.md#q04) · [Q08](WORKED_ACCEPTANCE_CASES.md#q08) · [Q13](WORKED_ACCEPTANCE_CASES.md#q13) · [Q17](WORKED_ACCEPTANCE_CASES.md#q17)

**Service · F22** · [Checks SV06, SV37–38, SV42, SV53–54, SV58](service/SERVICE_ACCEPTANCE.csv) · Track retries, held sends, callbacks, occurrence generation and late acknowledgements per operation.

**Requirements:** REQ-F24, REQ-F25, REQ-F26. **Related screens:** [SCR-C06](#scr-c06), [SCR-A01](#scr-a01), [SCR-A02](#scr-a02), [SCR-A04](#scr-a04), [SCR-A06](#scr-a06), [SCR-A07](#scr-a07).

<a id="scr-a06"></a>

### SCR-A06 — Backup, restore and upgrade

**Team · Administration · Core · Proposed design**

Protect and recover business data, cost history, attachments and pending operations.

![Proposed screen A06: Backup, restore and upgrade](screens/wireframes/A06.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#migration)

**Finance** · [Required controls](CORE_FINANCE.md#posting) · [FC02, FC27, FC33, FC35](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP53, SP58](trading/TRADING_ACCEPTANCE.csv)

**Specification 1.14** · [Import contract](HISTORICAL_IMPORT.md)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP54, MP58](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-17) · [FA47, FA52, FA58](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-19) · [PJ47, PJ58](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT25, RT52, RT53, RT58, RT60](retail/RETAIL_ACCEPTANCE.csv)

**Users:** System administrator; Recovery operator.

**Fields:** *Business/environment [scope]; Backup location/version [reference]; Last successful backup [read-only]; Restore target [isolated choice]; Compatibility checks [read-only]; Checkpoint/report controls [read-only]; Upgrade package/version [reference]; Approval/reason [conditional]; Company database, outbox, attachment manifest and group checkpoint [restore]; Original value, conversion difference, checkpoint and unreconciled external operations. Backup scope, import generation, recovery objective and post-restore checks.

**Actions:** Back up; Verify archive; Restore to isolated target; Reconcile; Upgrade preview; Resume approved service; Export recovery evidence; Reconcile restored group; Preview conversion; Compare restored controls. Restore in isolation, compare controls and resume the last complete group.

**Rules:** Restore preserves IDs, allocations, outstanding work and report versions; Integrations remain paused until deliberately resumed; Destructive replacement needs explicit authority; Recovery and timing targets are measured, not implied by a green job; Existing supported books remain readable; Pause linked work after asymmetric restore until child results and source checkpoints reconcile; Quarantine uncertain differences before switching readers or resuming delivery. Protect later native postings during recovery.

**States:** Ready; Backing up; Verified; Restoring; Validation; Upgrade blocked; Recovered; Failed/resumable; Reconciliation required.

**Effects:** Recovery/upgrade of existing facts; no replayed business effects or duplicate integrations.

**Acceptance:** A restored copy reproduces document, stock, GL and pending-operation controls before it serves live users (A37/A40). Interruption and restore preserve original values, pending operations and issued cutoffs. Prove current restore and recovery against declared budgets (HI06–HI08).

**Worked checks** · [Q16](WORKED_ACCEPTANCE_CASES.md#q16) · [Q17](WORKED_ACCEPTANCE_CASES.md#q17)

**Service · F22** · [Checks SV27, SV52, SV56, SV58, SV60](service/SERVICE_ACCEPTANCE.csv) · Hold dispatch and posting after restore until queues and independent effects reconcile.

**Requirements:** REQ-F26, REQ-F25. **Related screens:** [SCR-A04](#scr-a04), [SCR-A05](#scr-a05), [SCR-A07](#scr-a07), [SCR-F08](#scr-f08).

<a id="scr-a07"></a>

### SCR-A07 — Audit, diagnostics and data health

**Team · Administration · Core · Proposed design**

Investigate errors and trace operations without altering history or leaking private data.

![Proposed screen A07: Audit, diagnostics and data health](screens/wireframes/A07.svg)

**Finance** · [Required controls](CORE_FINANCE.md#retained) · [FC29, FC33, FC35](finance/FINANCE_ACCEPTANCE.csv)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-18) · [SP53, SP60](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP55, MP58, MP60](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-18) · [FA53, FA58, FA60](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18) · [PJ29, PJ44, PJ53–54, PJ58, PJ60](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-6) · [RT04, RT16, RT21, RT23, RT24, RT25, RT38, RT48, RT53, RT55, RT58](retail/RETAIL_ACCEPTANCE.csv)

**Users:** Auditor; Support; Administrator.

**Fields:** *Scope/time range [filters]; Operation/document/user [lookup]; Audit events [read-only]; Queue/performance [measures]; Reconciliation checks [read-only]; Diagnostic selection [redacted]; Support access expiry [permission]; First affected sequence, source IDs, missing and extra values, repair checkpoint and exception owner.

**Actions:** Search audit; Trace operation; Open source; Run permitted health check; Export redacted diagnostics; Revoke support access; Isolate differing range; Compare rebuilt projection.

**Rules:** Audit is append-only and permission filtered; Diagnostic exports omit secrets and unrelated businesses; Health checks do not silently repair financial data; Performance targets reference representative workloads; Unknown outcome is investigated before retry; Repair projections from immutable facts without deleting entries or repeating external effects.

**States:** Healthy; Warning; Blocking issue; Investigating; Resolved with evidence; Shadow comparison failed.

**Effects:** Read-only diagnostics except explicit authorised operational actions.

**Acceptance:** An auditor explains who changed a posting profile and which later documents used it without modifying any voucher (A32/A35/A40). Two rebuilds reproduce identical controls and generate zero new accounting documents.

**Worked checks** · [Q17](WORKED_ACCEPTANCE_CASES.md#q17)

**Service · F22** · [Checks SV10, SV14, SV21–22, SV25, SV28, SV52, SV56, SV60](service/SERVICE_ACCEPTANCE.csv) · Audit changes, grants, disclosure, reassignment, suppression, corrections and evidence release.

**Requirements:** REQ-F03, REQ-F26, REQ-F23. **Related screens:** [SCR-C06](#scr-c06), [SCR-A01](#scr-a01), [SCR-A05](#scr-a05), [SCR-F04](#scr-f04).

<a id="scr-a08"></a>

### SCR-A08 — Module and commercial profile selection

**Team · Administration · Core · Proposed design**

Declare the supported business profile and activate only qualified optional capabilities.

![Proposed screen A08: Module and commercial profile selection](screens/wireframes/A08.svg)

**Multi-company** · [Scope and controls](MULTI_COMPANY.md#scope)

**Sales and purchasing** · [Required controls](CORE_SALES_AND_PURCHASING.md#sp-section-22) · [SP55, SP60](trading/TRADING_ACCEPTANCE.csv)

**Manufacturing** · [Required controls](CORE_MANUFACTURING_AND_PLANNING.md#mp-section-20) · [MP01, MP60](production/PRODUCTION_ACCEPTANCE.csv)

**Fixed assets** · [Required controls](CORE_FIXED_ASSETS.md#fa-section-1) · [FA01, FA60](assets/ASSET_ACCEPTANCE.csv)

**Project management and costing** · [Required controls](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-6) · [PJ01, PJ60](projects/PROJECT_ACCEPTANCE.csv)

**POS and retail management** · [Required controls](CORE_POS_AND_RETAIL.md#rt-section-1) · [RT01, RT60](retail/RETAIL_ACCEPTANCE.csv)

**HR and payroll** · Review effective payroll ownership and country coverage in [H02](#scr-h02). A change of mode requires signed continuity under HP01.

**Users:** Product/deployment administrator; Business owner.

**Fields:** *Business/profile version [identity]; Included core [read-only]; Optional modules [selection]; Qualified costing/posting modes [reference]; Dependencies [read-only]; Candidate evidence [links]; Effective activation [date]; Exclusions [read-only]; Core group capabilities and individual policy settings [scope].

**Actions:** Review capability; Select module; Check prerequisites; Approve activation; Disable future use safely; Export profile; Review single and multi-company evidence.

**Rules:** Selection is not implementation acceptance; Disabling a module preserves historical records; Require a qualified payroll profile and signed cutover before changing employer mode; Same commercial build supports independent configured businesses; Team app never changes edition dynamically; Company switching, shared masters, paired trade and group reporting are mandatory Team capabilities.

**States:** Proposed profile; Prerequisites missing; Qualified; Active; Retired for new use.

**Effects:** Declared capability and configuration scope; no financial events from toggling a module.

**Acceptance:** Two synthetic companies with different accounts use the same commands and a fresh book requires no customer-specific seeds (A43).

**Worked checks** · [Q01](WORKED_ACCEPTANCE_CASES.md#q01) · [Q18](WORKED_ACCEPTANCE_CASES.md#q18)

**Service · F22** · [Checks SV03, SV37](service/SERVICE_ACCEPTANCE.csv) · Exercise the full product and a support-only company. Prevent unsafe deactivation and retain authorised history.

**Requirements:** REQ-F01, REQ-F03, REQ-F16, REQ-F17, REQ-F18, REQ-F19, REQ-F20, REQ-F21, REQ-F22, REQ-F27, REQ-F28. **Related screens:** [SCR-F03](#scr-f03), [SCR-A01](#scr-a01), [SCR-A04](#scr-a04), [SCR-O01](#scr-o01), [SCR-O11](#scr-o11), [SCR-R01](#scr-r01), [SCR-H01](#scr-h01), [SCR-H02](#scr-h02).

<a id="scr-h01"></a>

### SCR-H01 — People and employment

**Team · HR and payroll · M3 · Design pending implementation**

Fill a funded position and follow each engagement through exit or rehire.

![People and employment · illustrative Flutter layout](screens/wireframes/H01.svg)

**Users** · HR officer, Hiring manager, Case officer.

**Fields** · Employer and position · FTE and budget · Grade and range · Application and offer · Eligibility and probation · Skills, reviews and restricted cases · Assets and end date

**Actions** · Review onboarding · Open position · Approve offer · Record start · Amend assignment · Review expiry · Start exit · Rehire

**States** · Vacant → Offered → Accepted → Active → Ending → Ended

**Controls** · Separate person, employment, assignment and login. Restrict investigations and appeals. A transfer or rehire needs its own authority.

**Effects** · Reserve one vacancy, date each change and follow up on Jobsplus, access, equipment and final pay.

**Acceptance** · Retry an acceptance, transfer between companies and rehire without recreating prior rights. [HP01, HP02, HP03, HP05, HP06, HP07, HP08, HP09, HP44, HP49, HP57, HP59](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H02](#scr-h02), [SCR-H03](#scr-h03), [SCR-H07](#scr-h07), [SCR-H08](#scr-h08), [SCR-A08](#scr-a08)

<a id="scr-h02"></a>

### SCR-H02 — Pay terms and declarations

**Team · HR and payroll · M3 · Design pending implementation**

Compare dated terms and approve the applicable rule set before pricing any time.

![Pay terms and declarations · illustrative Flutter layout](screens/wireframes/H02.svg)

**Users** · Payroll officer, HR officer, Independent reviewer.

**Fields** · Employer and PE · Employment and pay group · Schedule, salary and currency · WRO and collective terms · Work states, residence and A1 · FS4 and SSC evidence · Verified mandate version

**Actions** · Compare revisions · Review evidence · Propose terms · Verify mandate · Submit · Approve independently · Hold for review

**States** · Draft → Review → Approved → Effective → Superseded

**Controls** · Reject overlapping terms or self-award. Assess labour, tax and insurance separately. Invalidate approvals on material changes.

**Effects** · Split affected periods and create a correction request for closed results.

**Acceptance** · Try an expired A1 and a changed bank account, then confirm the hold and unchanged prior pay. [HP06, HP07, HP17, HP18, HP19, HP20, HP22, HP23, HP25, HP28, HP50, HP57](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H01](#scr-h01), [SCR-H04](#scr-h04), [SCR-H07](#scr-h07), [SCR-A08](#scr-a08)

<a id="scr-h03"></a>

### SCR-H03 — Time, rosters and leave

**Team · HR and payroll · M3 · Design pending implementation**

Resolve shifts, attendance, leave and paid allocation before payroll closes.

![Time, rosters and leave · illustrative Flutter layout](screens/wireframes/H03.svg)

**Users** · Supervisor, Employee, Time approver.

**Fields** · Shift and swaps · Clock instants, zone and breaks · Exceptions and rest · Paid hours and leave lots · Project, route and order shares · Billable hours

**Actions** · Review exceptions · Inspect allocation · Correct punch · Reserve leave · Approve time · Dispute · Reverse leave

**States** · Planned → Captured → Disputed or ready → Approved → Corrected

**Controls** · Keep raw events. Protect concurrent leave reservations. Hide diagnoses. Prevent duplicate allocations.

**Effects** · Create one approved time input and linked leave movements. Machine time and billing remain separate.

**Acceptance** · Check both Malta clock changes, unlimited retries and eight paid hours split four, two and two. [HP10, HP11, HP12, HP13, HP14, HP15, HP16, HP21, HP57, HP59](hr/HR_ACCEPTANCE.csv)

**Service · F22** · [Checks SV19, SV23](service/SERVICE_ACCEPTANCE.csv) · Check shift, qualification, leave and travel. Approve actual time once for costing and payroll.

**REQ-F27 · G19 · J18** · [SCR-H01](#scr-h01), [SCR-H04](#scr-h04), [SCR-H08](#scr-h08), [SCR-O06](#scr-o06), [SCR-O09](#scr-o09)

<a id="scr-h04"></a>

### SCR-H04 — Pay run review

**Team · HR and payroll · M3 · Design pending implementation**

Explain every difference and approve the exact frozen gross-to-net result.

![Pay run review · illustrative Flutter layout](screens/wireframes/H04.svg)

**CRM · F04** · [Checks CR44](crm/CRM_ACCEPTANCE.csv) · Take approved employee entitlement and original shares through reversal once. Keep payroll amounts out of CRM, separate from agency fees and rebates.

**Users** · Payroll officer, Payroll approver.

**Fields** · Employer and group · Service, pay and posting dates · Expected and held workers · Input and rule versions · Tax, SSC, benefits and deductions · Net, employer cost and variances

**Actions** · Review differences · Trace calculation · Freeze · Calculate · Hold · Submit · Approve · Post · Correct

**States** · Draft → Frozen → Review or hold → Approved → Posted → Reconciled

**Controls** · Reject stale or self-approved runs. Explain basis and rounding per line. Never post offline.

**Effects** · Publish employee obligations, GL, cost shares and cumulative balances atomically.

**Acceptance** · Interrupt posting and replay. Reconcile €2,095.85 net and €999.90 statutory control to €3,095.75 cost. [HP17, HP19, HP20, HP21, HP23, HP24, HP25, HP26, HP27, HP28, HP29, HP30, HP31, HP32, HP33, HP34, HP35, HP36, HP37, HP39, HP43, HP44, HP55, HP56, HP57, HP59, HP60](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H02](#scr-h02), [SCR-H03](#scr-h03), [SCR-H05](#scr-h05), [SCR-H06](#scr-h06), [SCR-H07](#scr-h07), [SCR-H08](#scr-h08)

<a id="scr-h05"></a>

### SCR-H05 — Payroll payments

**Team · HR and payroll · M3 · Design pending implementation**

Reserve approved obligations and reconcile a verified bank instruction item by item.

![Payroll payments · illustrative Flutter layout](screens/wireframes/H05.svg)

**Users** · Treasury preparer, Bank releaser.

**Fields** · Employer and currency · Obligation and available balance · Masked account and verification · Bank format, value date and sum · File, item, response and statement references

**Actions** · Check original status · View reservation · Prepare · Verify · Authorise · Record response · Match · Reissue rejected share

**States** · Prepared → Authorised → Released → Unknown or confirmed → Settled or returned

**Controls** · Separate preparation and release. Keep unknown outcomes reserved. Reopen only a confirmed return.

**Effects** · Clear obligations only on confirmed settlement. Keep employee and supplier balances separate.

**Acceptance** · Race two preparations. Lose a response, reject one item and reissue only its balance. [HP38, HP40, HP41, HP42, HP57, HP58, HP59, HP60](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H04](#scr-h04), [SCR-H07](#scr-h07), [SCR-M01](#scr-m01), [SCR-M03](#scr-m03), [SCR-M04](#scr-m04)

<a id="scr-h06"></a>

### SCR-H06 — Payroll adoption

**Team · HR and payroll · M3 · Design pending implementation**

Preview provider records, openings or full history and prove the first continuing period.

![Payroll adoption · illustrative Flutter layout](screens/wireframes/H06.svg)

**Users** · Migration lead, Payroll reviewer, Finance approver.

**Fields** · Mode and scope · Employment coverage · Cutoff, owner and predecessor · YTD buckets, weeks and leave · Paid and open items · Controls, checkpoints and exceptions

**Actions** · Compare March · View exceptions · Stage · Map · Quarantine · Approve transfer · Resume · Reconcile

**States** · Staged → Mapped → Quarantined or ready → Approved → Published → Reconciled

**Controls** · Reject authority overlaps. Prevent historic sends. Comparison has no financial or external effects.

**Effects** · Transfer only signed coverage and unmatched liability shares after comparison.

**Acceptance** · Compare March from a February opening and full history after a restart. Block a duplicate provider run. [HP45, HP53, HP54, HP57, HP60](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-A04](#scr-a04), [SCR-A05](#scr-a05), [SCR-H02](#scr-h02), [SCR-H04](#scr-h04), [SCR-H07](#scr-h07)

<a id="scr-h07"></a>

### SCR-H07 — Payroll close and reports

**Team · HR and payroll · M3 · Design pending implementation**

Reconcile pay, GL, statutory outputs and bank settlement without exposing private detail.

![Payroll close and reports · illustrative Flutter layout](screens/wireframes/H07.svg)

**Users** · Finance reviewer, Filing officer, Authorised HR analyst.

**Fields** · Employer, PE, period and book · Component controls and labour clearing · Filing version, deadline and receipt · Settlement and variance · Restricted workforce and equality views

**Actions** · Review reconciliation · Open filing history · Explain difference · Validate · Record submission · Amend · Sign close

**States** · Open → Differences or balanced → Submitted → Accepted or rejected → Amended → Closed

**Controls** · Recheck protected drill permissions. Keep filing and payment separate. Suppress identifiable comparisons.

**Effects** · Retain signed period and year snapshots with independent payment and filing references.

**Acceptance** · Tie FS5 and paid amounts to FS3 and FS7. Amend a leaver and reconstruct the original report. [HP24, HP26, HP27, HP42, HP43, HP46, HP47, HP48, HP49, HP50, HP51, HP55, HP56, HP57, HP58, HP59, HP60](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H01](#scr-h01), [SCR-H04](#scr-h04), [SCR-H05](#scr-h05), [SCR-H06](#scr-h06), [SCR-F03](#scr-f03), [SCR-F08](#scr-f08)

<a id="scr-h08"></a>

### SCR-H08 — My employment

**Team · HR and payroll · M3 · Design pending implementation**

Read personal records and request a correction through a private, accessible view.

![My employment · illustrative Flutter layout](screens/wireframes/H08.svg)

**Users** · Employee, Authorised former employee.

**Fields** · Selected engagement · Contract and letters · Time and balances · Claims and advances · Issued payslips · Verification and response status

**Actions** · Request leave · View statement · Submit claim · Dispute time · Request bank change · Acknowledge · Ask HR

**States** · Requested → In review → Decided → Issued → Acknowledged

**Controls** · Recheck the employment and actor at each read. Requests cannot change approved pay directly. Blank content after lock or revocation.

**Effects** · Record a private request or disclosure with version and receipt. Preserve lawful limited access after exit.

**Acceptance** · Try a different employee ID, stale link and revoked session. Reissue a corrected statement privately. [HP03, HP04, HP08, HP09, HP14, HP15, HP16, HP29, HP31, HP39, HP44, HP52, HP57, HP58](hr/HR_ACCEPTANCE.csv)

**REQ-F27 · G19 · J18** · [SCR-H01](#scr-h01), [SCR-H03](#scr-h03), [SCR-H04](#scr-h04)

<a id="scr-l01"></a>

### SCR-L01 — Solo welcome and guided setup

**Solo · Solo · Solo later · Proposed design**

Start ordinary business work without choosing debit/credit accounts or needing a finance professional.

![Proposed screen L01: Solo welcome and guided setup](screens/wireframes/L01.svg)

**Users:** Solo owner.

**Fields:** *Business name [text]; *Business activity [plain choice]; Currency [guided default]; Address/contact [text]; Sell products/services [choice]; Add tax to prices [guided choice]; Starting stock/money owed [optional guided steps]; Local backup location [choice].

**Actions:** Start business; Choose validated defaults; Add first product/customer; Review opening totals; Finish setup.

**Rules:** Validated packages supply internal accounts and ordinary posting defaults; Explain choices with everyday examples; Missing defaults show a named setup action rather than raw account codes; Optional advanced/accountant review does not block ordinary supported setup; National fiscal compliance is not implied.

**States:** Welcome; Business details; Selling setup; Opening information; Ready.

**Effects:** Local supported setup/opening commands; Solo remains a separate standalone edition.

**Acceptance:** A representative non-finance owner sets up a supported business and creates a first invoice without ledger-account selection (A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F01, REQ-F03. **Related screens:** [SCR-L02](#scr-l02), [SCR-L03](#scr-l03), [SCR-L09](#scr-l09), [SCR-L10](#scr-l10).

<a id="scr-l02"></a>

### SCR-L02 — Solo home

**Solo · Solo · Solo later · Proposed design**

Answer what needs attention using business language and a small set of primary actions.

![Proposed screen L02: Solo home](screens/wireframes/L02.svg)

**Users:** Solo owner.

**Fields:** Today/period [filter]; Customers owe you [read-only]; Bills to pay [read-only]; Money in/out [read-only]; Low stock [optional]; Things to finish [task cards]; Backup status [read-only].

**Actions:** Make a sale; Record a cost; Money received; Pay a bill; Count stock; Send to accountant.

**Rules:** Explain every headline in plain language; Distinguish sales from money received and profit from cash; Offline use is normal for supported core work; Hide finance vocabulary and advanced modules from the default home; Show actionable missing information.

**States:** Ready; No activity yet; Tasks due; Backup overdue; Local operation pending.

**Effects:** Local navigation and truthful views; no extra postings from dashboard totals.

**Acceptance:** An owner can find an unpaid invoice and record money received without knowing AR or settlement terminology (J10/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F06, REQ-F09, REQ-F14, REQ-F23. **Related screens:** [SCR-L03](#scr-l03), [SCR-L04](#scr-l04), [SCR-L05](#scr-l05), [SCR-L06](#scr-l06), [SCR-L08](#scr-l08), [SCR-L10](#scr-l10).

<a id="scr-l03"></a>

### SCR-L03 — Solo sale and invoice

**Solo · Solo · Solo later · Proposed design**

Make a sale in a guided flow that handles ordinary stock, invoice and optional payment together.

![Proposed screen L03: Solo sale and invoice](screens/wireframes/L03.svg)

**Users:** Solo owner.

**Fields:** *Who is buying? [customer]; *What are you selling? [products/services]; *How many? [quantity]; Price/discount [money]; Tax included? [guided default]; Goods handed over now? [choice]; Paid now or later? [choice]; Date [default].

**Actions:** Save for later; Review total; Finish sale; Print/share invoice; Record later payment.

**Rules:** Ordinary owner never chooses posting types or accounts; Goods already delivered are not issued twice; Show sale amount and amount received separately; Delayed goods or payment remains a visible task; Sensitive send/share is an explicit action.

**States:** Draft; Ready to finish; Invoice made; Goods still to deliver; Waiting for payment; Paid.

**Effects:** Local qualified sale/goods/payment commands with the same accounting and history rules.

**Acceptance:** An owner creates a direct sale and a pay-later sale offline, then explains the difference between invoice and money received (A04/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F05, REQ-F06, REQ-F10, REQ-F14. **Related screens:** [SCR-L02](#scr-l02), [SCR-L05](#scr-l05), [SCR-L07](#scr-l07), [SCR-L09](#scr-l09).

<a id="scr-l04"></a>

### SCR-L04 — Solo costs, purchases and bills

**Solo · Solo · Solo later · Proposed design**

Record what the business bought and whether it has arrived and been paid.

![Proposed screen L04: Solo costs, purchases and bills](screens/wireframes/L04.svg)

**Users:** Solo owner.

**Fields:** *Who did you buy from? [supplier]; *What was it for? [guided category/items]; *Amount/date [money/date]; Receipt or bill [attachment]; Products received now? [conditional]; Already paid? [choice]; Due date [conditional]; Tax details [guided defaults].

**Actions:** Add receipt/photo; Record cost; Record bill to pay; Receive products; Mark money paid; Correct mistake.

**Rules:** Product purchases and ordinary expenses use validated defaults; Recording a bill is not recording its payment; Receipt and invoice allocation prevent duplicate stock; Asset/complex-cost cases route to the selected guided capability rather than a guessed expense.

**States:** Draft; Products expected; Received; Bill to pay; Paid; Needs information.

**Effects:** Local receipt/bill/payment as selected; no accounting terminology required for ordinary supported work.

**Acceptance:** An unpaid supplier bill and its later payment appear once in costs and once in money paid (A05/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F07, REQ-F08, REQ-F10. **Related screens:** [SCR-L05](#scr-l05), [SCR-L06](#scr-l06), [SCR-L07](#scr-l07), [SCR-L09](#scr-l09).

<a id="scr-l05"></a>

### SCR-L05 — Solo money and what is unpaid

**Solo · Solo · Solo later · Proposed design**

See who owes money, which bills are due and record receipts/payments or use available credit.

![Proposed screen L05: Solo money and what is unpaid](screens/wireframes/L05.svg)

**Users:** Solo owner.

**Fields:** *Customer/supplier [lookup]; *Money received or paid [choice]; *Amount/date/method [money]; Invoice/bill [optional matching]; Left over [read-only]; Available credit [plain label]; Notes/reference [text].

**Actions:** Record money; Choose invoices/bills; Leave as credit; Pay back available credit; Print acknowledgement; View statement.

**Rules:** Use plain wording such as left to pay and money on account; Matching does not change stock; Overpayment remains visible and reusable; Refund limits and date cutoffs use the same controls as Team; Bank connectivity is optional, local recording is supported offline.

**States:** Waiting for payment; Part paid; Paid; Credit available; Refund pending.

**Effects:** Local cash/party and explicit allocation/refund commands with preserved dates.

**Acceptance:** An owner records a part payment, sees the remainder and later returns an overpayment without finance assistance (A27/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F06, REQ-F08, REQ-F09, REQ-F23. **Related screens:** [SCR-L03](#scr-l03), [SCR-L04](#scr-l04), [SCR-L07](#scr-l07), [SCR-L08](#scr-l08).

<a id="scr-l06"></a>

### SCR-L06 — Solo products and stock check

**Solo · Solo · Solo later · Proposed design**

See products available, receive stock and correct a physical count in understandable steps.

![Proposed screen L06: Solo products and stock check](screens/wireframes/L06.svg)

**Users:** Solo owner.

**Fields:** *Product [lookup/scan]; Available/expected [separate]; Location [simple default]; *Counted quantity [decimal]; Why different? [plain reason]; Date [default]; Last movements [read-only]; Cost impact [explained where permitted].

**Actions:** Look up product; Receive purchase; Count stock; Review difference; Confirm correction; View product history.

**Rules:** Expected stock is not available stock; Count changes only the difference and preserves old costs; Returns and damage use appropriate guided actions; Owner is not required to run monthly closing to sell; Internal later cost adjustments remain recorded.

**States:** Available; Low stock; Expected; Count draft; Difference to review; Corrected.

**Effects:** Local supported receipt/count/movement commands; original and dated cost history remains intact.

**Acceptance:** Counting 98 instead of 100 explains a two-unit shortage rather than asking the owner to create a journal (A17/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F13, REQ-F14, REQ-F15. **Related screens:** [SCR-L04](#scr-l04), [SCR-L07](#scr-l07), [SCR-L09](#scr-l09), [SCR-L08](#scr-l08).

<a id="scr-l07"></a>

### SCR-L07 — Solo fix a sale, return or refund

**Solo · Solo · Solo later · Proposed design**

Correct a mistake through separate plain-language questions about goods, price and money.

![Proposed screen L07: Solo fix a sale, return or refund](screens/wireframes/L07.svg)

**Users:** Solo owner.

**Fields:** *Original sale/purchase [lookup]; *What happened? [goods back/price wrong/money back]; Quantity returned [conditional]; Amount to reduce [conditional]; Returned condition [choice]; Refund amount/method [separate]; Explanation [text].

**Actions:** Review original; Receive goods back; Reduce bill/issue credit; Pay money back; Leave credit for next time; Confirm summary.

**Rules:** Show goods, credit and refund as separate choices and completion states; Price reduction alone does not add stock; A paid invoice credit does not imply money returned; Defaults preserve original tax and cost basis; Dependent work and concurrent limits still apply.

**States:** Needs details; Goods back; Credit ready; Money still to return; Credit left for next time; Finished.

**Effects:** Local linked corrections; posted history is preserved rather than edited away.

**Acceptance:** A non-finance owner makes a price-only correction and a goods return without confusing either with a refund (A08/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F06, REQ-F08, REQ-F09, REQ-F14. **Related screens:** [SCR-L03](#scr-l03), [SCR-L04](#scr-l04), [SCR-L05](#scr-l05), [SCR-L06](#scr-l06).

<a id="scr-l08"></a>

### SCR-L08 — Solo send to accountant

**Solo · Solo · Solo later · Proposed design**

Prepare a complete period pack and understand missing documents without doing finance administration.

![Proposed screen L08: Solo send to accountant](screens/wireframes/L08.svg)

**Users:** Solo owner; Accountant reviewer.

**Fields:** *Period [date range]; Sales and credits [summary]; Purchases/costs [summary]; Money received/paid [summary]; Customers owe/bills due [as-of]; Stock/tax where applicable [summary]; Missing receipts [task list]; Include attachments [choice].

**Actions:** Review missing items; Preview pack; Export PDF/CSV/attachments; Save local copy; Share explicitly; Accountant open detailed reports.

**Rules:** Works offline for local export; Export includes corrections, credits, unpaid items and applicable stock/tax basis; Owner does not choose debit/credit accounts; Sharing shows exact files and recipient; Detailed accountant terminology is in the review pack, not the owner journey; Save a complete offline period pack and name missing items in plain language. A backup does not count as a pack.

**States:** Choose period; Missing information; Ready with disclosed exceptions; Exported; Shared.

**Effects:** Read-only export of local canonical facts; no postings or automatic sending.

**Acceptance:** An owner produces an offline period-complete pack and an accountant reconciles it to the same underlying records (J10/A31/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F23, REQ-F25. **Related screens:** [SCR-L03](#scr-l03), [SCR-L04](#scr-l04), [SCR-L05](#scr-l05), [SCR-L06](#scr-l06), [SCR-L10](#scr-l10).

<a id="scr-l09"></a>

### SCR-L09 — Solo customers, suppliers and products

**Solo · Solo · Solo later · Proposed design**

Maintain the small amount of contact/product information needed for daily work.

![Proposed screen L09: Solo customers, suppliers and products](screens/wireframes/L09.svg)

**Users:** Solo owner.

**Fields:** *Type/name [person/business/product]; Contact/address [optional]; Product/service [choice]; Selling price [money]; Buying price [optional default]; Unit/barcode [optional]; Tax default [guided]; Payment due in [plain days].

**Actions:** Add; Edit; Scan product; Review past activity; Stop using record.

**Rules:** Ask only relevant fields with plain examples; Advanced defaults are supplied by validated setup; Editing a record does not rewrite older invoices; Deactivating preserves unpaid balances and history.

**States:** New; Active; Inactive; Missing required information.

**Effects:** Local master data only.

**Acceptance:** An owner adds a customer and product during a sale and completes it without understanding posting profiles (A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F01, REQ-F05, REQ-F07, REQ-F13. **Related screens:** [SCR-L01](#scr-l01), [SCR-L03](#scr-l03), [SCR-L04](#scr-l04), [SCR-L06](#scr-l06).

<a id="scr-l10"></a>

### SCR-L10 — Solo backup, device and help

**Solo · Solo · Solo later · Proposed design**

Protect local records, recover a backup and find plain-language help.

![Proposed screen L10: Solo backup, device and help](screens/wireframes/L10.svg)

**Users:** Solo owner; Authorised support.

**Fields:** Business/device [read-only]; Last successful backup [timestamp]; Backup destination [choice]; Recovery file [selection]; What will be restored [summary]; Help topic [search]; Support export contents [review].

**Actions:** Back up now; Verify backup; Restore to reviewed target; Export selected diagnostics; Open help; Lock application.

**Rules:** Show clear backup success/failure without technical jargon; Restore preview identifies replacement and requires confirmation; Data, attachments, cost history and pending work remain together; Online services are optional; Support export excludes secrets and unrelated private data.

**States:** Protected; Backup overdue; Backup failed; Restore preview; Restoring; Recovered.

**Effects:** Local protection/recovery; no replayed invoices, payments or automatic external sends.

**Acceptance:** An owner restores a local backup and sees the same invoices, unpaid balances and stock history offline (A37/A39).

**Worked checks** · [Q19](WORKED_ACCEPTANCE_CASES.md#q19)

**Requirements:** REQ-F26, REQ-F03. **Related screens:** [SCR-L01](#scr-l01), [SCR-L02](#scr-l02), [SCR-L08](#scr-l08).


## 16. Requirement coverage

All 28 published requirement families remain visible. These are normative targets; the mapped screens must be connected to implemented and qualified business commands.

| Requirement | Capability | Principal condition | Proposed screens |
| --- | --- | --- | --- |
| REQ-F01 | **Business setup:** legal entities, fiscal years, charts, base/reporting currencies, branches, warehouses, numbering, addresses, contacts, bank accounts, opening balances and generic tax defaults. Support a fresh business and a business with history. Support one or many companies in a tenant, dated groups, independent books and chart templates. | Setup produces usable defaults; legal-entity data cannot mix; imported balances reconcile before normal use. Keep company identity, calendar, tax registration, numbering, bank, close and control balances independent. | SCR-C01, SCR-S01, SCR-P01, SCR-W02, SCR-F02, SCR-F03, SCR-A04, SCR-A08, SCR-L01, SCR-L09 |
| REQ-F02 | **Metadata and customisation:** fields, custom entities, lists, forms, workflows, print formats, reports, imports, notifications and role workspaces. Preserve existing customer extensions and custom values. Deliver [Atlas Studio](ATLAS_STUDIO.md) and [Rust and Flutter applications](EXTENSION_FRAMEWORK.md) with custom DocTypes and scoped standard document extensions in M3. | Prove versioned migration, server enforcement and native Flutter behaviour. No customisation may bypass posting controls or change posted facts. | SCR-C03, SCR-C04, SCR-C05, SCR-C06, SCR-A02, SCR-A03 |
| REQ-F03 | **Users and governance:** role/company/record/field permissions, approval limits, segregation of duties, device membership, session revocation and audit. Discover authorised assignments after one sign-in. Bind roles, devices and credentials to each company. | Server or local authority validates permissions at commit; reports and exports enforce the same scope as screens. Preserve concurrent company workspaces. Revoke one assignment without granting access through another. | SCR-C01, SCR-C02, SCR-C03, SCR-C05, SCR-M04, SCR-A01, SCR-A02, SCR-A07, SCR-A08, SCR-L01, SCR-L10 |
| REQ-F04 | **[CRM completeness](CORE_CRM.md) · mandatory M3.** Cover leads and prospects, customer roles and contacts, ownership, opportunities and alternatives, activities, appointments, campaigns and permissions, quotation handover, sales outcomes, retention, complaints and dated reporting. | Qualify J02 from first enquiry through fulfilment and follow-up. Preserve source, owner, loss and reopening history. Respect channel, identity, access and availability controls. Only current issued offers may receive decisions. Confirm accepted shares once. Prove [CR01–57 and CE01–20](crm/README.md) with no speculative posting, then operate CR58–60 in M4. |
| REQ-F05 | **Sales:** quotations, orders, blanket arrangements, repeated items, alternatives, variants, price lists, promotions, discounts, charges, payment terms, credit limits and delivery schedules; optional drop shipment and mandatory intercompany trading in Team. Use a Trade Agreement Journal and matrix, line then eligible end discounts, delivery defaults and credit comparison. Resolve shared party, pricing versions, overrides and group exposure. | Partial delivery/billing works by stable line identity; commitments and actual movements remain distinct; mixed positive/negative order lines are supported. Publish a complete approved version. Preserve overrides, original discounts and one-use credit decisions through dispatch and billing. A sale can create the paired purchase order once. Check aggregate and local limits independently. Preserve approved zero versus blank, promotion and bundle use, original promise, schedules, exposure by stage and exact remaining quantity by source. Recheck changes against limits. An accepted, current offer is consumed once across every channel. | SCR-S01, SCR-S03, SCR-S04, SCR-S05, SCR-S06, SCR-W03, SCR-W05, SCR-D01, SCR-L03, SCR-L09 |
| REQ-F06 | **Customer billing:** invoices, cash sales, free-text/service invoices, subscriptions, recurring invoices, credit notes, advances, instalments, dunning and statements. Offer distinct item-free invoices and credits with income account, tax and dimensions on each line. | Stock and non-stock lines post once; credit, refund and goods return remain independent; original taxes/discounts and correction reasons are traceable. One owned voucher and settleable open item per free-text document. No stock, COGS or automatic ordinary rebate. A source link alone cannot settle it. Preserve each instalment, original service interval and billed share. Separate a credit, its allocation, a refund and any goods return. Permit grouping only for compatible issuer, payer, tax, terms and output requirements. Keep original share evidence, independent credits, approved service intervals and durable Team billing jobs. | SCR-S01, SCR-S06, SCR-S07, SCR-S08, SCR-M02, SCR-W06, SCR-F08, SCR-O11, SCR-L02, SCR-L03, SCR-L05, SCR-L07 |
| REQ-F07 | **Procurement:** material requests, RFQs, supplier quotations/comparison, purchase orders, supplier scorecards, approvals, receipts, rejected goods, price/quantity tolerances and matching. Link intercompany purchase and sale lines automatically in either initiation direction. | Order → multiple receipts → partial/multiple supplier invoices reconciles without receiving stock twice. Record expected and actual receipts separately and block mismatched or duplicated shares. Preserve supplier eligibility, invitation revisions, comparable cost, capacity, cumulative approval limits, scored evidence, acknowledgment and short-close. Separate owned, held, accepted and payable quantities. | SCR-P01, SCR-P02, SCR-P03, SCR-P04, SCR-W03, SCR-O04, SCR-L04, SCR-L09 |
| REQ-F08 | **Supplier bills:** stock/service/asset purchases, direct bills, purchase credits/debit notes, supplier advances, charges, withholding and landed-cost invoices. Match linked customer and supplier invoices to approved commercial and goods evidence. | Payables, received-not-billed, recoverable tax, capitalised costs and expenses reconcile independently. Maintain a balanced AP leg with independent tax, period, number, settlement and reversal. Make approved unpaid expenses, opening payables and supplier credits independently settleable. Preserve supplier statements and discrepancies at each cutoff. Enforce one supplier identity per bill across devices and channels. Require accepted goods or certified service, cumulative tolerance and dispute decisions. Relieve exact original receipt accrual and trace sold and unsold variances. | SCR-P01, SCR-P03, SCR-P04, SCR-P05, SCR-P06, SCR-M02, SCR-W06, SCR-F08, SCR-L04, SCR-L05, SCR-L07 |
| REQ-F09 | **Money and banking:** receipts, payments, payment requests/orders, split tenders, bank imports/rules, matching, deposits, cash/bank transfers, fees, cheques, overpayments and refunds. Support item-free open items and claim-linked credits. | Money movement and settlement are separate facts; bank import/matching does not book the same cash twice; allocations can be reversed with history. Undo allocation independently of cash and preserve write-off and reversal links. Support partial matching and undo, advances, account offsets under agreement, payment instructions, uncleared instruments, uncertain outcomes and group or partial bank matches. Separate financing proceeds from customer collection. | SCR-S08, SCR-M01, SCR-M02, SCR-M03, SCR-M04, SCR-D02, SCR-D03, SCR-R03, SCR-F06, SCR-F08, SCR-O11, SCR-O12, SCR-L02, SCR-L05, SCR-L07 |
| REQ-F10 | **Generic tax:** configurable codes/templates, inclusive/exclusive pricing, exemptions, recoverable/nonrecoverable tax, adjustments, generic tax reports and optional configurable withholding. F27 governs Malta payroll separately. Other country rules, returns and fiscal adapters are deferred. Support effective Finance approval of selected classifications. | Calculation, recognition date, correction basis, rounding and settlement match the selected generic policy; document identity survives reversals and imports. No national compliance claim is implied. Distinguish source-line zero VAT from missing evidence and invalidate changed classifications. Freeze source bases, recovery, rounding and recognition events. Reconcile withholding, deferred tax, partial releases, corrections, settlement and the issued return. | SCR-S07, SCR-P05, SCR-M01, SCR-F03, SCR-F05, SCR-F08, SCR-L03, SCR-L04 |
| REQ-F11 | **General ledger:** journals, templates, recurring/accrual/deferral entries, source vouchers, dimensions, allocations, exchange revaluation, write-offs, period locks and year-end; optional extra books or layers and mandatory Team group reporting. Where selected, stage bank transfers in a reviewed worksheet. Maintain a separate group adjustment ledger for translation and eliminations. | Balanced entries with exact source links; versioned account resolution and financial reporting; no unexplained plug entries. Deduplicate external rows and preserve posted voucher identity through matching and reversal. Trace every approved consolidation version to the unchanged company books. Require period readiness, ledger diagnostics, protected rebuild, signed snapshots and a reproducible single fiscal transfer with controlled reopen and reclose. Qualify recurring entries, prepayments, linked parties and FX through settlement. | SCR-C04, SCR-F01, SCR-F02, SCR-F03, SCR-F04, SCR-F06, SCR-F07, SCR-F08 |
| REQ-F12 | **Budgets and commitments** · Require project budgets, dated revisions, transfers, phased cost plans, dimensional distribution, procurement commitments, simultaneous spend controls, overrides, forecast and variance. Preserve broader selected cost-centre and account budgets. | Relieve original shares once through acceptance, matching, return or cancellation. Keep commitments separate from actual GL unless explicitly authorised. Show open commitments, actuals, funds available and remaining forecast separately. | SCR-F08, SCR-O01, SCR-O09 |
| REQ-F13 | **Items and storage:** effective Inventory Profile per released variant, stock/service/asset flags, variants, groups, brands, barcodes, UOMs, suppliers, prices, lead times, warehouse hierarchy, enabled inventory dimensions and item/warehouse account mappings. Allow shared product and barcode identities with effective company-specific overrides. | Tracking dimensions and financial cost-pool dimensions are distinct and immutable for posted facts. Do not pool quantities, tracking, warehouse identity, tax or valuation through a shared item. | SCR-W01, SCR-W02, SCR-W10, SCR-L06, SCR-L09 |
| REQ-F14 | **Warehouse operations.** Include handling units, profile-controlled allocation and saved dimension views. Availability, reservations, picking, putaway, receipts, direct and routed deliveries, transfers and transit, returns, counts, quarantine, serials, batches, expiry and traceability. Classify stock changes by purpose, protecting imported origins. Compare permitted availability by company, site, unit and date. | Release routed picks by order line and run. Verify actual vehicle and quantities. A reservation, pick, loading scan or expected return cannot create an economic stock movement. Preserve lot and serial history. Show source voucher, effective date, execution time, before and after costs and reversal. Restrict reservations to the owner. Link a separate transfer of title to both companies. | SCR-C04, SCR-S04, SCR-S06, SCR-S07, SCR-P04, SCR-P06, SCR-W02, SCR-W03, SCR-W04, SCR-W05, SCR-W06, SCR-W07, SCR-W08, SCR-W09, SCR-W10, SCR-W11, SCR-D01, SCR-D02, SCR-D03, SCR-D04, SCR-F08, SCR-O04, SCR-O05, SCR-O07, SCR-O08, SCR-L02, SCR-L03, SCR-L06, SCR-L07 |
| REQ-F15 | **Inventory costing:** provisional receipts, invoice price adjustments, freight/duty/landed costs, original-source return costs, supported valuation methods, production costs, write-downs, recalculation/closing and stock-to-GL reconciliation. | Immutable original values plus dated adjustments; fully consumed items and zero-quantity adjustments are supported; no repeated allocation. | SCR-P05, SCR-P06, SCR-W01, SCR-W06, SCR-W07, SCR-W08, SCR-W09, SCR-W11, SCR-W12, SCR-W13, SCR-D04, SCR-F03, SCR-F08, SCR-O05, SCR-O07, SCR-L06 |
| REQ-F16 | **Manufacturing and planning.** Approved multi-level bills and recipes, resources, routes, forecasts, master schedules, material planning, finite schedules, firming, orders, staging, job cards, time, repeated partial and intermediate outputs, yield, scrap, rework and cost settlement. | Reproduce demand and constrained dates. Preserve frozen revisions and lot lineage. Respect order-owned claims through staging and report only new consumption. Reconcile WIP, finished goods and variances. | SCR-W09, SCR-F08, SCR-O03, SCR-O04, SCR-O05, SCR-O06, SCR-A08 |
| REQ-F17 | **Subcontract processing.** Prove both directions in M3. Track supplier custody of owned inputs, partial service receipts, process loss, unused returns and customer-owned work. | Reconcile custody separately from title. Absorb eligible outside service once. Invoice inward service without capitalising customer materials. | SCR-F08, SCR-O07, SCR-A08 |
| REQ-F18 | **Quality.** Require incoming, in-process and outgoing inspection templates, sampling, holds, release, rejection, nonconformance, corrective action, review, quality cost and downstream recall. | Enforce eligibility in planning, reservation, use and shipment. Trace lots both ways. Disposition needs authority and cannot silently erase quantities or book a loss. | SCR-W10, SCR-F08, SCR-O06, SCR-O08, SCR-O10, SCR-A08 |
| REQ-F19 | **Fixed assets** · Approve spend, acquire once, accumulate construction costs, commission components, manage books, schedules, custody, counts, service, valuation, transfers, sale and retirement. | Reconcile every movement, charge and disposal to its authorised source by company, component, book and cutoff. Preserve prior balances, replace parts once, post only to designated ledgers and prove recovery. | SCR-F08, SCR-O02, SCR-O10, SCR-A08 |
| REQ-F20 | **Project management and costing** · Require J16, estimates, templates, work breakdown, dependencies, capacity, baselines, change control, approvals, timesheets, expenses, items, outside work, overhead, milestones, costing, billing, recognition and close. | Reconcile source shares, budget, incurred and recognised cost, WIP, earned revenue, retention, cash and forecast by project and book. Preserve operational time separately. Prove partial and corrective paths, restart, upgrade and both import modes. | SCR-F08, SCR-O01, SCR-O09, SCR-A08 |
| REQ-F21 | **POS and retail management.** Require standard multi-outlet checkout, returns and exchanges, shifts, tenders, offers, value and points, custody, stock, output, imports, offline operation, settlement and month-end in M3. | Preserve operator, issuer, original terms, quantities, funding and residual rights. Reconcile accepted amounts through drawer, bank and books. Each retry, return, shift and statement respects prior postings. Rust confirms final close. | SCR-A01, SCR-A08, SCR-F08, SCR-O11, SCR-O12 |
| REQ-F22 | **[Customer support, field service and maintenance](CORE_SERVICE.md) · mandatory M3.** Handle requests, clocks, equipment, warranties, contracts, returns, estimates, dispatch, offline visits, repair, preventive and corrective work, inspection and release. | Prove J19 and REP36–38. Link approved actuals to stock, time, cost, claims and billing once. Keep support available without dispatch. Include internal plant work without a customer. |
| REQ-F23 | **Reporting and analysis:** GL, statements, AR/AP, bank, tax, stock, operational, manufacturing, asset, project and management reports; configurable financial report templates and group views. Include rebate eligibility, statement and settlement drill-through. Require REP23 project profitability and REP24 budget control with independent cost and revenue bases. Issue REP29 with member columns, intercompany matching, group adjustments and eliminations. | Every financial total has a declared date/currency/book basis and drill-down; exports agree with the visible report. Reconcile earned benefit once and distinguish imported as-of costs in the monthly Finance pack. Reconcile every group total to dated inputs and protect partial and restricted scopes. Rebuild the ledger, statements, analysis and exports from the same authorised cutoff. Report gross open items, unused funds, net exposure, timing items and reconciliation exceptions separately. | SCR-C02, SCR-C03, SCR-S08, SCR-M03, SCR-W11, SCR-W12, SCR-W13, SCR-R01, SCR-R02, SCR-F01, SCR-F04, SCR-F05, SCR-F07, SCR-F08, SCR-O01, SCR-O02, SCR-O09, SCR-O12, SCR-A03, SCR-A07, SCR-L02, SCR-L05, SCR-L08 |
| REQ-F24 | **Integration.** Require the [REST resource API and read-only MCP server](REST_AND_MCP.md#gates) in M3. Retain durable import/export, webhooks, email, payments, banking, shipping, barcode/printing and optional external services. For selected capture and AI services apply supplier rules, duplicate controls, human review and a shared company budget. | Require RM01–21 before RC and RM22–24 for M4. Each adapter declares document ownership, idempotency, external status and reconciliation; secrets are excluded from business exports. Generated proposals never post automatically. | SCR-C06, SCR-M03, SCR-A05 |
| REQ-F25 | **Migration and continuity:** opening-only and full-history imports, a source-neutral package contract with separately qualified private adapters, masters, documents, stock/cost layers, GL, tax, open balances and settlements. Separate historical rebate references from transferable unpaid obligations. Upgrade a single connected book to a verified company context. | IDs and dates are preserved through mappings; imported outstanding work can continue; historical ledger and opening entries are never counted twice. Validate owner intervals, carry-in and remaining balances before activation. Separate legacy caches, map common identities explicitly and recover open pairs without duplicate effects. | SCR-C04, SCR-A04, SCR-A05, SCR-A06, SCR-L08 |
| REQ-F26 | **Operations:** backups, restore, upgrades, health/queue visibility, diagnostics, support exports, retention and measured performance. | A tested restore reproduces documents, stock/cost history, vouchers, pending work and report results, with integrations paused until explicitly resumed. | SCR-C06, SCR-A01, SCR-A05, SCR-A06, SCR-A07, SCR-L10 |
| REQ-F27 | **[HR and payroll](CORE_HR_AND_PAYROLL.md) · mandatory M3.** Deliver employment, development, time, leave, benefits, expenses, employee self-service, native pay, settlement, corrections, statutory close and exit. Require Malta qualification, EU mobility and privacy controls and a controlled external route. Lending products, education, healthcare and unrelated specialist applications remain deferred. | Prove J18 and G19 from source through bank, filings and reporting for native and provider cases. One owner per covered right. Preserve historic employment references. Require HP01–57 and HV01–32 in M3 and HP58–60 in M4. | SCR-A04, SCR-A08, SCR-H01, SCR-H02, SCR-H03, SCR-H04, SCR-H05, SCR-H06, SCR-H07, SCR-H08 |
| REQ-F28 | **Distribution and commercial modules.** Apply Insight route planning, dispatch, driver collections, route reconciliation, returns, deposits and commercial rebates. Qualify posting profiles from configuration and vouchers. Assess specialist loan, facility and marine insurance programmes separately. Customer Rebates is the primary workflow for the distribution profile. Qualify local and group-wide Customer Rebate rules with company-specific accrual and settlement. | Use the route and exact source rows for goods, invoice, credit, tender, allocation and voucher links. Preserve agreement lineage. Verify each enabled mode. A transfer of custody or completed stop cannot settle an invoice or close a route. One effective owner, an approved period difference and one settlement per share across customer and payable routes. Preserve route ownership and correct each share once when pooled thresholds change. | SCR-W06, SCR-D01, SCR-D02, SCR-D03, SCR-D04, SCR-R01, SCR-R02, SCR-R03, SCR-A08 |

## 17. Acceptance coverage

Use [FC01–FC40](finance/FINANCE_ACCEPTANCE.csv) to test finance outcomes within these families. In particular use A09 for concurrent settlement, A27–A31 for the closed book, A32–A35 for exact values, replay and authority, A36–A38 for migration, recovery and the candidate, and A43 for the independent profiles and group. [The M3 decision](CORE_FINANCE.md#gates) requires actual evidence for each mandatory outcome.

The full published A01–A43 catalogue is retained below. Optional module conditions remain conditional; a design or mockup is not execution evidence. Use these checks alongside each screen's acceptance contract.

| Check | Acceptance condition | Main screen families |
| --- | --- | --- |
| A01 | The register records retained, optional and deferred/reference dispositions. Each feature selected for the candidate has an Atlas implementation/adapter and qualification evidence; unselected inventory rows do not become release gates. | SCR-A08, SCR-A04 |
| A02 | The common posting register identifies selected common/optional paths; sections 1.3 and 5.3 identify deferred/history-only boundaries. Every **enabled common** source/event has a qualified handler; the full 47/224 inventory is not an implementation gate. | SCR-A08, SCR-F03 |
| A03 | For each enabled source/configuration, Atlas matches independently approved account/dimension/date/currency/posting-type and subledger fixtures. Preserve original signed amounts, independent debit or credit side, correction flags and reversible allocations in every applicable currency. | SCR-F03, SCR-F04 |
| A04 | Same-day direct versus staged sale/purchase yields the correct policy outcome without duplicate stock, tax, party or payment effects. | SCR-L03, SCR-M01, SCR-P05, SCR-S03, SCR-S07, SCR-W05 |
| A05 | Repeated items, partial fulfilment, many-receipt invoices and cross-period billing clear only allocated original interim amounts. The unissued receipt fixture clears 400 of original accrual on a 480 bill and leaves 600 open. Reject duplicate supplier commitments. | SCR-C04, SCR-L04, SCR-P02, SCR-P03, SCR-P04, SCR-P05, SCR-S04, SCR-S06, SCR-W05 |
| A06 | Goods before invoice and permitted invoice before goods retain correct progress, quantity and accrual/exception reporting. | SCR-P04, SCR-P05, SCR-S06, SCR-W03 |
| A07 | Positive/negative mixed order and zero-net exchange retain gross operations, independent costs and a single commercial effect. Use +10/−2 for net +8 units and +3/−3 for zero. Complete both gross warehouse tasks. | SCR-S04, SCR-S07, SCR-W06 |
| A08 | Goods-first/credit-first/combined returns, price-only credit, paid-invoice refund and pre-invoice advance refund behave independently. Returning the second of two identical item and warehouse lines costing 8 and 12 restores 12 before adjustments, independently of any credit. | SCR-L07, SCR-M01, SCR-M02, SCR-P06, SCR-S07, SCR-W06 |
| A09 | Concurrent return, credit and settlement requests cannot exceed separate limits, including different idempotency keys. Run SW05, SW10–11 and SW34 for concurrent claims, lot eligibility and independent physical and financial policies. | SCR-D04, SCR-M01, SCR-M02, SCR-S06, SCR-W03, SCR-W06 |
| A10 | Damaged/quarantined returns, different warehouses, UOM, batches/serials and unreferenced-return permissions preserve truthful stock and provenance. | SCR-O08, SCR-W02, SCR-W06, SCR-W10 |
| A11 | Physical/original financial/adjustment costs remain distinct; 100-at-10/40-at-12 partial recognition gives 1,080 without double counting. Bounded W09 conversion must also preserve input, output and added cost even with full manufacturing disabled. SW25–26 and SW32 must reconcile independent quantity and value, including conversion with advanced production off. | SCR-P04, SCR-P05, SCR-W01, SCR-W04, SCR-W09, SCR-W12 |
| A12 | Late cost after partial sale or all stock sold reaches the right inventory/expense destinations under each qualified method. | SCR-P06, SCR-W12, SCR-W13 |
| A13 | The section 7 fixture yields stock 12/value 136/COGS 104/profit 56; second new charge yields 146/114; replays add zero. SW38–39 require atomic batch visibility, restored charge entitlement and no published €156 intermediate balance. | SCR-F08, SCR-W11, SCR-W12, SCR-W13 |
| A14 | Close entries have zero quantity, blank movement unit cost, exact source/value/GL allocations and atomic batch visibility. | SCR-F04, SCR-W11, SCR-W12, SCR-W13 |
| A15 | Before/after, prior-close, as-of, latest-attributed and previously issued report views remain distinguishable and reproducible. | SCR-C04, SCR-F07, SCR-F08, SCR-W11, SCR-W12, SCR-W13 |
| A16 | Close reversal/restart with subsequent issues, returns, invoices and period locks preserves history and adds no duplicate effects. | SCR-F07, SCR-W13 |
| A17 | Count 100→98 at cost 10 posts −2/−20 and a 20 shortage; concurrent movements and unaffected layers are preserved. Use the W08 count procedures in SW22–23 with full coverage, stale-sheet refusal and corrective approval. | SCR-L06, SCR-W08, SCR-W11, SCR-W13 |
| A18 | Write-down/limited reversal, subsequent sale/disposal and allowance release do not expense the same loss twice. | SCR-W12, SCR-W13 |
| A19 | Reconcile transfer, transit and interunit balances. Demonstrate automated seller and buyer orders, deliveries, receipts, invoices, AR/AP, inventory and corrections under one operation. Recover a failed counterpart without duplicate effects. Use SW19–21 and SW52 to explain title, loss and dimensional balances, even when group quantity is unchanged. | SCR-F04, SCR-W02, SCR-W04, SCR-W07, SCR-W10, SCR-S04, SCR-P03, SCR-W05, SCR-P04, SCR-S07, SCR-P05, SCR-M02 |
| A20 | FIFO/moving-average and additional enabled model fixtures pass independently, including negative stock/backdating, variance and rounding policies. Check source-attributed conversion costs and reversal separately from the required factory. SW31–40 cover precise depletion, FIFO cancellation priority, original monetary shares and backdated dependencies. | SCR-F03, SCR-F06, SCR-W01, SCR-W03, SCR-W09, SCR-W13 |
| A21 | On the mandatory factory profile reproduce the master plan, material requirements, capacity, approved orders, partial and intermediate outputs, job costs, losses, WIP, actual and standard settlement, late adjustments and sale through two periods. Prove retry and reversal. | SCR-O03, SCR-O04, SCR-O05, SCR-O06 |
| A22 | Protect order-owned reservations through same-position staging, lot selection, consumption, returns and cancellation. A competing order cannot consume protected shares. Reject a held lot and trace affected outputs and shipments. | SCR-O05, SCR-W03 |
| A23 | Prove processing for and by others. Reconcile partial issues, supplier custody, unused materials, losses, accepted service and charges. Keep customer materials out of owned inventory. Reconcile service billing and reversal. | SCR-O07, SCR-O08 |
| A24 | Prove J15 on the standard asset profile. Reconcile physical verification, construction, depreciation, replacement, remeasurement, transfer and disposal by company and book to REP22 and GL. Prevent duplicate cost or charge, prove retry, import and reversal, and match the independent worked case. | SCR-O02, SCR-P05 |
| A25 | Qualify all four standard project profiles through J16. Prove planning, time and spend approval, actual cost, partial billing and recovery, earned and deferred balances, retention, source-linked corrections, cutoff and project close. Require PJ01–57 and PV01–32 for M3. | SCR-O09, SCR-O01, SCR-S07, SCR-F04, SCR-F08, SCR-P05, SCR-W07 |
| A26 | Free-text invoices and credits preserve account, dimension, VAT, receivable, output, allocation, write-off and reversal history without inventory. Prove the priority rebate, payable, return, deposit and route collection paths for distribution. Qualify other selected rebates or commissions separately. Specialist programmes remain conditional. | SCR-D03, SCR-D04, SCR-R02, SCR-R03, SCR-S07, SCR-M01, SCR-M02, SCR-F04, SCR-F05 |
| A27 | Settlement/undo, cash discounts, overpayment, write-off, tax and FX agree with historical AR/AP at every cutoff. Count dated allocation and undo only through the cutoff. Preserve unapplied money independently. | SCR-C04, SCR-F06, SCR-F08, SCR-L05, SCR-M01, SCR-M02, SCR-P06, SCR-R03, SCR-S08 |
| A28 | Bank matching, payment fees, ordinary cheques and required POS shifts never duplicate cash or existing sales. Reconcile split tender, change, refunds, custody, terminal clearing, deposits, variance and server-confirmed Z under RT01–57. Specialist negotiable-instrument lifecycles are deferred. Register, expire and release an informational guarantee without a new money movement. | SCR-M03, SCR-M04, SCR-O11, SCR-O12 |
| A29 | Generic tax and enabled configurable withholding fixtures pass for codes, recoverability, recognition, adjustments and settlement. Country-specific fixtures/certification are not required in this scope. | SCR-F03, SCR-F05 |
| A30 | Preserve independent company close, opening, deferrals, mandatory project budget controls and other activated budgets. Require consolidated trial balance, financial statements, receivables and payables, reconciled matching, signed adjustments and eliminations in a separate group layer. Preserve all company books. | SCR-F04, SCR-F06, SCR-F07, SCR-O01, SCR-O09, SCR-F01, SCR-F02, SCR-F08 |
| A31 | Reconcile GL, stock, party, tax, assets, REP23 project margins, REP24 commitments and REP26 retail movements through payout and return. Trace both combined voucher allocations and REP29 group results to source rows. Prove working capital, actual and projected cash, contribution, translation and reversal of unrealised margin. | SCR-A03, SCR-C02, SCR-C04, SCR-F01, SCR-F04, SCR-F05, SCR-F08, SCR-L08, SCR-M02, SCR-M03, SCR-O01, SCR-O02, SCR-O09, SCR-O10, SCR-O11, SCR-O12, SCR-W11, SCR-W12 Reconcile [SE01–24](service/SERVICE_EFFECTS.csv) to the same issue, service cost, unbilled balance, later adjustment, claim, asset decision, cash and posted margin. Prove each no-effect decision and the REP23 link. |
| A32 | Posting-profile changes affect new applicable postings; old snapshots/reversals retain the intended original policy. | SCR-A02, SCR-A07, SCR-C05, SCR-F01, SCR-F02, SCR-F03, SCR-O03, SCR-S01, SCR-S05, SCR-W01 |
| A33 | Stale preview/revision, missing account, invalid decimal or unknown event fails before financial effects are committed. A changed payload under the same key fails even when the document ID matches. No invalid amount may silently become zero. | SCR-C05, SCR-C06, SCR-F02, SCR-F03 |
| A34 | Retry, timeout, process failure and different-key concurrency preserve numbering and atomic stock/GL/subledger effects. Test recovery by operation identity, a lost reply and reused intent across keys, including opportunity conversion and supplier award. Race SW11 and SW27 under distinct keys and retry SW52 after commit with a lost response. Apply RM06–08 to REST, Flutter and command retries. | SCR-A05, SCR-C06, SCR-D02, SCR-F04, SCR-M02, SCR-M04, SCR-O04, SCR-O06, SCR-O11, SCR-P02, SCR-S02, SCR-S06, SCR-S08, SCR-W04, SCR-W09, SCR-W13 |
| A35 | Enforce tenant, group, company, book, role, record, field, attachment and export permissions. Revalidate each read, write, approval, replay and report. Test revocation in concurrent company windows. Administration alone grants no financial or group authority. Include tool discovery, REST metadata, cursors and delegated identities under RM02–05 and RM13–15. | SCR-A01, SCR-A02, SCR-A03, SCR-A05, SCR-A07, SCR-C01, SCR-C02, SCR-C03, SCR-C04, SCR-C05, SCR-C06, SCR-D01, SCR-P01, SCR-S01 |
| A36 | Migration preserves history and pending work; import retry and history/opening combination produce no duplicates. | SCR-A04, SCR-A05, SCR-F07 |
| A37 | Backup/restore and upgrades preserve all IDs, cost/GL links, settlements, queued operations and report checkpoints. | SCR-A05, SCR-A06, SCR-A07, SCR-C06, SCR-L10 |
| A38 | Prove the exact Team backend and native client with multiple roles, devices and company contexts. Include keyboard, handheld, scaled text, isolated database and draft recovery, reconnect and denial of local authority fallback. | SCR-A01, SCR-A05, SCR-C01, SCR-C02, SCR-D02, SCR-O06, SCR-O11, SCR-A04, SCR-A06 |
| A39 | Supported Solo operations and accountant export run offline; representative non-finance owners complete ordinary journeys without finance assistance. Include unaided blank setup, trading, stock count and offline accountant handover independently of backup. | SCR-L01, SCR-L02, SCR-L03, SCR-L04, SCR-L05, SCR-L06, SCR-L07, SCR-L08, SCR-L09, SCR-L10 |
| A40 | Performance and bulk processing meet measured, agreed workload budgets; failed large jobs resume with accurate progress. Agree numeric latency, throughput, close and recovery thresholds before testing and record actual results. Require RM18 with concurrent API requests, tool calls and bulk loading. | SCR-A04, SCR-A05, SCR-A06, SCR-A07, SCR-C03, SCR-F08, SCR-O04 |
| A41 | A Transport Route controls planning, release, checked loading, dispatch and return. Closure requires reconciled documents, goods, money and sync, signed exceptions where permitted, exact source lines and retry-safe child postings. Preserve gross effects and prohibit fabricated settlement. Use SW14–18. Stop resolution is separate from signed Route Feedback. | SCR-W04, SCR-W05, SCR-D01, SCR-D02, SCR-D03, SCR-D04 |
| A42 | Customer Rebates preserves eligible and excluded sales, version and dated ownership across CRA and TIA. Demonstrate cumulative awards, approved differences, accrual, existing credits, source VAT, recoverable runs and corrected customer or payable settlements without double consumption. | SCR-R01, SCR-R02, SCR-R03, SCR-S07, SCR-F08, SCR-A04 |
| A43 | Qualify two independent synthetic profiles and a fresh book. Require [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance) on the same pair with distinct executable applications and a clean vanilla control. Add a three-company group, an unrelated tenant and a different membership configuration on the same generic build. Preserve one-company use. Require M4 group reconciliation through month-end with no fixed customer, company count, codes, accounts or dates. Apply SW08 and XF06 to inspected lots. Standard holds, tracing and cost controls remain mandatory in the vanilla book. Require [REST and MCP](REST_AND_MCP.md#gates) on that same candidate, including the two active extension fixtures and clean control. | SCR-A04, SCR-A08, SCR-F03, SCR-C01, SCR-A01, SCR-F08 |

**Mandatory F27 acceptance.** Apply [HP01–57 and HV01–32](hr/README.md) in M3 across H01–H08 and the screens named for each procedure. Keep HP58–60 for the operated service, pilot and signed release in M4. These checks supplement the A catalogue.

## 18. Reference links

- [Visual and interaction design](VISUAL_DESIGN_SYSTEM.md)
- [Design tokens](screens/DESIGN_TOKENS.json)
- [Binding stock and warehouse rules](CORE_STOCK_AND_WAREHOUSE.md) · [Checks and scope](stock/README.md) · [Command contracts](stock/STOCK_COMMANDS.md)

- [Published specification v1.22](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md)
- [Independent posting cases](WORKED_ACCEPTANCE_CASES.md#q07)
- [Initial common posting profile](INITIAL_COMMON_POSTING_PROFILE.md)
- [ERPNext retention register](ERPNext16_Feature_Retention_Register.csv)
- [Team delivery plan](../team/TEAM_FIRST_DELIVERY_PLAN.md)
- [CI policy](../CI_POLICY.md)
- [Screen catalogue JSON](screens/SCREEN_CATALOG.json)
- [Screen register CSV](screens/SCREEN_REGISTER.csv)
- [ERPNext screen traceability CSV](screens/ERPNext16_Screen_Traceability.csv)
- [Pinned ERPNext primary source](https://github.com/frappe/erpnext/tree/0ff50b0e620615441e7af81eafc6be14661f6bbf)
