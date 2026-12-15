# StayLo 360° — Frontend Task Board
**As of 14 December 2026.** Revision 2 expands traveller scope. Each task is small and ordered. Execute only one unblocked task at a time, read Rules.md, and update memory.md afterward. This tracks the supplied source archive, not uninspected files on the user's computer.

## Status key
- [x] DRAFT = source written / inspected structurally; **not verified** at runtime.
- [ ] TODO = not implemented. BLOCKED = reason noted. VERIFIED = locally analyzed, tested and relevant visual/interaction checks actually passed.
- User-local analyzer and three flow tests passed on the S04 baseline. Android build/install and splash rendering observed. A02–A05 revised source: user-local analyzer passed after the one-line null-aware element fix; six tests passed before that equivalent syntax change. User-local d34acaf: analyzer PASS (2.8s), tests 14 pass / 6 fail (11s); all failures were responsive matrix cases. User-local b70be40 analyzer FAIL (2.6s), one expected_token error in booking_intro_screen.dart:77:5; flutter test showed +3/-3 with two widget files failing compilation and a compiler exit, not a complete suite run. A05 one-bracket correction drafted. User-local 8502d4f: clean working tree before/after pull, analyzer 1 info (curly_braces_in_flow_control_structures, validation.dart:94:41, 40.2s), +25 All tests passed (13s), including responsive matrix. Approved lint-only cleanup drafted; re-analyze/test latest revision and device visual checks pending; no fully verified Flutter screen yet.

## Revised baseline progress (screen count, not project completion)
| Area | Baseline target | Draft native real screens | Pending real screens | Verified |
|---|---:|---:|---:|---:|
| Splash and onboarding | 4 | 4 | 0 | 0 |
| Auth, role, OTP, recovery | 8 | 8 | 0 | 0 |
| Partner registration/verification | 6 | 6 | 0 | 0 |
| Traveller original planned routes (including dashboard and shared tour) | 10 | 1 | 9 | 0 |
| Traveller expanded routes (revision 2) | 14 | 0 | 14 | 0 |
| Partner post-approval (including actual dashboard) | 6 | 0 | 6 | 0 |
| Total | 48 | 19 | 29 | 0 |
A shared tour counts once. The partner dashboard remains a placeholder; the traveller home now has a native draft. **19/48 = 39.6% route-level source drafts**, not verified completion/progress by effort. The web reference shows post-dashboard flows, but their native implementation is pending. Original baseline was 34; scope increased by 14 routes, not a code regression. Existing detail sections, sheets and route enhancements are not counted as additional screens. Optional polish beyond revised requirements excluded from baseline count.

### T01 responsive correction — 15 Dec 2026
- User-local pull to `2cf4290`: analyzer zero issues (31.1s); suite 38 passed / 1 failed (15s). Failing case: traveller dashboard 320×600 at 1.5 text scale, sort dropdown horizontal overflow 54px and nav label columns vertical overflow 2.5px. Local `pubspec.lock` was already modified; leave it untouched.
- User explicitly approved narrow correction and push on main. Sort control uses measured available width and expanded dropdown with ellipsis; navigation measures actual scaled label heights and reserves icon/gap/padding while retaining the animated dent, colors, icons and selected behavior. Strengthened existing 320×600/1.5 test to open and select sort in both tabs; count remains 39.
- Scope: lib/widgets/{stay_results,app_bottom_nav}.dart, test/traveller_dashboard_test.dart, Docs/task.md and memory.md only. No assets, dependencies, controllers, backend or unrelated routes changed. Git diff --check passed; dart format, pub get, analyze, targeted/full tests and Chrome launch attempted but SDK binaries unavailable (exit 127); latest fix remains DRAFT, not verified. Next: local pull, analyzer, targeted test and full suite, then Samsung QA before T02.

### Approved Explore redesign — T01 follow-up (14 Dec 2026)
- User confirmed StayLo360 main and explicitly approved the final Explore prototype implementation. Clean checkout at `4906e20`; user-local baseline analyzer zero issues and 36 tests passed. That evidence predates this redesign.
- R04 exception: T01 and only its directly needed B01/B05/B09/B10, query/filter controls and room/booking preview sheets. Roman Urdu scenic header, typed city search (including unmatched-city empty state), six sample destinations and listings, sample review averages/counts, minimum room rate in PKR, filters/sort, independent saved action, entire card opens room picker. No date/guest form or Choose a room button on Explore itself. Reused photos and tokens; fixed-frame cinematic image animation and reduced-motion fallback; curved animated champagne/gold five-tab nav. After room selection, dates/guests/rooms/notes, validated quote and local demo request review; no actual reservation. Existing tab shell retained, full route-level T02–T12 still pending.
- 15 Dart files changed/new including test/traveller_dashboard_test.dart (three new tests plus updated existing cases; 39 expected tests). Basic delimiter counts, relative imports, image filename checks and git diff --check PASS. Dart/Flutter not installed: dart format, pub get, analyze, targeted test, full test and Chrome launch attempted, all exit 127 (command not found); Android visual/animation/device QA NOT RUN. No actual vendor uploads, API, panorama renderer, package changes or unrelated screens. Native visual parity and test results unverified. User explicitly approved committing and pushing this draft to StayLo360 main; local Flutter verification remains pending.
- Next: verify T01 with Flutter analyzer and tests, then connected Samsung: greeting, location suggestions/unknown city, filters, price/review, room form/validation, quote/review, saved action, nav animation, narrow/large text, keyboard and reduced motion. Resolve issues before T02.

### Latest user-approved Phase 1 checkpoint
- User-reported e7c4949: dependency resolution succeeded, analyzer No issues found (2.2s), +29 All tests passed (13s); Android Kotlin incremental cache build failed repeatedly initially; user subsequently reported A17 now runs correctly. No fresh device logs or fallback verification.
- R04 approved Phase 1 exception: T01 and minimal dependencies B01/B05/B09/B10 plus shared query controls. Native traveller home wired into existing flow; Explore/Search/Trips/Saved/Account tabs with sample-only Search and Saved previews, empty Trips and demo logout, no full T02/T09/T10/T11 route claims. Date/party values are preferences, not inventory checks. Actual 360° tour, room/booking, backend and partner dashboard unchanged. Existing assets reused.
- Added seven controller/widget tests (36 total expected). Flutter/Dart commands NOT RUN in this environment because SDK unavailable. Selected-file staged git diff --check, relative imports and referenced image path checks passed; SDK commands attempted but binaries not found. Next: pull, flutter pub get, flutter analyze, flutter test, then run on Samsung and check tabs, search sheet, saved/remove, logout, scroll and reduced motion. T02 remains next development task after Phase 1 retest and dependencies; prior visual QA tracked separately.

## P0 — establish working baseline (current next step: auth/responsive local verification, then remaining A02–A05 retest)
S01 evidence: user reported clean local main, Flutter 3.50.3 and Dart 3.14.3; main tree inspected at fd16efe, six Docs files present and starter app/test only. S02 imports 26 Dart files, 8 exact original images, replaces starter test with three flow tests, merges only asset declaration in existing pubspec. Static import and image hashes checked; Flutter runtime/analyzer/test not run (SDK unavailable in working environment). User pulled 7b7ab9f and S03 passed. First analyzer run (5.5s): 0 errors, 0 warnings, 41 infos. S04 applies targeted fixes to 26 lib Dart files: material_ui imports (foundation for controller), 7 opacity calls, 3 braces, 3 interpolations, 1 unused-parameter name, 1 dropdown initialValue. No new package or UI change. User subsequently pulled e744f7b: flutter analyze reported No issues found (8.1s); flutter test reported +3 All tests passed (9s). Android NDK installed manually; APK built and installed on Samsung SM A505F (Android 11), splash screenshot supplied. Chrome preview not run. User explicitly requested A02 removal of manual replay before further QA.
| ID | Status | One small action | Acceptance / evidence |
|---|---|---|---|
| S01 | CHECKED (user terminal + GitHub inspection) | Inspect local Git status, create safe working copy/branch as user chooses; compare provided archive | Existing local work preserved; source/path inventory known |
| S02 | PASS — source integrated and Android app launched | Copy provided lib/assets/test and merge pubspec assets only if not already installed | Package name staylo360; exact 8 images present; android/ios/web retained |
| S03 | PASS — user terminal: Got dependencies! | Run flutter pub get | command passes; no unnecessary package added |
| S04 | PASS — user terminal: No issues found (8.1s) | Run flutter analyze; fix one reported error at a time | zero analyzer errors or documented blocker |
| S05 | PASS — user terminal: 3 flow tests passed (9s) | Run flutter test | existing 3 flow-level tests pass or fix isolated failure |
| S06 | TODO — Chrome preview not run; Android used first | Run flutter run -d chrome and inspect splash | locally runnable baseline; screenshot and no startup exception |
| S07 | PASS — device detected, APK built/installed, splash shown; full UI QA pending | Confirm device availability and Android launch when possible | flutter devices; Android rendering check or blocker recorded |

## P1 — pre-dashboard source already drafted; verify/refine individually
Each row marked DRAFT needs local test and visual acceptance. Work top-down following P0. User authorized grouped A02–A05 polish after providing six comparison screenshots. User pulled cb3b6a9: analyzer reported only one informational use_null_aware_elements lint (6.8s); all six tests passed (9s). User applied ?background locally and analyzer then passed with zero issues (5.1s). Re-run tests on final pulled revision, then compare native screenshots to the approved originals. No other screens modified in that prior change. User subsequently authorized grouped A06/A08/A09/A11/A12/A24 frontend-only refinements based on login/signup device feedback (R04 exception). New reusable validation/checklist and responsive shells; three validator and eleven widget tests authored; not run in workspace. Next: pull, analyze, test, Android QA, then resume pending A02–A05 checks.
| ID | Status | Screen / item | Acceptance / evidence |
|---|---|---|---|
| A01 | DRAFT | theme.dart + shared assets | palette/logo/asset import matches latest reference |
| A02 | DRAFT — lifecycle/startup and debug hot reload refinements; retest NEXT | splash_screen.dart | first launch, hot restart, debug hot reload on splash, return from onboarding; drawing/ripple/bubble/CTA; no replay button |
| A03 | DRAFT — rebuilt against original cinematic source | discover_screen.dart | full-screen 12s scenic zoom, gradient, 1600ms Kalam badge/trail reveal, 1400ms lower copy, gold CTA; back/skip |
| A04 | DRAFT — device feedback: invisible labels and insufficient angle change addressed; retest NEXT | room_tour_intro_screen.dart | black text, ivory unselected/gold selected, distinct original Window/Bed/Room photo assets with 350ms crossfade and 12s zoom, 1800ms circular reveal, 16s orbit, gold CTA; photo-angle preview only |
| A05 | DRAFT — missing closing bracket corrected; retest NEXT | booking_intro_screen.dart | 44% forest/ivory split, curved photo, animated green booking pass (1800ms after stagger), Get started |
| A06 | DRAFT — refined | login_screen.dart | valid email and nonempty 8+ password, live gating, eye toggle, four-colour mock Google; no role selector |
| A07 | DRAFT — tests pass on 8502d4f | role_screen.dart | forest canvas, original Swat-inspired photo cards, 12s zoom-out, role signup/login; role tests passed on 8502d4f; device visual QA pending |
| A08 | DRAFT — refined | signup_screen.dart | required name, email syntax, fixed +92 with 10 national digits starting 3, 8+ characters/uppercase/lowercase/digit/special/no whitespace, first missing rule only (one concise message, hidden when valid), confirmation match, eye toggles, disabled until valid; mock Google |
| A09 | DRAFT — refined | otp_screen.dart | six numeric cells, disabled until complete, wrong code error, resend clears, context-specific navigation; demo only |
| A10 | DRAFT — welcome motion refined | account_verified_screen.dart + shared success shell | 900ms entry, finite drawn check/ripples and staggered copy, reduced motion, correct role next page; test pending |
| A11 | DRAFT — refined | forgot_password_screen.dart | valid email -> recovery OTP |
| A12 | DRAFT — refined | reset_password_screen.dart | same first-missing-rule message, confirmation match, disabled until valid |
| A13 | DRAFT | password_updated_screen.dart | mock success -> login |
| A14 | DRAFT | property_screen.dart | name/type/positive room count validation |
| A15 | DRAFT — tests pass on 8502d4f | address_screen.dart | required region/city/address, fixed +92 mobile syntax, required Google Maps HTTPS share-link syntax, disabled Continue until valid; location tests passed on 8502d4f; lint-only retest and device QA pending |
| A16 | DRAFT | documents_screen.dart | two mock sample files; no real upload |
| A17 | DRAFT — user-local analyzer clean, 29 tests passed; user reports Android runs correctly | review_screen.dart | labelled property name/type/rooms/description, province/city/address/phone/Maps link, individual sample document names and attached/missing states; existing edit and confirmation guards; user-local 9365bc7 detail/edit test passed; guard test failed at off-screen tap on 320×600 / 1.5 scale; targeted test scroll correction pending; approved url_launcher external link with existing format guard, failure feedback and 2 new tests; no map API |
| A18 | DRAFT | pending_screen.dart | pending demo status; explicit simulate approval |
| A19 | DRAFT | approved_screen.dart | mock approved -> correct partner destination |
| A20 | DRAFT | flow.dart and main.dart | both role flows, recovery, draft resume, two placeholder dashboard boundaries |
| A21 | TODO | Audit system back and role guards | prevents bypass/incorrect role; added flow tests |
| A22 | TODO | Consolidate repeating design tokens/buttons into reusable pieces without changing approved look | design.md; no duplicate new buttons |
| A23 | TODO | Add reduced-motion support to existing motion and splash | animations skipped/paused appropriately |
| A24 | DRAFT — matrix tests pass on 8502d4f | Fix keyboard/scroll/large-text overflow in existing forms and onboarding | content-sized headers, scroll fallback; matrix for 320/360/390/430 widths, 1.5 text scale, landscape, keyboard; d34acaf failed six matrix cases; all six passed as part of 25 on 8502d4f; device and final revision QA pending |
| A25 | DRAFT — 9365bc7: 26 passed, 1 failed (14s) | Run full pre-dashboard test suite after A24 fix and approved A08/A12 feedback refinement | user-local analyzer zero issues (2.5s) on 9365bc7; review guard test failed before callback due to off-screen tap; rerun targeted scroll and link tests and full 29 expected tests, then device QA |

## P2 — models and shared building blocks
| ID | Status | One small action | Acceptance |
|---|---|---|---|
| B01 | DRAFT — typed fictional hotel fixtures | Add typed Hotel model and sample hotel fixtures | stable IDs; no actual hotel claim |
| B02 | TODO | Add typed Room model and fixture list | positive PKR rates, capacities, hotel reference |
| B03 | TODO | Add TourAsset kind and sample fixtures | angle vs panorama distinguished |
| B04 | TODO | Add typed Booking/BookingStatus model | dates, ID, roomId, total/status |
| B05 | DRAFT — typed locality, filters/sort, saved IDs and local demo requests; verification pending | Add traveller controller for selection/filter/saved IDs | tested filter/save toggle |
| B06 | TODO | Add booking controller and PKR/date formatters | tested nights/total/invalid dates |
| B07 | TODO | Add partner controller for mock rooms/requests/property | observable updates, consistent fixture IDs |
| B08 | TODO | Define shared shell/top bar | responsive layout and back semantics |
| B09 | DRAFT — animated dent traveller navigation; partner variant pending | Define role-aware bottom nav | correct tabs, accessible selected state |
| B10 | DRAFT — shared animated image hotel card; verification pending | Build HotelCard | one design for home/search/saved |
| B11 | TODO | Build RoomCard | one design for selection and management |
| B12 | TODO | Build StatusChip and PriceText | consistent statuses and PKR |
| B13 | TODO | Build AppStateView | consistent empty/loading/error |
| B14 | TODO | Build confirmation sheet | cancel/confirm callbacks tested |

## P3 — traveller frontend (10 new real screens, ordered)
| ID | Status | New file (under lib/screens/) | Acceptance |
|---|---|---|---|
| T01 | DRAFT — responsive correction after 38 pass / 1 fail; latest retest pending | traveller/home_screen.dart | replace traveller dashboard boundary with home, search entry/destinations/cards/nav |
| T02 | TODO | traveller/search_screen.dart | filter destination/dates/guests/price/360°, empty state |
| T03 | TODO | traveller/hotel_detail_screen.dart | selected hotel imagery/amenities/price, room and tour actions |
| T04 | TODO | shared/room_tour_screen.dart | shared angle viewer with drag, buttons, zoom, reset and return context; truthful preview |
| T05 | TODO | Add local panorama projection capability to viewer where supported | actual 2:1 panorama test; fallback; approval before package |
| T06 | TODO | traveller/room_selection_screen.dart | room cards from selected hotel, safe selection |
| T07 | TODO | traveller/booking_summary_screen.dart | dates/guests, cost, clear mock booking label, validated calculate |
| T08 | TODO | traveller/booking_success_screen.dart | reference and summary; no actual charge/reservation |
| T09 | TODO | traveller/trips_screen.dart | fixture bookings and confirmed cancellation, empty |
| T10 | TODO | traveller/saved_screen.dart | same saved list/update and empty state |
| T11 | TODO | traveller/profile_screen.dart | demo identity, logout, navigation |
| T12 | TODO | Connect and test traveller end-to-end | auth -> hotel -> tour -> room -> confirmed trip; saved/cancel flow |

## P3B — expanded traveller feature work (14 new routes + upgrades to existing planned routes)
All TODO; no code was generated by this document revision. Perform after P0/P1/P2 and applicable P3 dependencies. Keep original T/V IDs intact. Each row is one small work unit; complete named dependency first, never implement entire phase in a single prompt. When possible use B01–B14 and existing widgets. Mark source DRAFT before local verification. Rows marked **NEW ROUTE** are the only additional route counts.

| ID | Status | Dependency | One small action / allowed location | Acceptance |
|---|---|---|---|---|
| N01 | TODO | A20,A21,T01 | Add explicit guest session + Browse as guest (core/flow.dart, login_screen.dart, main.dart) | can browse without registered role; partner guard unchanged |
| N02 | TODO | N01,T07 | Add single pending-auth action and guest prompt (flow/navigation, shared confirmation) | login/role/signup traveller resumes selected booking; cancel/partner clears intent |
| N03 | TODO — typed locality and filters drafted in T01; remaining fields/verification pending | B01,B02,B05 | Create typed SearchQuery (models/search_query.dart) incl basis, dates/rooms/guests, filters | unit tests on defaults/validation |
| N04 | TODO — partial T01 filters/sort; remaining flags and verification pending | N03 | Extend TravellerController for locality, price, rating, amenities, type, available/policy flags and 360°, sort/reset | deterministic filtered IDs and count, no invented fixture flags |
| N05 | TODO | N03,B06 | Create canonical PriceQuote (models/price_quote.dart, booking_controller.dart) | integer PKR sum, eligible discount, nonnegative sample fees, invalid dates/capacity rejected |
| N06 | TODO — initial home destination/date/party controls drafted | N03,B08 | Create SearchSummary, date-range and guest/room sheet components (widgets/search_controls.dart) | shared editable query, validate checkout > checkin, limits |
| N07 | TODO | N04,N06 | Add SortFilterSheet and filter chip row, Apply/Reset | typed choices and no-results reset; draft vs applied query separated |
| N08 | TODO — destination rail and discovery cards drafted in T01; full collections/Nearby/map pending | T01,N06 | Extend home with sample Nearby locality picker, destination rail and discovery cards (home_screen.dart, destination_tile.dart) | no GPS, routes/query correct, Pakistani sample imagery |
| N09 | TODO | T02,N04,N05,N07 | Extend search: result count, labelled basis, list/card carousel, local context and filters | count/quote/photo count/favourites correct, no hidden fees |
| N10 | TODO | N04,N05 | Build schematic DemoMapCanvas + PriceMarker + MapHotelPreview (widgets/map_widgets.dart) | sample unit positions, no live map, active marker and fallback |
| N11 | TODO | N09,N10 | **NEW ROUTE** traveller/discovery/map_search_screen.dart | list/map toggle, same visible IDs + filters + quote, selected marker opens detail, return preserves state |
| N12 | TODO | N04,N08 | **NEW ROUTE** traveller/discovery/collection_screen.dart | Comfort sample criteria & Budget Escapes configurable sample PKR/night cap, shared filters |
| N13 | TODO | B01,B03 | Add HotelMedia category model and asset fixture list, grouped counts (models/data) | only supplied or authorized original assets; no invented count |
| N14 | TODO | N13,B10 | Build HotelMediaCarousel + MediaCategoryRail (widgets/hotel_media_widgets.dart) | swipe/count, thumbnail selection, labels, missing image fallback |
| N15 | TODO | T03,N14 | Extend detail header and overview + save/share mock summary | sample rating, description expand, perks from fixtures only, clipboard feedback |
| N16 | TODO | N15 | Build DetailSectionNav and anchor scroll synchronization | tap/scroll updates active section, no loops/clipping; back preserves anchor |
| N17 | TODO | N13,N14,N15 | **NEW ROUTE** traveller/detail/hotel_gallery_screen.dart | all/category grouping, actual counts, zoom, back and 360° link |
| N18 | TODO | T06,N05,N14 | Enhance room category comparison & selection (room_card.dart, room_selection_screen.dart) | room size/capacity/bed, eligible rate, single selected state, unavailable disabled |
| N19 | TODO | N06,N18,T03 | Add Booking detail section and reuse date/guest/room selectors | selected context updated across search/detail/checkout |
| N20 | TODO | B01,B04 | Add HotelReview fixture model and aggregate/facet scoring | derive sample counts/averages; missing category handled |
| N21 | TODO | N20,N16 | Build RatingSummary, ReviewCard and detail Reviews section | sample badge, category bars, expand review; no fake claim |
| N22 | TODO | N21 | **NEW ROUTE** traveller/detail/hotel_reviews_screen.dart | rating filter/sort, sample list, empty state and back |
| N23 | TODO | N22,T09,N02 | Add local write-review sheet for eligible completed mock booking | guest auth guard, required rating/length validation, local append only |
| N24 | TODO | B01,N10 | Add NearbyPlace model/fixtures and NearbyRow grouped sections | transport/food/attractions; plausible fictional sample km; no live data |
| N25 | TODO | N24,N11,N16 | Connect Nearby section to existing map_search_screen in nearby mode | same map route, selected hotel + sample places, back returns to Nearby anchor |
| N26 | TODO | B01,N16 | Implement reusable AmenityGroup and all-amenities sheet | grouped fixture-only icons/labels, actual count and empty state |
| N27 | TODO | B01,N16 | Add HotelPolicy model, policy panel, expand about section | fixture-specific sample check-in/out, cancellation, guest rules |
| N28 | TODO | N05,B12 | Build PriceBreakdown + StickyBookingBar (widgets/price_breakdown.dart) | one quote, basis, optional valid crossed-out value, safe bottom |
| N29 | TODO | N16,N18,N19,N28,N17 | Connect detail/rooms/gallery sticky booking bar and Price section | same total throughout; no overlap; guest action continuation |
| N30 | TODO | T07,N05,N28,N02 | Checkout enhancements: sample name, +92 phone validation, mock coupon, pay at property | no real ID/card/payment, consistent quote, explicit confirm |
| N31 | TODO | T09,N27,N30 | Add trip detail receipt/terms/support action and cancel confirmation sheet | reference, status, sample price, mock cancel, eligible review action |
| N32 | TODO | T11,B09 | Expand original account hub + 5-tab traveller nav (profile_screen.dart, account widgets) | guest/auth groups, existing trips/saved reused; no dead buttons; new items enabled as routes implemented |
| N33 | TODO | N02,N32 | Add typed TravellerExtras fixtures/controller and demo enquiry component | distinct state, no network, deterministic balance and feedback |
| N34 | TODO | N33 | **NEW ROUTE** traveller/extras/membership_screen.dart | StayLo Plus illustrative tiers/terms, join/leave mock, guest gate |
| N35 | TODO | N33 | **NEW ROUTE** traveller/extras/holidays_screen.dart | Getaways cards, detail/itinerary sheet, sample party/date enquiry, no booking |
| N36 | TODO | N33,N02 | **NEW ROUTE** traveller/extras/referral_screen.dart | sample code copy/status/activity, no send, guest gate |
| N37 | TODO | N33,N02 | **NEW ROUTE** traveller/extras/wallet_screen.dart | sample ledger/balance and fictional link/unlink, no actual payment/account fields |
| N38 | TODO | N33 | **NEW ROUTE** traveller/extras/events_screen.dart | occasion/location/date/party/budget, validate, demo acknowledgement |
| N39 | TODO | N33 | **NEW ROUTE** traveller/extras/help_center_screen.dart | searchable FAQ, local mock support sheet, no communication/guarantee |
| N40 | TODO | B08 | Add LocaleController + local translation map | EN/UR, fallback, Directionality; no network/package |
| N41 | TODO | N40,N32 | **NEW ROUTE** traveller/extras/language_screen.dart | accessible locale select/apply, traveller UI RTL preview, state reset disclosed |
| N42 | TODO | N32 | **NEW ROUTE** traveller/extras/privacy_screen.dart | plain sample privacy notice, guest accessible, no production compliance claim |
| N43 | TODO | N33 | **NEW ROUTE** traveller/extras/agent_interest_screen.dart | fictional sample agent interest form, validation/local ack; no partner access |
| N44 | TODO | N33 | **NEW ROUTE** traveller/extras/business_interest_screen.dart | sample company/travel requirements form and local ack; no contract/payment |
| N45 | TODO | N34–N44,N32,N12 | Connect all account links and home/collections, route guards/back | every control leads to intended screen/sheet, no duplicate paths |
| N46 | TODO | N11,N29,N30,N31 | Add expanded discovery/booking integration test | browse guest -> filter/map -> hotel/gallery/tour -> room -> login resume -> simulated booking |
| N47 | TODO | N45,N41 | Add extras UX tests | mock account actions, empty/error, EN/UR RTL, sample disclosures, cancellation/reset |
| N48 | TODO | N46,N47 | Run expanded traveller QA across widths and reduced motion | command results + screenshots recorded; no overlap, price mismatch or false claim |

## P4 — hotel partner frontend (6 new real screens)
| ID | Status | New file (under lib/screens/) | Acceptance |
|---|---|---|---|
| V01 | TODO | partner/partner_dashboard_screen.dart | approved-only dashboard; sample statistics and navigation |
| V02 | TODO | partner/partner_property_screen.dart | edit hotel details in mock state; distinguish registration property_screen |
| V03 | TODO | partner/room_management_screen.dart | room list, availability toggle, tour entry |
| V04 | TODO | partner/add_room_screen.dart | form validation, capacity, rate; sample image/panorama selection; preview |
| V05 | TODO | Connect local image/panorama preview if approved | choose optional local file only; no upload/server; fallback; no real identity docs |
| V06 | TODO | partner/reservations_screen.dart | sample request status and accept/decline confirmation |
| V07 | TODO | partner/partner_profile_screen.dart | demo profile, room/property links, logout |
| V08 | TODO | Partner and traveller mock booking data consistency | sample changes observed across applicable views |
| V09 | TODO | Remove dashboard_boundary_screen only after both real dashboards verified | no fallback/role bypass, tests pass |
| V10 | TODO | Verify partner flow end-to-end | register -> review -> pending -> demo approval -> add room -> preview -> requests |

## P5 — final quality and release candidate
| ID | Status | One small action | Acceptance |
|---|---|---|---|
| Q01 | TODO | Compare native screenshots to approved web prototype and new requirements | visual consistency checklist, distinct StayLo design, no unrelated redesign |
| Q02 | TODO | Responsive / large text and keyboard test | no clipped primary controls, safe layout |
| Q03 | TODO | Accessibility and reduced motion test | contrast, semantics, focus, pause motion |
| Q04 | TODO | Invalid/empty/error/loading action audit | every button works or is clearly disabled; errors actionable |
| Q05 | TODO | Mock-only scope and secret audit | no real APIs, documents, auth, charge, data |
| Q06 | TODO | Performance and animation check | no unnecessary controllers/listeners; smooth on test device or documented limitation |
| Q07 | TODO | Run analyzer, tests, Chrome and Android preview (when available) | record exact commands/results |
| Q08 | TODO | Update README and all six docs with final evidence | consistent statuses, remaining blockers |
| Q09 | TODO | User reviews frontend release candidate | preserve previous prototype; commit only as authorized |

## Optional P1 / not baseline
Notification preferences or UI, settings beyond specified language/privacy, extended reporting and additional features only after approval; no integrations. Help/FAQ, local EN/UR and schematic map are already in revised planned baseline. Do not silently expand MVP.

## Completion protocol
For a task, replace DRAFT/TODO with VERIFIED only after local checks and acceptance; if only source is written, mark DRAFT. If blocked, add blocker and next step. Update memory.md (date, implementation evidence, test output status, known issues, next task ID) and keep screen counts consistent. If a failing test reveals a defect, reopen relevant task. User authorization is required for changes beyond frontend scope.
