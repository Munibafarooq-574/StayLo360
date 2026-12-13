import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
class ApprovedScreen extends StatelessWidget{
 final FlowController flow;
 const ApprovedScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>SuccessShell(first:'You’re ready',emphasis:'to host!',message:'Your property is approved in this demonstration. Welcome to the StayLo partner journey.',button:'Continue to partner dashboard',onNext:flow.openDashboard);
}
