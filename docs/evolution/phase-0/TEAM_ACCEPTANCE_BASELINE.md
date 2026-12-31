# Atlas Team acceptance baseline and candidate evidence

Updated: 31 December 2026. **Team baseline incomplete; M3 remains in progress.**
This is the canonical candidate record required by the
[Team delivery plan](../../team/TEAM_FIRST_DELIVERY_PLAN.md). It starts with the
bounded dashboard/navigation implementation requested for the current increment.
It is not a completed P0 audit or acceptance of the full commercial application.

## Revisions and scope

| Component | Revision / status |
| --- | --- |
| Team app before this increment | `7822a32c5821b643001fa3f0b3dc6eb4dbc49752` |
| Solo companion before this increment | `ac834653a71e22fc3a2e60143cfcd7f70cc95460` |
| Implemented client revision | The Git commit containing this record; use its full SHA when preparing a release candidate |
| Backend pin | `KevinBusuttil/neuradix-atlas-team-backend` at `3cf978c79817a7bef9656e2a89565bcf322dc8fa`, unchanged |
| Backend execution | Not run for this presentation increment; no backend, protocol, financial engine or schema change |
| Product scope | Team dashboard and common navigation; existing routes remain the destination for business actions |
| Milestones / CI | M3 Team RC → M4 Team 1.0; manual-only workflows, no hosted run dispatched |

The shared implementation, tests and licensed font assets are mirrored into the
Solo repository. Its fixed edition still selects its existing theme, shell and
home. This does not start dedicated Solo UX or release work.

## Screen and requirement evidence

| Screen / requirement | State in this increment | Evidence and remaining boundary |
| --- | --- | --- |
| SCR-C02; REQ-F03/F23 | **Limited: dashboard implemented** | Real cache projection for cash, customer outstanding, bills due, recent records and drafts. Loading, error/retry, empty and missing-context states. Tests cover permissions, currencies, dates and refresh. Date-range selection, filtered report equivalence, stock KPIs, full work/approval queues and user acceptance remain open. |
| Common navigation; SCR-C01/C03/C05/C06 entry points | **Implemented navigation; existing destinations reused** | Desktop sidebar, compact rail, phone navigation and More sheet; selected state follows nested document routes. Current business links to existing Team connection settings. Search/Ctrl-or-Cmd-K, notifications, settings and sync status use existing app routes/providers. No new multi-company switcher, search engine, inbox or onboarding flow. |
| REQ-F02/F03 | **Limited: new presentation filters verified locally** | New menu/actions use metadata operations; new dashboard uses document/field grants and passes the current operator/roles to row-filtered reads. Owner/Accountant view preference grants no permissions. End-to-end authority across existing forms, search, exports and server sessions remains an RC qualification item. |
| REQ-F23; A31/A35 | **Limited: dashboard projection only** | Base-currency cash; separate transaction-currency AR/AP amounts; no invented exchange rate or sample production balance. Links open existing ledgers/registers; exact prefiltered reconciliation with every destination is still required before full SCR-C02/A31 acceptance. |
| REQ-F26; A38 | **Existing behaviour preserved; limited local regression evidence** | Last confirmed sync, pending/rejected work and errors visible. Refresh reloads the device cache. Posting authority tests pass; no live backend, native package, two-device or recovery qualification is claimed. |
| Other selected screens and accounting/stock requirements | **Unassessed by this increment** | Existing functionality and previous evidence remain in their owning trackers. This UI change does not establish new AX posting parity, stock-close, report/export or migration acceptance. |

### Implemented behaviour and data basis

- Team alone opts into `TeamTheme`, `TeamShell` and `TeamDashboard` through
  `buildAtlasRouter`. Light/dark/system appearance uses the existing stored theme
  preference. DM Sans 400/700 is bundled with its OFL licence; there is no runtime
  font download or new package dependency.
- The shell consumes the existing workspace registry, feature switches and
  routes. Quick actions open invoice, receipt, stock, payment or account screens;
  they do not submit or post documents. Existing Team server authority and the
  offline POS exception are unchanged.
- The projection resolves the connected Team company against the local book.
  Unresolved/ambiguous context stops totals. Explicitly differently scoped rows
  are excluded; legacy unscoped rows are accepted only in the single-company
  cache. Full multi-company session/cache isolation remains a release gate.
- Cash sums cash/bank GL entries through today in the business base currency.
  Missing base amounts for a foreign-currency entry prevent a partial total.
  Future entries are excluded and signed reversal entries remain included.
- Customer outstanding uses current balances on submitted, non-future invoices,
  including credit balances, grouped by transaction currency. Bills due use
  positive current outstanding amounts due through the next seven days,
  including overdue bills; a missing due date falls back to the posting date.
  Missing amount/date/currency data produces a visible problem, not a false zero.
- These are cached current balances, not historical as-of receivables or a new
  financial report. Refresh is explicitly a cache reload. Completed sync and
  debounced document events refresh the projection without an extra network loop.
- Recent records show the latest permitted document identities/status/timestamps.
  Draft counts are labelled as drafts, not approvals or dispatch-ready orders.
  Users without finance access receive task-oriented content and permitted actions.

## Local validation

Environment: Flutter **3.44.0**, Dart **3.12.0**. Fixture data is synthetic and uses
the production router, themes, shell, dashboard and projection. Test fixtures
include two different currency/company identities, a fresh book, disconnected
and ambiguous contexts. These are unit/widget cases, not the full A43 company
lifecycle qualification.

| Executed check | Result |
| --- | --- |
| `flutter pub get --offline --enforce-lockfile` | Passed; dependency lockfile unchanged |
| `flutter analyze --no-pub` | Passed; no issues |
| `flutter test --no-pub test/edition test/ux/hub_shell_widget_test.dart test/ux/navigation_scope_test.dart test/platform/core_ui/shell test/owner_kpis_test.dart test/report_refresh_test.dart --reporter expanded --concurrency=2 --timeout=90s` | **171 passed**; includes Team projection/shell and existing Solo/navigation regressions |
| `flutter test --no-pub test/team_posting_guard_test.dart test/team_posting_test.dart --reporter expanded --timeout=90s` | **14 passed**; includes server-only journal submission, disconnected guards, period lock and offline till exception |
| Bundled-font Flutter render capture, `test/edition/team_dashboard_widget_test.dart`, test name `capture implemented dashboard using bundled fonts` | **1 passed** with `ATLAS_UI_CAPTURE_DIR` set; desktop light/dark and phone images rendered and visually inspected |
| Solo companion: `flutter pub get --offline --enforce-lockfile`, followed by `flutter test --no-pub test/edition/edition_experience_test.dart test/edition/edition_posting_guard_test.dart --reporter expanded --timeout=90s` | Dependencies resolved without lock changes; **13 passed** on the mirrored Solo checkout |
| `python3 tool/check_edition.py` in both apps | Passed; both fixed editions and 11 native identity files per app agree |
| `python3 tool/check_shared_sources.py ../merged` from Team | Passed; **747 matching files**, including the new font assets |

The widget suite exercises 360px phone, 390px phone at 2× text, 768px tablet,
1024px tablet at 2× text, and 1440px desktop layouts across light/dark themes;
compact More navigation, actual quick-action route selection, keyboard search,
loading/error/retry, restricted access, local-edit/sync refresh, disconnection,
tap-target semantics and theme persistence. A route-selection test does not
establish that a business form completed its financial lifecycle.

Reproduce images locally without adding a CI job:

```bash
ATLAS_UI_CAPTURE_DIR=/tmp/atlas-team-ui flutter test --no-pub \
  test/edition/team_dashboard_widget_test.dart \
  --plain-name 'capture implemented dashboard using bundled fonts' \
  --reporter expanded --timeout=90s
```

The images are captures of implemented Flutter widgets using synthetic records,
not screenshots of a live customer's connected business. They are separate from
the proposed SVG screen atlas. No screenshots or test data enter production assets.

## Remaining work and release claims

| Classification | Required next evidence |
| --- | --- |
| BLOCKER-TEAM-RC | Complete the selected SCR-C02 work queues and report-filter drill-through; apply the visual system to the next operational register/detail journeys without changing financial rules. |
| BLOCKER-TEAM-RC | Verify current-user metadata, row/field permissions and server scope across existing search, lists, forms and exports. The existing global search and generic forms are reused; the new dashboard checks are not a security certification of those paths. |
| BLOCKER-TEAM-RC | Run the integrated candidate against the actual pinned backend; qualify onboarding, revocation, retries, concurrent posting and sync/recovery using two users/devices and selected native packages. |
| BLOCKER-TEAM-RC | Complete the selected common trading/stock/accounting fixtures and supported take-on paths in the delivery plan, including independent expected vouchers and current client/backend revision links. |
| PILOT / BLOCKER-TEAM-GA | Observe real operator and accountant tasks, accessibility/device behaviour, month-end reconciliation, restore/upgrade, signing, support and deployment using the declared commercial profile. |
| Deferred Solo | Dedicated plain-language Solo UX, owner observations, pilot and release; preserve its current independent/offline behaviour meanwhile. |

Continue useful implementation within **M3 Team RC**, then pilot/release work in
**M4 Team 1.0**. There is no third milestone, customer-specific product branch,
automatic CI trigger or production cutover associated with this checkpoint.
