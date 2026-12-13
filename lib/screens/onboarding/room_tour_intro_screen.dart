import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import 'onboard_base.dart';

class RoomTourIntroScreen extends StatefulWidget {
  final FlowController flow;
  const RoomTourIntroScreen(this.flow, {super.key});
  @override
  State<RoomTourIntroScreen> createState() => _RoomTourIntroScreenState();
}

class _RoomTourIntroScreenState extends State<RoomTourIntroScreen> {
  static const _labels = ['Window', 'Bed', 'Room'];
  static const _photos = ['room-window.jpg', 'room-bed.jpg', 'room-360.jpg'];
  int _angle = 1;

  void _select(int index) => setState(() => _angle = index.clamp(0, 2).toInt());

  @override
  Widget build(BuildContext context) => OnboardBase(
    flow: widget.flow, step: 1, back: PageId.discover,
    next: PageId.bookingIntro,
    background: DecoratedBox(decoration: BoxDecoration(gradient: RadialGradient(
      center: const Alignment(0, .1), radius: .75,
      colors: [Color.lerp(forest, sage, .14)!, forest],
    ))),
    scene: _scene(false),
    scrollScene: _scene(true),
  );

  Widget _scene(bool scrolling) => Column(
    mainAxisSize: scrolling ? MainAxisSize.min : MainAxisSize.max, children: [
      const SizedBox(height: 22),
      const CinemaCopy(tag: '360° VIRTUAL ROOM TOUR',
        first: 'Look inside\nbefore you ', emphasis: 'book.',
        inlineEmphasis: true, centered: true),
      if (scrolling) _tour(true) else Expanded(child: _tour(false)),
      const CinemaReveal(delay: Duration(milliseconds: 1050),
        duration: Duration(milliseconds: 1400),
        child: CinemaDescription(
          'Explore the room from every angle. See the bed, window and surroundings before choosing your stay.',
          centered: true,
        ),
      ),
    ]);

  Widget _tour(bool scrolling) => LayoutBuilder(builder: (context, bounds) {
        final scale = MediaQuery.textScalerOf(context).scale(12) / 12;
        final controlsSpace = 74.0 + 88 * math.max(0.0, scale - 1);
        final diameter = scrolling
            ? math.min(278.0, bounds.maxWidth * .84)
            : math.min(278.0, math.min(
              bounds.maxWidth * .84, math.max(96.0, bounds.maxHeight - controlsSpace),
            ));
        return Column(mainAxisSize: scrolling ? MainAxisSize.min : MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center, children: [
          CinemaReveal(
            key: const ValueKey('room-circle-reveal'),
            delay: const Duration(milliseconds: 550),
            duration: const Duration(milliseconds: 1800),
            startScale: .78, startRotation: -.157, distance: 0,
            child: SizedBox(width: diameter, height: diameter,
              child: Stack(clipBehavior: Clip.none, children: [
                const Positioned.fill(child: _TourOrbit()),
                Positioned.fill(
                  child: Padding(padding: const EdgeInsets.all(8),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: warm, width: 2),
                        boxShadow: [
                          BoxShadow(color: warm.withValues(alpha: .13), spreadRadius: 5),
                          BoxShadow(color: ink.withValues(alpha: .35), blurRadius: 25, offset: const Offset(0, 12)),
                        ],
                      ),
                      child: Padding(padding: const EdgeInsets.all(2),
                        child: ClipOval(child: GestureDetector(
                          onHorizontalDragEnd: (details) {
                            final velocity = details.primaryVelocity ?? 0;
                            if (velocity != 0) _select(_angle + (velocity < 0 ? 1 : -1));
                          },
                          child: AnimatedSwitcher(
                            duration: MediaQuery.disableAnimationsOf(context)
                                ? Duration.zero : const Duration(milliseconds: 350),
                            switchInCurve: Curves.easeInOut,
                            switchOutCurve: Curves.easeInOut,
                            child: CinemaPhoto(
                              _photos[_angle],
                              key: ValueKey(_photos[_angle]),
                              duration: const Duration(seconds: 12),
                            ),
                          ),
                        )),
                      ),
                    ),
                  ),
                ),
                Positioned(bottom: 3, right: -1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                    decoration: BoxDecoration(color: gold,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [BoxShadow(color: ink.withValues(alpha: .24), blurRadius: 14, offset: const Offset(0, 4))]),
                    child: const Tooltip(message: 'Illustrative room photo-angle preview',
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Icon(Icons.threesixty, color: forest, size: 18),
                      SizedBox(width: 6),
                      Text('360°', style: TextStyle(color: forest, fontWeight: FontWeight.w800, fontSize: 16)),
                    ])),
                  ),
                ),
              ]),
            ),
          ),
          const SizedBox(height: 9),
          CinemaReveal(delay: const Duration(milliseconds: 900),
            duration: const Duration(milliseconds: 1200),
            minimumOpacity: .35,
            child: Wrap(alignment: WrapAlignment.center, spacing: 7,
              children: [
                for (var index = 0; index < _labels.length; index++)
                  ChoiceChip(
                    label: Text(_labels[index]), selected: _angle == index,
                    showCheckmark: false,
                    onSelected: (_) => _select(index),
                    selectedColor: warm, backgroundColor: mist,
                    color: WidgetStatePropertyAll(_angle == index ? warm : mist),
                    side: BorderSide(color: _angle == index ? warm : mist),
                    shape: const StadiumBorder(),
                    labelStyle: TextStyle(fontSize: 12,
                      color: Colors.black,
                      fontWeight: _angle == index ? FontWeight.w700 : FontWeight.w500),
                    labelPadding: const EdgeInsets.symmetric(horizontal: 5),
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ),
        ]);
      });
}

class _TourOrbit extends StatefulWidget {
  const _TourOrbit();
  @override
  State<_TourOrbit> createState() => _TourOrbitState();
}

class _TourOrbitState extends State<_TourOrbit> with SingleTickerProviderStateMixin {
  late final AnimationController _orbit = AnimationController(
    vsync: this, duration: const Duration(seconds: 16));
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _orbit.stop();
    } else if (!_orbit.isAnimating) {
      _orbit.repeat();
    }
  }
  @override
  void dispose() {
    _orbit.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) => RotationTransition(
    turns: _orbit, child: const CustomPaint(painter: _OrbitPainter()));
}

class _OrbitPainter extends CustomPainter {
  const _OrbitPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 1;
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()..color = gold.withValues(alpha: .55)
      ..style = PaintingStyle.stroke..strokeWidth = 1;
    for (var i = 0; i < 90; i++) {
      canvas.drawArc(rect, i * math.pi / 45, math.pi / 90, false, paint);
    }
    canvas.drawCircle(Offset(center.dx + radius, center.dy), 5,
      Paint()..color = warm);
  }
  @override
  bool shouldRepaint(covariant _OrbitPainter oldDelegate) => false;
}
