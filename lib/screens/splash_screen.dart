import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../core/flow.dart';
import '../core/theme.dart';
import '../widgets/motion.dart';

class SplashScreen extends StatefulWidget {
  final FlowController flow;
  const SplashScreen(this.flow,{super.key});
  @override State<SplashScreen> createState()=>_SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late final AnimationController timeline=AnimationController(vsync:this,duration:const Duration(milliseconds:4000))..forward();
  late final AnimationController ripple=AnimationController(vsync:this,duration:const Duration(seconds:3))..repeat();
  @override void dispose(){timeline.dispose();ripple.dispose();super.dispose();}
  double part(double t,double a,double b)=>((t-a)/(b-a)).clamp(0.0,1.0).toDouble();
  @override Widget build(BuildContext context)=>Scaffold(backgroundColor:forest,
    body:Stack(fit:StackFit.expand,children:[
      const ZoomPhoto('swat-lodge.jpg'),
      DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[forest,forest.withValues(alpha: .75),forest.withValues(alpha: .30),forest],stops:const [0,.26,.65,1]))),
      SafeArea(child:Padding(padding:const EdgeInsets.fromLTRB(24,27,24,16),child:AnimatedBuilder(
        animation:Listenable.merge([timeline,ripple]),builder:(_,_) {
          final t=timeline.value;final a=part(t,.53,.84);final b=part(t,.58,.88);
          return Column(children:[
            const Text('PAKISTAN • YOUR NEXT STAY',style:TextStyle(color:Color(0xFFD8E7DC),fontWeight:FontWeight.w700,fontSize:10,letterSpacing:2.1)),
            Expanded(child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
              SizedBox(width:152,height:152,child:Stack(alignment:Alignment.center,children:[
                for(int i=0;i<3;i++) if(t>.51) Builder(builder:(_){final phase=(ripple.value+i/3)%1;return Transform.scale(scale:.85+.5*phase,child:Opacity(opacity:.37*(1-phase),child:Container(width:126,height:126,decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:warm)))));}),
                CustomPaint(size:const Size(104,104),painter:_MarkPainter(t)),
              ])),
              SizedBox(width:320,height:108,child:Stack(fit:StackFit.expand,children:[
                Opacity(opacity:part(t,.53,.60),child:Transform.translate(offset:Offset(-340*(1-Curves.easeOutBack.transform(a)),0),child:Image.asset('${assets}staylo-name.webp',fit:BoxFit.contain))),
                Opacity(opacity:part(t,.58,.65),child:Transform.translate(offset:Offset(340*(1-Curves.easeOutBack.transform(b)),0),child:Image.asset('${assets}staylo-degree.webp',fit:BoxFit.contain))),
              ])),
              Opacity(opacity:part(t,.8,1),child:const Text('See it. Book it. Live it.',style:TextStyle(color:mist,fontSize:16))),
            ]))),
            Opacity(opacity:part(t,.84,1),child:Column(children:[
              GoldButton('Explore StayLo',()=>widget.flow.go(PageId.discover)),
              TextButton.icon(onPressed:()=>timeline.forward(from:0),icon:const Icon(Icons.replay,size:15,color:warm),label:const Text('Replay animation',style:TextStyle(color:warm,fontSize:12))),
              const Text('Made for Pakistan. Inspired by Swat.',style:TextStyle(color:mist,fontSize:11))
            ]))
          ]);
        },
      ))),
    ]));
}
class _MarkPainter extends CustomPainter {
  final double t;
  _MarkPainter(this.t);
  void draw(Canvas c,Path p,double a,double b,double width) {
    final q=((t-a)/(b-a)).clamp(0.0,1.0).toDouble();
    if(q==0)return;
    final paint=Paint()..color=warm..style=PaintingStyle.stroke..strokeWidth=width..strokeCap=StrokeCap.round..strokeJoin=StrokeJoin.round;
    for(final m in p.computeMetrics()){c.drawPath(m.extractPath(0,m.length*q),paint);}
  }
  @override void paint(Canvas c,Size s){
    c.save();c.scale(s.width/100,s.height/100);
    final pin=Path()..moveTo(18,45)..cubicTo(18,27,32,14,50,14)..cubicTo(68,14,82,27,82,45)..cubicTo(82,66,50,88,50,88)..cubicTo(50,88,18,66,18,45)..close();
    final roof=Path()..moveTo(28,49)..lineTo(50,26)..lineTo(72,49);
    final house=Path()..moveTo(36,43)..lineTo(36,61)..lineTo(64,61)..lineTo(64,43)..moveTo(50,45)..lineTo(50,61)..moveTo(36,53)..lineTo(64,53);
    final orbit=Path()..addArc(const Rect.fromLTWH(6,54,88,26),.12,math.pi*1.64);
    final arrow=Path()..moveTo(88,58)..lineTo(94,63)..lineTo(86,66);
    draw(c,pin,.03,.25,4.5);draw(c,roof,.18,.32,4);draw(c,house,.27,.42,4);draw(c,orbit,.36,.52,2.6);draw(c,arrow,.49,.56,3.5);
    c.restore();
  }
  @override bool shouldRepaint(covariant _MarkPainter old)=>old.t!=t;
}
