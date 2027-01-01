# Independent product engineering

**Team · Specification 1.14 · 2 January 2027 · Required in M3 and M4**

Atlas serves a business that starts with an empty book, imports records from another application or upgrades an existing installation. Each uses the same Rust authority and native Flutter client. A finance user must be able to explain an entry from the transaction, applicable policy and evidence inside Atlas. A warehouse user must be able to explain why goods can or cannot be picked. Neither workflow requires another product to be installed.

This decision governs staff, contractors and coding assistants. It supersedes earlier directions to use another product’s implementation, schema, catalogue, UI or extraction procedure as a development brief. Preserve existing behaviour, historical records, compatible public contracts and agreed economic outcomes. The controls below are engineering safeguards. They confer no new rights to software or data.

## Who may see what

| Area | Permitted inputs and outputs | Boundary |
| --- | --- | --- |
| Atlas product | Independently written business cases, published standards used on permitted terms, approved dependencies, original interaction designs, synthetic examples and expected results | No proprietary code, source dumps, translated implementations, form exports, copied documentation, distinctive layouts or images, complete vendor schemas or role lists as blueprints. Do not feed these materials to generation tools. |
| Restricted source adapter | Authorised readers, necessary source keys and field meanings, version-specific extraction, mapping, source controls and private reconciliation | Work in an access-controlled repository and session outside the product. Review rights before reusing existing code, including contractor and customer modifications. An identifier needed to read a source stays here or in opaque provenance. |
| Deployment | Account and item maps, permissions, real extracts, exception decisions, outage budget, cutoffs, approvals and recovery plan | Retain privately with the authorised team. No raw records, source excerpts, keys, credentials or customer identity in product issues, CI, application defaults, example extensions or support bundles. |

Pass a versioned [import package](HISTORICAL_IMPORT.md) into the authorised installation. For product development pass only a sanitised problem description, independent synthetic examples and the acceptance criteria. For example, “hold 30 of 100 units and reserve 15 eligible units, leaving 55 free” is sufficient to test availability. Choose and document the implementation independently.

## Development practice

1. **Write the requirement first.** Record the user, decision, input facts, permitted actions, error behaviour, and expected quantity and accounting effects. Assign an existing requirement and issue. Record the source category and basis for use. Ask the business owner to confirm ambiguous practice.
2. **Choose the design.** Document the decision and alternatives for data identity, account policy, navigation and error recovery. Use [Inventory Profiles](INVENTORY_PROFILES.md) and the [posting examples](WORKED_ACCEPTANCE_CASES.md#q07). Renaming fields, converting languages or redrawing a screen does not demonstrate independent design.
3. **Isolate concurrent work.** Use one branch or worktree per stream. Publish interface revisions, sample synthetic payloads, file ownership and the next handoff on the existing issues. One writer owns each shared contract. Freeze its revision before integration. Keep source-facing work in separate sessions with separate context and access. Apply the same restrictions to search indexes, attachments, model prompts, chat histories and generated patches.
4. **Review before integration.** Inspect the diff, code origins, design decisions, licences, third-party notices and examples. Record reviewer, exact revision and disposition. If origin or permission is uncertain, isolate the affected work, keep a restricted record and obtain permission or replace it from an independently specified requirement with a separate reviewer. Unaffected work continues. Never relabel copied work as independent.
5. **Verify outcomes.** Derive expected results separately from the implementation. Test two distinct synthetic profiles and a fresh book. Use authorised source results privately to reconcile a deployment. Publish only opaque case references and sanitised pass, fail or blocked conclusions.

## Prior evidence and remediation

Earlier reviews used third-party source material. Do not claim a clean-room history. The existing source inventory, posting-role spreadsheets, qualification findings, extraction guides and vendor SQL are historical references only. They are outside the current product implementation instructions, tests, build inputs, starter context and release packages. Preserve provenance for review. A file being present in a repository does not establish permission to reuse or distribute it.

M3-T04 inventories earlier specifications, identifiers, SQL, fixtures, design assets, generated changes, dependencies and code in both applications and the server. Prioritise posting, stock, import and user interfaces. Record each item’s owner, origin, permitted use, exposure and disposition. Keep necessary interface knowledge in the authorised adapter, replace questionable material independently, or exclude it until cleared. Check repository access and downstream copies. Preserve the audit trail before any approved move or removal. Refer prior disclosure or suspected copying to the designated internal reviewer for advice. No unresolved blocker may enter an accepted build.

Request focused Maltese IP and contractual review for prior exposure and commercial distribution in parallel with development. Separately establish operator authority, applicable licences, confidentiality, database extraction, data protection and permitted tool use before restricted access, reuse or transfer. Retain the advice privately. Record only the responsible decision, scope, date and open restrictions in product evidence.

<a id="checks"></a>

## Required decisions

| ID | Owner and evidence | Pass condition |
| --- | --- | --- |
| IE01 | M3-T04 with each stream | Trace each changed capability to a business outcome, original design decision, source category and independent review. Previous exposure is recorded. Resolve or isolate findings and demonstrate that excluded materials are absent from implementation inputs. |
| IE02 | M3-T08, T16–T17, T28–T32 | Run independent posting, stock and UX cases with different account codes and identities. Remove source-specific readers and maps. Fresh setup, native operations, extension isolation and generic package import still work. No source-specific enum or screen order controls native behaviour. |
| IE03 | M3-T34–T36 | Review exact client, backend and package revisions including docs, samples, prompts, notices, exported diagnostics and licence inventory. Test that a deliberately misplaced synthetic private fixture is caught locally. Record reviewer, findings, resolution, hashes and reruns. Preserve all existing financial, user and device approvals. |
| IE04 | M4-T06–T11 | Recheck the signed distribution, support material and guidance for original content, permitted components, redaction and absence of deployment artefacts. Record disposition of legal review and restrictions before commercial release. Confirm separate field approval and private handover decisions. Reopen affected evidence on change. |

Use the [existing evidence register](../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#independent-evidence) and [manual CI policy](../CI_POLICY.md). The checks describe work to be performed. No sign-off, clearance, migration or release is recorded by publication.
