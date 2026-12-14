import 'package:material_ui/material_ui.dart';
import 'core/flow.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';
import 'screens/onboarding/discover_screen.dart';
import 'screens/onboarding/room_tour_intro_screen.dart';
import 'screens/onboarding/booking_intro_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/role_screen.dart';
import 'screens/auth/signup_screen.dart';
import 'screens/auth/otp_screen.dart';
import 'screens/auth/account_verified_screen.dart';
import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/reset_password_screen.dart';
import 'screens/auth/password_updated_screen.dart';
import 'screens/partner/property_screen.dart';
import 'screens/partner/address_screen.dart';
import 'screens/partner/documents_screen.dart';
import 'screens/partner/review_screen.dart';
import 'screens/partner/pending_screen.dart';
import 'screens/partner/approved_screen.dart';
import 'screens/dashboard_boundary_screen.dart';
import 'screens/traveller/traveller_dashboard_screen.dart';

void main()=>runApp(const StayLoApp());
class StayLoApp extends StatelessWidget{
 const StayLoApp({super.key});
 @override Widget build(BuildContext context)=>MaterialApp(title:'StayLo 360°',debugShowCheckedModeBanner:false,theme:stayLoTheme(),home:const FlowHost());
}
class FlowHost extends StatefulWidget{
 const FlowHost({super.key});
 @override State<FlowHost> createState()=>_FlowHostState();
}
class _FlowHostState extends State<FlowHost>{
 final flow=FlowController();
 @override void dispose(){flow.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>AnimatedBuilder(animation:flow,builder:(context,_){
 final Widget screen=switch(flow.page){
 PageId.splash=>SplashScreen(flow),
 PageId.discover=>DiscoverScreen(flow),
 PageId.roomTour=>RoomTourIntroScreen(flow),
 PageId.bookingIntro=>BookingIntroScreen(flow),
 PageId.login=>LoginScreen(flow),
 PageId.role=>RoleScreen(flow),
 PageId.signup=>SignupScreen(flow),
 PageId.otp=>OtpScreen(flow),
 PageId.accountVerified=>AccountVerifiedScreen(flow),
 PageId.forgot=>ForgotPasswordScreen(flow),
 PageId.resetPassword=>ResetPasswordScreen(flow),
 PageId.passwordUpdated=>PasswordUpdatedScreen(flow),
 PageId.property=>PropertyScreen(flow),
 PageId.address=>AddressScreen(flow),
 PageId.documents=>DocumentsScreen(flow),
 PageId.review=>ReviewScreen(flow),
 PageId.pending=>PendingScreen(flow),
 PageId.approved=>ApprovedScreen(flow),
 PageId.travellerDashboard=>TravellerDashboardScreen(flow),
 PageId.partnerDashboard=>DashboardBoundaryScreen(flow,true),
 };
 final onboarding = flow.page == PageId.discover ||
     flow.page == PageId.roomTour || flow.page == PageId.bookingIntro;
 final cinematicEntry = onboarding || flow.page == PageId.accountVerified;
 final reduced = MediaQuery.disableAnimationsOf(context);
 return AnimatedSwitcher(
   duration: reduced ? Duration.zero : Duration(milliseconds: cinematicEntry ? 900 : 330),
   reverseDuration: reduced ? Duration.zero : const Duration(milliseconds: 330),
   switchInCurve: cinematicEntry ? Curves.easeOut : Curves.linear,
   transitionBuilder:(child,animation)=>FadeTransition(opacity:animation,child:SlideTransition(position:Tween(begin:const Offset(.035,0),end:Offset.zero).animate(animation),child:child)),child:KeyedSubtree(key:ValueKey(flow.page),child:screen));
 });
}
