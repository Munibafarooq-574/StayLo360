# StayLo 360° — Persistent Development Memory
**Last documented:** 13 December 2026 • **Current checkpoint:** S04 analyzer PASS, S05 flow tests PASS, S07 Android build/install and splash screenshot observed on previous baseline; A02 manual replay removed, fresh verification pending.
This file is the handoff for a new AI session or human collaborator. Update after every meaningful task. Do not mark progress based solely on plans or screenshots from the web.

## 1. Read on every new session
1. This file: current checkpoint, blocker, next step.
2. PRD.md: scope, product goals, acceptance criteria.
3. architecture.md: existing/target folders, data flow, routing.
4. Rules.md: mandatory gates and checks.
5. design.md: approved design tokens, motion, reusable widgets.
6. task.md: one next task ID, dependencies, verification.
Then inspect actual repo and Git status before changes. If docs and source disagree, record mismatch; actual verified code/test results take precedence over old status. Do not regenerate the app or ask the user to repeat known design decisions.

## 2. Product decisions already agreed
- App name StayLo 360°; Pakistan-wide traveller booking, Swat-area hotels first; frontend-only Flutter.
- Latest approved prototype forest green/gold/ivory, scenic background, line logo drawing/ripple, bubble StayLo from left/360° from right; tagline See it. Book it. Live it.
- Cinematic 3 onboarding slides, image zoom, creative distinct designs. Keep original prototype unchanged.
- Signup only: role before signup (traveller/partner). Existing user login directly routes by demo registered role.
- Signup includes full name/email/phone/password/confirm password, Google mock and email OTP mock; forgot/reset; partner account requires property/address/type/sample registration and ownership docs/review/pending/demo approval.
- No backend, actual registration, emails, Google authentication, payment, verified hotel listing or real booking. All mock flows. Real dashboard implementation deferred to next phases.
- User asked separate Flutter source files and lightweight dev setup, laptop Windows 10, RAM 4 GB, existing VS Code project reported at H:\software\FlutterProjects\staylo360. Local machine has not been inspected in this turn.

## 2A. Newly requested traveller feature scope (screenshots revision 2)
- User supplied OYO screenshots as functional references; keep StayLo visual identity and original prototype exactly unchanged. New UI will be distinct, Pakistani sample names/currency, no copied branding/claims/photo assets.
- Newly in scope: guest browse and protected-action continuation; richer filters/sort/date/rooms/guest, Nearby demo locality, same list/map filtered inventory, schematic sample map with PKR pins, Comfort/Budget collections, detailed hotel header and categories/gallery, section anchors, room categories, reviews/facets, nearby transport/food/attractions, amenities, transparent quote, policy/about, sticky CTA, sample contact/pay-at-property checkout, trip detail/reviews.
- Account hub adds StayLo Plus, Getaways, Invite & Earn, demo wallet, events, help/FAQ, local English/Urdu preview, sample privacy, agent/business interest. Names and budget default PKR 4,000/night are planning choices, not final user-approved branded UI. Existing saved/trips/profile and partner signup/dashboard remain canonical. All extras simulation only; no network, genuine payments, map/location, wallet linkage or communication.
- Exactly 14 added route-level screens: map search, collection (2 modes), gallery, all reviews, membership, holidays, referral, wallet, events, help centre, language, privacy, agent interest, business interest. Nearby map reuses mapSearch, package detail and amenities/pricing/policy/filter/contact/etc. are sections/sheets, not extra routes. Planned files and dependencies specified in architecture/task.
- New task IDs N01–N48, all TODO. Actual Dart files were not changed in this turn. Prior tasks and IDs preserved.

## 3. Existing deliverables and source baseline
- StayLo360_Flutter_PreDashboard.zip: overlay archive with lib/ (26 Dart files), assets/images/ (8 images), pubspec.yaml, test/widget_test.dart, README.md.
- StayLo360_Original_Web_Prototype.zip: exact web HTML/CSS/JS/assets reference with both mock dashboard journeys. Do not confuse this with Flutter.
- Live prototype: https://staylo360-partner-registration.cuddlycamel5.chatgpt.site
- Existing source files and classes detailed in architecture.md/design.md. There are 18 pre-dashboard route-level screens drafted (4 splash/onboarding, 8 authentication, 6 partner verification) and two dashboard route placeholders using DashboardBoundaryScreen. Original web source includes mock traveller and partner screens that are not native yet.
- Current controllers: FlowController in lib/core/flow.dart, PageId/Role enums, in-memory role map/draft/status, default OTP 246810, resend displays new code, demo preapproved partner@example.com (arbitrary 8+ character dummy password). Current UI uses a mock Google path and sample docs, no real authentication.
- Three controller test cases passed on the previous S04 baseline: traveller signup, partner approval route, recovery OTP. No runtime widget test suite run yet.

## 4. Actual progress
| Measure | Result |
|---|---|
| Source-level screen drafts | 18 of 48 revised baseline route-level screens (37.5% by screen count; prior baseline 34) |
| Real native screens pending | 30 (10 original traveller including shared viewer + 14 new traveller routes + 6 approved-partner) |
| Verified Flutter routes | 0/48 fully verified; Android splash rendering observed on prior baseline, full interaction QA pending |
| Dashboard implementation | Both placeholders only |
| Initial pre-dashboard static integrity | Dart source imports/bracket basic checks passed previously; not equivalent to analyze |
| Original website JS check | node --check app.js passed previously |
| Both archives | ZIP integrity passed previously |
| Runtime/analyzer/unit tests | User-local S03 PASS; S04 re-run No issues found (8.1s); S05 +3 All tests passed (9s); S07 Android build and install PASS, splash screenshot observed. Post-A02 analyzer/tests/device retest NOT RUN; Chrome NOT RUN. |
| Documentation | six files present in Docs/; task and memory updated for S02 baseline import; remaining features unchanged |

## 5. Known issues / risks
- Native screens are approximate reconstruction, not pixel-identical to the reference. Font differs (web Inter/Georgia vs Flutter Roboto/generic serif).
- Android baseline compiled and installed on Samsung SM A505F, Android 11. NDK 28.2.13676358 manually installed and source.properties exists. Build 171.8s; install 22.2s. Startup logs included skipped frames and zero-width rendering while backgrounded; screenshot shows splash. Smoothness and complete interaction QA pending.
- In-memory state resets on restart; no secure auth. The current mock flow is not production authentication.
- Partner registration status is demo only. Document selection uses sample attachments, no actual file upload.
- Room-tour onboarding swaps sample images; it is not a genuine panorama. Real interactive local 360° preview is pending T04/T05 and shared partner support.
- No actual traveller or partner dashboard, search, details, booking, saved/trips, room management or reservation UX in Flutter. Web reference does have sample versions.
- Potential UX/technical checks pending: Android back, route guards, text scale/keyboard overflow, reduced motion, focus/semantics, validator consistency, shared token extraction. Do not assert these issues were observed in a run; they are required QA.
- Previous local pull/build confirmed by user terminal. Local Git status after testing and new A02 pull not yet inspected.

## 6. NEXT TASK — A02 targeted retest (do not skip)
User explicitly requested and approved removing only the manual Replay animation button from the mobile splash on main. This is a narrow A02 refinement before further P0/P1 QA (R04/R18 exception); the newer decision supersedes earlier replay wording in PRD, architecture, Rules and design for the native splash only. Do not restore the button. Startup animation remains automatic when the splash is recreated; Explore remains unchanged. Original web prototype is untouched.
- Actual code: lib/screens/splash_screen.dart only. Replace the replay TextButton.icon with a 16 logical px gap before the existing footer. Retain timeline forward, ripple repeat, image assets, logo painter and existing GoldButton navigation. No dependencies or other UI changes.
- Source diff inspected: exactly one line replaced. Flutter/Dart SDK unavailable in execution workspace; post-change format/analyze/tests and mobile QA NOT RUN. Prior S04/S05 PASS applies to previous baseline only.
- Next: stop running debug session, check local status, pull approved main, run flutter analyze and flutter test, then run on phone. Confirm no replay label/icon, automatic opening animation, intact CTA/footer and Explore navigation. After A02 retest, continue remaining baseline/visual QA including S06 Chrome if available and A01/A03 onward; no dashboard work yet.
```powershell
git status --short
git pull --ff-only origin main
flutter analyze
flutter test
flutter run -d RR8M603D9HA
```

## 7. Checkpoint log
| Date | Task | Result / evidence | Next |
|---|---|---|---|
| 2026-12-13 | Initial source delivery | Original prototype source archived; Flutter pre-dashboard overlay drafted, 26 Dart files, 8 assets, flow tests written. ZIP/static checks only. | S01 local baseline |
| 2026-12-13 | Documentation v1 | Established six frontend-only project docs, initial 34-screen planning baseline, 16 native screens remaining, clear status/next task and quality gates. | S01 local baseline |
| 2026-12-13 | Documentation v2 | Reviewed supplied traveller screenshots; added 14 planned routes and 48 small expanded tasks, updated six files. Scope now 48 real routes: 18 source drafts, 30 pending, zero verified. No Dart changes or run. | S01 local baseline |

| 2026-12-13 | S01 + S02 | User local setup report and remote tree inspected; imported existing pre-dashboard source, eight image blobs (SHA matched originals), three flow tests and asset declaration on approved main. Flutter/Dart SDK unavailable in execution workspace; analyzer/format/test/run NOT RUN. No backend or dashboard work. | S03 pull + flutter pub get |

| 2026-12-13 | S03 + S04 | User terminal confirms pull and pub get PASS; analyzer first run 41 informational issues, zero errors/warnings. 41 reported locations addressed through scoped edits to 26 Dart files; no dependencies or UI changes. Re-analyze/test/run NOT RUN in workspace. | S04 re-run on user's Flutter SDK |

| 2026-12-13 | S04 re-run + S05 + S07 | User terminal: analyzer zero issues, 3 flow tests passed; NDK installation verified, APK built/installed, Samsung splash screenshot supplied. Chrome preview and complete UI QA pending. | A02 targeted refinement |
| 2026-12-13 | A02 | User approved native splash replay removal. Code commit 40b192c changes one line only (replay button to spacing); static scope check PASS; post-change runtime/analyzer/tests NOT RUN. | A02 local retest |

## 8. Update template (append after each task)
```markdown
### YYYY-MM-DD — TASK-ID — short title
- State: DRAFT / VERIFIED / BLOCKED
- User goal / acceptance:
- Actual files changed:
- Reused widgets/tokens:
- Commands run + actual PASS/FAIL/NOT RUN:
- Screens examined / interaction evidence:
- Known defects or blocked checks:
- Approved rule exceptions (if any):
- Source vs runtime screen counts:
- Next task ID and exact action:
```
Update task.md status and screen count alongside this file. Keep only facts supported by current source/test results; no invented progress, no credentials, no misleading claims. New sessions should resume the next unblocked task rather than start over.
