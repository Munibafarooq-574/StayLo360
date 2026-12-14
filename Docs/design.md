# StayLo 360° — Design System
**Visual reference:** approved golden-motion, cinematic-onboarding, partner-registration prototype. **Native baseline:** Flutter pre-dashboard source generated 13 December 2026. Preserve existing prototype unchanged; native implementation is adapted, not pixel-identical. Rules below define the target for the complete mobile frontend.

## 1. Identity and art direction
Premium Pakistani mountain hospitality: warm, grounded, photographic, forest green and golden accents, cream canvas, editorial headlines and cinematic motion. Original line logo is a hotel/house inside a pin, with orbit/arrow. Bubble wordmark StayLo joins from left with 360° from right; maintain 360° at upper-right of StayLo. No 3D cartoon treatment of the icon; dimensional bubble treatment for brand letters only. Tagline: **See it. Book it. Live it.** Do not use a generic travel template or redesign OYO. Use room photos and authentic destination imagery as the primary visual content.

## 2. Colour tokens
Actual constants in lib/core/theme.dart are the baseline:
| Role / existing name | Hex | Use |
|---|---|---|
| Primary / forest | #123C33 | navigation, dark headers, text on light surface, dark primary action |
| Accent / gold | #D6A44C | splash CTA, selected progress, accents |
| Canvas / mist | #F7F8F4 | light screens and text on forest |
| Primary text / ink | #1C2926 | body copy, hotel/room information |
| Secondary text / muted | #687D71 | supporting labels, never essential low-contrast copy |
| Secondary surface / sage | #E4EEE3 | info card, subtle selected state |
| Highlight / warm | #F1C879 | italic editorial text, highlights on dark |
| White surface | #FFFFFF | fields and cards |
| Field border | #D7E0D6 | current input border |
| Field hint (current) | #88988E | decorative hint only; improve contrast as needed |

Proposed semantic tokens (not yet in code): error #B42318, error surface #FDECEA; success #226B4A, success surface #E4EEE3; warning #805A12, warning surface #FFF2D8; divider #D7E0D6; focus #123C33 on light and #F1C879 on dark. Dark forest text on gold, ivory text on forest; avoid white on gold with small text. Status combines text + icon, not colour alone. Target WCAG AA contrast (4.5:1 normal, 3:1 large text) and verify on-device, especially muted/hint text. If user changes brand palette, change centrally only after approval. Earlier forest #12302A / soft sage #DDE6DA / hot pink #FF2E8A concept was superseded by latest approved gold reference; do not mix them.

## 3. Typography
Existing Flutter has ThemeData fontFamily Roboto, editorial title uses generic serif; exact web CSS uses Inter (fallback system) and Georgia serif. No bundled font assets at baseline; native fallback may render differently. Keep native system fonts unless user approves licensed bundled font assets. If later bundling, define font names once in pubspec and ThemeData. Wordmark is image asset, not a text substitute.

Target scale (logical px, respecting system text scaling):
| Token | Size / line height | Weight / family | Usage |
|---|---|---|---|
| display | 36 / 40 | serif 400, second line italic | splash/onboarding hero; adapt to 35–40 where original |
| headline | 30 / 35 | serif 400 | auth/setup hero |
| titleLarge | 24 / 30 | sans 700 | dashboard page title |
| titleMedium | 18 / 24 | sans 700 | cards/section title |
| body | 14 / 21 | sans 400 | descriptions |
| bodySmall | 12 / 17 | sans 400 | supporting details |
| label | 12 / 16 | sans 600–700 | fields, labels |
| button | 14 / 20 | sans 700 | primary actions |
| caption | 11 / 15 | sans 500 | demo, metadata |
| eyebrow | 10 / 14 | sans 700, 1.5 letter spacing | sparse section context |

Maintain readable contrast. Avoid using editorial serif for entire form or dashboard. Do not force fixed heights that clip multi-line headings at larger text scale. Plan ThemeData.textTheme tokens; current screens still have inline sizes to consolidate later.

## 4. Layout, shape and elevation
- Base spacing scale 4, 8, 12, 16, 20, 24, 32, 40; common horizontal padding 20–24; card interior 12–16; section gap 24. Use semantic tokens (future core/tokens.dart), not new arbitrary numbers.
- Screen structure: SafeArea -> app bar or scenic header -> flexible/scrollable body -> optional anchored CTA/nav, clear gaps. Keyboard must not obscure CTA or inputs. Bottom nav across each role.
- Radius: input 12, small card 12, hotel/room card 16, hero/media 16–24, auth sheet top 26, buttons stadium; onboarding signature image top-left 76 to match current framing.
- Shadow: subtle elevation 1–3 or 0/8/24 dark forest at 8% for raised feature card. Avoid heavy mismatched glass, neon gradients, or oversized decorative badges.
- Media: 16:9 hotel cards, 4:3 editorial room cards, full-width scenic hero where meaningful, room-tour viewport flexible. Images cover with safe crop; keep text on scrim or opaque surface. Use error placeholder + accessibility label.
- Adapt to 360/390/430 logical width, landscape, 200% text if feasible. No fixed phone mockup inside native app, no horizontal overflow.

## 5. Buttons, forms and states
| Component | Target appearance and interaction |
|---|---|
| Primary (GoldButton) | 49–52 dp min height, full width form CTA, stadium, forest with ivory on light; gold with forest on dark; visible pressed/focus/loading/disabled states |
| Secondary | outlined forest on mist, same touch target; no second competing primary |
| Text action | no box unless necessary, 48 dp tap area, contrast, clear verb |
| Icon/Back | 48 dp target, round, accessible tooltip; RoundBack for dark header, light variant planned |
| Destructive action | outlined/error semantic, confirmation before cancellation |
| Inputs (LabeledField) | label above, 12 radius, white, 14 padding, error below; email/phone numeric correct keyboard; password hide/show, match confirmation |
| Google mock | outlined white, Google G indicator, "Continue with Google" + mock disclosure, not real sign-in |
| OTP | six cells, focus advance/backspace, code validation, clear demo code and resend |
| Dropdown | standard field radius/label, selected value, clear required error |
| Loading | progress/spinner, disable duplicate submission, accessible status |
| Empty | helpful concise label and relevant next action |
| Error | inline actionable message, retry for simulated failure |
| Success | check icon + clear next action, not implied real booking/verification |
| Modal/sheet | rounded top, clear title, cancel/confirm, keyboard safe |

## 6. Reusable widgets: inventory and usage
**Already in source (uncompiled locally):**
| Widget / helper | Real location | Responsibility / reuse |
|---|---|---|
| Rise | widgets/motion.dart | fade + upward entry for screen sections |
| ZoomPhoto | widgets/motion.dart | slow photo scale with clipping |
| Brand | widgets/motion.dart | joined StayLo wordmark; preserve original asset |
| EditorialTitle | widgets/motion.dart | two-line light serif, gold italic second line |
| GoldButton | widgets/motion.dart | dark/gold full-width CTA |
| RoundBack | widgets/motion.dart | round back control for dark headers |
| AuthShell | widgets/auth_widgets.dart | scenic header and scroll form sheet |
| LabeledField | widgets/auth_widgets.dart | label, TextFormField, password visibility, validation |
| PasswordChecklist | widgets/auth_widgets.dart | one red, actionable message for the first missing new-password rule; hidden when valid; allow text to wrap for accessibility |
| DemoNote | widgets/auth_widgets.dart | concise frontend-only note |
| GoogleButton | widgets/auth_widgets.dart | mock provider CTA |
| OrDivider | widgets/auth_widgets.dart | separator for alternative auth |
| SuccessShell | widgets/auth_widgets.dart | animated check, headline, supporting copy and CTA |
| requiredText, emailCheck, passwordCheck | widgets/auth_widgets.dart | common form validators (functions, not widgets) |
| PartnerShell | widgets/partner_widgets.dart | step header, progress, form area, bottom CTA |
| PropertyDropdown | widgets/partner_widgets.dart | shared property field selector |
| InfoPanel | widgets/partner_widgets.dart | contextual notice with icon/title/body |
| OnboardBase | screens/onboarding/onboard_base.dart | shared onboarding layout and navigation |
| PhotoCard | screens/onboarding/onboard_base.dart | onboarding-specific scenic card |

**Planned for dashboard phase (do not call them existing):**
| Widget / planned file in lib/widgets/ | Props/contract and where reused |
|---|---|
| AppShell — app_shell.dart | child, nav, header, optional footer; both dashboard roles |
| AppTopBar — app_top_bar.dart | title, leading, actions, onBack; detail/form screens |
| AppBottomNav — app_bottom_nav.dart | role, currentIndex, onSelect, tab items; traveller and partner distinct tabs |
| AppButton — app_button.dart | extend/wrap GoldButton, variant, isLoading, enabled, icon, onPressed; one consistent style |
| AppInput — app_input.dart | migrate/reuse LabeledField with value, label, validator, keyboard; avoid duplicate implementation |
| HotelCard — hotel_card.dart | hotel, saved, onOpen, onToggleSaved; home/search/saved |
| RoomCard — room_card.dart | room, price, availability, onView, onAction; room selection/management |
| StatusChip — status_chip.dart | semantic status + label + icon; booking, approval, room status |
| PriceText — price_text.dart | amount, currency PKR, perNight optional; rates/checkout |
| AppStateView — app_state_view.dart | empty/loading/error + message/action; lists and forms |
| ConfirmationSheet — confirmation_sheet.dart | title, detail, confirm/cancel callbacks; cancel booking/decline request |
| TourViewer — tour_viewer.dart | asset kind, view, zoom, reset, pause, callbacks; traveller and partner |

New reusable components should take data / callbacks and own visual behavior only. One canonical component per purpose; adapt existing before introducing a new one. Extract repeated pieces after actual duplication, not blank components.

## 7. Motion system
Existing:
- Splash timeline ~4 seconds drawn logo stages, orbit and ripples; bubble pieces translate from opposite sides with easing; replay available.
- Screen transition AnimatedSwitcher 330 ms fade + slight horizontal slide.
- Rise 420 ms default + delay parameter, upward 15 dp.
- ZoomPhoto 9 seconds one-way, repeat reverse, scale 1.00 to 1.18.
- Animated success mark via elastic scale. Account Verified uses the approved 900ms page entrance, finite gold circle/animated tick and fading ripple, staggered heading and supporting text; CTA is visible and enabled throughout. Reduced motion uses the original static check. Other success and pending screens retain existing motion.
Target:
- Micro feedback 120–180 ms, navigation 250–330 ms, content 330–420 ms, cinematic image motion 8–10 seconds. Ease out for entry, ease in-out for continuous image motion. Avoid repeated heavy motion on list cards; animate only first entry, use bounded clip and dispose controllers.
- Respect MediaQuery.disableAnimations; show completed logo immediately in reduced motion, stop ripples/auto-zoom, no forced delays; user can continue even before splash finishes. Tour auto-spin optional and pauseable.
- User-approved slower cinematic onboarding exception: entry into each slide 900ms (normal routes remain 330ms), editorial reveal 1400ms, Discover marker 1600ms, room circle and booking pass 1800ms, CTA 1200ms (partially visible immediately), photos 12s, continuous orbit 16s. Stagger starts to keep effects visible after route fade; use gentle ease-in-out. Do not delay navigation; reduced-motion skips the reveals.
- Onboarding 3 screens differ visually (discover scenic, circular 360° interaction, booking preview), not identical carousels. Keep photo zoom consistent.
- Auth and partner registration use calm entry reveal, progress and success feedback. Dashboard uses simple content reveal only.

## 8. Screen families
| Family | Design rules |
|---|---|
| Splash | forest-scrim Swat background, white StayLo gold 360°, drawn gold logo, ripple, CTA near safe bottom |
| Onboarding | progress 3 segments, back/skip/brand, forest editorial top, cinematic image, light bottom, distinctive artwork |
| Login/signup/recovery | scenic header + ivory sheet, readable field labels, stable CTA and Google mock, no role selector on login |
| Role selection | full forest canvas, round back/centered brand, two stacked rounded image cards with gradient, gold role icon, white copy/circular arrow and gold login link; original Swat-inspired traveller and fictional hotel images; 12s zoom-out first and staggered entry; reduced motion static; scrollable at compact sizes |
| OTP/success | clear email, six cells, resend feedback, animated success; avoid clutter |
| Partner setup | 4-step progress; property, location, docs, review; next/back and validation; location requires region/city/address, fixed +92 mobile and Google Maps share-link syntax (no destination verification/API); sample status screen |
| Traveller dashboard | ivory scroll, forest app bar, search, scenic hero, destination chips, hotel cards, bottom nav |
| Hotel/room panels | strong photographic hierarchy, amenities, price in PKR, visible 360° action, anchored booking CTA |
| 360° viewer | immersive dark/forest canvas, drag/zoom/compass or angle shortcuts, reset/pause/exit; sample disclosure |
| Booking/trips/saved | clean cards, price breakdown, status chip, empty/cancel confirmation |
| Partner dashboard | forest summary, clear sample stats, ivory action cards, bottom nav; room lists and request rows reuse components |
| Profiles | simple account/property summary, settings/navigation rows, prominent logout |

## 9. Assets (exact existing names)
All paths under assets/images/; pubspec declares assets/images/.
- swat-lodge.jpg — scenic Swat background, property mock.
- room-360.jpg — sample room-tour image, evaluate projection before genuine rendering.
- room-bed.jpg / room-window.jpg / room-desk.jpg — illustrative room views, onboarding and room cards.
- staylo-name.webp / staylo-degree.webp — split bubble splash wordmark.
- staylo-joined.webp — static combined brand on headers.
Store new images under assets/images/, descriptive lowercase kebab names, rights verified, compress/resize appropriately. Do not replace current original assets silently. Optional licensed fonts in assets/fonts/ only after approval.

## 10. Design QA
Compare latest live prototype with native screenshot side-by-side. Check all screen families in light/dark header context. Verify CTA visible, labels/readable contrast, no clipping, 360 controls, role flow, keyboard, large text, reduced motion, touch targets, focus, semantic image labels, loading/empty/error/success states. Every change follows Rules.md; any deviation recorded in memory.md.

## 11. Expanded traveller design — screenshot-inspired functional revision
Use reference screenshots for requirements only. The original StayLo identity, forest/gold/ivory tokens, bespoke editorial typography, scenic Pakistani imagery, bubble logo and motion remain authoritative. Do not reproduce the competitor's red/black/white app, icons, drawer layout, imagery, slogans, hotel names or exact visual arrangements. The following is a distinct StayLo approach, not a new approved visual prototype.

### Navigation and discovery
- Five traveller tabs: Explore, Search, Trips, Saved, Account; ivory raised bar, forest active icon/label, gold small active accent. Use Material icons with accessible names, distinct from screenshot. Keep tab state and scroll position. Account uses original grouped card-based screen, not a copied side drawer.
- Home: forest scenic editorial hero with compact ivory search summary (destination, dates, room/guest count), destination rail using rounded portrait tiles, nearby demo locality tile, Comfort and Budget feature cards, recommended hotel cards. Avoid unsupported service guarantee badges. Guest state shows "Browse as guest" / "Sign in" rather than impersonating an account.
- Search header: location title and detail line, date/guest selector, filter chips in horizontally scrollable row, result count and clear price basis. Original card design: 16 radius photo carousel, counter/dots, heart, title/locality, rating with sample label, amenity row, PKR total with unit and sample fee. Selected chips sage + forest border/check; reset text button. Filter sheet has grouped inputs, sticky Apply and clear Reset. Price slider/min-max labels, sort radio choices, date calendar and guest steppers with accessible limits.
- Map: custom illustrative sage/ivory map canvas with soft drawn lanes/grid (not factual roads); prominent label "Sample map · not for navigation". Gold/forest PKR price markers, selected marker high contrast, plus/minus or gesture zoom; bottom selected hotel compact card with favourite and detail action. Map/List segmented control in forest/ivory; keep filter bar, count, query and quote. No real location icon implies GPS access.

### Hotel detail
- Cinematic gallery hero with 16:9 media, top back/save/share mock actions, readable scrim; thumbnail categories in rounded pill rail and actual image count. Full gallery route uses ivory background, category chips and image group cards; InteractiveViewer zoom, accessible photo controls and image fallback. No competitor photos, no arbitrary count.
- Forest editorial header title and rating/area below, followed by scroll-synced section navigator: Overview, Booking, Rooms, Reviews, Nearby, Amenities, Price, Policies. Use rounded pale sage selected tab with forest text/underline; active section follows scroll; horizontal scroll keeps active item visible. Preserve scroll anchor when returning from gallery/tour/reviews.
- Room cards: media + 360° pill, title, size/capacity/bed, amenities, price basis, available/unavailable state and selected forest border/check. Category selection displays one canonical quote. Contrast and semantic text for old/current price, discount not colour-only.
- Reviews: large editorial rating number + stars and sample count; compact two-column category scores collapse to one column on narrow screen, labelled horizontal bars with numbers, review card author/date/sample badges and expand. All-reviews screen includes filter/sort sheet. No "verified stay" badge unless eligible mock booking plus "Demo". Review form shows local sample submit.
- Nearby: transport/food/attractions segmented chips, row icon + name + sample km. "View sample map" outlined button; selected hotel context preserved. Amenities: icon-label rows/grouped list, derived count, sheet View all. Policies: check-in/out two-column cards, sample rules and cancellation accordion, about text with expand/collapse. All content scrollable under safe sticky booking bar.
- Quote block: aligned labelled rows for subtotal, discount (only valid), sample taxes/fees and grand total; PriceText with PKR, per-night/per-stay explicit. Expand/collapse detail. Sticky footer uses ivory/forest with one primary action and total; no red clone, no content obscured, keyboard-aware. Gallery can show same booking bar when return context supports it. Checkout sample contact input +92, date/guest summary, optional demo promo, pay-at-property mock, clear disclaimer and success screen.
- Profile hub: header (guest or fictional user), grouped ivory menu cards labelled Trips & Saved; Rewards; Plan a trip; Help & Preferences; Work with StayLo. Keep row height >=48, leading original Material icon and trailing chevron only if actionable. Guest auth-gated actions use shared prompt, no duplicate signup.
- StayLo Plus membership: forest/gold card with illustrative benefits and terms; mock state, join/leave one CTA. Getaways: scenic package cards, details/itinerary sheet and mock enquiry. Referral: shareable demo code card and copy feedback; Wallet: sample balance and ledger with explicit demo label, no real wallet link/account fields. Events: original form and review acknowledgement. Help: search/accordion/short form, no guarantee. Language: EN/Urdu tiles and locale apply, RTL preview and mirrored controls. Privacy: plain local document with headings, no legal compliance claim. Agent/business: distinct headings and mock interest forms within same shared form shell.
- All new flows have loading where meaningful, empty results, validation, cancellation/back, demo success, and reduced-motion fallback. Reuse existing 330ms route motion and Rise; no animation of price that briefly shows a wrong value. Use no location permission, no payment UI that asks for genuine data.

### Planned reusable additions — all TODO
| Component / canonical file | Props and reuse |
|---|---|
| SearchSummary, FilterChipRow, DateRangeSheet, GuestRoomStepper, SortFilterSheet — widgets/search_controls.dart | query, available options, onApply/onReset; home/list/map/detail/checkout; one validation source |
| DestinationTile — widgets/destination_tile.dart | destination ID/title/asset/onSelect; home/collections |
| HotelMediaCarousel, MediaCategoryRail, GalleryGrid — widgets/hotel_media_widgets.dart | media list/category, active index, open gallery/zoom; hotel card/detail/gallery, room card |
| DetailSectionNav, RatingSummary, ReviewCard, AmenityGroup, NearbyRow, PolicyPanel — widgets/hotel_detail_widgets.dart | section anchors, typed fixture lists, derived count/score, callbacks; detail/reviews/gallery/amenity sheet |
| PriceBreakdown, StickyBookingBar — widgets/price_breakdown.dart | same PriceQuote + basis, expanded, CTA state; detail/rooms/gallery/checkout/trips |
| DemoMapCanvas, PriceMarker, MapHotelPreview — widgets/map_widgets.dart | visible sample IDs, schematic positions, selected ID, quote, map mode; search and nearby |
| AccountMenuRow, AccountGroup, MembershipCard, HolidayCard, RewardLedgerRow — widgets/traveller_account_widgets.dart | labels, icon, typed mock data and onTap; profile, loyalty, packages, wallet/referral |
| DemoEnquirySheet — widgets/demo_enquiry_sheet.dart | reusable field definitions, validation, submit/ack, no network; holiday/event/support/agent/business |
| GuestActionPrompt (in app_shell.dart / shared confirmation sheet) | intended action, sign in/create account/cancel callbacks; protected guest action |

Use existing GoldButton, LabeledField, Brand, EditorialTitle, AuthShell where suitable, StatusChip, PriceText and AppStateView; do not create duplicate controls. Actual folder status remains unchanged until corresponding task is implemented.

### Added visual and interaction acceptance
Check list/map filtered parity, selected pin and return, filter sheet keyboard, carousel category counts, section anchor sync, no clipped sticky footer at 360/390/430px or text scaling, guest auth resume, review bars/empty case, single quote reflected on every surface, account navigation, demo membership/wallet/holiday/enquiry notices, English/Urdu RTL (including search/booking/profile), motion and accessible controls. Keep screenshot-derived requirements distinct from actual approved prototype.
