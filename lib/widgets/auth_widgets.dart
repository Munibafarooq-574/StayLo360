import 'package:material_ui/material_ui.dart';
import '../core/flow.dart';
import '../core/theme.dart';
import 'motion.dart';

class AuthShell extends StatelessWidget {
  final FlowController flow;
  final PageId back;
  final String tag, first, emphasis, subtitle;
  final Widget body;
  final bool compact;
  const AuthShell({super.key, required this.flow, required this.back, required this.tag,
    required this.first, required this.emphasis, required this.subtitle, required this.body, this.compact=false});
  @override Widget build(BuildContext context) => Scaffold(backgroundColor: forest,
    body: SafeArea(child: Column(children: [
      SizedBox(height: compact?158:218, child: Stack(fit: StackFit.expand, children: [
        const ZoomPhoto('swat-lodge.jpg'),
        DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(colors: [forest.withValues(alpha: .96),forest.withValues(alpha: .46)]))),
        Padding(padding: const EdgeInsets.fromLTRB(22,12,22,16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children:[RoundBack(()=>flow.go(back)),const Expanded(child: Center(child: Brand())),const SizedBox(width:40)]),
          const Spacer(), Rise(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
            Text(tag, style: const TextStyle(color:warm,fontSize:10,fontWeight:FontWeight.w700,letterSpacing:1.5)),
            const SizedBox(height:6),EditorialTitle(first,emphasis,size:compact?29:35),
            if(!compact) Padding(padding:const EdgeInsets.only(top:7),child:Text(subtitle,style:const TextStyle(color:mist,fontSize:12))),
          ])),
        ])),
      ])),
      Expanded(child: Container(width:double.infinity, decoration:const BoxDecoration(color:mist,borderRadius:BorderRadius.vertical(top:Radius.circular(26))),
        child:SingleChildScrollView(padding:const EdgeInsets.fromLTRB(23,18,23,24),child:Rise(child:body)))),
    ])),
  );
}
class LabeledField extends StatefulWidget {
  final String label,hint,initial;
  final ValueChanged<String> onChanged;
  final bool password;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  final int maxLines;
  const LabeledField({super.key,required this.label,required this.hint,required this.onChanged,
    this.initial='',this.password=false,this.keyboard,this.validator,this.maxLines=1});
  @override State<LabeledField> createState()=>_LabeledFieldState();
}
class _LabeledFieldState extends State<LabeledField> {
  bool show=false;
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:11),
    child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(widget.label,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700,color:forest)),const SizedBox(height:5),
      TextFormField(initialValue:widget.initial,onChanged:widget.onChanged,keyboardType:widget.keyboard,
        validator:widget.validator,obscureText:widget.password&&!show,maxLines:widget.password?1:widget.maxLines,
        decoration:InputDecoration(hintText:widget.hint,suffixIcon:widget.password?TextButton(onPressed:()=>setState(()=>show=!show),child:Text(show?'Hide':'Show',style:const TextStyle(fontSize:12))):null)),
    ]));
}
String? requiredText(String? v)=>v==null||v.trim().isEmpty?'Required':null;
String? emailCheck(String? v)=>v!=null&&RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v.trim())?null:'Enter a valid email';
String? passwordCheck(String? v)=>v!=null&&v.length>=8?null:'Use at least 8 characters';
class DemoNote extends StatelessWidget {
  const DemoNote({super.key});
  @override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.only(top:10),child:Text('Demo only · use sample details, not real credentials.',textAlign:TextAlign.center,style:TextStyle(color:muted,fontSize:10)));
}
class GoogleButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const GoogleButton(this.text,this.onPressed,{super.key});
  @override Widget build(BuildContext context)=>SizedBox(width:double.infinity,height:44,child:OutlinedButton.icon(
    onPressed:onPressed,icon:const Text('G',style:TextStyle(color:Color(0xFF4285F4),fontSize:22,fontWeight:FontWeight.w800)),
    label:Text(text),style:OutlinedButton.styleFrom(backgroundColor:Colors.white,foregroundColor:forest,side:const BorderSide(color:Color(0xFFD6E0D6)),shape:const StadiumBorder())));
}
class OrDivider extends StatelessWidget {
  const OrDivider({super.key});
  @override Widget build(BuildContext context)=>const Padding(padding:EdgeInsets.symmetric(vertical:9),child:Row(children:[Expanded(child:Divider()),Padding(padding:EdgeInsets.symmetric(horizontal:12),child:Text('or',style:TextStyle(fontSize:11,color:muted))),Expanded(child:Divider())]));
}
class SuccessShell extends StatelessWidget {
  final String first,emphasis,message,button;
  final VoidCallback onNext;
  final IconData icon;
  const SuccessShell({super.key,required this.first,required this.emphasis,required this.message,required this.button,required this.onNext,this.icon=Icons.check});
  @override Widget build(BuildContext context)=>Scaffold(backgroundColor:forest,body:Stack(fit:StackFit.expand,children:[
    const ZoomPhoto('swat-lodge.jpg'),
    DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[forest.withValues(alpha: .72),forest]))),
    SafeArea(child:Padding(padding:const EdgeInsets.all(23),child:Column(children:[
      const Brand(width:155),Expanded(child:Center(child:Rise(child:Column(mainAxisSize:MainAxisSize.min,children:[
        TweenAnimationBuilder<double>(tween:Tween(begin:.4,end:1),duration:const Duration(milliseconds:650),curve:Curves.elasticOut,builder:(_,t,c)=>Transform.scale(scale:t,child:c),child:CircleAvatar(radius:44,backgroundColor:gold,child:Icon(icon,color:forest,size:46))),
        const SizedBox(height:22),EditorialTitle(first,emphasis,size:40),const SizedBox(height:12),Text(message,textAlign:TextAlign.center,style:const TextStyle(color:mist,fontSize:14,height:1.5)),
      ])))),GoldButton(button,onNext),
    ]))),
  ]));
}
