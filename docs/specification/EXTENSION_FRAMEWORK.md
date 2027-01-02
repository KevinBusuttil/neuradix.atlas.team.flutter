# Atlas Team · Rust and Flutter application extensions

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#authority).** Use public Rust commands and native Flutter contributions for work cards and local fields. A private add-on cannot be required for core service. Reject attempts to bypass permission, evidence, entitlement, booking, audit or posting controls.

**Specification 1.21 · Mandatory Team CRM.** Exercise [CR52](crm/CRM_ACCEPTANCE.csv) with a new deal field, validation and native panel. Reapply the [CRM command invariants](crm/CRM_COMMANDS.md) in the host even when custom behaviour rejects or alters data. Keep protected history and permissions through removal.

**Specification 1.19 · [REST API and MCP server](REST_AND_MCP.md#gates) are mandatory for Team M3.** Require scope-filtered discovery and real reads of both custom fixtures. Prove permitted custom draft edits and identical Rust command checks for REST and native calls. Keep MCP read-only. Registry installation alone grants no disclosure.

**Specification 1.18 · [Standard retail](CORE_POS_AND_RETAIL.md#gates) is mandatory in Team M3.** For RT48 enforce the same host decisions on extensions, terminal and print connectors. Require scoped grants, idempotent delivery, upgrade and rollback. Refuse direct ledger writes or overrides of settlement, series, authority and frozen receipt content.

**M3 · [Project management and costing](CORE_PROJECT_MANAGEMENT_AND_COSTING.md#pj-section-18)** — Use authorised project commands for integrations, generated workflows and delivery. Enforce principal and project scope on every retry. Prevent extensions reading restricted pay data or inventing a second right.

**M3 · [Fixed asset management](CORE_FIXED_ASSETS.md#fa-section-18)** — Use authorised asset commands for extensions and scheduled work. Enforce scoped capabilities, expected versions and economic uniqueness. Revalidate access on retry and retain host-owned evidence even after disabling a package.

**M3 · [Manufacturing and planning](CORE_MANUFACTURING_AND_PLANNING.md#gates).** All extensions must submit production declarations through the same authority as native Flutter. Enforce ownership, replay and receipt rules, including a duplicate across channels. Keep the standard factory functional without extensions.

**Specification 1.10 · 1 January 2027 · Required for M3 Team RC · Evidence pending**

A developer must be able to deliver a versioned private application on top of vanilla Atlas. It can introduce a DocType, extend a standard document, enforce business rules in Rust and provide native Flutter behaviour. An administrator chooses where that application runs. Another tenant can use a different application on the same release. A fresh installation works with neither.

This contract refines [F02, F03, F24–F26 and A32–A38, A40, A43](FUNCTIONAL_AND_TECHNICAL_SPECIFICATION.md#extension-authority). Use the [user workflows](USER_FUNCTIONAL_SPECIFICATION.md#extension-workflows), [five existing workstreams](../team/TEAM_FIRST_DELIVERY_PLAN.md#extension-delivery) and [existing task register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#extension-evidence). XF identifiers below describe checks within those tasks. All results remain pending.

**Specification 1.12 adds mandatory [Atlas Studio](ATLAS_STUDIO.md) to M3.** The workspace is the supported native authoring, preview and release interface for this runtime. Implement both contracts. The [prototype and mockups](ATLAS_STUDIO.md#design) illustrate the expected experience. Preserve all XF, stock and finance decisions. Combine the [Studio checks](ATLAS_STUDIO.md#acceptance) with the same candidate evidence. The offline walkthrough does not exercise the host.

<a id="boundary"></a>

## What travels with an application

| Layer | Developer and administrator contract | Distribution |
| --- | --- | --- |
| Atlas core | Own identities, grants, audit, numbering, transaction boundaries, rules for official postings, storage and supported extension interfaces. Keep common business workflows in the product. | One generic Team release, with a pinned Rust/PostgreSQL backend and native Flutter client. |
| Reusable application | Add a domain capability using documented public interfaces. Declare dependencies explicitly. | Versioned package, independently enabled where authorised. Existing required product scope stays mandatory. |
| Private application | Supply namespaced metadata, Rust rules and commands, optional Flutter package, migrations, tests and guidance outside the core repositories. | Keep code, source mappings, secrets, data and sign-off private. No tenant names, hard-coded accounts, site dates, forks or deployment switches in vanilla code. |

**Three delivery paths are required.**

1. Publish forms, fields, child tables, links, lists, views, roles, bounded expressions, approvals, reports, layouts and workflow definitions from metadata without a new Flutter or Rust build. Preserve existing stored identifiers and custom values.
2. Install and version independently built Rust behaviour through a constrained host contract. By M3-T04 choose, document and test **one** isolation and delivery mechanism, for example a restricted Rust-to-Wasm module or an isolated Rust service with a typed interface. The server stays authoritative. Supply a working implementation in M3. A configuration flag, arbitrary native library loading or two hard-coded examples cannot qualify.
3. Build a separate Dart/Flutter package for specialised controllers, panels, actions, widgets and pages through typed registration points. Native code must be compiled and signed with a compatible distribution. Metadata can select only registered components. Never fetch and execute Dart, shell commands or unrestricted scripts from a document. Prove the same signed candidate can host both synthetic packages and vanilla behaviour. Keep private code out of the generic distribution. If a separate signed bundle is needed for private native code, track its own digest and qualification against the unchanged core. Such a bundle cannot replace the common-build acceptance test.

No general marketplace, arbitrary scripting environment, additional frontend or dedicated Solo rollout is required. Preserve standalone Solo operation and upgrades. A Team client cannot become a local posting authority.

<a id="package"></a>

## Package, installation and recovery

**Manifest.** Publish a machine-readable schema, developer guide and runnable sample packages. Specify permanent package ID and namespace, semantic version, publisher, verified signature and content hashes, dependency ranges, supported core/host API, protocol, schema and Flutter component versions, requested grants and hooks, stable DocType/field IDs, command and route IDs, ordered migrations, fixtures, event subscriptions and required versus optional components. Include effective configuration and dependency digests in the resolved installation record. Never embed credentials.

**Scope.** Authenticate the actor and resolve the installation, tenant, legal company, book, device, role and grants on the server. An administrator with an installation grant can enable an application for a tenant and narrow it to selected companies or books. Membership of a group grants no implicit access. Intersect declared capabilities with current actor, application and host permissions. Recheck every affected book for cross-company operations. Include scope, actor and revision in caches, queries, jobs, files, offline queues and diagnostics. Revoke stale access on context change or reconnect.

**Operations.** Provide documented developer commands or an equivalent supported tool to scaffold, validate, build, test, package and sign. Provide audited administrator operations to inspect, preview, install, enable, upgrade, disable, recover and export. The preview lists dependencies, permissions, affected records, conflicts, compatibility, downtime and recovery steps. Reject invalid signatures, dependency cycles, conflicting IDs, incompatible versions, undeclared powers and conflicting ownership of a rule before activation. Resolve dependencies first and break independent ties by stable package ID. Prevent conflicting writers. Keep protected core fields, identities and permissions immutable to extensions.

**State changes.** Stage and verify the package, obtain explicit authorisation, lock the affected scope, recheck the expected revision, back up and run ordered, resumable migrations with checksums and a durable journal. Verify row counts, link integrity and agreed control totals. Publish one coherent active revision to devices only after success. An interrupted or concurrent update must leave the last compatible version usable or the affected operation blocked with a recovery action. Roll back only through a compatible down migration or a verified restore. Reconcile intervening writes before reopening.

**Disable and restore.** Preview dependencies, pending work, required validators, outstanding reversals and queued events. Refuse an unsafe disable or retire the affected operation under an approved transition. Preserve history, unknown values, attachments, issued output, schema, versioned rules and audit. No cascading deletion. Support authorised read/export and re-enable without duplicating effects. Restore the exact dependency set, grants, migrations and outbox checkpoint into an isolated copy with external delivery suppressed. Missing required code must block affected writes visibly. Unaffected books must continue.

<a id="rust"></a>

## Rust host and transaction semantics

The host owns the extension registry. Resolve it at the common command boundary used by Flutter, direct API, sync of actionable drafts, normal imports, integrations, background jobs and internally generated actions. Reject caller-supplied activation or authority. Keep the approved historical import path separate from live execution.

| Phase | Interface and permitted effect |
| --- | --- |
| Prepare | Resolve a trusted immutable context with operation ID, expected document revision, actor, scope, effective date, grants, application set, schema, rules and input digest. Expose bounded typed reads. Provide defaults and proposed values through `before_insert`, `validate` and `before_save`. Validate custom and standard documents, links and child rows on the server. |
| Decide | Invoke `before_submit` or `before_cancel` for the authorised transition. Return typed errors with field paths, stable codes, reasons and next actions, or a proposed change within declared rights. Recheck host invariants, current permissions, periods, approvals, policy versions and concurrency under lock before commit. A changed material input invalidates prior approval. |
| Commit | The host alone executes registered commands. `on_submit` and `on_cancel` may propose scoped extension records and durable event intents in the same transaction. A failure rolls back document, extension, ledger, inventory and outbox changes together. A custom non-financial document never acquires posting authority by registration. |
| After commit | Deliver `after_commit` events through a transactional outbox with stable event and consumer keys, retry, deduplication, audit and operator-visible failure recovery. A delayed or failed consumer cannot undo a successful posting. Reconcile uncertain external outcomes before repeating delivery. |

Extensions cannot write core tables, issue raw SQL, grant privilege, edit a posted record or directly mutate GL, stock, valuation, tax, settlements, payments or numbering. Use existing commands for effects and compensating reversals. Isolate handlers from credentials, unrestricted I/O and network access. Apply resource limits, timeouts, call-depth and recursion guards. Remote evaluators receive bounded inputs and return proposals. Never wait on remote I/O while holding posting locks. Revalidate the proposal against the locked revision, recomputing outside the transaction if needed.

A missing, revoked, incompatible or timed-out required handler fails closed for the affected operation. Preserve recoverable drafts. Audit request, active revisions, decisions, reason, actor, scope and outcome without disclosing protected values. Recheck access before returning an existing result. A retry of an already committed intent returns its original outcome without executing new rules or re-emitting effects. Reject a changed payload under the same key. A stale uncommitted request must refresh and reconfirm. Cancellation retains original policy and source links with current authority checks.

<a id="flutter"></a>

## Native Flutter behaviour

Use the server-approved effective schema in lists, forms, import preview, workflows, attachments, print, search and reporting. Offer standard form events for load, field and child-row changes, validation feedback, save, submit, cancel and refresh. Typed extension points must support an additional field group, action, workspace route and bespoke screen in a separate package without editing a core screen. Flutter handlers may propose draft changes and invoke the same server commands as any other entry point.

Address components by stable key and version. Resolve registration, current rights and compatibility before navigation, including deep links. Clear inaccessible cached data and detach listeners on switch, revocation or disable. Invalidate outdated previews. Preserve unsent work under its original scope. Show actionable errors for unavailable components and a safe read-only view where permitted. Never bypass a mandatory control with a fallback. Support keyboard navigation, focus restoration, screen readers, scaling and the existing desktop and offline contracts.

**Specification 1.13 · Trading acceptance.** Apply [SP50 and SP54](trading/TRADING_ACCEPTANCE.csv) to the same M3 candidate. Require core sales and purchasing behaviour without private applications. Test denial and one accepted effect with each scoped example under XF05 and XF06. Preserve the linked Studio cases, pending operation history, issued facts and exact source allocations across package changes.

<a id="acceptance"></a>

## Required M3 acceptance

Use the existing synthetic profiles on the **same client and backend artefacts** with an unrelated tenant and a fresh book. Also retain the three-company group and current finance, stock, device, migration and accessibility tests. Package source must live outside core implementation paths and use only documented interfaces. Exercise a clean build and install from the developer guide.

| Fixture | Action | Observable result |
| --- | --- | --- |
| Vanilla | Create a fresh single-company book without a private application or source adapter. Run an ordinary invoice and stock movement. | Core workflows operate with expected independent totals. No extension route, fields, grants, job, validation or events. |
| Credit review | Install a package adding a Review DocType with child reasons, an invoice reference field, a Flutter panel and a Rust rule requiring an approved review above 100.00 in test currency. | 100.00 follows ordinary controls. For 100.01 reject missing, wrong-company and revoked approval through Flutter and direct API. Authorise a valid review and post exactly once. No inventory inspection screen. |
| Lot inspection | Independently install another package adding an Inspection DocType, native Flutter inspection page, action and Rust rule for selected stock issues. | Block an unapproved lot through the screen and server. Authorise 2 of 5 units with a valid inspection. Exactly 3 remain. Reversal restores 5 with linked valuation and GL. No credit review rule. |

For the invoice example use a permitted non-stock line, no tax and no other hold. Expect zero official effects on refusal, then receivables +100.01 and revenue +100.01 once for the approved credit sale. For the lot example use a single layer at 4.00 per unit. Expect inventory value 20.00 → 12.00 → 20.00 with 8.00 issued and reversed. Repeat controls with another company excluded from activation, a different membership and a fresh book. These numbers belong only to fixtures.

| ID | M3 verification and failure checks | Primary tasks |
| --- | --- | --- |
| XF01 | Build both packages from documented interfaces. Validate dependency order, signature, compatibility, missing dependencies, cycles, duplicate IDs and conflicting writers. Reject invalid activation without partial state. | T04, T28, T31 |
| XF02 | Install the three combinations. Switch tenant, book, window and device using overlapping record keys. Remove a grant and try a direct URL, API, attachment, cache, print, search and export. No unauthorised disclosure or action. | T05, T07, T29 |
| XF03 | Publish a custom DocType and a standard extension without rebuilding for metadata changes. Verify child rows, linked records, required fields, permissions, workflow, rename, report and identical import validation on a second device. | T28, T29, T32 |
| XF04 | Run real Rust handlers on allowed and denied insert, update, submit, cancel and generated commands through every applicable entry path. Attempt unsupported direct effects, omitted UI validation, handler failure, timeout and recursion. No partial commit. | T06–T10, T31 |
| XF05 | Complete the credit example including direct API refusal, approval invalidation, retry, reversal and source inquiry. Confirm unrelated trade and financial controls remain effective. | T09–T15, T23, T24, T27 |
| XF06 | Complete the lot example and reconcile quantities, value, reversal and GL. Reject a mismatched lot, site or company. Preserve layers and close history. | T16–T22, T25, T26 |
| XF07 | Exercise a compiled Flutter panel, action and independent custom page, keyboard and accessibility. Disable the route, try a stale deep link and reconnect a queued draft after a version change. No local official effect. | T28, T29, T34 |
| XF08 | Inject a pre-commit fault and lost post-commit response. Retry concurrently, including a changed payload and an application upgrade. Observe one official result and one logical consumer effect. Reconcile failed deliveries. | T06, T08, T31 |
| XF09 | Import historical custom values and pending work twice. Preserve original IDs, dates, policy and issued output. Resume eligible work under current rules. No current hook reposting, approval fabrication or external sends from history. | T30–T33 |
| XF10 | Upgrade each installed application and move all three installations to the same new Atlas release. Interrupt migration, recover, disable safely, restore and re-enable. Verify control totals, permissions, prior exports, links, version history and vanilla regression. | T28, T33 |
| XF11 | Measure enabled and vanilla latency, bulk throughput, resource limits and restore time against numeric T04 budgets. Qualify the exact installable native package, backend pin and documented versions. Record XF01–XF11 together. | T04, T34, T35 |
| XF12 | Two real users on two actual devices demonstrate the distinct workflows, denial, concurrent use, offline recovery and unchanged vanilla behaviour on the T35 pair. Obtain independent review and record the RC decision. | T36 |

**Stock acceptance for XF06.** Under [SW08](WORKED_ACCEPTANCE_CASES.md#stock-run), denial or a failed hook preserves the reservation, stock, cost, GL, task and submit outcome. Compare enabled, unextended and excluded companies. Exercise the same controlled rule through native Flutter and the Rust authority, including changed intent and lost replies. No hook or optional installation may replace the [core stock and warehouse controls](CORE_STOCK_AND_WAREHOUSE.md#gates).

<a id="decision"></a>

## Evidence and release decision

- **M3-T35** requires passing XF01–XF11 and all existing candidate checks including financial completeness. **M3-T36** requires accepted T35, XF12 and the existing independent financial and device approvals. Missing, stale, simulated-only, failed or unexplained mandatory results block RC. No optional-module decision or M4 pilot can defer implementation.
- Record each check under its [owning task](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#extension-evidence) with the Flutter and Rust SHAs, backend pin, database, schema, protocol, package hashes, signer, resolved versions, grants, fixture revision, commands, expected and actual effects, timings, evidence location, reviewer, date and blockers. Keep private details in controlled records.
- **M4-T01–T06** verify signed service delivery, monitoring, recovery, isolation and security. **T07** observes the declared configuration in the existing four-week three-company pilot through actual month-end. Reconcile enabled effects with P1–P10 and FC34. Record disabled scope explicitly and run the synthetic comparison separately on a controlled copy. Never install test applications in a live business merely to obtain evidence.
- **M4-T08–T11** repeat affected checks after any change to the client, backend, package, dependency, grant, migration or configuration. Verify signed installation, upgrade and rollback, support and final approval. Block release on unresolved isolation, authority, history, compatibility or reconciliation failures. Preserve independent approval for each customer deployment.
- Work locally within the [manual CI policy](../CI_POLICY.md). Use one planned coordinated hosted round per milestone candidate with justified exceptions for changes, failures or required evidence unavailable locally. No per-application, per-stream or automatic jobs.
