import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staylo360/controllers/traveller_controller.dart';
import 'package:staylo360/core/flow.dart';
import 'package:staylo360/core/theme.dart';
import 'package:staylo360/models/hotel.dart';
import 'package:staylo360/models/booking.dart';
import 'package:staylo360/models/search_query.dart';
import 'package:staylo360/screens/traveller/traveller_dashboard_screen.dart';

void main() {
  test('Traveller fixtures, filtering and saved IDs remain consistent', () {
    final controller = TravellerController();
    addTearDown(controller.dispose);
    final ids = controller.hotels.map((hotel) => hotel.id).toSet();
    expect(ids.length, controller.hotels.length);
    expect(controller.hotels.every((hotel) => hotel.nightlyRate > 0), isTrue);
    controller.selectDestination(Destination.kalam);
    expect(controller.visibleHotels.single.id, 'kalam-escape');
    controller.selectCategory(DiscoveryCategory.budget);
    expect(controller.visibleHotels, isEmpty);
    controller.resetFilters();
    controller.selectCategory(DiscoveryCategory.budget);
    expect(controller.visibleHotels.every((hotel) => hotel.nightlyRate <= 4000), isTrue);
    controller.toggleSaved('kalam-escape');
    expect(controller.savedHotels.single.id, 'kalam-escape');
    controller.toggleSaved('unknown');
    expect(controller.savedHotels.length, 1);
    controller.toggleSaved('kalam-escape');
    expect(controller.savedHotels, isEmpty);
  });

  test('Traveller query rejects past dates, invalid nights and invalid party', () {
    final controller = TravellerController();
    addTearDown(controller.dispose);
    final today = DateTime(2026, 12, 14);
    final next = DateTime(2026, 12, 15);
    expect(controller.setDates(today, today, today: today), isFalse);
    expect(controller.setDates(DateTime(2026, 12, 13), next, today: today), isFalse);
    expect(controller.setDates(today, next, today: today), isTrue);
    expect(controller.query.checkOut, next);
    expect(controller.setParty(1, 2), isFalse);
    expect(controller.setParty(13, 1), isFalse);
    expect(controller.setParty(4, 2), isTrue);
    expect(controller.query.guests, 4);
    expect(controller.query.rooms, 2);
  });

  Widget app(FlowController flow, {double scale = 1}) => MaterialApp(
    theme: stayLoTheme(),
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        disableAnimations: true, textScaler: TextScaler.linear(scale)),
      child: child!,
    ),
    home: TravellerDashboardScreen(flow),
  );

  Future<void> select(WidgetTester tester, String tab) async {
    await tester.tap(find.byKey(ValueKey('traveller-tab-$tab')));
    await tester.pumpAndSettle();
  }

  for (final size in [
    (const Size(360, 640), 1.0),
    (const Size(390, 740), 1.0),
    (const Size(430, 800), 1.0),
    (const Size(320, 600), 1.5),
  ]) {
    testWidgets('Traveller dashboard tabs fit ${size.$1} at ${size.$2}', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size.$1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final flow = FlowController()..login('sample@example.com');
      await tester.pumpWidget(app(flow, scale: size.$2));
      await tester.pumpAndSettle();
      expect(find.text('Apne aglay safar ke liye stay dhoondein.'), findsOneWidget);
      expect(tester.takeException(), isNull);
      for (final tab in ['search', 'trips', 'saved', 'account', 'explore']) {
        await select(tester, tab);
        expect(tester.takeException(), isNull);
        if (size.$2 == 1.5 && (tab == 'search' || tab == 'explore')) {
          final sort = find.byKey(const ValueKey('explore-sort'));
          await tester.ensureVisible(sort);
          await tester.pumpAndSettle();
          expect(tester.widget<DropdownButton<HotelSort>>(sort).isExpanded, isTrue);
          expect(tester.getRect(sort).right, lessThanOrEqualTo(size.$1.width));
          await tester.tap(sort);
          await tester.pumpAndSettle();
          final option = find.text(tab == 'search' ? 'Price: low first' : 'Recommended').hitTestable();
          expect(option, findsOneWidget);
          await tester.tap(option);
          await tester.pumpAndSettle();
          expect(tester.widget<DropdownButton<HotelSort>>(sort).value,
            tab == 'search' ? HotelSort.priceLow : HotelSort.recommended);
          expect(tester.takeException(), isNull);
        }
      }
      await tester.pumpWidget(const SizedBox.shrink());
      flow.dispose();
    });
  }

  testWidgets('Destination selection, saved tab and logout work', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 740);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final flow = FlowController()..login('sample@example.com');
    await tester.pumpWidget(app(flow));
    await tester.pumpAndSettle();
    final home = find.byKey(const PageStorageKey('traveller-home-scroll'));
    final destination = find.descendant(of: home,
      matching: find.byKey(const ValueKey('location-input')));
    await tester.ensureVisible(destination);
    await tester.enterText(destination, 'Kalam');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pumpAndSettle();
    expect(find.text('Stays in Kalam'), findsOneWidget);
    await select(tester, 'search');
    expect(find.text('1 stay found'), findsOneWidget);
    final heart = find.descendant(
      of: find.byKey(const PageStorageKey('traveller-search-scroll')),
      matching: find.byKey(const ValueKey('save-kalam-escape')),
    );
    await tester.ensureVisible(heart);
    await tester.pumpAndSettle();
    await tester.tap(heart);
    await tester.pumpAndSettle();
    await select(tester, 'saved');
    final savedPanel = find.byKey(const PageStorageKey('traveller-saved-scroll'));
    expect(find.descendant(of: savedPanel, matching: find.text('Mountain Escape Lodge')), findsOneWidget);
    final savedHeart = find.descendant(of: savedPanel, matching: find.byKey(const ValueKey('save-kalam-escape')));
    await tester.ensureVisible(savedHeart);
    await tester.tap(savedHeart);
    await tester.pumpAndSettle();
    expect(find.text('Save a sample stay to find it here later.'), findsOneWidget);
    await select(tester, 'account');
    await tester.tap(find.text('Log out'));
    expect(flow.page, PageId.login);
    expect(flow.role, isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  test('Typed city search, sorting and filters use room minimum prices', () {
    final controller = TravellerController();
    addTearDown(controller.dispose);
    controller.searchLocation('  hunza ');
    expect(controller.visibleHotels.single.id, 'hunza-grove');
    controller.searchLocation('Naran');
    expect(controller.visibleHotels.single.nightlyRate, 7100);
    controller.searchLocation('Unknown Town');
    expect(controller.visibleHotels, isEmpty);
    controller.searchLocation('');
    expect(controller.visibleHotels.length, 6);
    controller.applyFilters(const DiscoveryFilters(maxPrice: 4000));
    expect(controller.visibleHotels.length, 2);
    controller.sortBy(HotelSort.priceLow);
    expect(controller.visibleHotels.first.nightlyRate, 3800);
    expect(controller.visibleHotels.last.nightlyRate, 3900);
    controller.applyFilters(const DiscoveryFilters(minimumRating: 4.5, parking: true));
    expect(controller.visibleHotels.every((h) =>
      h.rating >= 4.5 && h.amenities.contains('Parking')), isTrue);
    expect(controller.visibleHotels, isNotEmpty);
  });

  test('Booking preview validates dates, capacity, inventory and quote', () {
    final controller = TravellerController();
    addTearDown(controller.dispose);
    final hotel = controller.hotels.first;
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day + 1);
    final end = DateTime(start.year, start.month, start.day + 7);
    BookingDraft draft({int guests = 4, int quantity = 2, DateTime? checkOut, String notes = ''}) =>
      BookingDraft(hotel: hotel, room: hotel.rooms.first, checkIn: start,
        checkOut: checkOut ?? end, guests: guests, quantity: quantity, notes: notes);
    final valid = draft();
    expect(valid.quote()!.total, 91000);
    expect(valid.quote()!.nights, 7);
    expect(draft(checkOut: start).validate(), isNotNull);
    expect(draft(guests: 5).validate(), isNotNull);
    expect(draft(quantity: 7).validate(), isNotNull);
    expect(draft(notes: List.filled(301, 'a').join()).validate(), isNotNull);
    final unavailable = BookingDraft(hotel: hotel, room: hotel.rooms.last,
      checkIn: start, checkOut: end, guests: 4, quantity: 4);
    expect(unavailable.validate(), isNotNull);
    expect(controller.submitDemo(valid), isTrue);
    expect(controller.submitDemo(valid), isFalse);
    expect(controller.requests.single, valid);
  });

  testWidgets('Explore card opens room selection only on tap and validates stay form', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 740);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final flow = FlowController()..login('sample@example.com');
    await tester.pumpWidget(app(flow));
    await tester.pumpAndSettle();
    expect(find.text('Choose a room'), findsNothing);
    final heart = find.byKey(const ValueKey('save-kalam-escape'));
    await tester.ensureVisible(heart);
    await tester.pumpAndSettle();
    await tester.tap(heart);
    await tester.pumpAndSettle();
    expect(find.text('Choose your room'), findsNothing);
    final card = find.byKey(const ValueKey('open-kalam-escape'));
    await tester.ensureVisible(card);
    await tester.pumpAndSettle();
    await tester.tap(card);
    await tester.pumpAndSettle();
    expect(find.text('Choose your room'), findsOneWidget);
    final room = find.byKey(const ValueKey('room-kalam-standard'));
    await tester.ensureVisible(room);
    await tester.tap(room);
    await tester.pumpAndSettle();
    expect(find.text('Plan your stay'), findsOneWidget);
    expect(find.byKey(const ValueKey('booking-notes')), findsOneWidget);
    final review = find.text('Review request');
    await tester.ensureVisible(review);
    await tester.pumpAndSettle();
    await tester.tap(review);
    await tester.pumpAndSettle();
    expect(find.text('Choose valid check-in and check-out dates.'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });
}
