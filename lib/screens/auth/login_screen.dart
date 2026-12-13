import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';
class LoginScreen extends StatelessWidget{
 final FlowController flow;
 const LoginScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>(); var email=flow.field('loginEmail');
 return AuthShell(flow:flow,back:PageId.bookingIntro,tag:'WELCOME BACK',first:'Good to',emphasis:'see you.',subtitle:'Sign in to your StayLo account.',body:Form(key:form,child:Column(children:[
 LabeledField(label:'Email address',hint:'you@example.com',initial:email,onChanged:(v)=>email=v,validator:emailCheck,keyboard:TextInputType.emailAddress),
 LabeledField(label:'Password',hint:'Enter password',onChanged:(_){},password:true,validator:passwordCheck),
 Align(alignment:Alignment.centerRight,child:TextButton(onPressed:()=>flow.go(PageId.forgot),child:const Text('Forgot password?'))),
 GoldButton('Log in',(){if(form.currentState!.validate()){flow.setField('loginEmail',email);flow.login(email);}},dark:true),
 const OrDivider(),GoogleButton('Continue with Google',()=>flow.google(signup:false)),
 TextButton(onPressed:()=>flow.go(PageId.role),child:const Text('New to StayLo? Create account')),const DemoNote()
 ])));
 }
}
