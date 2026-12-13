import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staylo360/core/theme.dart';
import 'package:staylo360/screens/splash_screen.dart';
import 'package:staylo360/screens/onboarding/discover_screen.dart';
import 'package:staylo360/screens/onboarding/room_tour_intro_screen.dart';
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
      expect(find.text('Window'), findsOneWidget);
      expect(find.text('Room'), findsOneWidget);
      await tester.tap(find.text('Window'));
      await tester.pump();
      expect(tester.widget<ChoiceChip>(
          find.widgetWithText(ChoiceChip, 'Window')).selected, isTrue);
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
}
