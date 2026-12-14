import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staylo360/controllers/traveller_controller.dart';
import 'package:staylo360/core/flow.dart';
import 'package:staylo360/core/theme.dart';
import 'package:staylo360/models/hotel.dart';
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
      expect(find.text('Hello, Traveller!'), findsOneWidget);
      expect(tester.takeException(), isNull);
      for (final tab in ['search', 'trips', 'saved', 'account', 'explore']) {
        await select(tester, tab);
        expect(tester.takeException(), isNull);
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
    final destination = find.descendant(
      of: find.byKey(const PageStorageKey('traveller-home-scroll')),
      matching: find.byKey(const ValueKey('choose-destination')),
    );
    await tester.ensureVisible(destination);
    await tester.tap(destination);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ListTile, 'Kalam'));
    await tester.pumpAndSettle();
    await select(tester, 'search');
    expect(find.text('1 sample stays · dates and party are preferences only'), findsOneWidget);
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
    await tester.tap(find.descendant(of: savedPanel, matching: find.byKey(const ValueKey('save-kalam-escape'))));
    await tester.pumpAndSettle();
    expect(find.text('Save a sample stay to find it here later.'), findsOneWidget);
    await select(tester, 'account');
    await tester.tap(find.text('Log out'));
    expect(flow.page, PageId.login);
    expect(flow.role, isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });
}
