import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';
class ForgotPasswordScreen extends StatelessWidget{
 final FlowController flow;
 const ForgotPasswordScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>();var email=flow.field('loginEmail');
 return AuthShell(flow:flow,back:PageId.login,tag:'ACCOUNT RECOVERY',first:'Forgot your',emphasis:'password?',subtitle:'Enter your registered email to reset your password.',body:Form(key:form,child:Column(children:[
 LabeledField(label:'Email address',hint:'you@example.com',initial:email,onChanged:(v)=>email=v,validator:emailCheck,keyboard:TextInputType.emailAddress),
 GoldButton('Send verification code',(){if(form.currentState!.validate())flow.startOtp(email,reset:true);},dark:true),const DemoNote()
 ])));
 }
}
