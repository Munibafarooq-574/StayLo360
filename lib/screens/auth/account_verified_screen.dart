import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
class AccountVerifiedScreen extends StatelessWidget{
 final FlowController flow;
 const AccountVerifiedScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>SuccessShell(celebrate:true,first:'You’re in!',emphasis:'Welcome to StayLo.',message:flow.partner?'Your account is verified. Let’s set up your property.':'Your account is verified. Your next stay is waiting.',button:flow.partner?'Set up property':'Explore stays',onNext:flow.openDashboard);
}
