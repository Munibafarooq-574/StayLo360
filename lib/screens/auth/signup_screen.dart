import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';
class SignupScreen extends StatelessWidget{
 final FlowController flow;
 const SignupScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>(); var email=flow.field('email'),password='';
 return AuthShell(flow:flow,back:PageId.role,tag:flow.partner?'HOTEL PARTNER':'TRAVELLER ACCOUNT',first:'Let’s get',emphasis:'started.',subtitle:'Create your account.',compact:true,body:Form(key:form,child:Column(children:[
 LabeledField(label:'Full name',hint:'Your name',initial:flow.field('name'),onChanged:(v)=>flow.setField('name',v),validator:requiredText),
 LabeledField(label:'Email address',hint:'you@example.com',initial:email,onChanged:(v){email=v;flow.setField('email',v);},keyboard:TextInputType.emailAddress,validator:emailCheck),
 LabeledField(label:'Phone number',hint:'+92 300 0000000',initial:flow.field('phone'),onChanged:(v)=>flow.setField('phone',v),keyboard:TextInputType.phone,validator:(v)=>v!=null&&v.replaceAll(RegExp(r'\D'),'').length>=10?null:'Enter a valid phone number'),
 LabeledField(label:'Password',hint:'At least 8 characters',password:true,onChanged:(v)=>password=v,validator:passwordCheck),
 LabeledField(label:'Confirm password',hint:'Repeat password',password:true,onChanged:(_){},validator:(v)=>v==password&&password.length>=8?null:'Passwords do not match'),
 GoldButton('Create account',(){if(form.currentState!.validate())flow.startOtp(email,reset:false);},dark:true),
 const OrDivider(),GoogleButton('Sign up with Google',()=>flow.google(signup:true)),const DemoNote()
 ])));
 }
}
