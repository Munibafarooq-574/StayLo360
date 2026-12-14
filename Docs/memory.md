# StayLo 360° — Persistent Development Memory
**Last documented:** 14 December 2026 • **Current checkpoint:** User-local 1cec2ca: analyzer zero issues (2.2s), all 25 tests PASS (12s). Approved A17 review-card detail/UI refinement drafted; latest analyzer, 27 tests and visual acceptance pending.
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
- Three controller test cases passed on the previous S04 baseline: traveller signup, partner approval route, recovery OTP. Six tests passed on cb3b6a9 before the final analyzer syntax cleanup. Latest user-local 8502d4f: all 25 tests passed, including six responsive matrix cases.

## 4. Actual progress
| Measure | Result |
|---|---|
| Source-level screen drafts | 18 of 48 revised baseline route-level screens (37.5% by screen count; prior baseline 34) |
| Real native screens pending | 30 (10 original traveller including shared viewer + 14 new traveller routes + 6 approved-partner) |
| Verified Flutter routes | 0/48 fully verified; user supplied prior Android screenshots of all four screens and reported startup animation and onboarding mismatch; revised screens not yet run |
| Dashboard implementation | Both placeholders only |
| Initial pre-dashboard static integrity | Dart source imports/bracket basic checks passed previously; not equivalent to analyze |
| Original website JS check | node --check app.js passed previously |
| Both archives | ZIP integrity passed previously |
| Runtime/analyzer/unit tests | User-local S03 PASS; S04 re-run No issues found (8.1s); S05 +3 All tests passed (9s); S07 Android build and install PASS, splash screenshot observed. User pulled cb3b6a9: analyze 1 info (6.8s), six tests PASS (9s); after local null-aware element fix, analyze zero issues (5.1s). User-local d34acaf analyzer PASS (2.8s), suite 14 pass / 6 fail (11s); all six responsive matrix cases failed. User-local 8502d4f: analyzer 1 info (curly_braces_in_flow_control_structures, validation.dart:94:41, 40.2s), no errors/warnings; +25 All tests passed (13s). Latest braces-only patch not yet tested; Android visual retest pending; Chrome NOT RUN. |
| Documentation | six files present in Docs/; task and memory updated for S02 baseline import; remaining features unchanged |

## 5. Known issues / risks
- Native screens are approximate reconstruction, not pixel-identical to the reference. Font differs (web Inter/Georgia vs Flutter Roboto/generic serif).
- Android baseline compiled and installed on Samsung SM A505F, Android 11. NDK 28.2.13676358 manually installed and source.properties exists. Build 171.8s; install 22.2s. Startup logs included skipped frames and zero-width rendering while backgrounded; screenshot shows splash. Smoothness and complete interaction QA pending.
- In-memory state resets on restart; no secure auth. The current mock flow is not production authentication.
- Partner registration status is demo only. Document selection uses sample attachments, no actual file upload.
- Revised room-tour onboarding switches between three existing illustrative photos (window, bed, room) with a short crossfade; it is not a genuine spherical panorama. Real interactive local 360° preview is pending T04/T05 and shared partner support.
- No actual traveller or partner dashboard, search, details, booking, saved/trips, room management or reservation UX in Flutter. Web reference does have sample versions.
- Potential UX/technical checks pending: Android back, route guards, text scale/keyboard overflow, reduced motion, focus/semantics, validator consistency, shared token extraction. Do not assert these issues were observed in a run; they are required QA.
- User terminal confirms clean Git status before and after pulling 8502d4f; status after testing not supplied.

## 6. NEXT TASK — A17 review-card local verification, then A07/A15 and outstanding A10/A03–A05/A24 device QA (do not skip)
- User confirmed 1cec2ca already up to date; analyzer No issues found (2.2s), all 25 tests passed (12s). Screenshot of prior Review screen showed limited detail; user explicitly prioritized A17 only (R04 exception) and authorized commit/push on main. ReviewScreen retains PartnerShell, existing Edit routes, checkbox state and submit guards; three responsive scrollable cards display existing in-memory hotel/type/rooms/description, province/city/address/phone/Maps link, each sample document type, fixture filename if attached, attached/missing state, explicit sample disclosure. Missing values say Not provided. No changes to other screens, controller, backend or actual document upload. Added two widget tests (27 expected) covering complete stored values/edit navigation and confirmation/document guards, missing states and compact/large-text layout. Files: lib/screens/partner/review_screen.dart, test/auth_widget_test.dart, Docs/task.md, Docs/memory.md. Flutter/Dart unavailable here; new revision analyzer/tests/device NOT RUN. Next: pull in separate terminal, analyze and test; press lowercase r in running Flutter session to preserve draft, verify displayed details and scrolling. If hot reload cannot apply, restarting resets in-memory fields. Prior QA remains outstanding; no new VERIFIED screen.
- User confirmed A07/A15 pull 863119a..8502d4f, clean Git status before/after pull, analyzer 1 info (40.2s) at lib/core/validation.dart:94:41, and 25/25 tests passing in 13s. User approved only a braces fix: wrap the existing invalid-URI return in a block, without changing behavior. Files: lib/core/validation.dart, Docs/task.md, Docs/memory.md. No UI, dependency, flow or backend change. Flutter/Dart unavailable here; latest analyzer/test/device NOT RUN. Next: pull, flutter analyze (expect zero issues), flutter test (expect 25 tests), then run on Samsung and verify A07/A15 plus prior device QA. Mark visual verification only after actual evidence.
- User explicitly approved grouped A07/A15 frontend changes (R04 exception). Role selection now uses full forest canvas, original AI-generated Swat-inspired traveller and fictional lodge images (`role-traveller.jpg`, `role-partner.jpg`, 1000×667 JPEGs), dark gradient overlays, role icons, gold login text, 12s zoom-out first and staggered entry; reduced-motion static, scroll fallback. Existing role routes preserved. Location reuses national Pakistan mobile validator, fixed +92, and required Google Maps HTTPS share-link format (short/long approved hosts); inline errors and disabled Continue until all fields valid. Map link stored only in in-memory property draft, phone normalized on Continue; no Google API, real location verification, database, review UI changes or new packages. Added three tests: role routes, property validation, Maps format. User-local 8502d4f all 25 tests passed; device QA pending. Next: pull approved main, analyze, test and run on Samsung; verify both cards, zoom, scrolling, +92, invalid/missing fields, valid link and Documents navigation, then previous outstanding checks. Do not mark verified.
- User showed Account Verified screen on device, reported missing visible entry motion and approved targeted A10 success feedback (R04 exception). Main route into accountVerified now 900ms; SuccessShell optional celebrate flag only enabled by AccountVerifiedScreen (both roles). Finite 2600ms painter timeline: golden circle scale-up (1200ms), check path draw (800ms), two one-shot 1500ms ripples; staggered heading (1400ms), description (1000ms), CTA (1200ms with partial initial opacity and enabled throughout). Original 88dp mark footprint/copy/scenic imagery/layout retained; painter check is drawn rather than icon glyph. Existing static reduced-motion fallback retained and other success/pending screens unaffected. No new route, backend or verification logic. Added one widget test (22 total expected) for heading opacity, painter progression and traveller continuation. Changed lib/main.dart, lib/widgets/auth_widgets.dart, lib/screens/auth/account_verified_screen.dart, test/auth_widget_test.dart and Docs/{design,task,memory}.md. User screenshot confirms screen shown, not latest analyzer/test results. Flutter/Dart unavailable here: latest analyzer/tests/device NOT RUN; next pull/analyze/test/run and verify animations.
- User pulled b70be40. Analyzer: 1 error expected_token booking_intro_screen.dart:77:5 (2.6s). Flutter test: +3/-3 (9s), compilation blocked by unclosed Expanded at line 51; full suite not executed. User approved syntax-only correction: close Stack, LayoutBuilder and Expanded with `))),` at end of booking art. Lexical bracket balance check PASS on corrected file; not a compiler check. No timings, UI, other Dart files or tests changed. SDK unavailable in workspace; latest analyzer/tests/device NOT RUN. Pull, analyze, test and, if clean, run on Samsung.
- User reports motion after Explore StayLo and all three onboarding slides too quick to see, and explicitly approved combined A03–A05 timing-only change on main (R04 exception). Latest screenshots show splash and Discover render on device; exact analyzer/test output after d34acaf remains unreported. Main transition into onboarding 900ms, other routes 330ms, reduced motion zero. Shared reveal uses gentle sine ease-in-out, copy 1400ms, marker 1600ms, room circle 1800ms, booking image 1600ms and independently staggered pass 1800ms; CTA 1200ms remains partly visible and tappable. Onboarding photos 12s, orbit 16s, sparkle 2200ms; interactive room-angle crossfade stays 350ms. No splash animation, layouts, assets, authentication or backend changes. Added one motion-enabled widget test for actual opacity progression at 0/1200/3200ms on all three slides (21 total expected); existing tests retained. Files: lib/main.dart, lib/screens/onboarding/{onboard_base,discover_screen,room_tour_intro_screen,booking_intro_screen}.dart, test/widget_test.dart, Docs/{design,task,memory}.md. Analyzer/tests/device NOT RUN here (SDK unavailable); user should pull, analyze, test and run on Samsung, verify motion on each slide including reduced-motion and immediate navigation.
- User requested compact password feedback after seeing the full checklist on the signup screen. Explicitly approved narrow A08/A12 refinement on main (R04 exception). Shared PasswordChecklist now renders only the first missing requirement in red, no heading or success list; disappears when valid. Text may wrap for accessibility. Existing passwordCheck returns the relevant rule message instead of a generic error, with all validation criteria and ordering retained. Signup and reset already reuse the widget. Updated existing signup/recovery and validator test assertions (20 tests remain). No other UI, role, backend or asset changes. Local analyzer/tests/device output for 954299c or this revision not supplied; not verified. Next: pull, analyze, test and run on Samsung.
- User pulled d34acaf and provided analyzer/test output: zero analyzer issues, 14 tests passed and six responsive matrix tests failed. ReviewScreen: Material/ListTile assertion across 320/360/390/430 normal sizes; 18px partner shell bottom overflow at 320/360. DiscoverScreen: 97px overflow at 360x640 scale 1.5. LoginScreen: 15px overflow at 740x360 scale 1.3. Tests stopped at the first failing screen in each matrix, so downstream screens at large scale remain unverified.
- User approved targeted corrective patch on main. R04 scope includes shared auth/partner shells and three onboarding scenes because they share the responsive frame. Replace intrinsic-sized form sheets with natural-height SliverToBoxAdapter Material surfaces; trailing empty ivory filler occupies only spare viewport. This also places Review checkbox ink on its actual sheet Material. OnboardBase switches to natural-height scroll content on short viewports or enlarged text; Discover uses a bounded marker region, room tour sizes its image by available width and wraps chips naturally, Booking uses the same copy/photo/pass in a sequential compact layout rather than a fixed-height overlap. Normal-size cinematic branch retained. Exact paths: lib/widgets/{auth_widgets,partner_widgets}.dart and lib/screens/onboarding/{onboard_base,discover_screen,room_tour_intro_screen,booking_intro_screen}.dart. No validation, backend, route, asset, dependency or test changes. Scroll fallback may differ in spacing/arrangement on compact screens; verify visually.
- Flutter/Dart SDK absent in workspace; corrective patch analyzer/tests NOT RUN. Keep all 20 tests unchanged. Next: git status --short, git pull --ff-only origin main, flutter analyze, flutter test (or targeted flutter test test/auth_widget_test.dart), report output. Only if clean, run on connected Samsung and complete prior visual QA. Do not mark verified until actual results.

### Prior auth refinement context
User explicitly approved grouped refinements after supplying login/signup screenshots showing premature red errors, single-colour Google mark and signup header overflowing by 6 pixels (R04 exception). Remote main prior to changes: a859a96.
- Added shared core/validation.dart and PasswordChecklist, eye toggles and form-state gating. Login requires valid email syntax and existing 8+ password rule; signup requires name, email syntax, fixed +92 mobile with 10 digits starting 3, password rules (8+, upper, lower, number, special; no whitespace), and identical confirmation. Format checks do not verify identity or active phone/email ownership. Forgot/reset and demo OTP use consistent gating. Google mark reused from archived prototype; no third-party dependency added. No backend, credentials storage, live emails or actual Google auth.
- Content-sized auth/partner headers and scrollable form shells address fixed-height overflow and keyboard; splash, room-tour controls and dashboard placeholders get layout-only fallback. Existing colours, imagery, animation identity and flow preserved. New tests cover input rules, OTP, recovery, and current routes at several viewports/text scales. Static delimiter checks only; Flutter/Dart unavailable here. Do not claim all devices or tests pass.
- Next: stop debug session, check status and pull approved main, run flutter analyze, flutter test and Android run (commands below). Verify login and signup (valid/invalid fields, eyes, password checklist, +92, Google demo), OTP/recovery, keyboard/scroll and partner forms. Then complete previous A02–A05 device retest before new dashboard work.

### Outstanding A02–A05 retest context
User supplied six screenshots: images 1–3 approved web prototype, images 4–6 prior native implementation; reported splash animated correctly only when returning from onboarding, and native onboarding did not match. User explicitly authorized grouped A02–A05 fixes on main (R04 exception). Preserve previous web prototype and original assets, do not restore manual Replay control (prior R18 exception).
- Reference: original saved partner-registration web prototype app.js cinematicOnboarding and style.css cinematic scene/booking-pass animations. Native changes use same copy, image assets, layout proportions and approximate motion timings. Georgia/Inter aren't bundled in the existing Flutter project; retain native serif/Roboto fallback, so exact pixel parity is not verified.
- A02: defer timeline until photo/wordmark precache and a rendered frame, pause when activity not resumed and restart correctly on recreated splash; debug reassemble resets controllers, so hot reload on visible splash replays. Honor reduced motion. Cause is a plausible startup lifecycle/timing issue, not confirmed by a trace.
- A03: full-screen Swat scene, photo zoom, location badge and dashed trail, bottom editorial copy and gold CTA. A04: forest radial scene, circular room photo and orbit, Window/Bed/Room, gold badge and CTA. User observed white-on-ivory labels and reported same-looking view. Targeted follow-up sets black labels and explicit ivory/gold chip fill, selects room-window.jpg, room-bed.jpg, room-360.jpg respectively, uses keyed 350ms crossfade (zero for reduced motion), and preserves 8s zoom, orbit and flow. Default Bed now shows the existing close-up bed photo; no asset edits. The 360° scene is an illustrative photo-angle preview (tooltip), not a true spherical tour. A05: 44% forest/ivory split, curved photo and animated forest booking pass with dotted rule/notches and gold sparkle, dark CTA.
- Exact Dart files: lib/screens/splash_screen.dart, lib/screens/onboarding/{onboard_base,discover_screen,room_tour_intro_screen,booking_intro_screen}.dart, lib/widgets/motion.dart (compatible optional duration/typography parameters only), test/widget_test.dart (three responsive widget tests added; prior tests retained). No auth/partner/dashboard changes or dependencies.
- Source-level inspection only; delimiter/asset/text/reference checks and diff review are not Dart compilation or golden tests. Flutter/Dart unavailable in execution workspace. User-local analyzer and tests were run as above. The only lint was resolved by replacing the conditional background list element with ?background, a user-confirmed equivalent syntax cleanup. Final revision tests and actual Android visual/hot reload/restart behavior not yet run. Do not mark VERIFIED until actual output and screenshots.
- Next: stop running debug session, check local Git status, pull approved main; run below. Verify first launch, R, r while splash visible, onboarding Back, Skip, Continue, three room angles, booking ticket and Get started. Compare all screens to images 1–3; report overflow/jank. No dashboard work yet.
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

| 2026-12-13 | A02–A05 | User mobile feedback and six screenshot comparison; rebuilt cinematic layouts from original archived web source and added splash lifecycle handling; 3 responsive tests authored, not executed. No other screen/asset/backend changes. | A02–A05 device retest |

| 2026-12-13 | A02–A05 analyzer cleanup | User terminal: 1 info use_null_aware_elements at onboard_base.dart:45; six tests passed; user manually replaced conditional list element with ?background; re-analyze No issues found (5.1s). Mirrored same one-line fix on approved main; final revision tests and visual QA pending. | A02–A05 device retest |

| 2026-12-13 | A04 angle selector correction | User screenshot shows invisible Window/Room text and reports no visible angle change. Approved targeted chip colors and photo switching only; expanded existing three responsive tests to verify all selected states, colors and file mappings. New tests/analyzer/device retest NOT RUN in execution workspace (Flutter/Dart unavailable). | A04 device retest, then remaining A02–A05 QA |

| 2026-12-13 | A06/A08/A09/A11/A12/A24 | User-approved grouped auth and responsive fixes; validation rules, disabled CTA, icon, eye controls, password checklist, OTP/recovery and scroll fallback drafted. Added 14 tests; SDK unavailable so analyzer/tests/device NOT RUN. | Pull, analyze, test and Android QA, then remaining A02–A05 retest |

| 2026-12-14 | A24/A25 corrective patch | User-local d34acaf analyzer PASS (2.8s), suite 14 pass / 6 fail. Natural-height Material form sheets and adaptive onboarding source correction drafted, existing 20 tests untouched; corrective analyzer/test/device NOT RUN. | Local pull/analyze/test and visual QA |

| 2026-12-14 | A08/A12 compact feedback | Approved first-missing-rule UI; code and existing test assertions updated, validation criteria unchanged. Analyzer/test/device NOT RUN in workspace without Flutter/Dart. | Local pull/analyze/test and visual QA |

| 2026-12-14 | A03–A05 timing | User approved slower three-slide reveals and entry transition; 1 motion-enabled test added. Analyzer/test/device NOT RUN for new revision. | Local pull/analyze/test/run, verify all three slides |

| 2026-12-14 | A05 syntax correction | User-local analyzer and test compilation failed on b70be40; one missing closing parenthesis restored, delimiter check PASS; latest runtime pending. | Pull/analyze/test/run |

| 2026-12-14 | A07/A15 | Approved role UI and location form refinements; 2 generated assets checked visually, 3 tests drafted, SDK unavailable so analyzer/tests/device NOT RUN. | Local pull/analyze/test and device QA |
| 2026-12-14 | A17 review cards | User-local 1cec2ca analyzer zero issues (2.2s), 25 tests passed (12s); approved review-only detail cards drafted with 2 additional tests; latest analyzer/tests/device NOT RUN. | Pull/analyze/test and hot reload review QA |
| 2026-12-14 | A15 analyzer cleanup / A25 | User terminal: clean pull 8502d4f, analyzer 1 info at validation.dart:94:41 (40.2s), all 25 tests passed (13s). Approved braces-only fix drafted; latest tests/analyzer NOT RUN. | Pull/analyze/test, then Samsung visual QA |
| 2026-12-14 | A10 welcome motion | User-approved success entrance, drawn check/ripple and staggered copy, targeted new widget test. Latest analyzer/tests/device NOT RUN. | Pull/analyze/test/run and visual QA |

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
