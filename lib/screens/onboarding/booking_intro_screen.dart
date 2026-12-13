import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import 'onboard_base.dart';
class BookingIntroScreen extends StatelessWidget{
 final FlowController flow;
 const BookingIntroScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>OnboardBase(flow:flow,step:2,back:PageId.roomTour,next:PageId.login,tag:'BOOK WITH CONFIDENCE',first:'Your stay,',emphasis:'your way.',description:'Compare rooms, choose your dates and book at the price that works for you.',artwork:const PhotoCard('room-window.jpg','Your escape awaits','Swat, Pakistan  •  Mountain view'),button:'Get started');
}
