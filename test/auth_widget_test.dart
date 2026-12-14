import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:staylo360/core/flow.dart';
import 'package:staylo360/core/theme.dart';
import 'package:staylo360/screens/auth/login_screen.dart';
import 'package:staylo360/screens/splash_screen.dart';
import 'package:staylo360/screens/onboarding/discover_screen.dart';
import 'package:staylo360/screens/onboarding/room_tour_intro_screen.dart';
import 'package:staylo360/screens/onboarding/booking_intro_screen.dart';
import 'package:staylo360/screens/dashboard_boundary_screen.dart';
import 'package:staylo360/screens/auth/signup_screen.dart';
import 'package:staylo360/screens/auth/role_screen.dart';
import 'package:staylo360/screens/auth/otp_screen.dart';
import 'package:staylo360/screens/auth/forgot_password_screen.dart';
import 'package:staylo360/screens/auth/reset_password_screen.dart';
import 'package:staylo360/screens/auth/account_verified_screen.dart';
import 'package:staylo360/screens/auth/password_updated_screen.dart';
import 'package:staylo360/screens/partner/property_screen.dart';
import 'package:staylo360/screens/partner/address_screen.dart';
import 'package:staylo360/screens/partner/documents_screen.dart';
import 'package:staylo360/screens/partner/review_screen.dart';
import 'package:staylo360/screens/partner/pending_screen.dart';
import 'package:staylo360/screens/partner/approved_screen.dart';

Widget _scene(Widget child, {double textScale = 1}) => MaterialApp(
  theme: stayLoTheme(),
  builder: (context, screen) => MediaQuery(
    data: MediaQuery.of(context).copyWith(
      disableAnimations: true, textScaler: TextScaler.linear(textScale)),
    child: screen!,
  ),
  home: child,
);

Finder _button(String text) => find.widgetWithText(FilledButton, text);
bool _enabled(WidgetTester tester, String text) =>
    tester.widget<FilledButton>(_button(text)).onPressed != null;

Future<void> _enter(WidgetTester tester, String key, String text) async {
  final field = find.byKey(ValueKey(key));
  await tester.ensureVisible(field);
  await tester.enterText(field, text);
  await tester.pump();
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.tap(finder);
  await tester.pump(const Duration(milliseconds: 250));
}

void _size(WidgetTester tester, Size size) {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

void main() {
  testWidgets('Review Maps link opens the validated URL and reports failure', (tester) async {
    _size(tester, const Size(390, 740));
    final flow = FlowController()..selectRole(Role.partner);
    flow.go(PageId.review);
    const link = 'https://maps.app.goo.gl/DemoPin';
    flow.setProp('mapLink', link);
    final opened = <Uri>[];
    var succeeds = true;
    await tester.pumpWidget(_scene(ReviewScreen(flow, openMapLink: (uri) async {
      opened.add(uri);
      return succeeds;
    })));
    await tester.pump();
    final button = find.byKey(const ValueKey('review-map-link'));
    expect(button, findsOneWidget);
    expect(tester.widget<Text>(find.text(link)).style?.decoration, TextDecoration.underline);
    for (var attempt = 0;
        attempt < 40 && button.hitTestable().evaluate().isEmpty;
        attempt++) {
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -220));
      await tester.pumpAndSettle();
    }
    expect(button.hitTestable(), findsOneWidget);
    await tester.tap(button.hitTestable());
    await tester.pumpAndSettle();
    expect(opened, [Uri.parse(link)]);
    expect(flow.page, PageId.review);
    succeeds = false;
    await tester.tap(button.hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('Could not open Google Maps link.'), findsOneWidget);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Review does not launch an invalid or missing Maps link', (tester) async {
    _size(tester, const Size(390, 740));
    final flow = FlowController()..selectRole(Role.partner);
    flow.go(PageId.review);
    var calls = 0;
    for (final link in ['', 'https://example.com/maps']) {
      flow.setProp('mapLink', link);
      await tester.pumpWidget(_scene(ReviewScreen(flow, openMapLink: (_) async {
        calls++;
        return true;
      })));
      await tester.pump();
      expect(find.byKey(const ValueKey('review-map-link')), findsNothing);
      if (link.isNotEmpty) {
        expect(find.text(link), findsOneWidget);
      }
    }
    expect(calls, 0);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });


  testWidgets('Review displays all entered data and routes each edit action', (tester) async {
    _size(tester, const Size(390, 740));
    final flow = FlowController()..selectRole(Role.partner);
    flow.property.addAll({
      'hotel': 'Demo Mountain Lodge', 'type': 'Lodge', 'rooms': '15',
      'description': 'Sample description with a mountain view.',
      'province': 'Khyber Pakhtunkhwa', 'city': 'Swat',
      'address': 'Demo address', 'hotelPhone': '+923001234567',
      'mapLink': 'https://maps.app.goo.gl/DemoPin',
    });
    flow.hasRegistration = true;
    flow.hasAuthority = true;
    flow.go(PageId.review);
    await tester.pumpWidget(_scene(ReviewScreen(flow)));
    await tester.pump();
    for (final value in [...flow.property.values, 'registration-demo.pdf',
      'authority-demo.pdf', 'Hotel registration / licence', 'Ownership / authority proof']) {
      expect(find.text(value), findsOneWidget);
    }
    expect(find.text('Attached'), findsNWidgets(2));
    for (final entry in {
      'review-edit-property': PageId.property,
      'review-edit-address': PageId.address,
      'review-edit-documents': PageId.documents,
    }.entries) {
      await _tap(tester, find.byKey(ValueKey(entry.key)));
      expect(flow.page, entry.value);
      flow.go(PageId.review);
    }
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Review keeps confirmation and document submission guards', (tester) async {
    _size(tester, const Size(320, 600));
    final flow = FlowController()..selectRole(Role.partner);
    flow.go(PageId.review);
    flow.hasRegistration = true;
    await tester.pumpWidget(_scene(ReviewScreen(flow), textScale: 1.5));
    await tester.pump();
    expect(find.text('Not provided'), findsNWidgets(9));
    expect(find.text('Attached'), findsOneWidget);
    expect(find.text('Not attached'), findsOneWidget);
    expect(find.text('authority-demo.pdf'), findsNothing);
    // The review sheet is taller than this viewport. Scroll using actual
    // gestures and require a hit-testable control before attempting a tap.
    Future<void> tapReviewControl(Finder target) async {
      final scrollable = find.byType(Scrollable);
      final position = tester.state<ScrollableState>(scrollable).position;
      position.jumpTo(position.minScrollExtent);
      await tester.pumpAndSettle();
      for (var attempt = 0;
          attempt < 40 && target.hitTestable().evaluate().isEmpty;
          attempt++) {
        await tester.drag(find.byType(CustomScrollView), const Offset(0, -220));
        await tester.pumpAndSettle();
      }
      expect(target.hitTestable(), findsOneWidget,
        reason: 'Review control must be visible and reachable by scrolling');
      await tester.tap(target.hitTestable());
      await tester.pumpAndSettle();
    }

    final submit = _button('Submit for verification');
    await tapReviewControl(submit);
    expect(flow.page, PageId.review);
    expect(find.text('Confirm your information first.'), findsOneWidget);
    await tapReviewControl(find.byType(CheckboxListTile));
    await tapReviewControl(submit);
    expect(flow.page, PageId.documents);
    flow.hasAuthority = true;
    flow.go(PageId.review);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pumpWidget(_scene(ReviewScreen(flow), textScale: 1.5));
    await tester.pump();
    await tapReviewControl(find.byType(CheckboxListTile));
    await tapReviewControl(submit);
    expect(flow.page, PageId.pending);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Role cards keep the correct signup routes', (tester) async {
    _size(tester, const Size(390, 740));
    final flow = FlowController()..go(PageId.role);
    await tester.pumpWidget(_scene(RoleScreen(flow)));
    await tester.pump();
    expect(find.text('Choose your role to create your account.'), findsOneWidget);
    await _tap(tester, find.text('I’m a traveller'));
    expect(flow.role, Role.traveller);
    expect(flow.page, PageId.signup);
    flow.go(PageId.role);
    await _tap(tester, find.text('I’m a hotel partner'));
    expect(flow.role, Role.partner);
    expect(flow.page, PageId.signup);
    await _tap(tester, find.text('Already have an account? Log in'));
    expect(flow.page, PageId.login);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Property location requires a Pakistan mobile and a Maps link', (tester) async {
    _size(tester, const Size(390, 900));
    final flow = FlowController()..selectRole(Role.partner);
    flow.setProp('province', 'Khyber Pakhtunkhwa');
    flow.go(PageId.address);
    await tester.pumpWidget(_scene(AddressScreen(flow)));
    await tester.pump();
    expect(_enabled(tester, 'Continue'), isFalse);
    expect(find.text('+92'), findsOneWidget);
    await _enter(tester, 'property-city', 'Swat');
    await _enter(tester, 'property-address', 'Demo street');
    await _enter(tester, 'property-phone', '1001234567');
    expect(find.text('Enter 10 digits starting with 3'), findsOneWidget);
    await _enter(tester, 'property-map-link', 'https://example.com/maps');
    expect(find.text('Enter a valid Google Maps link'), findsOneWidget);
    expect(_enabled(tester, 'Continue'), isFalse);
    await _enter(tester, 'property-phone', '3001234567');
    expect(_enabled(tester, 'Continue'), isFalse);
    await _enter(tester, 'property-map-link', 'https://maps.app.goo.gl/DemoPin');
    expect(_enabled(tester, 'Continue'), isTrue);
    await _tap(tester, _button('Continue'));
    expect(flow.page, PageId.documents);
    expect(flow.prop('hotelPhone'), '+923001234567');
    expect(flow.prop('mapLink'), 'https://maps.app.goo.gl/DemoPin');
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Login waits for valid fields and eye toggles visibility', (tester) async {
    _size(tester, const Size(360, 640));
    final flow = FlowController();
    await tester.pumpWidget(_scene(LoginScreen(flow)));
    await tester.pump();
    expect(find.text('Enter a valid email'), findsNothing);
    expect(_enabled(tester, 'Log in'), isFalse);
    await _enter(tester, 'login-email', 'wrong@');
    expect(find.text('Enter a valid email'), findsOneWidget);
    await _enter(tester, 'login-email', 'guest@example.com');
    expect(_enabled(tester, 'Log in'), isFalse);
    await _enter(tester, 'login-password', 'short');
    expect(_enabled(tester, 'Log in'), isFalse);
    await _enter(tester, 'login-password', 'Demo123!');
    expect(_enabled(tester, 'Log in'), isTrue);
    final editable = find.descendant(
      of: find.byKey(const ValueKey('login-password')),
      matching: find.byType(EditableText));
    expect(tester.widget<EditableText>(editable).obscureText, isTrue);
    await _tap(tester, find.byTooltip('Show password'));
    expect(tester.widget<EditableText>(editable).obscureText, isFalse);
    await _tap(tester, find.byTooltip('Hide password'));
    expect(tester.widget<EditableText>(editable).obscureText, isTrue);
    await _tap(tester, _button('Log in'));
    expect(flow.page, PageId.travellerDashboard);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Signup requires all valid fields and matching strong passwords', (tester) async {
    _size(tester, const Size(320, 600));
    final flow = FlowController()..selectRole(Role.traveller);
    await tester.pumpWidget(_scene(SignupScreen(flow)));
    await tester.pump();
    expect(_enabled(tester, 'Create account'), isFalse);
    expect(find.text('+92'), findsOneWidget);
    expect(tester.widget<Text>(find.text('Use at least 8 characters.')).style?.color,
      validationError);
    expect(find.text('Add one special character.'), findsNothing);
    await _enter(tester, 'signup-name', 'Demo Traveller');
    await _enter(tester, 'signup-email', 'demo@example.com');
    await _enter(tester, 'signup-phone', '1001234567');
    await _enter(tester, 'signup-password', 'weak');
    await _enter(tester, 'signup-confirm', 'weak');
    expect(_enabled(tester, 'Create account'), isFalse);
    await _enter(tester, 'signup-phone', '3001234567');
    await _enter(tester, 'signup-password', 'demo123!');
    expect(find.text('Add one uppercase letter.'), findsOneWidget);
    expect(find.text('Use at least 8 characters.'), findsNothing);
    await _enter(tester, 'signup-password', 'Demo1234');
    expect(find.text('Add one special character.'), findsOneWidget);
    await _enter(tester, 'signup-password', 'Demo123!');
    expect(find.text('Passwords do not match'), findsOneWidget);
    expect(find.text('Add one special character.'), findsNothing);
    expect(find.text('Password requirements'), findsNothing);
    expect(_enabled(tester, 'Create account'), isFalse);
    await _enter(tester, 'signup-confirm', 'Demo123!');
    expect(_enabled(tester, 'Create account'), isTrue);
    await _tap(tester, _button('Create account'));
    expect(flow.page, PageId.otp);
    expect(flow.email, 'demo@example.com');
    expect(flow.field('phone'), '+923001234567');
    expect(flow.fields.values, isNot(contains('Demo123!')));
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Email OTP remains demo-only and rejects wrong codes', (tester) async {
    _size(tester, const Size(360, 640));
    final flow = FlowController()..selectRole(Role.traveller);
    flow.startOtp('demo@example.com', reset: false);
    await tester.pumpWidget(_scene(OtpScreen(flow)));
    await tester.pump();
    expect(_enabled(tester, 'Verify email'), isFalse);
    for (var index = 0; index < 6; index++) {
      await _enter(tester, 'otp-$index', '0');
    }
    expect(_enabled(tester, 'Verify email'), isTrue);
    await _tap(tester, _button('Verify email'));
    expect(find.text('Incorrect code. Try again.'), findsOneWidget);
    expect(flow.page, PageId.otp);
    for (var index = 0; index < 6; index++) {
      await _enter(tester, 'otp-$index', flow.otp[index]);
    }
    await _tap(tester, _button('Verify email'));
    expect(flow.page, PageId.accountVerified);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Password recovery checks email and new password rules', (tester) async {
    _size(tester, const Size(360, 640));
    final flow = FlowController();
    await tester.pumpWidget(_scene(ForgotPasswordScreen(flow)));
    await tester.pump();
    expect(_enabled(tester, 'Send verification code'), isFalse);
    await _enter(tester, 'recovery-email', 'demo@example.com');
    await _tap(tester, _button('Send verification code'));
    expect(flow.page, PageId.otp);
    expect(flow.recovery, isTrue);
    expect(flow.verifyOtp(flow.otp), isTrue);
    await tester.pumpWidget(_scene(ResetPasswordScreen(flow)));
    await tester.pump();
    expect(_enabled(tester, 'Reset password'), isFalse);
    expect(find.text('Use at least 8 characters.'), findsOneWidget);
    await _enter(tester, 'reset-password', 'Demo1234');
    expect(find.text('Add one special character.'), findsOneWidget);
    expect(find.text('Use at least 8 characters.'), findsNothing);
    await _enter(tester, 'reset-password', 'Demo123!');
    expect(find.text('Add one special character.'), findsNothing);
    await _enter(tester, 'reset-confirm', 'Wrong123!');
    expect(_enabled(tester, 'Reset password'), isFalse);
    await _enter(tester, 'reset-confirm', 'Demo123!');
    await _tap(tester, _button('Reset password'));
    expect(flow.page, PageId.passwordUpdated);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  for (final viewport in [
    (const Size(320, 600), 1.0),
    (const Size(360, 740), 1.0),
    (const Size(390, 740), 1.0),
    (const Size(430, 900), 1.0),
    (const Size(360, 640), 1.5),
    (const Size(740, 360), 1.3),
  ]) {
    testWidgets('All drafted routes fit ${viewport.$1} / ${viewport.$2} scale', (tester) async {
      _size(tester, viewport.$1);
      final flow = FlowController()..selectRole(Role.partner);
      final screens = <Widget>[
        SplashScreen(flow), DiscoverScreen(flow), RoomTourIntroScreen(flow),
        BookingIntroScreen(flow), LoginScreen(flow), RoleScreen(flow), SignupScreen(flow),
        OtpScreen(flow), ForgotPasswordScreen(flow), ResetPasswordScreen(flow),
        AccountVerifiedScreen(flow), PasswordUpdatedScreen(flow),
        PropertyScreen(flow), AddressScreen(flow), DocumentsScreen(flow),
        ReviewScreen(flow), PendingScreen(flow), ApprovedScreen(flow),
        DashboardBoundaryScreen(flow, false), DashboardBoundaryScreen(flow, true),
      ];
      for (final screen in screens) {
        await tester.pumpWidget(const SizedBox.shrink());
        await tester.pumpWidget(_scene(screen, textScale: viewport.$2));
        await tester.pump(const Duration(milliseconds: 250));
        expect(tester.takeException(), isNull, reason: screen.runtimeType.toString());
      }
      await tester.pumpWidget(const SizedBox.shrink());
      flow.dispose();
    });
  }

  testWidgets('Signup remains scrollable with keyboard inset', (tester) async {
    _size(tester, const Size(360, 640));
    tester.view.viewInsets = const FakeViewPadding(bottom: 260);
    addTearDown(tester.view.resetViewInsets);
    final flow = FlowController()..selectRole(Role.traveller);
    await tester.pumpWidget(_scene(SignupScreen(flow)));
    await tester.pump();
    await _enter(tester, 'signup-name', 'Demo Traveller');
    await _enter(tester, 'signup-confirm', 'Demo123!');
    await tester.ensureVisible(_button('Create account'));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(_enabled(tester, 'Create account'), isFalse);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });

  testWidgets('Account verified welcome draws a finite entrance without blocking Continue', (tester) async {
    _size(tester, const Size(390, 740));
    final flow = FlowController()..selectRole(Role.traveller);
    flow.startOtp('demo@example.com', reset: false);
    expect(flow.verifyOtp(flow.otp), isTrue);
    await tester.pumpWidget(MaterialApp(
      theme: stayLoTheme(),
      builder: (context, screen) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: false),
        child: screen!,
      ),
      home: AccountVerifiedScreen(flow),
    ));
    final headingOpacity = find.descendant(
      of: find.byKey(const ValueKey('welcome-heading-reveal')),
      matching: find.byType(Opacity),
    ).first;
    final mark = find.byKey(const ValueKey('welcome-mark-paint'));
    final initialPainter = tester.widget<CustomPaint>(mark).painter!;
    expect(tester.widget<Opacity>(headingOpacity).opacity, 0);
    expect(_enabled(tester, 'Explore stays'), isTrue);
    await tester.pump(const Duration(milliseconds: 1200));
    expect(tester.widget<Opacity>(headingOpacity).opacity, greaterThan(0));
    expect(tester.widget<Opacity>(headingOpacity).opacity, lessThan(1));
    expect(tester.widget<CustomPaint>(mark).painter!.shouldRepaint(initialPainter), isTrue);
    await tester.pump(const Duration(milliseconds: 1500));
    expect(tester.widget<Opacity>(headingOpacity).opacity, 1);
    await _tap(tester, _button('Explore stays'));
    expect(flow.page, PageId.travellerDashboard);
    expect(tester.takeException(), isNull);
    await tester.pumpWidget(const SizedBox.shrink());
    flow.dispose();
  });
}
