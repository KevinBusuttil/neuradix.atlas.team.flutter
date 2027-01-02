# Atlas Team · REST API and Model Context Protocol server

**Specification 1.22 · [Mandatory M3 service](CORE_SERVICE.md#authority).** Publish approved service resources, versions, commands, limits, conflicts, durable operation enquiry and restricted projections through the existing catalogue. Check the same case intent in Flutter and REST. MCP only reads permitted fields. Prove service-disabled and revoked grants on real clients.

**Specification 1.21 · Mandatory Team CRM.** F04 requires [CRM parity](crm/CRM_COMMANDS.md) for published resources and actions under CR09–10, CR21, CR25–34 and CR51. Prepare an approved handover with a typed command through the same authority as Flutter. Keep MCP limited to authorised reads. No generic mutation can decide an offer or send a message.

**Specification 1.20 · F27 and HP52.** Apply [protected views](CORE_HR_AND_PAYROLL.md#71-authorised-views-and-eu-country-packages) to REST, MCP, Studio, extensions, search and exports. Exclude private payroll schemas, rows, attachments and actions from generic discovery and draft writes. Authorise explicit REST self-service or safe aggregates by actor, purpose, employment and version. Keep MCP read-only and restricted to approved safe aggregates. Recheck access before filters, counts and pagination. Prove revocation, small-group inference resistance and absence of personal values in diagnostics. Include HP04, HP52 and HP58 alongside RM20–24.

**Product 1.19 · 2 January 2027 · F24 · Mandatory for M3 Team RC · Evidence pending**

An integration developer must be able to discover a permitted record, read it and edit an eligible draft without writing a new adapter for every type. A user must be able to ask an authorised assistant for the same records without giving the assistant authority to act on the business. Both interfaces must ship and pass on the same supported Team build. Each starts disabled and can be authorised or suspended separately by company and book.

[User journeys](USER_FUNCTIONAL_SPECIFICATION.md#integration-workflows) · [REST](#rest-resource-contract) · [MCP](#mcp-server-contract) · [Worked run](WORKED_ACCEPTANCE_CASES.md#rest-mcp-run) · [24 checks](integrations/REST_MCP_ACCEPTANCE.csv) · [Five workstreams](integrations/REST_MCP_WORKSTREAMS.csv) · [Decision](#gates)

## What a client can discover

Maintain one versioned, machine-readable catalogue from the effective Atlas business model. Each module owner must classify every standard and active custom type, child collection and field as readable, draft-editable, command-only or excluded with reason. Record restrictions per operation. Fail the coverage check for an unclassified resource, an unsupported advertised operation or an arbitrary exclusion of a required business record. Keep storage tables, security internals, secret material and quarantined imports private.

| Required area | Minimum useful scope |
| --- | --- |
| Company and finance | Authorised masters, documents, posted voucher and line enquiry, tax, allocations, outstanding balances, period and report references with currency and cutoff. Preserve restrictions on bank and group details. |
| Inventory and costing | Items, profiles, permitted sites, lots, positions, quantities, movements and value adjustments. Expose traceable cost links only to roles allowed to see them. |
| Trade and operations | Order and fulfilment lines, bills, returns, collections, routes, deposits, claims and settlement. Include production, assets, projects and retail records in enabled profiles. |
| Custom applications | Registered namespaced DocTypes, standard-field additions, linked children and explicitly permitted draft or command behaviours. Test both [extension fixtures](EXTENSION_FRAMEWORK.md#acceptance) and a clean book. |
| Adoption and audit | Published historical records keep source lineage, original dates and approved balances. Return only eligible operation evidence. Never expose private source maps, raw staging, unrestricted audit logs or attachment content by default. |

Provide all permitted reads through both interfaces. REST supports the approved write subset. Require a working sales-order draft lifecycle, an authorised invoice submission, a linked correction through a typed host command and an installed custom record with validated draft edits. A demonstration with three hardcoded resources, a static schema, an existing sync endpoint or a protocol simulator cannot pass.

[Historical import](HISTORICAL_IMPORT.md#hi03) retains a dedicated bulk path. Do not iterate over public document endpoints or use a model to migrate data. Qualify reads from committed checkpoints before, during and after recovery. Keep external AI providers, customer-specific adapters, credentials and production data outside product qualification.

## REST resource contract

M3 must implement these interfaces in the Rust Team host. REST and MCP are separate transport adapters over the same authorised query service. The command service alone owns changes. Preserve existing sync, posting, portal, payment and device contracts. Version the resource API, MCP wire profile, extension schema and native client protocol independently. No route accepts a database table name, a script, raw SQL or an arbitrary host method.

### Effective catalogue and authority

Publish a reviewed resource descriptor for each enabled standard type and each approved, namespaced extension type. Resolve stable type and field identifiers, revision, labels, required and nullable fields, exact types, scale, allowed values, link targets, child definitions, lifecycle, field visibility, allowable filters, sort keys, write permissions and permitted commands. Publication requires an active compatible package and an explicit exposure grant. A metadata-only custom type such as `demo.quality-reviews` has an empty operations list until an approved handler exists. Registration alone grants no access.

Authenticate a user or a separately enrolled service identity. REST accepts short-lived, resource-bound bearer credentials over TLS. Validate issuer, audience, expiry, revocation, client and scope at the host. Distinguish discover, read, draft write and named command grants. Intersect them with the effective user or service role. Never accept a REST token at MCP or vice versa. Bind tenant, company and book from the verified grant. Optional `X-Atlas-Company` and `X-Atlas-Book` select one allowed context. Reject ambiguous, duplicated or conflicting selectors. Never infer authority from a model argument, device name, object link or role in a request body. Check current membership, delegated scopes, effective dates, record, field, location and action permissions on every request, including replay. Never impersonate a device or reuse a portal credential.

Apply row restrictions in the store before filtering, sorting, counting or paging. Project allowed fields and child rows before serialisation. Prevent restricted data from influencing search suggestions, totals, errors, relation expansion or cache keys visible to callers. Revocation, expiry or package deactivation takes effect on the next access. A revoked caller cannot recover earlier results through a cursor, receipt or cached schema.

### Paths and data

Use HTTPS and UTF-8 JSON. All paths below are relative to `/api/v1`.

| Method and path | Required behaviour |
| --- | --- |
| GET `/schema` | Return the effective context, schema revision and visible definitions. Support a type selector for one definition. |
| GET `/resources/{type}` | Return a page with `items`, nullable `next_cursor`, the read checkpoint and schema revision. |
| GET `/resources/{type}/{id}` | Return the visible record, stable child IDs and strong ETag. Unavailable and inaccessible records share the same 404 response. |
| POST `/resources/{type}` | Create one permitted draft. Return 201, Location, ETag and projected result. Start with `sales-orders`. |
| PATCH or DELETE `/resources/{type}/{id}` | Require `If-Match` on an eligible draft. Apply a typed partial update or retire the draft with audit and dependency checks. Never remove posted history. |
| POST `/resources/{type}/{id}/commands/{action}` | Dispatch only an explicitly advertised, typed host command with the normal approvals, locks, expected revision and posting controls. |
| GET `/operations/{id}` | Return the authorised state and permitted result or error of one operation. Support recovery after an uncertain reply. |

Return records as `id`, `type`, `revision` and `fields`, plus declared child collections where allowed. Preserve opaque IDs as strings including leading zeroes. Represent money and quantities as exact base-ten strings with currency or unit and declared scale. Reject overprecision and implicit rounding. Use ISO calendar dates for business dates and RFC 3339 timestamps for instants. Distinguish omitted fields from explicit nulls. Reject unknown or duplicate keys and writes to calculated amounts, grant fields, audit fields or status. Require explicit keyed insert, update or remove operations on child rows. Validate the entire change atomically.

List requests accept `limit` from 1 to 100, default 20, opaque `cursor`, comma-separated `fields` and `sort`, plus up to eight AND predicates as `filter[field][op]`. Permit only declared typed comparisons from `eq`, `lt`, `lte`, `gt`, `gte`. Cap projection at 32 fields and ordering at three keys, with ID as final tie-breaker. Reject unknown operators and repeated parameters. Filter before taking a bounded keyset page. Never load the entire collection for pagination. Bind a cursor to principal, context, effective grants, schema, query, size and checkpoint. Expire after ten minutes. Reject tampering or scope mismatch. Require restart when the pinned snapshot is unavailable.

### Mutations, errors and operational limits

Require `If-Match` on commands against existing records. Bind a confirmed preview ID to actions that require preview. For each mutation require an `Idempotency-Key` scoped to principal, client, tenant, company and book. Atomically claim it with a canonical request digest including method, route, target, schema, expected revision and body. Concurrent identical attempts share one operation. Check a previous match before applying new-state preconditions. Return the original permitted result and operation ID on replay, or 202 and the status location while pending. Reject different intent under the same key with 409. Commit the business effect, receipt, audit and any authorised outbox event together. Persist the result across restart. Expiring a response body must never make the operation executable again.

Check uniqueness of the economic operation independently of transport keys, including races with Flutter. Use a single lock order and preserve the original outcome on an exact authorised replay. Roll back all effects on error. When a reply is lost before its operation ID is known, retry the same request with the original key. Never generate a new key just to retry.

Run extension validation, separation of duties and domain controls exactly as for native commands. No generic edit can submit, cancel, settle, number a document or write a ledger. Disabled actions fail closed. Use linked native corrections for official effects. REST and MCP do not bypass the dedicated bulk importer.

Use a stable error code, request ID, safe field paths and retry guidance. Distinguish malformed input (400), authentication (401), denied scope (403), unavailable record (404), conflict (409), stale revision (412), excessive body (413), validation (422), missing precondition (428) and throttling (429 with `Retry-After`). Bound decoded input and response pages to 1 MiB each. Fail explicitly on an oversized record. Enforce per-client and per-tenant concurrency and time budgets. Audit actor, client, scope, revision, action, result and correlation IDs without credentials, full payloads or sensitive query values. Disable shared caching.

Publish a versioned [OpenAPI 3.1.1](https://spec.openapis.org/oas/v3.1.1.html) document with request and response schemas, permission-dependent examples and common errors. Keep the public description free of private extension definitions. Verify generated contracts against actual handlers locally. Compatible additions may extend v1. A breaking change requires a new major path, documented transition and tested overlap.

## MCP server contract

Implement a separately enabled Rust MCP server over stdio and Streamable HTTP. Pin the [2026-07-28 specification](https://modelcontextprotocol.io/specification/2026-07-28) and [versioning rules](https://modelcontextprotocol.io/specification/2026-07-28/basic/versioning). Support `server/discover` and per-request protocol version and client capabilities in `_meta`. No connection handshake or session identifier is required for this profile. Return the defined unsupported-version error with supported revisions. If compatibility with older clients is advertised, implement and test the [2025-11-25 lifecycle](https://modelcontextprotocol.io/specification/2025-11-25/basic/lifecycle) separately with `initialize`, agreed capabilities and `notifications/initialized`. Never treat success on one revision as evidence for the other.

### Transport and identity

- [stdio](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/stdio) uses a client-launched process and newline-delimited JSON-RPC. Keep stdout exclusively for protocol messages. Obtain a short-lived, explicitly delegated local credential via the approved launcher. No command-line secrets, database credentials or implicit administrator identity.
- [Streamable HTTP](https://modelcontextprotocol.io/specification/2026-07-28/basic/transports/streamable-http) uses one HTTPS `/mcp` endpoint. For the 2026 profile accept a single message per POST. Validate Origin against configured origins when present, refusing invalid origins with 403. Validate `MCP-Protocol-Version`, `Mcp-Method` and applicable `Mcp-Name` against the message. Reject header mismatches with HTTP 400 and JSON-RPC `-32020`. Return JSON for ordinary requests and 202 without a body for accepted notifications. Stop cancelled work promptly.
- Apply the [MCP authorisation specification](https://modelcontextprotocol.io/specification/2026-07-28/basic/authorization). Publish protected resource metadata (RFC 9728) and support authorisation-server discovery. Require OAuth 2.1, PKCE S256 for delegated code flows and the canonical resource indicator (RFC 8707). Validate issuer, audience, expiry, revocation and scopes on every HTTP request. Return appropriate Bearer challenges. Never forward a client token to another resource or use a wider shared service credential.

### Read-only tool surface

Advertise only the tools capability. Implement [tool discovery and invocation](https://modelcontextprotocol.io/specification/2026-07-28/server/tools) through `tools/list` and `tools/call`. Publish closed JSON Schema inputs, validated structured output and read-only annotations. Filter discovery by the current grant and independently authorise each invocation.

| Tool | Input and result |
| --- | --- |
| `atlas_describe` | Optional type and schema cursor. Return permitted definitions and readable fields with all write capabilities removed. |
| `atlas_list` | Required type, optional projected fields, typed filters, sort, limit and cursor. Apply the same query policy with a stricter maximum of 20 records and 64 KiB output. |
| `atlas_get` | Required type and ID, optional field projection. Return a single projected record within the same output budget. |

Limit tool results to 64 KiB including text. Paginate schema discovery with an opaque cursor if needed. If a single result is too large, return a safe error with a narrower selection option. The local process uses a dedicated read-only grant to the host query service over an authenticated channel. No tool shall call a write handler, even for an administrator. Exclude arbitrary prompts, sampling, resource subscriptions and automatic exports from this profile.

Include `sales-invoices` and `stock-positions`. Model inputs cannot select a different tenant or widen permissions. Reject arbitrary URLs, query languages, file operations and mutations. Treat retrieved text as untrusted data and never turn record contents into instructions or follow embedded links. Keep structured and textual outputs equally redacted. Return protocol errors for malformed requests or unknown tools and safe `isError` results for tool validation or business failures. Changes to tool availability must never retain stale authority.

<a id="gates"></a>

## Required evidence

Use the [procedures](integrations/REST_MCP_ACCEPTANCE.csv) and [assignments](integrations/REST_MCP_WORKSTREAMS.csv). RM identifiers refine F24, F02–03, F25–26, A34–38, A40 and A43. Record results only in the [Team evidence register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#rest-mcp-evidence) and existing issues. The CSV captures planned checks and original status. It confers no approval.

| Gate | Decision |
| --- | --- |
| M3-T35 · RM01–20 | By 24 March require complete inventory, machine-readable specifications, genuine independent REST and MCP clients, effective grants, both transports, application checks, live command and retry tests on disposable databases, native parity, bounded performance, restore and independent review. |
| M3-T36 · RM21 | By 26 March two users must reproduce the [worked run](WORKED_ACCEPTANCE_CASES.md#rest-mcp-run) on the same candidate and existing devices. Require administrator, operator and independent reviewer decisions. Missing evidence blocks the 31 March RC target. |
| M4-T01–06 · RM22 | Start from accepted M3. Demonstrate operated services, dependency isolation, incident detection, identity lifecycle, rollback and recovery before pilot entry. |
| M4-T07 · RM23 | Require both interfaces in the [existing pilot](../team/TEAM_1_0_SCOPE_AND_PILOT.md#rest-mcp-pilot) for four real weeks through April month-end. No external model or unrestricted dataset is needed. |
| M4-T08–11 · RM24 | Fix findings, repeat affected checks, qualify signed delivery, both timed isolated rehearsals, support and final approval. Review on 14 May for conditional Team 1.0 readiness on **17 May 2027**. |

For each case record exact Flutter and backend revisions, matching backend pin, package and schema digests, OpenAPI revision, protocol and client versions, transport, store, scoped role, synthetic fixture, command, expected and actual effects, trace ID, reviewer, result and retest. Use Pending, Pass, Fail or Blocked. Keep raw pilot evidence in approved private storage. Reopen affected decisions on candidate changes. A disabled customer feature, a substitute client or a previously passing build cannot waive either M3 requirement.

Run focused local checks on each change, store parity and PostgreSQL concurrency tests, schema drift and independent wire tests before candidate review. Keep [manual CI](../CI_POLICY.md) to one coordinated hosted round at M3 and one at M4. Extra runs require a changed candidate, a failed check or required evidence unavailable locally. No new automatic trigger, per-interface workflow or hosted model test.
