import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
class PasswordUpdatedScreen extends StatelessWidget{
 final FlowController flow;
 const PasswordUpdatedScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>SuccessShell(first:'Password',emphasis:'updated.',message:'Demo password reset completed. Return to login.',button:'Back to login',onNext:()=>flow.go(PageId.login));
}
