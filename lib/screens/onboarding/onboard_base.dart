import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/motion.dart';

class OnboardBase extends StatelessWidget {
  final FlowController flow;
  final int step;
  final PageId back,next;
  final String tag,first,emphasis,description,button;
  final Widget artwork;
  const OnboardBase({super.key,required this.flow,required this.step,required this.back,required this.next,required this.tag,required this.first,required this.emphasis,required this.description,required this.artwork,this.button='Continue'});
  @override Widget build(BuildContext context)=>Scaffold(backgroundColor:forest,body:SafeArea(child:LayoutBuilder(builder:(context,size)=>SingleChildScrollView(child:ConstrainedBox(constraints:BoxConstraints(minHeight:size.maxHeight),child:IntrinsicHeight(child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
    Padding(padding:const EdgeInsets.fromLTRB(24,17,24,18),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Row(children:List.generate(3,(i)=>Expanded(child:Container(height:3,margin:const EdgeInsets.only(right:4),decoration:BoxDecoration(color:i<=step?gold:Colors.white30,borderRadius:BorderRadius.circular(4)))))),
      const SizedBox(height:12),Row(children:[RoundBack(()=>flow.go(back)),const Expanded(child:Center(child:Brand())),TextButton(onPressed:()=>flow.go(PageId.login),child:const Text('Skip',style:TextStyle(color:mist)))]),
      const SizedBox(height:18),Rise(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(tag,style:const TextStyle(color:warm,letterSpacing:1.4,fontSize:11,fontWeight:FontWeight.bold)),const SizedBox(height:8),EditorialTitle(first,emphasis,size:37),const SizedBox(height:10),Text(description,style:const TextStyle(color:mist,fontSize:14,height:1.4))])),
    ])),
    Expanded(child:Container(color:mist, padding:const EdgeInsets.fromLTRB(23,0,23,18),child:Column(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[const SizedBox(height:10),Rise(child:artwork),const SizedBox(height:15),GoldButton(button,()=>flow.go(next),dark:true)]))),
  ])))))));
}
class PhotoCard extends StatelessWidget{
 final String file,label,detail;
 const PhotoCard(this.file,this.label,this.detail,{super.key});
 @override Widget build(BuildContext context)=>Stack(children:[
 ClipRRect(borderRadius:const BorderRadius.only(topLeft:Radius.circular(76),topRight:Radius.circular(14),bottomLeft:Radius.circular(18),bottomRight:Radius.circular(18)),child:SizedBox(height:275,width:double.infinity,child:ZoomPhoto(file))),
 Positioned(left:12,right:12,bottom:12,child:Container(padding:const EdgeInsets.all(13),decoration:BoxDecoration(color:Colors.white,borderRadius:BorderRadius.circular(15)),child:Row(children:[const CircleAvatar(backgroundColor:sage,child:Icon(Icons.location_on_outlined,color:forest)),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(label,style:const TextStyle(color:forest,fontWeight:FontWeight.bold)),Text(detail,style:const TextStyle(color:muted,fontSize:12))]))]))),
 ]);
}
