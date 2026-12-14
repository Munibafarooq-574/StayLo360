import 'package:material_ui/material_ui.dart';
import '../core/flow.dart';
import '../core/theme.dart';
import 'motion.dart';

class PartnerShell extends StatelessWidget {
 final FlowController flow;
 final int step;
 final PageId back;
 final String title,subtitle,button;
 final Widget body;
 final VoidCallback? onNext;
 const PartnerShell({super.key,required this.flow,required this.step,required this.back,required this.title,required this.subtitle,required this.body,required this.onNext,this.button='Continue'});
 @override
 Widget build(BuildContext context) {
   final reduced = MediaQuery.disableAnimationsOf(context);
   return Scaffold(
     resizeToAvoidBottomInset: true, backgroundColor: forest,
     body: SafeArea(child: CustomScrollView(
       keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
       slivers: [
         SliverToBoxAdapter(child: Stack(children: [
           Positioned.fill(child: reduced
               ? Image.asset('${assets}swat-lodge.jpg', fit: BoxFit.cover)
               : const ZoomPhoto('swat-lodge.jpg')),
           Positioned.fill(child: ColoredBox(color: forest.withValues(alpha: .83))),
           Center(child: ConstrainedBox(
             constraints: const BoxConstraints(maxWidth: 560),
             child: Padding(padding: const EdgeInsets.fromLTRB(22, 8, 22, 12),
               child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                 Row(children: [
                   RoundBack(() => flow.go(back)),
                   const Expanded(child: Center(child: Brand())),
                   const SizedBox(width: 48),
                 ]),
                 Row(children: List.generate(4, (index) => Expanded(
                   child: Container(height: 4, margin: const EdgeInsets.only(right: 5),
                     decoration: BoxDecoration(color: index <= step ? gold : Colors.white24,
                       borderRadius: BorderRadius.circular(3))),
                 ))),
                 const SizedBox(height: 9),
                 Text('PROPERTY SETUP · STEP ${step + 1} OF 4',
                   style: const TextStyle(color: warm, fontSize: 10,
                     letterSpacing: 1.3, fontWeight: FontWeight.bold)),
                 const SizedBox(height: 4),
                 Text(title, style: const TextStyle(
                   color: mist, fontFamily: 'serif', fontSize: 29, height: 1.05)),
                 const SizedBox(height: 5),
                 Text(subtitle, style: const TextStyle(color: mist, fontSize: 12)),
               ]),
             ),
           )),
         ])),
         SliverToBoxAdapter(
           child: Material(color: mist,
             borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
             child: Center(child: ConstrainedBox(
               constraints: const BoxConstraints(maxWidth: 560),
               child: Padding(padding: const EdgeInsets.fromLTRB(21, 18, 21, 16),
                 child: Column(mainAxisSize: MainAxisSize.min, children: [
                   reduced ? body : Rise(child: body),
                   const SizedBox(height: 16),
                   GoldButton(button, onNext, dark: true),
                 ]),
               ),
             )),
           ),
         ),
         const SliverFillRemaining(
           hasScrollBody: false,
           child: ColoredBox(color: mist),
         ),
       ],
     )),
   );
 }

}
class PropertyDropdown extends StatelessWidget{
 final String label,initial;
 final List<String> options;
 final ValueChanged<String> onChanged;
 const PropertyDropdown({super.key,required this.label,required this.initial,required this.options,required this.onChanged});
 @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:12),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Text(label,style:const TextStyle(color:forest,fontWeight:FontWeight.bold,fontSize:12)),const SizedBox(height:5),
 DropdownButtonFormField<String>(initialValue:options.contains(initial)?initial:null, isExpanded:true, hint:Text('Select ${label.toLowerCase()}'),items:options.map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v){if(v!=null)onChanged(v);},validator:(v)=>v==null?'Required':null)
 ]));
}
class InfoPanel extends StatelessWidget{
 final IconData icon;
 final String title,detail;
 const InfoPanel(this.icon,this.title,this.detail,{super.key});
 @override Widget build(BuildContext context)=>Container(padding:const EdgeInsets.all(14),decoration:BoxDecoration(color:sage,borderRadius:BorderRadius.circular(16)),child:Row(crossAxisAlignment:CrossAxisAlignment.start,children:[Icon(icon,color:forest),const SizedBox(width:10),Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(fontWeight:FontWeight.bold,color:forest)),const SizedBox(height:3),Text(detail,style:const TextStyle(fontSize:12,color:muted))]))]));
}
