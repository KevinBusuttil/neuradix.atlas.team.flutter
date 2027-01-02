# Manufacturing and production planning acceptance

**Atlas Team 1.15 · 2 January 2027.** M3 requires the standard factory and a distributor with the factory switched off. No application result is implied by these design fixtures.

[Requirements](../CORE_MANUFACTURING_AND_PLANNING.md) · [Native workflows](../USER_FUNCTIONAL_SPECIFICATION.md#production-workflows) · [Commands](PRODUCTION_COMMANDS.md) · [Team decisions](../../evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#production-evidence)

## Run and record

1. Freeze independent fixture expectations and test bounds with the accountable roles before the run. Record prior exposure, origin, decision and independent reviewer on the owning issue. Keep migration readers and customer data separate. Apply IE01–03, IP01–12 and HI01–07.
2. Use [47 existing tasks](PRODUCTION_WORKSTREAMS.csv) to locate a lead and contributors. The first issue on each [check](PRODUCTION_ACCEPTANCE.csv) leads that check. Three closed tasks carry no new checks. Task progress and evidence belong to the Team tracker.
3. On the same pinned client, Rust host and schema, exercise MP01–56 including the [connected order](PRODUCTION_COMMANDS.md#connected), independent books and failure paths. Reconcile all [28 findings](PRODUCTION_FINDINGS.csv), [80 outcomes](PRODUCTION_COVERAGE.csv) and [27 posting decisions](PRODUCTION_POSTING.csv). Retain the package as a blank template. In a separate controlled run record mark every result, actual quantity and value, reason, time, role, receipt, evidence link and dated decision. Use the same evidence for linked rows. Record the M3 resolution of each design finding separately from live follow-up. No missing core result can be waived by profile selection.
4. Require MP57 on the identical pair with two actual users and two physical devices. Planning, Production, Quality, Warehouse and Finance must decide independently alongside all existing approvals. A failed gate keeps M3 open. Record M4-only rows as pending until their actual run.
5. For M4 run MP58 on release infrastructure, MP59 in the four-week three-company pilot with a real factory and month-end, then MP60 on the signed release pair. Renew affected results after change. Keep operational evidence access-controlled. Rehearsals cannot substitute for use in the field.

## Local consistency checks

Run from the root of either Flutter repository with Python 3 and its standard library.

~~~sh
python3 -B docs/specification/production/verify.py
python3 -B docs/specification/production/negative.py
~~~

The scripts inspect registers and [synthetic examples](PRODUCTION_SCENARIOS.json) including deliberately changed inputs. They never operate the product. Keep the existing single planned manual CI round per milestone and focused local checks. Do not start hosted runs for this pack.
