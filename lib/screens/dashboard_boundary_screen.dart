import 'package:material_ui/material_ui.dart';
import '../core/flow.dart';
import '../core/theme.dart';
import '../widgets/motion.dart';
class DashboardBoundaryScreen extends StatelessWidget{
 final FlowController flow;
 final bool partner;
 const DashboardBoundaryScreen(this.flow,this.partner,{super.key});
 @override Widget build(BuildContext context)=>Scaffold(body:SafeArea(child:LayoutBuilder(builder:(context,bounds)=>SingleChildScrollView(child:ConstrainedBox(constraints:BoxConstraints(minHeight:bounds.maxHeight),child:Padding(padding:const EdgeInsets.all(24),child:Column(mainAxisAlignment:MainAxisAlignment.center,children:[
 const Icon(Icons.check_circle_outline,color:forest,size:70),const SizedBox(height:20),Text(partner?'Hotel partner dashboard':'Traveller dashboard',textAlign:TextAlign.center,style:const TextStyle(fontSize:25,fontWeight:FontWeight.bold,color:forest)),const SizedBox(height:12),const Text('Pre-dashboard flow complete. Connect your dashboard here in the Flutter project.',textAlign:TextAlign.center),const SizedBox(height:22),GoldButton('Return to login',()=>flow.go(PageId.login),dark:true)
 ])))))));
}
