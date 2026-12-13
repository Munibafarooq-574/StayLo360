import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/motion.dart';
import 'onboard_base.dart';
class RoomTourIntroScreen extends StatefulWidget{
 final FlowController flow;
 const RoomTourIntroScreen(this.flow,{super.key});
 @override State<RoomTourIntroScreen> createState()=>_RoomTourIntroScreenState();
}
class _RoomTourIntroScreenState extends State<RoomTourIntroScreen>{
 int room=0;
 final photos=['room-360.jpg','room-bed.jpg','room-window.jpg','room-desk.jpg'];
 @override Widget build(BuildContext context)=>OnboardBase(flow:widget.flow,step:1,back:PageId.discover,next:PageId.bookingIntro,tag:'EXPLORE IN 360°',first:'Look around.',emphasis:'Feel at home.',description:'Explore a room before you book. Change your view to see the details.',artwork:Column(children:[
 SizedBox(height:245,child:Stack(alignment:Alignment.center,children:[
 Container(width:240,height:240,decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:gold,width:2))),
 ClipOval(child:SizedBox(width:222,height:222,child:GestureDetector(onHorizontalDragEnd:(d)=>setState(()=>room=(room+1)%photos.length),child:ZoomPhoto(photos[room],key:ValueKey(room))))),
 Positioned(bottom:8,child:Container(padding:const EdgeInsets.symmetric(horizontal:18,vertical:7),decoration:BoxDecoration(color:forest,borderRadius:BorderRadius.circular(20)),child:const Text('↔  360° preview',style:TextStyle(color:mist,fontWeight:FontWeight.bold)))),
 ])),
 Wrap(spacing:5,children:List.generate(4,(i)=>ChoiceChip(label:Text(['Room','Bed','View','Desk'][i]),selected:room==i,onSelected:(_)=>setState(()=>room=i))))]));
}
