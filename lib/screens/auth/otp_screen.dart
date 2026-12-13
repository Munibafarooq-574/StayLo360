import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/auth_widgets.dart';
import '../../widgets/motion.dart';
class OtpScreen extends StatefulWidget{
 final FlowController flow;
 const OtpScreen(this.flow,{super.key});
 @override State<OtpScreen> createState()=>_OtpScreenState();
}
class _OtpScreenState extends State<OtpScreen>{
 final controllers=List.generate(6,(_)=>TextEditingController());
 final nodes=List.generate(6,(_)=>FocusNode());
 String error='';
 @override void dispose(){for(final c in controllers){c.dispose();}for(final n in nodes){n.dispose();}super.dispose();}
 @override Widget build(BuildContext context){
 final flow=widget.flow;
 return AuthShell(flow:flow,back:flow.recovery?PageId.forgot:PageId.signup,tag:'SECURE VERIFICATION',first:'Check your',emphasis:'inbox.',subtitle:'Enter the six-digit code sent to your email.',body:Column(children:[
 const CircleAvatar(radius:33,backgroundColor:sage,child:Icon(Icons.mark_email_unread_outlined,color:forest,size:32)),const SizedBox(height:15),Text(flow.email,textAlign:TextAlign.center,style:const TextStyle(fontWeight:FontWeight.bold,color:forest)),const SizedBox(height:16),
 Row(children:List.generate(6,(i)=>Expanded(child:Padding(padding:const EdgeInsets.symmetric(horizontal:2),child:TextField(controller:controllers[i],focusNode:nodes[i],textAlign:TextAlign.center,keyboardType:TextInputType.number,inputFormatters:[FilteringTextInputFormatter.digitsOnly,LengthLimitingTextInputFormatter(1)],onChanged:(v){if(v.isNotEmpty&&i<5)nodes[i+1].requestFocus();if(v.isEmpty&&i>0)nodes[i-1].requestFocus();},decoration:const InputDecoration(contentPadding:EdgeInsets.symmetric(vertical:14),hintText:'–')))))),
 if(error.isNotEmpty)Text(error,style:const TextStyle(color:Colors.red)),const SizedBox(height:18),
 GoldButton('Verify email',(){if(!flow.verifyOtp(controllers.map((c)=>c.text).join()))setState(()=>error='Incorrect code. Try again.');},dark:true),
 TextButton(onPressed:(){flow.resendOtp();for(final c in controllers){c.clear();}setState(()=>error='');},child:const Text('Resend code')),
 Text('Demo email code: ${flow.otp}',style:const TextStyle(color:muted,fontSize:12)),const DemoNote()
 ]));
 }
}
