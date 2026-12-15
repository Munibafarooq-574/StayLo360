import 'dart:math' as math;
import 'dart:ui' show lerpDouble;
import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';

enum TravellerTab {
  explore('Explore', Icons.explore_outlined),
  search('Search', Icons.search),
  trips('Trips', Icons.work_outline),
  saved('Saved', Icons.favorite_border),
  account('Account', Icons.person_outline);

  const TravellerTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

class AppBottomNav extends StatefulWidget {
  const AppBottomNav({super.key, required this.selected, required this.onSelect});
  final TravellerTab selected;
  final ValueChanged<TravellerTab> onSelect;

  @override
  State<AppBottomNav> createState() => _AppBottomNavState();
}

class _AppBottomNavState extends State<AppBottomNav> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this,
    duration: const Duration(milliseconds: 510), value: 1);
  late double _start = widget.selected.index.toDouble();
  late double _target = widget.selected.index.toDouble();
  double get _position => lerpDouble(_start, _target, Curves.easeOutCubic.transform(_controller.value))!;

  @override
  void didUpdateWidget(covariant AppBottomNav oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selected != widget.selected) {
      _start = _position;
      _target = widget.selected.index.toDouble();
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1;
      } else {
        _controller.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  TextStyle _labelStyle(TravellerTab tab) => TextStyle(fontSize: 11,
    fontWeight: tab == widget.selected ? FontWeight.w800 : FontWeight.w500,
    color: forest);

  // Match the actual label layout, including inherited typography and the
  // user's text scaler. Reserve room for both lines, icon and vertical gap.
  double _navHeight(BuildContext context, double slot) {
    final inherited = DefaultTextStyle.of(context);
    var labelHeight = 0.0;
    for (final tab in TravellerTab.values) {
      final painter = TextPainter(
        text: TextSpan(text: tab.label, style: inherited.style.merge(_labelStyle(tab))),
        textScaler: MediaQuery.textScalerOf(context),
        textDirection: Directionality.of(context),
        textHeightBehavior: inherited.textHeightBehavior,
        maxLines: 2,
        ellipsis: '…',
      )..layout(maxWidth: slot);
      labelHeight = math.max(labelHeight, painter.height);
      painter.dispose();
    }
    return math.max(94.0, 27 + 23 + 4 + labelHeight + 10);
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    top: false,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(10, 6, 10, 8),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: LayoutBuilder(builder: (context, constraints) {
              final slot = constraints.maxWidth / TravellerTab.values.length;
              final reduced = MediaQuery.disableAnimationsOf(context);
              return SizedBox(height: _navHeight(context, slot),
                child: AnimatedBuilder(animation: _controller, builder: (context, _) {
                final progress = reduced ? 1.0 : _controller.value;
                final center = ((reduced ? _target : _position) + .5) * slot;
                final jump = math.sin(math.pi * progress);
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned.fill(child: CustomPaint(
                      painter: _NavDentPainter(center: center, depth: 22 - 14 * jump,
                        halfWidth: math.min(30.0, slot * .46)))),
                    Positioned.fill(top: 27, child: Row(
                      children: [
                        for (final tab in TravellerTab.values)
                          Expanded(child: Semantics(
                            button: true, selected: tab == widget.selected, label: tab.label,
                            child: InkWell(
                              key: ValueKey('traveller-tab-${tab.name}'),
                              borderRadius: BorderRadius.circular(16),
                              onTap: () => widget.onSelect(tab),
                              child: ExcludeSemantics(child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Opacity(opacity: tab == widget.selected ? 0 : 1,
                                    child: Icon(tab.icon, color: forest, size: 23)),
                                  const SizedBox(height: 4),
                                  Text(tab.label, textAlign: TextAlign.center,
                                    maxLines: 2, overflow: TextOverflow.ellipsis,
                                    style: _labelStyle(tab)),
                                ],
                              )),
                            ),
                          )),
                      ],
                    )),
                    Positioned(left: center - 22, top: 5 - 15 * jump,
                      child: IgnorePointer(child: ExcludeSemantics(child: Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(begin: Alignment.topLeft,
                            end: Alignment.bottomRight, colors: [warm, gold]),
                          border: Border.all(color: mist, width: 2),
                          boxShadow: [BoxShadow(color: forest.withValues(alpha: .16),
                            blurRadius: 8, offset: const Offset(0, 3))]),
                        child: Icon(widget.selected.icon, color: forest, size: 23),
                      ))),
                    ),
                  ],
                );
              }));
            }),
        ),
      ),
    ),
  );
}

class _NavDentPainter extends CustomPainter {
  const _NavDentPainter({required this.center, required this.depth, required this.halfWidth});
  final double center, depth, halfWidth;

  @override
  void paint(Canvas canvas, Size size) {
    const top = 28.0;
    final left = center - halfWidth;
    final right = center + halfWidth;
    // Single continuous outline: the dent moves with the active icon.
    final corner = math.min(12.0, left);
    final endCorner = math.min(12.0, size.width - right);
    final path = Path()
      ..moveTo(0, top + corner)
      ..quadraticBezierTo(0, top, corner, top)
      ..lineTo(left, top)
      ..cubicTo(left + halfWidth * .42, top, center - halfWidth * .58, top + depth, center, top + depth)
      ..cubicTo(center + halfWidth * .58, top + depth, right - halfWidth * .42, top, right, top)
      ..lineTo(size.width - endCorner, top)
      ..quadraticBezierTo(size.width, top, size.width, top + endCorner)
      ..lineTo(size.width, size.height - 15)
      ..quadraticBezierTo(size.width, size.height, size.width - 15, size.height)
      ..lineTo(15, size.height)
      ..quadraticBezierTo(0, size.height, 0, size.height - 15)
      ..close();
    canvas.drawShadow(path, forest.withValues(alpha: .22), 4, false);
    final paint = Paint()..shader = LinearGradient(
      begin: Alignment.topCenter, end: Alignment.bottomCenter,
      colors: [Color.lerp(mist, warm, .22)!, Color.lerp(mist, gold, .39)!],
    ).createShader(Rect.fromLTWH(0, top, size.width, size.height - top));
    canvas.drawPath(path, paint);
    canvas.drawPath(path, Paint()..color = Colors.white70
      ..style = PaintingStyle.stroke..strokeWidth = 1);
  }

  @override
  bool shouldRepaint(covariant _NavDentPainter oldDelegate) =>
    center != oldDelegate.center || depth != oldDelegate.depth || halfWidth != oldDelegate.halfWidth;
}
