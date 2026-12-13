import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/auth_widgets.dart';
class RoleScreen extends StatelessWidget{
 final FlowController flow;
 const RoleScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>AuthShell(flow:flow,back:PageId.login,tag:'YOUR JOURNEY STARTS HERE',first:'Make StayLo',emphasis:'yours.',subtitle:'Choose how you want to experience StayLo.',body:Column(children:[
 _role('room-window.jpg','I’m a Traveller','Discover, explore and book stays.',()=>flow.selectRole(Role.traveller)),
 const SizedBox(height:13),_role('swat-lodge.jpg','I’m a Hotel Partner','List your property and manage bookings.',()=>flow.selectRole(Role.partner)),
 TextButton(onPressed:()=>flow.go(PageId.login),child:const Text('Already have an account? Log in'))
 ]));
 Widget _role(String photo,String title,String caption,VoidCallback action)=>Material(color:Colors.white,borderRadius:BorderRadius.circular(18),clipBehavior:Clip.antiAlias,child:InkWell(onTap:action,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Image.asset(assets+photo,height:116,width:double.infinity,fit:BoxFit.cover),
 Padding(padding:const EdgeInsets.all(14),child:Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold,fontSize:17,color:forest)),Text(caption,style:const TextStyle(color:muted,fontSize:12))])),const Icon(Icons.arrow_forward,color:forest)]))
 ])));
}
