# StayLo 360° — Mandatory Development Rules (Human + AI)
**Apply to every frontend change.** Before changing code, read PRD.md, architecture.md, Rules.md, design.md, task.md and memory.md. These documents are instructions for collaborators; they are not automatically executed or technically enforced. Implement the checks described below and report results.

## 1. Hard scope / approval gates
- R01 — Flutter mobile FRONTEND ONLY. No backend, APIs, database, real server, Firebase, Google OAuth, email/SMS, payments or official property verification integration.
- R02 — Original approved StayLo prototype is visual reference, not an editable target. Do not change it or replace brand/logo/assets, colours or typography without explicit user approval.
- R03 — No arbitrary packages or framework replacement. Prefer Flutter SDK. Ask before adding a dependency, changing SDK constraint, build config, architecture, or moving existing folders.
- R04 — Do one small task from task.md at a time. Do not implement unrelated tasks, redesign old screens, delete files, reset Git or overwrite unreviewed user work. Do not claim local project changes you cannot inspect.
- R05 — No real passwords, identity papers, payment details, tokens, secrets or personal information in fixtures/logs. Google, OTP, approval and bookings must be clear mock interactions.
- R06 — User's explicit instructions can approve a documented exception; record which rule, rationale, impact and follow-up in memory.md. No silent rule bending.

## 2. Code and architecture
- R07 — Follow architecture.md. Each actual screen has its own Dart file under screens/<feature>/; shared reusable widgets in widgets/ (except existing onboarding-specific shell). No giant single-file app. Keep feature logic out of build methods.
- R08 — Feature screens access controller/state via clear props/callbacks. No controller imports UI or depends on BuildContext. No direct writes from screen A to screen B. Avoid mutable global state; one source of truth per datum.
- R09 — Reuse current shared pieces first: GoldButton, LabeledField, Brand, EditorialTitle, shell widgets, validators, motion. Extend compatible APIs when needed; do not create parallel copies or broadly rename existing APIs.
- R10 — Use descriptive snake_case filenames; PascalCase types; lowerCamelCase variables/functions; prefer final/const; Dart null safety; type models, callbacks and lists. Use meaningful enum states rather than magic strings in new code.
- R11 — Centralize tokens in core/theme.dart and future core/tokens.dart; no arbitrary hex, font or spacing declarations in new feature screens unless documented semantic exception. Existing scattered values are a migration task.
- R12 — Manage resources: dispose animation/text/focus controllers and listeners; check mounted before state after async; avoid rebuilding whole app for viewer drag; keep state updates predictable.
- R13 — Handle route entry/exit, invalid state, return destination, system back, role guard and logout. Role selected before signup only; login uses demo role; new partner cannot skip review/approval.
- R14 — Validate inputs and dates; positive room price/capacity; guard against duplicate actions; don't display false success. Error feedback specific, inline where possible. No silent or nonfunctional visible controls.
- R15 — For new demo feature, use deterministic typed fixtures and IDs; do not hardcode the same prices/status in different views. Data lives in data/ and state in controllers/. No credentials persisted.

## 3. Design and interaction
- R16 — Follow design.md. Forest/gold/ivory premium cinematic brand, original imagery and bubble wordmark; no return to retired pink theme without approval.
- R17 — Reuse one typography hierarchy, standard paddings, radii, buttons and cards. Use visual hierarchy and concise useful copy; no decorative filler or gratuitous badges.
- R18 — Every screen gets appropriate subtle entry animation, not a heavy animation on every element. Honor reduced motion, avoid flicker/overlap, allow tour pause and splash skip/replay.
- R19 — SafeArea, scroll forms, keyboard padding, responsive sizes; test 360/390/430 logical px and large fonts. Add accessibility labels, visible focus, contrast and practical >=48 dp touch targets. Never use colour alone for statuses.
- R20 — 360° preview: label photo-angle simulation accurately; do not claim a flat zoom photo is a real tour. Real local panorama preview when supported; provide fallback and exit/reset/zoom.
- R21 — Demo state must be visible but not cluttered. No actual booking, real hotel approval or verified ratings implied.

## 4. AI workflow / acceptance gate
Before coding:
1. Read six docs and inspect actual relevant source files/Git status.
2. Read memory.md first for current next task and known issues; pick first unblocked task in task.md. If disagreement exists, pause and reconcile based on source/tests.
3. State task ID, goal, exact allowed files, shared widgets, potential impact, acceptance checks. Do not change outside declared scope without new approval if material.

During coding:
4. Reuse existing source, implement smallest change, add relevant test or test checklist.
5. Inspect diff for scope drift, new packages, duplicate widgets, arbitrary colours, broken role guards and secrets.

Before marking completed, run in project root:
```powershell
dart format lib test
flutter pub get
flutter analyze
flutter test
flutter run -d chrome
git status --short
git diff --stat
git diff --check
```
Run formatting on intended files if unrelated changes would otherwise be introduced; use targeted test first, then broader suite when possible. Review runtime screenshots/interaction. Never report passing commands if not actually run; record PASS/FAIL/NOT RUN, exact blocker and next command in memory.md. If a command fails, fix in scope or mark task blocked; never mark VERIFIED on unrun tests.

## 5. Immediate rule-violation checklist
| Check | Violation signal | Required action |
|---|---|---|
| Scope | HTTP/API, database, Firebase, real credential or payment code | Reject change; ask if scope should change |
| Dependencies | pubspec.yaml diff adds package | Stop until approved |
| Design | new inline hex/font/card styles, unapproved logo | Use tokens/existing component; document exception |
| Architecture | new giant screen file, model/controller imports UI | Refactor before task verification |
| Navigation | role prompt on login, pending partner opens dashboard, missing back | Fail acceptance |
| 360° | image slider called real panorama | Fix wording/behavior |
| Testing | analyzer failure, overflow, stale screens, test not run | Record blocker; no VERIFIED status |
| Tracking | task marked done but no evidence or memory update | Reopen task |

Suggested lightweight review scripts/checklists may be added in future only as a task; these rules do not automatically intercept AI code today. Human/AI must actually run checks. No unrequested automated commits or pushes. Preserve user work; propose one commit per verified task. Update task.md and memory.md together with date, exact paths, check outcomes and next task ID.

## 6. Expanded traveller guardrails (revision 2)
- R22 — Use supplied screenshots as feature references only. Do not copy proprietary name/branding, text, images, exact drawer, red/black styling, or guarantees. StayLo original design system is mandatory.
- R23 — Guest browsing is explicit session state, not new registered role. Protected traveller actions require authenticated traveller; preserve one pending action and resume after valid traveller auth, discard on cancel/logout/partner role. Reject partner access to unapproved dashboard; role selector remains signup only. Add tests.
- R24 — One SearchQuery and visibleHotelIds source for results/map/collections; one selected hotel/room and PriceQuote for rate, discount, fees, grand total. Count from fixtures, no fabricated offer/discount/rating or duplicate calculations. Price basis is always labelled. Validate date, count, capacity and availability before simulated booking.
- R25 — Map is schematic local mock, clearly labelled non-navigation. No GPS permission, location API, real map tiles, routes, geocoding or external SDK. Nearby rows show fictional fixture distances. Never treat current location as known.
- R26 — Gallery count/categories and ratings/amenities/policies derive from fixture data. Verify mock review eligibility before showing demo verified status; no guarantee of hygiene, fast support, real review or property endorsement. Never use competitor photos.
- R27 — Membership, referral, wallet, Getaways, events, help, agent/business interest are local simulations. No real billing, payments, wallet institution connection, monetary credit, communications, legal claims or actual enquiries. Use fictional data only; no account number/card/CNIC collection. Copy mock context/code only with explicit action.
- R28 — Local English/Urdu language preview: map labels, Directionality and fallback. Test RTL and text scaling; no remote translation. Never claim broader localization if untranslated screens remain.
- R29 — Each newly added screen/sheet has stable return navigation, reusable component, meaningful state feedback and demo disclosure. Account route list cannot be inert. Do not duplicate saved/trips/profile, map viewer or shared booking quote.
- R30 — Treat revised 48-screen planning baseline separately from actual native implementation; added features are TODO until code written, VERIFIED only after local checks. No screenshots count as code. Complete task dependency checks before moving on, preserve prior prototype and source.
