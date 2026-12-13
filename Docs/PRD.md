# StayLo 360° — Product Requirements Document (PRD)
**Scope:** mobile frontend only • **Baseline:** 13 December 2026 • **Status:** revision 2 — expanded traveller scope

## 1. Product vision
StayLo 360° connects travellers across Pakistan with local hotel partners, initially focusing on Swat and surrounding destinations. A traveller should be able to discover a suitable stay, inspect a room through an illustrative or genuine 360° preview as available, compare rooms and complete a simulated booking. Hotel partners should be able to register, complete a simulated property verification process, present their rooms and manage sample bookings.

**Brand promise:** See it. Book it. Live it.
**Differentiator:** room transparency through 360° tours, Pakistani destinations and a cohesive premium travel experience.

The design may take inspiration from hotel marketplace functionality, but must remain an original StayLo identity. The approved web prototype is the visual reference: https://staylo360-partner-registration.cuddlycamel5.chatgpt.site . It is not the Flutter implementation and must not be edited as part of frontend development.

## 2. Target users and their outcomes
| User | Need | Successful outcome |
|---|---|---|
| New traveller / guest | Browse before registering, register easily when needed | Reaches sample traveller home and can resume intended action after demo signup/verification |
| Returning traveller | Fast access | Login without selecting a role again |
| Family, solo or group traveller | Compare location, room, dates, price and facilities | Selects a suitable room and reviews a clear PKR quotation |
| Traveller wanting confidence | Inspect layout/angles before booking | Can open, navigate and exit a clearly labelled room tour |
| Hotel owner/authorized manager | Register a property before listing | Completes property, location, sample documents and review steps |
| Approved hotel partner | Manage rooms and guest requests | Can add/edit room details, view sample panorama, set availability and accept/decline demo requests |

## 3. Scope boundary
**In scope:** native Flutter UI, reusable widget library, navigation, in-memory mock data/state, validation, animation, sample asset management, local image preview subject to package approval, interactive illustrative 360° viewer, schematic offline sample map, simulated rewards/wallet/package/event/support/interest flows and local language setting, accessible states, visual and automated frontend QA.

**Not in scope:** backend, server, API integration, database, real identity or property verification, actual document submission, real email/SMS, real Google OAuth, real payments, booking fulfilment, live map/geolocation, real hotel inventory, notification delivery, an admin application. Do not silently add any of these. UI must communicate what is simulated. Never use actual personal information to test this prototype.

## 4. Core journeys

### Shared authentication and onboarding
- Animated splash: line-drawn hotel/pin/orbit logo, ripple, StayLo bubble wordmark enters from left, 360° enters from right; forest/gold scenic backdrop; Explore and Replay.
- 3 distinctive onboarding slides: discover Pakistan, interactive room preview, booking with confidence; cinematic image motion, progress and skip/back.
- Login is the existing-account entry. Create account -> role selection -> signup (name, email, phone, password, confirm password) -> six-digit email OTP -> account verified.
- Role selection is **before signup only**, not a mandatory step on login.
- Google signup/login is a clearly identified mock interaction.
- Forgot password -> email -> OTP -> reset password -> success -> login.
- Validated form fields and clear errors; loading, error, empty and success states where meaningful.

### Traveller experience
- Home: search entry, destinations (Swat, Kalam, Malam Jabba, Bahrain, Mingora), recommended/sample stays and navigation.
- Discover/search: destination, dates, guests, price sorting, 360° filter and no-results state.
- Hotel details: photo, name, area, rating labelled demo, amenities, room information, nightly rate and tour entry.
- Room tour: drag/rotate, zoom, reset, angle shortcuts and return to previous screen. Distinguish photo-angle preview from actual panorama. Optional auto-rotation only with clear pause.
- Rooms: compare sample room categories, capacity, amenities, PKR price and panorama availability.
- Booking summary: dates, guests and nights, selected room, visible total (rate × nights plus disclosed sample fees). Reject invalid dates.
- Confirmation: mock booking reference and booking summary, no actual reservation or charge.
- Trips: upcoming demo reservations, detail and confirmed cancellation; saved hotels: toggle favourites; empty states. Profile: demo account and logout.

### Expanded traveller experience — screenshot-derived requirements (revision 2)
These are functional inspirations from the supplied references, not instructions to reproduce their design, wording, photos, brand or claims. Use original StayLo visuals, fictional Pakistani listings, PKR, +92 default phone input and local destinations. All new capabilities below are approved planning scope for the frontend, not implemented features.

#### Discovery, guest mode and search
- Allow Browse as guest from login/onboarding exit. Guests can search, browse map/gallery/details, see public collections/help/privacy and keep temporary favourites. Before booking confirmation or account actions (membership, referral, wallet, writing a review), show a login/create-account continuation. Resume the intended action and preserve selected stay, dates and guests after traveller authentication. Cancel/back returns to browse; partner selection never bypasses partner onboarding.
- Home: editable destination/date/room-and-guest summary, recent/recommended destinations (Swat, Kalam, Malam Jabba, Bahrain, Mingora, other Pakistani sample cities), sample Nearby shortcut (choose sample area manually, no GPS), scenic destination cards, recommended stays, budget and quality collections.
- Search results: property count derived from filtered fixture list, per-stay/per-night price basis clearly named, photo carousel with accessible count, title, locality, rating/count, amenity tags, saved toggle, 360° badge and pay-at-property label only for eligible sample listings.
- Filter/sort sheets: locality; min/max PKR; selected pricing basis; sample rating; property/room type; amenities; family/couple policy only if fixture explicitly provides it; pay-at-property; quality collection; 360° availability; guest/room capacity. Sort recommended, price ascending/descending, rating. Show Apply, Reset, filter count, no-results clear action. Do not invent eligibility. Dates and room/guest selectors are reusable sheets and validate capacity/nights.
- Map/list toggle: schematic offline mock map with labelled sample locality and PKR markers; pan/zoom only if supported; marker selects a preview card, favourite and open detail, return retains search filters/dates/selection. Same filtered IDs and price basis as list. No actual coordinates/roads, live location, routing, external map SDK/API or permission prompts. From hotel nearby section, same map screen opens with selected hotel and sample nearby markers.
- Collections: dedicated collection screen with two modes, **StayLo Comfort** (transparent sample amenities/quality criteria, never a real guarantee) and **Budget Escapes** (adjustable illustrative PKR ceiling, default PKR 4,000/night as a prototype design decision). Same search state/filter engine; no invented fixed-resolution promise, fake scarcity or cloned competitor labels; show sample support/amenities information only.

#### Hotel detail, gallery and decision-making
- Detail header: large swipeable photographic hero, category thumbnail strip (room/lobby/reception/exterior only when available), image counter, close/back, favourite and shareable preview (copy a clearly labelled mock summary, no external share package needed). Original forest/gold editorial styling.
- A segmented, scroll-linked section navigator (Overview, Booking, Rooms, Reviews, Nearby, Amenities, Price, Policies); tap scrolls to section, scrolling updates selected item, no hidden or duplicated data. Small screens have horizontal scrolling and accessible labels.
- Overview: demo rating/count and review link, location and address/locality, property description with expand/collapse, highlights, sample comfort/service criteria, parking/early check-in/other perks only where fixtures explicitly include them. Use no OYO claims or proprietary labels.
- Gallery route: all photos, available categories with derived counts, room-category grouping; photo detail zoom via InteractiveViewer and accessible close/back; empty category state, no placeholder count inflated to match references. Shared room tour entry opens existing planned viewer with selected room asset; photo-angle preview clearly distinguished from true local panorama.
- Booking details: dates and room/guest counts edit via same sheets, preserve one selection across list/detail/rooms/checkout; note capacity and availability from fixture.
- Room cards: distinct room category, image, sample area in m², bed and max capacity, amenities, old/current price and discount only if valid fixture, rate basis and sample fee, selected state, choose room, gallery/360 links. Unavailable room gives clear reason, cannot proceed.
- Ratings/reviews: aggregate sample rating and total counts calculated from fixtures, score bars for location, cleanliness, staff, breakfast, facilities, check-in (when provided); review cards with sample author, date, stars, expand/collapse and verified-stay marker only for eligible mock completed booking, explicitly labelled sample. All-reviews route includes rating filter, sort newest/highest/lowest, empty state. Optional write-review sheet restricted to completed sample stay; validation and local submit only, no actual review publication.
- Nearby: tabs for transport, restaurants and attractions, labelled fictional nearby places with fixture distances in km and icons, derived list; open mock map, no live distance or directions.
- Amenities: preview and View all sheet, grouped categories (room, connectivity, services, accessibility, parking etc. as fixture allows); icon + text, actual count, no fabricated claims.
- Pricing: expandable room rate × nights × rooms, disclosed sample discount, sample taxes/fees, grand total in PKR with no undisclosed costs; list/header/bottom action/checkout use same PriceQuote and basis. Show original crossed-out value only when a valid comparison exists. No live taxes or payment rates.
- Rules & policies: fixture-specific check-in/check-out times, cancellation terms, guest/ID requirements, child/extra guest and property rules as sample terms; no claim of genuine law or hotel policy. Expand description. Sticky bottom price/primary CTA across detail and gallery, respects SafeArea, no overlap with content; label "Review booking" or "Pay at property (demo)" based on context. No actual payment.
- Checkout: editable date/capacity, +92 sample mobile validation, contact name, optional sample promo, consistent quote, pay-at-property demo option, confirmation/review confirmation; no real payment collection. Never ask for payment card or actual ID. Trips detail sheet shows receipt/reference, terms, cancel, help, and completed-stay mock review.

#### Traveller account and additional experiences
- Original account hub in profile (rather than copying a competitor drawer): Guest/sign in or sample profile, grouped trips/saved, rewards and trip planning, support/preferences, partner opportunities. Every visible item opens a working route or sheet with accessible back navigation. Traveller tabs: Explore, Search, Trips, Saved, Account; Comfort/Budget accessible from Home and profile, not another duplicate bottom nav.
- StayLo Plus membership: sample tiers/perks and eligibility, clear demo pricing/discount terms; guest auth gate; mock join/leave and state feedback; no subscription purchase, billing or promise.
- StayLo Getaways: holiday package list (sample hotel/night/activities/inclusions, PKR estimate), package detail/itinerary sheet, choose dates/party, demo enquiry confirmation; no bundled booking or actual reservation.
- Invite & Earn: sample referral code, copy locally, referral status/history and illustrative rewards terms; no real invite dispatch or earned currency.
- Demo Wallet: sample balance, credits/activity, simulated link/unlink institution (fictional provider) and check balance, zero real account details, no transfer/deposit/withdraw/payment or real balances. Mock success/error/empty states.
- Events: select occasion (conference, wedding, group), sample location/date/party size/budget, validate and submit mock enquiry with acknowledgement; no actual venue booking.
- Help centre: FAQ/search, expandable topics and contact/support enquiry sheet with sample categories and local acknowledgement; no calls/chats/messages sent or guaranteed response time.
- Language: English and Urdu UI labels using local translation map, RTL direction for Urdu, fallback for missing strings, no real external translation; apply across traveller UI and test layout. Preserve existing signup/partner routes until separately translated; display scope of language preview.
- Privacy: local readable sample privacy notice describing this frontend demo (in-memory, no actual account or payment), no assertion of production legal compliance. Open without login.
- Travel agent interest and StayLo for Business: two distinct informational interest forms with fictional sample details, validation, mock acknowledgement and back to account. No agent dashboard, corporate contracts, partner approval, business payment or real outreach.
- Existing saved hotels, trips, traveller profile and hotel partner workflows remain; new menus must link to existing canonical routes, not duplicates.

### Hotel partner experience
- New partner registration: account verified -> property details (hotel name, type, room count, description) -> location (province/region, city, address, business phone) -> two sample documents (registration + ownership/authority) -> editable review and confirmation -> pending -> simulated approval.
- Returning partner: restore in-memory draft step or pending status; approved partner may enter dashboard. Do not bypass verification in new-partner path.
- Dashboard: sample revenue, booking counts, available room types and tours, actions to manage property.
- Property details: view/edit sample hotel profile.
- Room management: list rooms, availability toggles, edit/add room UI, photo and panoramic preview. Add room includes title, rate in PKR, capacity and optional panorama; do not publish a real listing.
- Requests/reservations: display sample guest, room, dates, status and amount; accept/decline with feedback.
- Partner profile: sample property/account, navigation/logout. If offering role switch, clearly separate from signup and returning-user routing; do not give unapproved users approved access.

## 5. Functional requirements and priority
| ID | Requirement | Priority | Acceptance |
|---|---|---|---|
| FR-01 | Brand splash and onboarding | P0 | Motion plays, replay/skip/continue work, reduced-motion fallback |
| FR-02 | Authentication forms and roles | P0 | Signup follows role; login routes by stored demo role |
| FR-03 | OTP and recovery | P0 | Six-digit demo code checked, wrong code rejected, resend and reset work |
| FR-04 | Property verification | P0 | Required fields + both sample documents + review confirmed before pending; approval labelled mock |
| FR-05 | Traveller discovery | P0 | Search, date/guest and 360° filters operate on fixtures |
| FR-06 | Hotel and room detail | P0 | Room info consistent with selected item |
| FR-07 | 360° experience | P0 | Interacting, zoom, reset, pause, fallback and exit work; differentiate mock vs panorama |
| FR-08 | Simulated booking | P0 | Valid dates, correct totals and confirm -> trip list |
| FR-09 | Saved/trips/profile | P0 | Save, cancel, logout and empty states work |
| FR-10 | Partner dashboard and property | P0 | Approved sample partner sees consistent stats; edit property reflected |
| FR-11 | Partner rooms and booking requests | P0 | Sample availability/add room and accept/decline update UI |
| FR-12 | Accessibility/responsiveness | P0 | Readable contrast, focus/semantics, text scaling, 360/390/430 logical widths and keyboard |
| FR-13 | Guest browse / auth continuation | P0 | Preserve context; role only before signup; protected actions require traveller session |
| FR-14 | Enhanced search / collections | P0 | Same result IDs/quote across list, map and Comfort/Budget modes; filters reset |
| FR-15 | Offline map | P0 | Mock markers, preview cards, list toggle; no GPS or live maps |
| FR-16 | Hotel gallery / sections | P0 | Correct categories/counts, image zoom, section sync, room and gallery navigation |
| FR-17 | Reviews / nearby / amenities / policies | P0 | Derived demo ratings, fixture-only distances/amenities/terms; no fake verified claims |
| FR-18 | Quote & booking detail | P0 | One computed quote for rates, nights, rooms, discounts, sample fees, grand total; guest/capacity/contact checks |
| FR-19 | Membership / holidays / referral / wallet | P1 | Mock states, terms, auth gating and no real financial/booking operations |
| FR-20 | Events / help / language / privacy | P1 | Validated mock enquiries, FAQ, local Urdu RTL preview, demo privacy notice |
| FR-21 | Agent / business interest | P1 | Two separate mock interest routes, no partner privileges or actual outreach |
| FR-22 | Optional polish beyond revised baseline | P2 | Notifications UI only after separate approval; no delivery |

## 6. Non-functional and UX requirements
- Flutter Material 3, mobile-first Android and a Chrome preview; iOS-compatible layouts, no iOS build promised.
- Use existing Flutter SDK functionality first, especially on a 4 GB RAM development laptop.
- Original asset images copied from approved prototype; no unrelated OYO UI or logo.
- Visual consistency governed by design.md; rules enforced per Rules.md.
- Responsive with SafeArea, keyboard-aware forms, visible focus, touch targets >=48 logical px where practical, adequate contrast, accessibility labels; honour reduced motion.
- No real customer, booking, money or verification data; sample PKR values, deterministic fixtures. In-memory state resets on restart unless a separately approved local-only preference mechanism is added.
- Avoid promises of actual availability or official verification. Show demo label in mock operations.
- No unresolved navigation, silent buttons or placeholder dashboard in the finished UI.

## 7. Definition of frontend MVP
All 48 revised baseline route-level screens (see task.md) implemented and locally verified; the two role journeys, recovery, verification, tour and booking run end-to-end using mock data; new discovery/map/gallery/reviews/account extras (P1 included as planned frontend scope) complete; no overflow on target viewports; error/empty states, reduced motion and screen-reader labels checked; analysis and tests run successfully. A generated source file or web mock alone does not count as verified Flutter completion.
