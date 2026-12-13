import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staylo360/core/theme.dart';
import 'package:staylo360/screens/splash_screen.dart';
import 'package:staylo360/screens/onboarding/discover_screen.dart';
import 'package:staylo360/screens/onboarding/room_tour_intro_screen.dart';
import 'package:staylo360/screens/onboarding/onboard_base.dart';
import 'package:staylo360/screens/onboarding/booking_intro_screen.dart';
import 'package:staylo360/core/flow.dart';

void main(){
 test('Traveller signup proceeds to traveller dashboard boundary',(){
  final flow=FlowController();
  flow.selectRole(Role.traveller);
  flow.startOtp('test@example.com',reset:false);
  expect(flow.verifyOtp('000000'),false);
  expect(flow.verifyOtp('246810'),true);
  expect(flow.page,PageId.accountVerified);
  flow.openDashboard();
  expect(flow.page,PageId.travellerDashboard);
  flow.dispose();
 });
 test('Partner must complete verification route',(){
  final flow=FlowController();
  flow.selectRole(Role.partner);
  flow.startOtp('hotel@example.com',reset:false);
  flow.verifyOtp('246810');
  flow.openDashboard();
  expect(flow.page,PageId.property);
  flow.nextPartner(1,PageId.address);
  flow.nextPartner(2,PageId.documents);
  flow.hasRegistration=true;
  flow.hasAuthority=true;
  flow.nextPartner(3,PageId.review);
  flow.submitProperty();
  expect(flow.page,PageId.pending);
  flow.approveProperty();
  flow.openDashboard();
  expect(flow.page,PageId.partnerDashboard);
  flow.dispose();
 });
 test('Recovery verifies code before showing reset form',(){
  final flow=FlowController();
  flow.startOtp('test@example.com',reset:true);
  expect(flow.verifyOtp('246810'),true);
  expect(flow.page,PageId.resetPassword);
  flow.dispose();
 });

  // Disable repeating decorative animations for deterministic layout tests.
  Widget scene(Widget child) => MaterialApp(
    theme: stayLoTheme(),
    builder: (context, screen) => MediaQuery(
      data: MediaQuery.of(context).copyWith(disableAnimations: true),
      child: screen!,
    ),
    home: child,
  );

  for (final width in [360.0, 390.0, 430.0]) {
    testWidgets('Cinematic screens render and navigate at ${width.toInt()}dp', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = Size(width, 740);
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final flow = FlowController();

      await tester.pumpWidget(scene(SplashScreen(flow)));
      await tester.pump();
      expect(find.text('Replay animation'), findsNothing);
      expect(find.text('Explore StayLo'), findsOneWidget);
      await tester.tap(find.text('Explore StayLo'));
      expect(flow.page, PageId.discover);

      await tester.pumpWidget(scene(DiscoverScreen(flow)));
      await tester.pump();
      expect(find.text('Find your\nnext escape.'), findsOneWidget);
      expect(find.text('Kalam, Swat'), findsOneWidget);
      await tester.tap(find.text('Continue'));
      expect(flow.page, PageId.roomTour);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(scene(RoomTourIntroScreen(flow)));
      await tester.pump();
      expect(find.text('Look inside\nbefore you book.'), findsOneWidget);
      ChoiceChip chip(String label) => tester.widget<ChoiceChip>(
          find.widgetWithText(ChoiceChip, label));
      void expectAngle(String label, String file) {
        expect(find.byType(CinemaPhoto), findsOneWidget);
        expect(tester.widget<CinemaPhoto>(find.byType(CinemaPhoto)).file, file);
        for (final name in ['Window', 'Bed', 'Room']) {
          final control = chip(name);
          expect(control.selected, name == label);
          expect(control.labelStyle?.color, Colors.black);
          expect(control.color?.resolve(
              name == label ? {WidgetState.selected} : <WidgetState>{}),
              name == label ? warm : mist);
        }
      }
      expectAngle('Bed', 'room-bed.jpg');
      for (final angle in [
        ('Window', 'room-window.jpg'),
        ('Room', 'room-360.jpg'),
        ('Bed', 'room-bed.jpg'),
      ]) {
        await tester.tap(find.text(angle.$1));
        await tester.pumpAndSettle();
        expectAngle(angle.$1, angle.$2);
      }
      await tester.tap(find.text('Continue'));
      expect(flow.page, PageId.bookingIntro);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(scene(BookingIntroScreen(flow)));
      await tester.pump();
      expect(find.text('Plan your perfect stay'), findsOneWidget);
      expect(find.text('Mountain view'), findsOneWidget);
      await tester.tap(find.text('Get started'));
      expect(flow.page, PageId.login);
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      flow.dispose();
    });
  }

  testWidgets('All three onboarding reveals remain visible over a cinematic timeline', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 740);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final flow = FlowController();
    final stages = [
      (DiscoverScreen(flow), 'discover-marker-reveal'),
      (RoomTourIntroScreen(flow), 'room-circle-reveal'),
      (BookingIntroScreen(flow), 'booking-ticket-reveal'),
    ];

    for (final stage in stages) {
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pumpWidget(MaterialApp(
        theme: stayLoTheme(),
        builder: (context, screen) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: false),
          child: screen!,
        ),
        home: stage.$1,
      ));
      final reveal = find.byKey(ValueKey(stage.$2));
      final opacity = find.descendant(
        of: reveal, matching: find.byType(Opacity),
      ).first;
      expect(tester.widget<Opacity>(opacity).opacity, 0);
      await tester.pump(const Duration(milliseconds: 1200));
      final midway = tester.widget<Opacity>(opacity).opacity;
      expect(midway, greaterThan(0));
      expect(midway, lessThan(1));
      await tester.pump(const Duration(seconds: 2));
      expect(tester.widget<Opacity>(opacity).opacity, 1);
      expect(tester.takeException(), isNull);
    }

    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });
}
