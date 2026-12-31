# Neuradix Atlas development

**Current priority: Team first (31 December 2026).** Follow
`docs/team/TEAM_FIRST_DELIVERY_PLAN.md`: Team app/backend baseline and M3/M4
readiness precede dedicated Solo M1/M2 work. Solo-only UX, observations, pilots
and release work are deferred, not cancelled. Do not let milestone numbering,
canonical-document location or a pending Solo-only gate redirect the work queue.
Keep shared-code fixes and necessary Solo regressions; preserve all Team release
gates and Solo's independent/offline, non-finance-user requirements.

This repository is one complete Flutter ERP application. Its fixed edition is
in `lib/edition/edition_defaults.dart`; the companion edition lives in the
other `neuradix.atlas.*.flutter` repository. Core and Hub have been integrated
inside this package. Read `docs/evolution/README.md` and the current architecture,
implementation plan and consolidation status before changing behaviour.

Solo targets business-minded owners with no finance knowledge. Standard setup,
daily work, corrections and report preparation must be understandable without
an accountant's help. Accountant review is a separate activity. Test this with
representative users; developer tests do not establish owner usability.

Team has distinct operational and finance interfaces. Preserve server posting
authority and the defined offline POS contract. Missing a Team session cannot
turn the Team executable into a local financial authority. Presentation changes
never grant permissions or alter accounting outcomes.

Keep Solo standalone and usable offline. Preserve working modules, currencies,
costing methods, customisations, identifiers, history and backup formats.
Keep domain calculations separate from widgets. Port shared financial, schema,
engine and protocol changes to the companion edition and run
`python3 tool/check_shared_sources.py /path/to/companion` before calling them
aligned. Record explicit exceptions and cross-repository follow-up work.

Use two active milestones only: M3 Team RC and M4 Team 1.0. The baseline and
small implementation tasks are work inside them, not additional milestones.
Continue eligible implementation after the initial baseline when asked for M3.
Use focused local tests for each changed behaviour and complete relevant local
financial/recovery/integration checks before preparing a candidate.

CI is temporarily manual-only in the Team app, Solo app and backend. Plan one
coordinated hosted validation round per milestone, with additional runs only for
changed candidates, failures or evidence unavailable locally. Do not add automatic
push/PR triggers or duplicate unit runs. Native builds select a platform; Solo's
extra gate is explicit. Follow `docs/CI_POLICY.md`, preserve required release
checks and never claim unexecuted tests or device/pilot acceptance.

The consolidation checkpoint does not complete the Rust evolution, full P0
baseline or all Solo usability requirements. Follow the next eligible bounded
work package and keep implementation status and target requirements distinct.
