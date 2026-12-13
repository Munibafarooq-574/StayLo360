import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import 'onboard_base.dart';

class DiscoverScreen extends StatelessWidget {
  final FlowController flow;
  const DiscoverScreen(this.flow, {super.key});

  @override
  Widget build(BuildContext context) => OnboardBase(
    flow: flow, step: 0, back: PageId.splash, next: PageId.roomTour,
    background: Stack(fit: StackFit.expand, children: [
      const CinemaPhoto('swat-lodge.jpg', alignment: Alignment(.10, 0)),
      DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [
          forest.withValues(alpha: .66), forest.withValues(alpha: .10),
          forest.withValues(alpha: .06), forest.withValues(alpha: .67),
          forest,
        ],
        stops: const [0, .25, .45, .64, .91],
      ))),
    ]),
    scene: _scene(false),
    scrollScene: _scene(true),
  );

  Widget _scene(bool scrolling) => Column(
    mainAxisSize: scrolling ? MainAxisSize.min : MainAxisSize.max,
    crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        if (scrolling) const SizedBox(height: 185, child: _TravelMarker())
        else const Expanded(child: _TravelMarker()),
        const SizedBox(height: 8),
        const CinemaCopy(tag: 'DISCOVER PAKISTAN', first: 'Find your\nnext ',
          emphasis: 'escape.', inlineEmphasis: true, large: true,
          description: 'From Swat’s river valleys to Pakistan’s vibrant cities, discover stays worth the journey.'),
      ],
  );
}

class _TravelMarker extends StatelessWidget {
  const _TravelMarker();
  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, bounds) {
    return CinemaReveal(
      key: const ValueKey('discover-marker-reveal'),
      delay: const Duration(milliseconds: 650),
      duration: const Duration(milliseconds: 1600),
      distance: 20,
      child: Stack(children: [
        Positioned(right: 50, top: bounds.maxHeight * .46 + 30,
          child: const SizedBox(width: 68, height: 63,
            child: CustomPaint(painter: _TrailPainter()))),
        Positioned(right: 0, top: bounds.maxHeight * .46,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              color: forest.withValues(alpha: .61),
              borderRadius: BorderRadius.circular(19),
              border: Border.all(color: warm.withValues(alpha: .42)),
            ),
            child: const Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.location_on_outlined, color: mist, size: 15),
              SizedBox(width: 5),
              Text('Kalam, Swat', style: TextStyle(color: mist,
                  fontSize: 12, fontWeight: FontWeight.w700)),
            ]),
          ),
        ),
      ]),
    );
  });
}

class _TrailPainter extends CustomPainter {
  const _TrailPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()..moveTo(5, 4)
      ..cubicTo(0, size.height * .86, size.width * .4,
          size.height, size.width - 4, size.height * .68);
    final paint = Paint()..color = warm.withValues(alpha: .7)
      ..style = PaintingStyle.stroke..strokeWidth = 1;
    for (final metric in path.computeMetrics()) {
      for (double d = 0; d < metric.length; d += 6) {
        canvas.drawPath(metric.extractPath(d, (d + 3).clamp(0, metric.length).toDouble()), paint);
      }
    }
    canvas.drawCircle(const Offset(5, 4), 3, paint);
    canvas.drawCircle(Offset(size.width - 4, size.height * .68), 4, paint);
  }
  @override
  bool shouldRepaint(covariant _TrailPainter oldDelegate) => false;
}
