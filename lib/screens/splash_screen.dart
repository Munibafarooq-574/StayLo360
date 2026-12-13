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
class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController timeline = AnimationController(
    vsync: this, duration: const Duration(milliseconds: 4000));
  late final AnimationController ripple = AnimationController(
    vsync: this, duration: const Duration(milliseconds: 2900));
  bool _assetsReady = false;
  bool _preparing = false;
  bool _reducedMotion = false;
  bool _visible = false;
  // Start after the first rendered frame and after the image cache is warm.
  // This prevents the timeline finishing while the Android activity is hidden.
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _visible = WidgetsBinding.instance.lifecycleState == null ||
        WidgetsBinding.instance.lifecycleState == AppLifecycleState.resumed;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduced = MediaQuery.disableAnimationsOf(context);
    if (_reducedMotion != reduced) {
      _reducedMotion = reduced;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (!reduced) timeline.reset();
        _playWhenVisible();
      });
    }
    if (!_preparing) {
      _preparing = true;
      _prepareAssets();
    }
  }

  Future<void> _prepareAssets() async {
    await Future.wait([
      for (final file in ['swat-lodge.jpg', 'staylo-name.webp', 'staylo-degree.webp'])
        precacheImage(AssetImage(assets + file), context),
    ]);
    if (!mounted) return;
    _assetsReady = true;
    // The callback is scheduled on an actual frame, even if the cache completed
    // while the engine was otherwise idle.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _playWhenVisible();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _playWhenVisible() {
    if (!_assetsReady || !_visible) return;
    if (_reducedMotion) {
      timeline.value = 1;
      ripple.stop();
      return;
    }
    if (!timeline.isCompleted && !timeline.isAnimating) timeline.forward();
    if (!ripple.isAnimating) ripple.repeat();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    _visible = state == AppLifecycleState.resumed;
    if (_visible) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _playWhenVisible();
      });
      WidgetsBinding.instance.ensureVisualUpdate();
    } else {
      timeline.stop();
      ripple.stop();
    }
  }

  // reassemble is debug-only: replay when the developer hot reloads the splash,
  // without adding a replay button or changing normal production navigation.
  @override
  void reassemble() {
    super.reassemble();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      timeline.reset();
      ripple.reset();
      _playWhenVisible();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    timeline.dispose();
    ripple.dispose();
    super.dispose();
  }
  double part(double t,double a,double b)=>((t-a)/(b-a)).clamp(0.0,1.0).toDouble();
  @override Widget build(BuildContext context)=>Scaffold(backgroundColor:forest,
    body:Stack(fit:StackFit.expand,children:[
      if (_reducedMotion)
        Image.asset('${assets}swat-lodge.jpg', fit: BoxFit.cover)
      else
        const ZoomPhoto('swat-lodge.jpg'),
      DecoratedBox(decoration:BoxDecoration(gradient:LinearGradient(begin:Alignment.topCenter,end:Alignment.bottomCenter,colors:[forest,forest.withValues(alpha: .75),forest.withValues(alpha: .30),forest],stops:const [0,.26,.65,1]))),
      SafeArea(child:LayoutBuilder(builder:(context,bounds) {
        final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
        final minHeight = 430.0 + 130 * math.max(0.0, scale - 1);
        return SingleChildScrollView(child:SizedBox(
          height:math.max(bounds.maxHeight,minHeight),
          child:Padding(padding:const EdgeInsets.fromLTRB(24,27,24,16),child:AnimatedBuilder(
        animation:Listenable.merge([timeline,ripple]),builder:(_,_) {
          final t=_reducedMotion ? 1.0 : timeline.value;final a=part(t,.53,.84);final b=part(t,.58,.88);
          return Column(children:[
            const Text('PAKISTAN • YOUR NEXT STAY',style:TextStyle(color:Color(0xFFD8E7DC),fontWeight:FontWeight.w700,fontSize:10,letterSpacing:2.1)),
            Expanded(child:Center(child:Column(mainAxisSize:MainAxisSize.min,children:[
              SizedBox(width:152,height:152,child:Stack(alignment:Alignment.center,children:[
                for(int i=0;i<3;i++) if(t>.51 && !_reducedMotion) Builder(builder:(_){final phase=(ripple.value+i/3)%1;return Transform.scale(scale:.85+.5*phase,child:Opacity(opacity:.37*(1-phase),child:Container(width:126,height:126,decoration:BoxDecoration(shape:BoxShape.circle,border:Border.all(color:warm)))));}),
                CustomPaint(size:const Size(104,104),painter:_MarkPainter(t)),
              ])),
              SizedBox(width:320,height:108,child:Stack(fit:StackFit.expand,children:[
                Opacity(opacity:part(t,.53,.60),child:Transform.translate(offset:Offset(-340*(1-Curves.easeOutBack.transform(a)),0),child:Image.asset('${assets}staylo-name.webp',fit:BoxFit.contain))),
                Opacity(opacity:part(t,.58,.65),child:Transform.translate(offset:Offset(340*(1-Curves.easeOutBack.transform(b)),0),child:Image.asset('${assets}staylo-degree.webp',fit:BoxFit.contain))),
              ])),
              Opacity(opacity:part(t,.8,1),child:const Text('See it. Book it. Live it.',textAlign:TextAlign.center,style:TextStyle(color:mist,fontSize:16))),
            ]))),
            Opacity(opacity:part(t,.84,1),child:IgnorePointer(ignoring:t<.84,child:Column(children:[
              GoldButton('Explore StayLo',()=>widget.flow.go(PageId.discover)),
              const SizedBox(height:16),
              const Text('Made for Pakistan. Inspired by Swat.',textAlign:TextAlign.center,style:TextStyle(color:mist,fontSize:11))
            ])))
          ]);
        },
      ))));
      })),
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
