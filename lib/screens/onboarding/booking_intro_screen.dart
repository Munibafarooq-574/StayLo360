import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import 'onboard_base.dart';

class BookingIntroScreen extends StatelessWidget {
  final FlowController flow;
  const BookingIntroScreen(this.flow, {super.key});

  static const _copy = CinemaCopy(tag: 'BOOK WITH CONFIDENCE',
    first: 'Your stay,', emphasis: 'your way.',
    description: 'Compare rooms, choose your dates and book at the price that works for you.');
  static const _photoRadius = BorderRadius.only(topLeft: Radius.circular(94),
    topRight: Radius.circular(16), bottomLeft: Radius.circular(16),
    bottomRight: Radius.circular(16));
  static const _photo = ClipRRect(
    borderRadius: _photoRadius,
    child: CinemaPhoto('room-window.jpg', alignment: Alignment(.10, 0)),
  );

  @override
  Widget build(BuildContext context) => OnboardBase(
    flow: flow, step: 2, back: PageId.roomTour, next: PageId.login,
    button: 'Get started', darkButton: true,
    background: const DecoratedBox(decoration: BoxDecoration(
      gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [forest, forest, mist, mist], stops: [0, .44, .44, 1]),
    )),
    scrollScene: const Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(height: 17),
        ColoredBox(color: forest, child: _copy),
        SizedBox(height: 16),
        CinemaReveal(delay: Duration(milliseconds: 550),
          duration: Duration(milliseconds: 1600),
          child: AspectRatio(aspectRatio: 1.35, child: _photo),
        ),
        Padding(padding: EdgeInsets.symmetric(horizontal: 13),
          child: CinemaReveal(key: ValueKey('booking-ticket-reveal'),
            delay: Duration(milliseconds: 950),
            duration: Duration(milliseconds: 1800), distance: 38,
            startRotation: -.0873, ticket: true, child: _BookingPass())),
      ],
    ),
    scene: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const SizedBox(height: 17),
      _copy,
      const SizedBox(height: 16),
      Expanded(child: LayoutBuilder(builder: (context, bounds) => Stack(
          clipBehavior: Clip.none, children: [
            Positioned(left: 0, right: 0, top: 0, bottom: bounds.maxHeight * .22,
              child: CinemaReveal(
                delay: const Duration(milliseconds: 550),
                duration: const Duration(milliseconds: 1600),
                child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: _photoRadius,
                  boxShadow: [BoxShadow(color: forest.withValues(alpha: .19),
                    blurRadius: 24, offset: const Offset(0, 10))],
                ),
                child: _photo,
                ),
              ),
            ),
            const Positioned(left: 13, right: 13, bottom: 0,
              child: CinemaReveal(key: ValueKey('booking-ticket-reveal'),
                delay: Duration(milliseconds: 950),
                duration: Duration(milliseconds: 1800), distance: 38,
                startRotation: -.0873, ticket: true,
                child: _BookingPass(),
              ),
            ),
          ],
        ))),
    ]),
  );
}

class _BookingPass extends StatelessWidget {
  const _BookingPass();
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: forest,
      border: Border.all(color: gold.withValues(alpha: .5)),
      borderRadius: BorderRadius.circular(18),
      boxShadow: [BoxShadow(color: forest.withValues(alpha: .29),
        blurRadius: 29, offset: const Offset(0, 13))],
    ),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Padding(padding: const EdgeInsets.fromLTRB(15, 14, 15, 11),
        child: Row(children: [
          const CircleAvatar(radius: 18.5, backgroundColor: gold,
            child: Icon(Icons.calendar_today_outlined, size: 20, color: forest)),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Plan your perfect stay', style: TextStyle(color: mist,
                fontSize: 13, fontWeight: FontWeight.w700)),
              SizedBox(height: 4),
              Text('Your booking preview', style: TextStyle(color: sage, fontSize: 11)),
            ],
          )),
          const _PassSpark(),
        ]),
      ),
      SizedBox(height: 13, child: Stack(clipBehavior: Clip.none, children: [
        Positioned.fill(child: CustomPaint(painter: _TicketRule())),
        const Positioned(left: -7, top: 0,
          child: CircleAvatar(radius: 6.5, backgroundColor: mist)),
        const Positioned(right: -7, top: 0,
          child: CircleAvatar(radius: 6.5, backgroundColor: mist)),
      ])),
      const Padding(padding: EdgeInsets.fromLTRB(15, 4, 15, 15),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start, children: [
            Expanded(child: _PassInfo('Destination', 'Swat, Pakistan')),
            SizedBox(width: 8),
            Expanded(child: _PassInfo('Room', 'Mountain view', trailing: true)),
          ],
        ),
      ),
    ]),
  );
}

class _PassInfo extends StatelessWidget {
  final String label, value;
  final bool trailing;
  const _PassInfo(this.label, this.value, {this.trailing = false});
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: trailing ? CrossAxisAlignment.end : CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: sage, fontSize: 11)),
      const SizedBox(height: 3),
      Text(value, textAlign: trailing ? TextAlign.end : TextAlign.start,
        style: const TextStyle(color: warm, fontSize: 13, fontWeight: FontWeight.w700)),
    ],
  );
}

class _TicketRule extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = gold.withValues(alpha: .44)..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 5) {
      canvas.drawLine(Offset(x, size.height / 2),
        Offset((x + 3).clamp(0, size.width).toDouble(), size.height / 2), paint);
    }
  }
  @override
  bool shouldRepaint(covariant _TicketRule oldDelegate) => false;
}

class _PassSpark extends StatefulWidget {
  const _PassSpark();
  @override
  State<_PassSpark> createState() => _PassSparkState();
}

class _PassSparkState extends State<_PassSpark> with SingleTickerProviderStateMixin {
  late final AnimationController _spark = AnimationController(vsync: this,
    duration: const Duration(milliseconds: 2200));
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _spark.stop();
    } else if (!_spark.isAnimating) {
      _spark.repeat(reverse: true);
    }
  }
  @override
  void dispose() {
    _spark.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => AnimatedBuilder(animation: _spark,
    child: const Text('✦', style: TextStyle(color: warm, fontSize: 20)),
    builder: (_, child) => Transform.scale(
      scale: .85 + .28 * Curves.easeInOut.transform(_spark.value),
      child: Opacity(opacity: .65 + .35 * _spark.value, child: child),
    ),
  );
}
