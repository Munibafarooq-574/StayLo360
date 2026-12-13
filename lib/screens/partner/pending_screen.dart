import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
class PendingScreen extends StatelessWidget{
 final FlowController flow;
 const PendingScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>SuccessShell(first:'Application',emphasis:'under review.',message:'Your sample property information has been submitted in this demo. The next step simulates the review team’s approval.',button:'Simulate approval',icon:Icons.hourglass_top,onNext:flow.approveProperty);
}
