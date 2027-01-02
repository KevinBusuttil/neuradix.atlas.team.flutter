# Atlas Team · Fixed asset acceptance pack

**Specification 1.16 · User edition 1.14 · 2 January 2027** · [Release decisions](../CORE_FIXED_ASSETS.md#gates) · [Team evidence register](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/blob/main/docs/evolution/phase-0/TEAM_ACCEPTANCE_BASELINE.md#asset-evidence)

The 1.15 and 1.13 source review below is the comparison baseline. Implementation, policy approval and product qualification remain pending.

## Start here

1. Read [the specification](../CORE_FIXED_ASSETS.md) and [technical design](ASSET_COMMANDS.md) alongside the [28 findings](ASSET_FINDINGS.csv). Use the numbered section and pinned code links. A conflict describes a specific discrepancy. Partial means working material exists in the inspected source. Unproven requires further evidence.
2. Use [the 47 current task references](ASSET_WORKSTREAMS.csv). The 37 assigned issues carry the acceptance checks across the five existing workstreams. The other ten retain their existing scope. The first referenced issue leads each procedure. Issue states reflect the review date. The live Team issues own status and evidence.
3. For each candidate copy [60 acceptance procedures](ASSET_ACCEPTANCE.csv), [the posting decisions](ASSET_POSTING.csv) and [the findings](ASSET_FINDINGS.csv) into a controlled evidence directory. Keep the originals unmodified. Import CSV files as UTF-8 with a header and comma delimiter. Preserve check and task IDs as text. Use the same evidence link for related rows where justified.
4. Agree the independent business expectations, role boundaries and selected policy variants before execution. Examples use invented inputs and a simplified 20% tax rate. They make no assumption about a customer's accounting framework, tax eligibility, local rates, assets or useful lives. Keep private records and historical source mappings outside the product.
5. Record the client and host commits, database version, policy, environment, site, company, book, period, recorded checkpoint, actor, device, operation identity, expected and actual effects, receipt, journal links, evidence, exceptions and dated reviewer. Mark each application result Pass, Fail, Blocked or Pending execution. An agreed exclusion applies only to optional variants and must explain why. Unexplained balances, absent evidence or missing core behaviour prevent approval.

## Required acceptance sequence

- M3-T35 requires FA01–56, resolution of the M3 aspects of each relevant finding and exact evidence for the 28 posting decisions. Run the linked machine fixture in its own corporate and memorandum books. Use separate clean examples for changes, recoveries, intercompany transfers, tax and other routes. Test existing-book upgrade, a new company and the inactive profile. Preserve all earlier mandatory suites.
- M3-T36 requires FA57 on the identical candidate, including two users on two physical devices and independent functional and Finance decisions. Preserve safety controls in production wiring. A locally submitted journal or manually ticked schedule row does not qualify.
- M4 uses FA58 before pilot entry, FA59 during four actual weeks across the same three companies and through month-end, and FA60 on the signed release pair. Exercise a genuine asset-owning business, preferably the operating factory. Keep controlled rehearsals distinct from live transactions. Repeat affected results after changes.
- Maintain Team first, native Flutter and the existing manual CI budget. Use focused local checks during development and one planned coordinated hosted round at each milestone. The 17 May 2027 readiness target remains conditional.

## Local reference checks

Run locally from the Flutter repository root with Python 3 and its standard library.

~~~sh
python3 -B docs/specification/assets/verify.py
python3 -B docs/specification/assets/negative.py
~~~

Both scripts read only the adjacent registers and [synthetic examples](ASSET_SCENARIOS.json). The first checks register identities and selected numerical and event examples. The second changes one input at a time and requires all 36 deliberately altered inputs to be rejected. Neither script connects to a server, measures performance or exercises the ERP. They cannot mark any of the 60 acceptance cases as passed.

The example uses a €12,000 machine. March carrying value is €11,520. April after replacement is €12,080. May disposal gain is €420. The corporate trial balance before period closing has €41,440 on each side. The memorandum book remains separate.

## Review baseline

- [Team b37f9ca](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/commit/b37f9cab3a10b4bcf8f25c990b076ef78a58ab31)
- [Pinned backend 3cf978c](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/3cf978c79817a7bef9656e2a89565bcf322dc8fa)
- [Backend main b9c074e](https://github.com/KevinBusuttil/neuradix-atlas-team-backend/commit/b9c074efec9dc1074b72ce27a206ebee6a4b3f86)
- [M3 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/1) and [M4 tracker](https://github.com/KevinBusuttil/neuradix.atlas.team.flutter/issues/2)
