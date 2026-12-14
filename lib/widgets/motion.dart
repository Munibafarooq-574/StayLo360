import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';

class Rise extends StatelessWidget {
  final Widget child;
  final int delay;
  const Rise({super.key, required this.child, this.delay = 0});
  @override
  Widget build(BuildContext context) {
    final duration = Duration(milliseconds: 420 + delay);
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1), duration: duration,
      curve: Curves.easeOutCubic, child: child,
      builder: (_, t, child) => Opacity(opacity: t, child: Transform.translate(offset: Offset(0, 15*(1-t)), child: child)),
    );
  }
}
class ZoomPhoto extends StatefulWidget {
  final String file;
  final Alignment alignment;
  final BoxFit fit;
  final Duration duration;
  final bool zoomOutFirst;
  final double zoomAmount;
  final String? semanticLabel;
  const ZoomPhoto(this.file, {super.key, this.alignment = Alignment.center, this.fit = BoxFit.cover, this.duration = const Duration(seconds: 9), this.zoomOutFirst = false, this.zoomAmount = .18, this.semanticLabel});
  @override State<ZoomPhoto> createState() => _ZoomPhotoState();
}
class _ZoomPhotoState extends State<ZoomPhoto> with SingleTickerProviderStateMixin {
  late final AnimationController _zoom = AnimationController(vsync: this, duration: widget.duration)..repeat(reverse: true);
  @override void dispose(){_zoom.dispose(); super.dispose();}
  @override Widget build(BuildContext context) => ClipRect(child: AnimatedBuilder(
    animation: _zoom,
    child: Image.asset(assets+widget.file, width: double.infinity, height: double.infinity, fit: widget.fit, alignment: widget.alignment, semanticLabel: widget.semanticLabel,
      errorBuilder: (_, error, stack) => const ColoredBox(color: sage, child: Center(child: Icon(Icons.image_not_supported_outlined, color: forest)))),
    builder: (_, child) => Transform.scale(scale: 1+widget.zoomAmount*Curves.easeInOut.transform(widget.zoomOutFirst ? 1 - _zoom.value : _zoom.value), child: child),
  ));
}
class Brand extends StatelessWidget {
  final double width;
  const Brand({super.key, this.width = 112});
  @override Widget build(BuildContext context) => Image.asset('${assets}staylo-joined.webp', width: width, fit: BoxFit.contain, semanticLabel: 'StayLo 360°');
}
class EditorialTitle extends StatelessWidget {
  final String first, emphasis;
  final double size, letterSpacing, lineHeight;
  final bool inlineEmphasis;
  final TextAlign? textAlign;
  const EditorialTitle(this.first, this.emphasis, {
    super.key, this.size = 35, this.letterSpacing = -1.2,
    this.lineHeight = 1.03, this.inlineEmphasis = false, this.textAlign,
  });
  @override Widget build(BuildContext context) => Text.rich(TextSpan(
    text: inlineEmphasis ? first : '$first\n',
    style: TextStyle(fontFamily: 'serif', fontSize: size, height: lineHeight,
        letterSpacing: letterSpacing, color: mist),
    children: [TextSpan(text: emphasis, style: const TextStyle(color: warm, fontStyle: FontStyle.italic))],
  ), textAlign: textAlign);
}
class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool dark;
  const GoldButton(this.label, this.onPressed, {super.key, this.dark = false});
  @override Widget build(BuildContext context) => SizedBox(width: double.infinity,
    child: FilledButton(onPressed: onPressed, style: FilledButton.styleFrom(
      backgroundColor: dark ? forest : gold, foregroundColor: dark ? Colors.white : forest,
      disabledBackgroundColor: sage, disabledForegroundColor: muted,
      minimumSize: const Size(0, 49), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: const StadiumBorder(), textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
      child: Text(label, textAlign: TextAlign.center)));
}
class RoundBack extends StatelessWidget {
  final VoidCallback onPressed;
  const RoundBack(this.onPressed, {super.key});
  @override Widget build(BuildContext context) => IconButton(
    onPressed: onPressed, tooltip: 'Back', icon: const Icon(Icons.arrow_back, size: 20, color: mist),
    style: IconButton.styleFrom(backgroundColor: forest.withValues(alpha: .35), side: const BorderSide(color: Colors.white38)),
  );
}
