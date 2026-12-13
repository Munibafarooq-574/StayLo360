import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';
class ResetPasswordScreen extends StatelessWidget{
 final FlowController flow;
 const ResetPasswordScreen(this.flow,{super.key});
 @override Widget build(BuildContext context){
 final form=GlobalKey<FormState>();var password='';
 return AuthShell(flow:flow,back:PageId.forgot,tag:'NEW PASSWORD',first:'A fresh',emphasis:'start.',subtitle:'Create a new secure password.',body:Form(key:form,child:Column(children:[
 LabeledField(label:'New password',hint:'At least 8 characters',password:true,onChanged:(v)=>password=v,validator:passwordCheck),
 LabeledField(label:'Confirm password',hint:'Repeat password',password:true,onChanged:(_){},validator:(v)=>v==password&&password.length>=8?null:'Passwords do not match'),
 GoldButton('Reset password',(){if(form.currentState!.validate())flow.go(PageId.passwordUpdated);},dark:true),const DemoNote()
 ])));
 }
}
