# StayLo 360° — Flutter Frontend Architecture
**Baseline:** 13 December 2026 • **Scope:** frontend-only. This is a lightweight design, not a backend or repository migration.

## 1. Architectural decision
Keep the current Flutter app entry point, ChangeNotifier demo flow and existing folder structure. Extend it using feature-based screen folders, typed view models and mock fixtures. The app does not need a network layer, database or a service locator. Use constructor injection for shared stores/controllers. Avoid adding dependencies or introducing a second navigation/state-management framework without explicit approval.

### Runtime dependency direction
```text
main.dart -> StayLoApp -> FlowHost / app shell
                              |
                     flow / route controller
                              |
             feature screens -> reusable widgets
                      |                |
             feature controllers      theme / tokens / motion
                      |
                mock data + models
```
Widget events call controller methods, controllers validate/update mock state and notify listeners, listening UI rebuilds. A controller never imports screens/widgets/BuildContext. Widgets never directly perform data side effects or update another screen. Cross-feature operations use a controller/coordinator, not a screen-to-screen import. Models are plain data and do not import UI.

## 2. Actual existing source tree (provided source archive)
```text
staylo360/
  pubspec.yaml
  lib/
    main.dart
    core/
      theme.dart
      flow.dart
    widgets/
      motion.dart
      auth_widgets.dart
      partner_widgets.dart
    screens/
      splash_screen.dart
      dashboard_boundary_screen.dart
      onboarding/
        onboard_base.dart
        discover_screen.dart
        room_tour_intro_screen.dart
        booking_intro_screen.dart
      auth/
        login_screen.dart
        role_screen.dart
        signup_screen.dart
        otp_screen.dart
        account_verified_screen.dart
        forgot_password_screen.dart
        reset_password_screen.dart
        password_updated_screen.dart
      partner/
        property_screen.dart
        address_screen.dart
        documents_screen.dart
        review_screen.dart
        pending_screen.dart
        approved_screen.dart
  assets/images/
    swat-lodge.jpg
    room-360.jpg
    room-bed.jpg
    room-desk.jpg
    room-window.jpg
    staylo-name.webp
    staylo-degree.webp
    staylo-joined.webp
  test/widget_test.dart
```
26 Dart files under lib; one test file with three flow-level tests (not executed here). The provided code is an overlay for an existing Flutter project, not a replacement for android/, ios/, web/ or native toolchains. The user's local repository contents are not verified.

## 3. Target structure — add only as each task needs it
Existing folders remain. Paths below are planned, not currently created unless listed in section 2.
```text
lib/
  main.dart
  core/
    theme.dart               # existing ThemeData & palette
    tokens.dart              # planned semantic spacing/type/radius
    flow.dart                # existing shared routing/session + current demo data
    navigation.dart          # planned route metadata, guards, back behavior
    validation.dart          # extract shared validators when reused
    formatters.dart          # PKR, nights, dates
  models/
    user_role.dart           # move enum only via coordinated refactor, no duplicate
    hotel.dart               # id/name/location/type/amenities/photos/tour
    room.dart                # id/hotelId/name/rate/capacity/availability
    booking.dart             # id/hotelId/roomId/dates/guests/total/status
    property_draft.dart      # partner form + sample documents + status
    tour_asset.dart          # source, kind, supported angles
    search_query.dart        # destination, locality, dates, rooms, guests, filter/sort
    price_quote.dart         # immutable derived per-night/stay and component totals
    hotel_media.dart         # photo id, asset/category, room id, accessible alt
    hotel_review.dart        # fixture ratings, date, eligibility marker
    nearby_place.dart        # sample category, distanceKm, schematic position
    hotel_policy.dart        # sample check times, restrictions, cancellation
    traveller_extras.dart    # membership, package, referral, wallet demo records
    enquiry.dart             # event/support/agent/business mock forms
  data/
    mock_hotels.dart
    mock_rooms.dart
    mock_bookings.dart
    mock_tours.dart
    mock_traveller_details.dart # media/reviews/nearby/amenities/policies keyed by hotel
    mock_traveller_extras.dart  # collections, perks, packages, rewards, FAQ, privacy
    translations.dart          # local EN/UR label map, no remote service
    demo_repository.dart     # optional in-memory adapter; no HTTP or database
  controllers/
    traveller_controller.dart
    booking_controller.dart
    partner_controller.dart
    tour_controller.dart
    traveller_extras_controller.dart # demo membership/referral/wallet/enquiries
    locale_controller.dart           # in-memory locale state, Material direction
  widgets/
    motion.dart
    auth_widgets.dart
    partner_widgets.dart
    app_shell.dart
    app_top_bar.dart
    app_bottom_nav.dart
    app_button.dart          # plan; wrap/migrate GoldButton, never duplicate
    app_input.dart           # plan; adapt LabeledField first
    hotel_card.dart
    room_card.dart
    status_chip.dart
    price_text.dart
    app_state_view.dart
    confirmation_sheet.dart
    tour_viewer.dart
    search_controls.dart       # SearchSummary, filter chips, sort / date / guest sheets
    destination_tile.dart
    hotel_media_widgets.dart   # image carousel, category thumbnails, gallery grouping
    hotel_detail_widgets.dart  # section nav, ratings, reviews, amenities, nearby, policies
    price_breakdown.dart       # canonical PriceQuote rendering, sticky booking bar
    map_widgets.dart          # schematic map/marker/card, accepts visible IDs
    traveller_account_widgets.dart # account row, group, membership/package/reward cards
    demo_enquiry_sheet.dart    # reusable fields/acknowledgement for smaller forms
  screens/
    splash_screen.dart
    onboarding/              # existing
    auth/                    # existing
    partner/                 # existing registration + planned partner dashboard
      partner_dashboard_screen.dart
      partner_property_screen.dart
      room_management_screen.dart
      add_room_screen.dart
      reservations_screen.dart
      partner_profile_screen.dart
    traveller/
      home_screen.dart
      search_screen.dart
      hotel_detail_screen.dart
      room_selection_screen.dart
      booking_summary_screen.dart
      booking_success_screen.dart
      trips_screen.dart
      saved_screen.dart
      profile_screen.dart
      discovery/
        map_search_screen.dart
        collection_screen.dart
      detail/
        hotel_gallery_screen.dart
        hotel_reviews_screen.dart
      extras/
        membership_screen.dart
        holidays_screen.dart
        referral_screen.dart
        wallet_screen.dart
        events_screen.dart
        help_center_screen.dart
        language_screen.dart
        privacy_screen.dart
        agent_interest_screen.dart
        business_interest_screen.dart
    shared/
      room_tour_screen.dart
assets/
  images/                    # existing
  fonts/                     # optional licensed local fonts; not yet present
test/
  widget_test.dart           # existing tests
  core/                      # planned unit tests
  widgets/                   # planned component tests
  flows/                     # planned widget integration flows
```
No folder is an instruction to create empty files. Only create concrete code under an authorized task. Keep each route-level screen in a separate file.

## 4. Routing / state contracts
Current main.dart renders one screen based on PageId via AnimatedBuilder and AnimatedSwitcher (330 ms slide+fade). Current FlowController is a ChangeNotifier with page, role, recovery, demo email/OTP, fields, property draft, registration/authority flags, stage and status, in-memory role/property records. Existing PageId 18 real pre-dashboard screen routes plus 2 placeholder routes.

| Route / transition | Guard / responsibility |
|---|---|
| splash -> discover -> roomTour -> bookingIntro -> login | Replay/skip/back predictable |
| login -> role -> signup | Create account only; role required |
| signup -> otp -> accountVerified | validate form then mock code |
| forgot -> otp -> resetPassword -> passwordUpdated -> login | recovery flag, not registration |
| accountVerified -> travellerDashboard | Role.traveller |
| accountVerified -> property -> address -> documents -> review -> pending -> approved -> partnerDashboard | Role.partner; verified sample steps in order |
| login -> dashboard/draft/pending | registered demo role + property status; no role prompt |
| travellerDashboard -> search -> hotelDetail -> roomSelection -> bookingSummary -> bookingSuccess -> trips | traveller selected hotel/room context required |
| hotelDetail / roomSelection / partner room management -> roomTourViewer | viewer context has source, role and return destination |
| travellerDashboard -> saved/trips/profile | traveller tab shell (Explore, Search, Trips, Saved, Account) |
| login/onboarding exit -> travellerDashboard | guest session explicit; not a registered role |
| guest protected action -> login / role / signup -> travellerDashboard -> resume action | one validated pending intent; discard on cancel/logout/partner role; no partner permission |
| search -> mapSearch -> search / hotelDetail | same query, results, selection and return context |
| home/account -> collection | collection mode Comfort/Budget, same query/filter engine |
| hotelDetail -> hotelGallery / hotelReviews | hotel id required; media category and scroll return context |
| hotelDetail Nearby -> mapSearch | nearby mode, selected hotel id, schematic nearby list |
| profile -> membership / holidays / referral / wallet / events / helpCenter / language / privacy / agentInterest / businessInterest | public info readable; protected mock account actions gate through traveller login; never navigates to partner dashboard |
| trips -> detail/cancel/review sheet | same booking id; write-review only for eligible mock completed stay |
| partnerDashboard -> partnerProperty / roomManagement / reservations / partnerProfile | approved demo partner only |
| roomManagement -> addRoom -> roomManagement | validate mock room draft |

New PageId names must not collide with existing roomTour (onboarding) or property (registration). Use roomTourViewer and partnerProperty for corresponding new routes. Add routes and centralized guards with tests; do not scatter direct PageId assignments. Back: preserve active search/selected item, return from viewer to caller, handle Android system back and never open unauthorized dashboard. Logout clears active demo session/draft UI as decided, without accidentally making a new user an approved partner.

## 5. Component communication
| Source | Destination | Contract |
|---|---|---|
| App bootstrap | FlowHost | owns one flow controller, disposes it |
| Auth screens | FlowController | selectRole, startOtp, verifyOtp, login, google; no actual authentication |
| Partner registration | FlowController (later typed property controller) | update draft, validate stage, submit/approve demo |
| Traveller home/search | TravellerController | immutable fixture hotel list, selectedId, filters, saved IDs |
| Hotel details/room selection | TravellerController + BookingController | select known hotel/room IDs, never independently copy price |
| Booking summary/trips | BookingController | calculate nights/total; mock confirm/cancel; expose observable bookings |
| Partner dashboard/room screens | PartnerController | mock property, list rooms, availability, request status |
| Shared viewer | TourController | tour source + drag/yaw/pitch or named angles, zoom, reset, optional rotation, returnTo |
| Components | feature screens | props + callbacks; reusable controls own only local visual state |

Typed models/fixture IDs become single source of truth; avoid duplicate prices, availability, names or booking status. If traveller booking also appears in partner requests, use the same in-memory booking record or a coordinated update. Initial data remains local and deterministic. Do not store passwords, actual identification documents, keys or tokens.

## 6. Data & state expectations
- Use ChangeNotifier/Listenable for current app and feature controllers. Text fields, focus, animation and temporary selection may be widget-local. Derived totals/filter results computed from state, not duplicated.
- Model lifecycle: property draft -> pending -> approved (approved demo only); booking draft -> confirmed -> cancelled; sample request pending -> accepted/declined; rooms available/hidden.
- Dates use date-only semantics; check-out > check-in; total nights × rate; format PKR consistently. Capacity/price positive.
- Existing state is memory-only and not secure auth. A fresh app restart clears mutations. Existing sample partner@example.com is an intentional approved fixture; new partner should not enter approved dashboard until mock approval. Validate untrusted form entries.
- 360° file metadata: kind (photoAngles or equirectangular), src, optional named angles; unsupported assets show a fallback and accurate label. Reuse one viewer across traveller and partner.

## 6A. Expanded traveller state and interaction contracts (revision 2)

### Canonical flow
Guest or traveller -> search query -> derived matches -> list or schematic map -> selected hotel -> gallery/reviews/nearby/room/tour -> selected room + date/guest edit -> quote -> checkout -> simulated booking -> trips. Search map, collections and home must use the same fixture IDs and quote calculation. Navigation carries IDs/context, not copies of hotel or price state.

### Ownership and dependencies
| Owner | State/contracts | Callers |
|---|---|---|
| FlowController | Auth/session (guest vs authenticated role), selected PageId, pending traveller intent {action, hotelId/roomId, returnPage}; restore after role=traveller only; clear on cancel/logout/partner role | login, onboarding exit, guarded actions, app shell |
| TravellerController | SearchQuery {destination, locality, dates, rooms, adults/children or guestCount, budget, priceBasis, type, amenities, rating, policy filters, hasTour, payAtHotel, quality flag, sort}, visibleHotelIds, selectedHotelId, saved IDs, map selected marker ID, collection mode | home, search/list, schematic map, collections, hotel detail, saved |
| BookingController | selected room(s) with booking draft dates/guest counts, demo contact inputs, quote derived from known rate and nights, simulated confirms/cancels, completion status for review eligibility | date/guest sheets, room cards, sticky price bar, checkout, trips, partner requests via shared data |
| Traveller extras controller | demo membership tier/state, fictional package selection/enquiry, referral code/activity, wallet ledger/balance derived, local demo event/help/agent/business submissions | Account extras screens; no external side effect |
| LocaleController | EN/UR enum, local translated labels, TextDirection and fallback; memory-only | shared app shell, traveller labels, language screen |
| Hotel detail local state | media page/category/zoom, selected section, section anchors / ScrollController, expanded description/policy/fee, reviews sort/filter | detail/gallery/review screens; never stores independent rates |
| TourController | source type/angle/panorama, view, zoom, rotation and return context | existing shared viewer, partner preview |

- Add typed models/fixtures keyed by hotelId and roomId; fictional nearby place coordinates are schematic unit positions (x/y in 0..1), not geographic latitude/longitude; list distances labelled sample. Map only consumes current visible IDs and PriceQuote; nearby mode uses nearby fixtures. Marker selection purely local. Flutter CustomPainter/Stack/InteractiveViewer optional; no dependency or device permission.
- HotelMedia category enum room/lobby/reception/exterior/etc, count derived from filtered assets. Ratings aggregate from sample review fixtures; facet averages computed over available values only; show unavailable instead of invented data. Amenity/house policy data only from fixtures.
- Booking dates normalized date-only, positive room count, capacity validated against room choices. PriceQuote integer PKR: subtotal = sum(selectedRoomNightlyRate × nights × quantity); discount capped at subtotal, sample fee/ tax nonnegative, total = subtotal - discount + fees. Display per-night and whole-stay totals clearly. If multiple room categories not supported initially, quantity applies to one selected category and capacity rule must be explicit. No independent display values or hardcoded crossed-out prices. Invalid/past dates or unavailable room block confirm. Guest login resume preserves query/draft, revalidates.
- Share mock summary via Flutter clipboard and copy acknowledgement; referral same. No real sending, share SDK, social integration, wallet account number, card fields or network.
- Review submission is optional local fixture append for authenticated traveller with completed sample booking; no actual publish; sample fields + max length and no fake verified claim. Support and interest forms store typed local acknowledgement only.
- New routes total 14; existing hotel detail/trips/profile/home/search/room/checkout are enhancements, not additional route counts. Amenities, pricing, FAQ detail, trip detail, package detail, date/filter sheets, review composer, promo/contact confirmation are components/sheets, not PageIds. Full photo preview is subview of gallery route.
- No new dependency required for schematic map or language preview. Any deeper localization/package/panorama work needs approval per Rules.md. Existing core/flow.dart and screen files remain source of truth until actual migration. Test guard/continuation, resume/cancel, shared query and quote, map/list parity, review eligibility, locale RTL and mock flow state.

## 7. Verification and migration
1. First run the supplied overlay on user's local machine: flutter pub get, flutter analyze, flutter test, flutter run -d chrome.
2. Fix baseline errors before feature work. No SDK/tool testing was previously possible in the creation environment.
3. Add token/route refinements in small commits; use current design assets. Test all old flows after routing change.
4. Add controller/fixture and a screen at a time. Each task specifies acceptance and dependencies.
5. When both real mock dashboards replace boundary placeholder, remove boundary only after both routes and role guards pass.
6. Inspect on 360, 390, 430 logical px, large text, keyboard and reduced motion; test Android back on device when available.
7. Keep code frontend only. Any optional image picker or panorama package requires separate approval, dependency review and lightweight performance testing.
