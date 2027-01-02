# Atlas Studio · Native application designer

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#authority).** Version service forms, visit checklists, report disclosure and inspection fields. Preview on synthetic data, approve and roll back. Preserve the issued work revision and enforce mandatory evidence in Rust regardless of layout.

**Specification 1.21 · Mandatory Team CRM.** [CR15 and CR52](crm/CRM_ACCEPTANCE.csv) require a native stage and validation preview with a protected data probe. Verify install, upgrade, disable, uninstall and rollback with live histories. No extension can release an unissued offer or bypass an objection.

**Specification 1.20 · [Protected payroll](CORE_HR_AND_PAYROLL.md#71-authorised-views-and-eu-country-packages).** Use synthetic examples only. HP52 rejects private fields, attachments, search counts or payroll actions reached through metadata, preview, export, extension handlers or a broader report. A designer cannot grant pay, submission or settlement authority.

**Specification 1.19 · [REST API and MCP server](REST_AND_MCP.md#gates) are mandatory for Team M3.** In A02 preview permitted schema changes, child links and exposure differences. Require explicit publication and separate grants in A01 and A05. Exercise suspension, rollback, access removal and unrelated companies in RM03 and RM19.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** Under RT48 qualify approved receipt layouts, fields, grants, promotions and reports against the underlying operations. Preserve the issued version and deny any change to restricted totals, issuer, series, rights or confirmation through metadata, actions and export.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-17)** — Retain permission-scoped budget, task and margin views. Prevent metadata edits from bypassing signed rates, costing, availability, holds or approval. Keep the native accessible schedule and offline conflict workflow.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-19)** — Keep O02, REP22, mobile verification and related drill-through in the native permissions model. Preview field and view changes without revealing restricted values or allowing metadata to override posting, approvals, book identity or audit controls.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** Require MP50. Preview and publish a scoped inspection field and a conditional review. Demonstrate rollback with no live posting from preview and no bypass of stock, inspection or fiscal controls.

**Team specification 1.12 · 1 January 2027 · Mandatory for M3 Team RC · Implementation and acceptance pending**

Open **Administration → Atlas Studio** or choose **Customise this form** on a supported record. Studio is the native Flutter workspace for [SCR-A02](USER_FUNCTIONAL_SPECIFICATION.md#scr-a02). It brings together application design, safe testing and release review. A sales user sees the resulting invoice and actions. A developer sees which application contributed each field, its server rules and where to change it.

The [Rust and Flutter extension framework](EXTENSION_FRAMEWORK.md) provides the runtime. M3 requires the runtime **and** this workspace. Follow the [authority contract](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#studio-authority), [ownership and schedule](../team/TEAM_FIRST_DELIVERY_PLAN.md#studio-delivery) and [existing M3/M4 register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence). Studio stays within F02, F03, F24–F26 and the 90-family catalogue. SCR-A02 is the Administration screen. Acceptance case A02 remains a separate posting requirement.

<a id="design"></a>

## Design references

[Downloadable offline prototype](studio/Atlas_Studio.html) · [Designer mockup](studio/Atlas_Studio_Designer.png) · [Sales user mockup](studio/Atlas_Sales_User.png)

Open the HTML file on GitHub, choose **Download raw file** and open the saved copy locally. Fonts and their licence are embedded. The sample names and amounts belong only to this demonstration. Changes last for the current page session.

1. In **Credit Review**, select **Review reference**, edit the label, move a field or add a new one. Compare **Desktop** and **Phone**. Inspect the Rust rule and the Flutter component.
2. Select **Preview as user**, request a credit review, switch to the credit manager, approve and return to the operator. Compare **Vanilla Atlas**. Only this simulated session offers role switching.
3. Return to Studio. Switch to **Lot Inspection** and check the warehouse journey. Open **Review changes** to see how the draft is scoped.

### Developer view

![Atlas Studio with an application explorer, selected invoice field and property inspector](studio/Atlas_Studio_Designer.png)

### Sales user view

![Sales Invoice with a credit review request and no design controls](studio/Atlas_Sales_User.png)

The two images show different states. The designer uses a populated field to demonstrate its layout. The sales user still needs approval. The illustrated €1,250 invoice is separate from the [XF05 threshold test](EXTENSION_FRAMEWORK.md#acceptance).

These originals guide composition and terminology. Use the [desktop](DESKTOP_WORKFLOWS.md) and [visual contracts](VISUAL_DESIGN_SYSTEM.md) for responsive behaviour, accessibility and appearance. The written requirements govern missing or simplified interactions. The prototype simulates local edits, decisions and release. It uses arrows to move fields. M3 also requires drag-and-drop, real keyboard operation, source navigation, actual Rust execution and native Flutter on the pinned candidate. Embedding the HTML, reproducing the pictures or running a simulated approval cannot pass M3.

<a id="roles"></a>

## People and authority

| Role | Permitted journey | Limit to verify |
| --- | --- | --- |
| Operator or approver | Work on the normal invoice or stock movement. See the relevant rule, reason, linked decision and next permitted action. | Business roles alone cannot open Studio, enumerate packages, inspect source or change roles. Enforce the same denial for a saved link or direct request. |
| System configurator or module owner | Arrange permitted forms, edit metadata, preview using synthetic data, validate and publish within an explicit grant. | No implicit access to source, package installation, protected core changes, extra books or financial approval. |
| Application developer | Create an application in a development workspace, extend a standard DocType, create a custom one, register code, run local checks and prepare a versioned package. | Writing code confers no live deployment authority. Only authorised local workspaces can open source. |
| Application administrator | Inspect trust, affected books, grants, compatibility, dependencies and migration impact. Approve an authorised installation, upgrade or retirement. | Activation, metadata publication and business approvals are separate grants. Never approve one's own protected action. |
| Support user | Inspect approved redacted diagnostics, retrieve historical definitions and perform an authorised recovery. | No access to secrets, unrestricted source, another tenant's data or arbitrary execution. |

Derive access from current server grants for the authenticated actor, application, tenant, company and book. Recheck each action on execution, including delegated approval. Show the effective environment, scope, application, version and draft status throughout. Do not expose private applications in a global customer selector. The prototype's workspace switch stands for separately authorised contexts. A book switch must isolate drafts, selection, search indexes, caches, links, history, tests and notifications.

<a id="workspace"></a>

## What the workspace must do in M3

### 1. Application explorer

- Start from the selected application and its installed version, or scaffold a namespaced private application in an approved development workspace. Resolve dependencies and show inherited, contributed and overridden properties with their owning package and stable IDs. Core and dependency definitions are read-only here.
- Provide a searchable object tree covering modules, standard and custom DocTypes, child tables, fields, links, controllers, hooks, Flutter components, actions, routes, workflows, approvals, reports, layouts, permissions, tests and migrations. Filter by owner, object type, change state or identifier. Show incoming and outgoing references, unresolved dependencies and impact before rename, move or retirement.
- From a supported form, **Customise this form** opens the exact DocType and selected field in the current version. When multiple packages contribute, show the ownership chain and ask which authorised target should receive the change. Preserve the original window, unsaved transaction, focus and scroll position. Returning must never save or submit the business document.

### 2. Visual designer

- Use the existing labelled rail, an explorer on the left, live layout in the centre and properties on the right. Support resizable panes, collapse and restore, keyboard focus, light and dark themes, screen readers and 200% text. On smaller screens offer sequential explorer, canvas and properties views. Maintain the selected object across changes.
- Create a DocType with naming, linked records, child rows, sections, tabs, columns, fields, actions and workflow transitions. Extend a standard form through a scoped overlay. Drag to move or insert with a visible drop target. Offer equivalent keyboard and menu commands for position, nesting and order. Preview desktop and phone layouts. Preserve a deterministic reading and tab order.
- Inspect stable ID, translated label, type, link target, default, help, requirement, visibility, read-only and validation conditions, permitted roles and data classification. Validate expressions with the bounded evaluator. Flag broken links, duplicate IDs, cycles, invisible required fields without a permitted input path, incompatible type changes and collisions. Give a field-level remedy. A cosmetic rename preserves data and identity.
- Support undo, redo, draft save, reopen, compare with the active version, discard and conflict resolution. A concurrent change displays base, current and proposed values. Never overwrite another editor's revision silently. Publishing metadata invalidates stale drafts and refreshes authorised devices without a native rebuild. Preserve unsent work for review.

### 3. Rust and Flutter development

| View | Developer actions | Evidence |
| --- | --- | --- |
| Rust | Inspect registered document lifecycle events, signatures, execution order, owner, required capabilities and dependencies. Create an event handler in the local package. Open its controller, find references, run focused tests and inspect scoped invocation history. | Trace the approved and refused command, including pre-commit rollback, post-commit delivery and a retry. Show the original operation and version. |
| Flutter | Register an existing component or scaffold a form controller, field widget, action, section, route or custom screen in the local package. Preview the actual compiled component and inspect event bindings. | Demonstrate a native credit panel and a separate inspection page. A missing component must explain the compatible build required. |
| Source and tests | Resolve the exact source revision and symbol, open it in VS Code, and return to the same selection. Show a copyable relative file, line and revision if the editor is unavailable. Run approved local checks and open a failing assertion at its source. | Exercise a real desktop handoff and a missing-editor case. Record test command, scope, duration and outcome. A fallback alone cannot pass integration. |

Keep editing, full debugging, Git branching and merging in the external development tools. An embedded IDE, integrated breakpoint debugger, AI coding features, plugin marketplace and Git management UI are outside the M3 requirement. Studio must still provide working navigation, local scaffolding, validation, execution history, test feedback and package preparation.

### 4. Preview and testing

**Preview as user** selects an allowed synthetic role and fixture in an isolated sandbox. Include desktop and compact views, the installed base, a draft overlay, the other independent application in its authorised context, and a vanilla comparison. Preview must never impersonate a live user, issue live numbers, post to production, access real customer data or send external effects. Explain missing grants and denied transitions. Exit preview to the original draft and selection.

Show validation, command outcome, field errors, changes to permitted fixture records and redacted hook traces. Distinguish a visual preview, a local test result, signed-candidate evidence and live observation. Provide local repeat, cancel and failure details. Local checks never dispatch GitHub Actions.

### 5. Release review

Display the baseline and proposed versions, owners, changed objects, affected companies and books, dependency and privilege changes, publication type, compatibility, approval state, migration impact, test results and recovery point. Show **Validate**, **Publish metadata**, **Prepare package**, **Activate**, **Disable** and **Recover** only to authorised actors in the applicable state. Show why a permitted operation is blocked and how to recover.

| Change | Required path |
| --- | --- |
| Compatible field, layout, label or bounded workflow configuration | Validate the versioned metadata diff, approve within scope and publish without recompiling. A data change still requires migration review. |
| Rust handler or command | Test and sign a versioned application package for the selected isolated host. Retain the host's exclusive posting authority. |
| New compiled Flutter code | Build and sign a distribution containing the compatible component. A metadata update may select only already registered components. |
| Schema change or mixed release | Validate the whole dependency set and grants. Rehearse resumable migration and recovery before atomic activation. Apply the strictest applicable checks. |

Do not silently enable a company, broaden a grant, delete data on disable or turn a development publish into a production activation. A changed package, scope or migration invalidates the corresponding approval. Preserve one commercial core and keep private sources, real mappings, credentials and cutover decisions outside the product repositories.

<a id="technical"></a>

## Implementation contract

Implement these operations at the existing Team authority boundary. The names below describe behaviour and data contracts. Workstream A versions the shared schema under M3-T04. Reuse the [extension lifecycle](EXTENSION_FRAMEWORK.md#package) and [Rust transaction semantics](EXTENSION_FRAMEWORK.md#rust).

| Operation | Input and output | Invariants and failure behaviour |
| --- | --- | --- |
| Resolve workspace and references | Resolve the trusted scope, actor and grants. Return a filtered object graph with stable object and owner IDs, version, base revision, provenance, references, allowed actions and compatible component keys. | Check disclosure on every request. Never return another application's hidden labels, paths, data or secrets. Invalidate affected results on scope change, revocation or version change. |
| Read, edit and validate draft | Store scoped draft ID, object ID, base digest, expected draft revision, ordered typed changes and author. Return a new revision, structural diff, impact, diagnostics and required delivery path. | Compare revisions on the server. Refuse stale writes with a conflict and reload or merge options. Disallow core mutation and unrestricted scripts. Re-run structural and permission checks at publication. |
| Navigate or create source | Use a developer-approved local checkout map keyed by package, revision, language, symbol and relative path. The local adapter opens a verified target at a line or creates a declared template after preview. | Require developer authority and explicit local workspace trust. Reject paths outside the package, arbitrary commands, untrusted URI arguments, overwrites and revision mismatch. No server-provided shell commands or automatic production editor launch. |
| Preview, test and trace | Resolve fixture, role, draft hash, build and test ID. Return an isolated job ID, status, cancellation state, scoped diagnostics, result, execution time, command correlation and rule version. | Use fixed, approved test runners with limits and redaction. Restrict fixture access and egress. Separate preview data and identities from live sessions, storage, numbers, credentials and delivery. A cancelled, timed-out or stale result cannot pass. |
| Review and release | Bind the expected active revision, package and dependency digests, schema, compatibility, scope, grants, test evidence, signer, approval, migration plan, recovery point and idempotent operation ID. | Re-authorise at commit. A stale diff, changed approval basis, invalid signer, handler failure or incompatible registration blocks the affected action. Return durable operation state on retry. Do not mix package generations. |
| Audit and recover | Record actor, effective scope, operation, before/after versions, decision, time, reason and outcome. Retrieve a permitted historical view, outbox position and migration checkpoint. | Keep issued output and original links readable. Restore a coherent version set on an isolated copy with external delivery suppressed. Reconcile intervening writes before reactivation. |

A denied preview, test or extension hook leaves live documents, allocations, inventory, costing, tax, journals and the outbox untouched. Active operations use normal Atlas commands and server validation on all entry paths. Use the same rule and effective grants for UI, direct API, sync, import and jobs. Retain the separate approved historical import path. Activation and recovery must preserve the [warehouse rules](CORE_STOCK_AND_WAREHOUSE.md#gates) and [finance controls](CORE_FINANCE.md#gates).

**Specification 1.13 · Trading acceptance.** [SP54](trading/TRADING_ACCEPTANCE.csv) joins STU01–STU12 to the mandatory M3 sales and purchasing decision. Prove credit and inspection overlays separately from vanilla. The authorised invoice draft survives entry and exit. An ordinary seller sees the credit panel without designer access. A supplier, return or rebate preview cannot consume approval, stock, number, settlement or claim. Verify [trading authority](trading/TRADING_COMMANDS.md) independently of a private application.

<a id="acceptance"></a>

## Acceptance and evidence

These checks refine existing M3 and M4 tasks. Each is **pending**. Reuse the same fixtures, pinned pair and evidence as [XF01–XF12](EXTENSION_FRAMEWORK.md#acceptance), [warehouse](stock/README.md) and [finance](finance/README.md). A shared run can satisfy several checks when it records the distinct expectations and observations.

| Check | Required demonstration and result | Owning tasks |
| --- | --- | --- |
| STU01 | Open Studio from Administration and from an invoice field. Resolve the correct owning package, source object and company. Return to the untouched business draft. Deny direct navigation by an operator and a revoked developer. | M3-T04, T05, T07, T28, T29 |
| STU02 | Scaffold a private package in a clean workspace. Browse and search objects and dependencies, find incoming references and select a writable overlay. Reject a core edit, duplicate ID, conflict or unauthorised tenant switch. | M3-T04, T07, T28, T31 |
| STU03 | Add a linked DocType and child rows, extend a standard form, rearrange tabs and fields by pointer and keyboard, edit conditions, undo, redo, save and reopen. Preserve layout, IDs, values and accessible focus across sizes and themes. | M3-T28, T29 |
| STU04 | Compare two simultaneous editors. Reject a stale revision, resolve the conflict, validate a required field through screen and import, publish compatible metadata and refresh a second device. Confirm no binary rebuild or silent draft overwrite. | M3-T06, T07, T28, T32 |
| STU05 | From a Rust hook and Flutter widget open the correct file and line in VS Code. Find references, scaffold a handler safely, reject an untrusted target and show a useful fallback without an editor. Confirm no core file change. | M3-T28, T29, T31, T34 |
| STU06 | Run a real local Rust check and a Flutter widget check from Studio. Inspect a failure, cancellation, retry and redacted execution trace. Revoke access to that trace. Record actual output and zero hosted dispatches. | M3-T06, T07, T28, T31, T34 |
| STU07 | Preview two isolated roles, change company and compare both synthetic applications with vanilla. Confirm no role escalation, live reads, writes, number use, external sends or leaked fields, search results and caches. | M3-T05, T07, T28, T29 |
| STU08 | Build the credit review overlay through Studio. Under XF05 test €100.00 and €100.01, wrong-book and revoked approval, server refusal, then one authorised posting with exact GL and receivable effects. Vanilla retains ordinary controls. | M3-T09, T10, T23, T24, T28 |
| STU09 | Build the inspection workflow through Studio. Under XF06 and SW08 reject an invalid lot without changing the reservation. Issue two units from five at €4, leaving three worth €12. Reverse to five worth €20 and reconcile the €8 GL movement both ways. | M3-T16, T17, T22, T28 |
| STU10 | Show distinct metadata, Rust and Flutter delivery requirements. Reject invalid signatures, changed grants, stale approvals and incompatible clients. Verify a signed upgrade, interrupted migration, safe disable, restore and re-enable on both synthetic profiles and a clean book. | M3-T28, T30–T34 |
| STU11 | Qualify all preceding results on one pinned native pair with the group, independent profiles, excluded tenant and vanilla. Check numeric budgets agreed under T04, upgrade preservation, developer guide and complete release evidence. | M3-T34, T35 |
| STU12 | Two actual users on two devices exercise the native designer and role-limited forms with separate accounts. Observe permitted work, rejection, role or book change, reconnection, approval and unchanged vanilla behaviour. Retain independent Warehouse and Finance decisions. | M3-T36 after T35 |
| STU13 | Before pilot entry verify signed privileges, isolation, redaction, service suppression, monitoring, recovery, rollback and compatible native packaging. Check every declared operating mode and preserve the M3 results. | M4-T01–T06 |
| STU14 | In the existing signed four-week three-company pilot through actual month-end record real operator behaviour, installed versions, permission boundaries and reconciled effects. Record any inactive application. Keep synthetic and disruptive exercises on a controlled copy and distinguish them from observed use. | M4-T07 with P1–P10, FC34, SW47 |
| STU15 | Repeat invalidated checks after changes. Verify signed distribution, upgrade and recovery, role-specific training, support runbooks, application inventory and final approval on the released pair. | M4-T08–T11 with SW48 |

<a id="decision"></a>

## Release decisions

- **M3-T35** requires STU01–STU11 and all existing technical results on the exact candidate. **M3-T36** requires accepted T35, STU12, XF12, SW46, independent Warehouse and Finance approval and the existing device checks. Studio cannot be deferred to the pilot or excluded as an optional module.
- **M4-T11** requires preserved M3 evidence and STU13–STU15. A changed binary, configuration, policy, fixture expectation, dependency or permission reopens affected results. Missing, stale, failed or unexplained mandatory evidence keeps the relevant decision open.
- In the [existing issue and evidence record](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#studio-evidence), record check ID, fixture, real or simulated context, roles and scope, commands, Flutter and backend revisions, matching pin, schema, package digests, versions, device, expected and actual effects, timings, evidence link, reviewer, date and blockers. Keep private details separately controlled.
- Preserve the [five parallel workstreams](../team/TEAM_FIRST_DELIVERY_PLAN.md#studio-delivery) and **17 May 2027** Team 1.0 readiness target. Product approval and customer cutover remain separate. Use [local checks and minimal CI](../CI_POLICY.md). One planned coordinated manual hosted round per milestone candidate, with extras only for failures, a changed candidate or required evidence unavailable locally. No new automatic, per-task, per-stream or per-application runs.
