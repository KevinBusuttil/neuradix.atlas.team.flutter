# Atlas CI and validation policy

## Current mode — manual milestone checks

Decision: 31 December 2026. Keep two active Team milestones, **M3 Team RC** and
**M4 Team 1.0**, with few GitHub Actions runs while development is local.
This mode stays in effect until explicitly revised. The Team app, Solo app and
Team backend do not run Actions automatically on pushes, PRs or a schedule.
Do not add an automatic trigger merely to complete the next work package.

Small implementation tasks and commits remain useful; they are not extra
milestones or reasons to start a CI round. Run analysis and focused tests locally
as code changes. Run the relevant complete financial, persistence, permission,
protocol and recovery suites locally before preparing a candidate. If the local
environment cannot prove an affected invariant, use one targeted hosted check
when needed; do not silently omit it or claim acceptance.

## Two planned validation rounds

| Checkpoint | Hosted validation | Scope |
| --- | --- | --- |
| M3 — Team RC candidate | Team `full-acceptance.yml` and backend `ci.yml`; selected pilot-platform build(s) | Combined Flutter analysis/unit/widget tests once; pinned backend E2E and contract drift; host performance; security scan; backend MemStore and PostgreSQL tests; restore drill; installable candidate evidence |
| M4 — Team 1.0 candidate | Revalidate changed candidates and final release pairing; build every platform actually claimed for release | Relevant full acceptance, recovery/security, native/signing evidence and the real multi-user pilot; reuse unchanged exact-revision evidence where applicable |

A round can contain more than one workflow/job because client, backend and native
builds run in separate repositories/environments. The target is **two planned
rounds, not two individual jobs and not a hard cap on fixing failures**. Additional
runs need a concrete reason: a failed check, a changed tested candidate or missing
validation unavailable locally. Re-run the failed/affected job where possible.
Do not rerun an unchanged full matrix simply because another document was edited.

Record the exact Team, Solo and backend SHAs, backend pin, commands, results and
links. Validate the candidate branch/ref being reviewed. The app's pinned backend
must be the backend version qualified for that candidate; a passing run against
a different backend revision is not release pairing. A later source or dependency
change invalidates the affected result. Do not waive failing required checks or
branch protections to maintain a CI count.

## Workflow selection

- **`full-acceptance.yml` — Milestone acceptance:** the normal Team checkpoint.
  Calls `ci.yml` for one Linux validation job, then retains pinned Team E2E,
  host performance and security scans. `include_solo_gate=false` avoids separately repeating the Solo
  tests already included in the combined suite. Set it true only to repeat the named
  Solo qualification checks. Host-performance evidence runs once with Team E2E
  regardless of that toggle; it is not physical-device performance evidence.
- **`ci.yml` — Validate Atlas:** manual or reusable by full acceptance. It checks
  edition identities, locked dependencies, analysis and combined Core/Hub/edition
  tests, excluding live `team-e2e` (which full acceptance runs separately). Do not
  dispatch this and full acceptance for the same unchanged candidate.
- **Backend `ci.yml`:** manual only; retains format/lint, both stores and the
  encrypted backup/isolated restore drill. Those checks have not been removed.
- **`release-build.yml`:** manual, with a platform selector. Default Android is a
  UI default, not a decision about Team's supported platforms. Select the actual
  pilot target(s); `all` is an explicit full matrix. Signed Android still uses
  the existing protected release environment. No store publication is automated.
- **`marketing-screenshots.yml`:** manual only; not part of Team development CI.

The Solo app receives necessary shared-source fixes and local regression checks.
Do not run a separate Solo hosted suite just because identical common code was
mirrored: compare shared sources and retain local Solo edition/offline checks.
An affected Solo-specific native or integrity invariant still needs evidence;
Solo qualification remains deferred and must not be inferred from Team tests.

## Cost and execution limits

Use standard runners, cached toolchains/dependencies, bounded job timeouts and
cancellation of superseded runs on the same ref. Avoid overlapping manual runs.
Keep ordinary diagnostic/unsigned artifacts for 7 days and signed candidate
artifacts for 14 days. Preserve accepted release binaries/evidence in the agreed
release record before temporary artifacts expire. No existing artifacts are
removed by this policy update. Do not enable paid larger runners or expand cache
limits as part of routine implementation.

Documentation-only changes need document/link checks and no hosted CI. Workflow
changes need YAML/structure checks before publishing; the next deliberate
checkpoint supplies execution evidence. Manual-only triggers are the control;
`[skip ci]` is not a substitute for the required local and milestone evidence.

GitHub's published billing guidance says standard hosted runners are free for
public repositories; larger runners and storage have different billing rules.
The three active Atlas repositories were public when this policy was updated.
No account invoice or actual cost saving has been verified here. See
[GitHub Actions billing](https://docs.github.com/en/billing/concepts/product-billing/github-actions).

Native/device usability, accountant reconciliation and live production/pilot
acceptance remain separate from automated checks. Fewer CI runs do not reduce
those release requirements. Revisit this temporary mode when release cadence or
team size makes regular automated validation useful again.
