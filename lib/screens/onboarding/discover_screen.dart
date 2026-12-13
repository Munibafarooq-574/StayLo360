import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import 'onboard_base.dart';
class DiscoverScreen extends StatelessWidget{
 final FlowController flow;
 const DiscoverScreen(this.flow,{super.key});
 @override Widget build(BuildContext context)=>OnboardBase(flow:flow,step:0,back:PageId.splash,next:PageId.roomTour,tag:'DISCOVER PAKISTAN',first:'Go somewhere',emphasis:'beautiful.',description:'Explore handpicked stays, from Swat’s mountain valleys to Pakistan’s vibrant cities.',artwork:const PhotoCard('swat-lodge.jpg','Swat Valley, Pakistan','Find your next escape'));
}
