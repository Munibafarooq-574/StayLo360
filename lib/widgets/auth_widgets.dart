import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../core/flow.dart';
import '../core/theme.dart';
import '../core/validation.dart';
import 'motion.dart';

export '../core/validation.dart';

/// The header is sized by its actual wrapped text, and the whole form scrolls
/// (including the header) on compact screens or with the keyboard open.
class AuthShell extends StatelessWidget {
  final FlowController flow;
  final PageId back;
  final String tag, first, emphasis, subtitle;
  final Widget body;
  final bool compact;
  const AuthShell({super.key, required this.flow, required this.back,
    required this.tag, required this.first, required this.emphasis,
    required this.subtitle, required this.body, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: forest,
      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverToBoxAdapter(
              child: Stack(children: [
                Positioned.fill(child: reduced
                    ? Image.asset('${assets}swat-lodge.jpg', fit: BoxFit.cover)
                    : const ZoomPhoto('swat-lodge.jpg')),
                Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    forest.withValues(alpha: .96), forest.withValues(alpha: .46),
                  ]),
                ))),
                Center(child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(22, 12, 22, 16),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(minHeight: compact ? 140 : 190),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(children: [
                            RoundBack(() => flow.go(back)),
                            const Expanded(child: Center(child: Brand())),
                            const SizedBox(width: 48),
                          ]),
                          const SizedBox(height: 12),
                          _AuthRise(child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(tag, style: const TextStyle(color: warm,
                                fontSize: 10, fontWeight: FontWeight.w700,
                                letterSpacing: 1.5)),
                              const SizedBox(height: 6),
                              EditorialTitle(first, emphasis, size: compact ? 29 : 35),
                              if (subtitle.isNotEmpty) Padding(
                                padding: const EdgeInsets.only(top: 7),
                                child: Text(subtitle, style: const TextStyle(
                                  color: mist, fontSize: 12, height: 1.3)),
                              ),
                            ],
                          )),
                        ],
                      ),
                    ),
                  ),
                )),
              ]),
            ),
            SliverToBoxAdapter(
              child: Material(
                color: mist,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(23, 18, 23, 24),
                      child: _AuthRise(child: body),
                    ),
                  ),
                ),
              ),
            ),
            const SliverFillRemaining(
              hasScrollBody: false,
              child: ColoredBox(color: mist),
            ),
          ],
        ),
      ),
    );
  }
}

class _AuthRise extends StatelessWidget {
  final Widget child;
  const _AuthRise({required this.child});
  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? child : Rise(child: child);
}

class LabeledField extends StatefulWidget {
  final String label, hint, initial;
  final String? errorText, prefixText;
  final Key? fieldKey;
  final ValueChanged<String> onChanged;
  final bool password;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final int maxLines;
  const LabeledField({super.key, required this.label, required this.hint,
    required this.onChanged, this.initial = '', this.password = false,
    this.keyboard, this.validator, this.maxLines = 1, this.errorText,
    this.prefixText, this.fieldKey, this.inputFormatters, this.textInputAction});
  @override
  State<LabeledField> createState() => _LabeledFieldState();
}

class _LabeledFieldState extends State<LabeledField> {
  bool show = false;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 13),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(widget.label, style: const TextStyle(fontSize: 13,
        fontWeight: FontWeight.w700, color: forest)),
      const SizedBox(height: 6),
      Semantics(
        label: widget.label,
        child: TextFormField(
          key: widget.fieldKey,
          initialValue: widget.initial,
          onChanged: widget.onChanged,
          keyboardType: widget.password ? TextInputType.visiblePassword : widget.keyboard,
          textInputAction: widget.textInputAction,
          inputFormatters: widget.inputFormatters,
          validator: widget.validator,
          obscureText: widget.password && !show,
          autocorrect: !widget.password && widget.keyboard != TextInputType.emailAddress,
          enableSuggestions: !widget.password && widget.keyboard != TextInputType.emailAddress,
          maxLines: widget.password ? 1 : widget.maxLines,
          decoration: InputDecoration(
            hintText: widget.hint,
            errorText: widget.errorText,
            errorMaxLines: 3,
            prefixIcon: widget.prefixText == null ? null : Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Align(widthFactor: 1, heightFactor: 1,
                child: Text(widget.prefixText!, style: const TextStyle(
                  color: forest, fontWeight: FontWeight.w700))),
            ),
            suffixIcon: widget.password ? IconButton(
              tooltip: show ? 'Hide password' : 'Show password',
              onPressed: () => setState(() => show = !show),
              icon: Icon(show ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                color: forest, size: 21),
            ) : null,
          ),
        ),
      ),
    ]),
  );
}

/// Show just the first unmet rule, clearing the message once valid.
class PasswordChecklist extends StatelessWidget {
  final String password;
  const PasswordChecklist(this.password, {super.key});

  @override
  Widget build(BuildContext context) {
    final message = passwordCheck(password);
    if (message == null) return const SizedBox.shrink();

    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          message,
          style: const TextStyle(color: validationError, fontSize: 12),
        ),
      ),
    );
  }
}

class DemoNote extends StatelessWidget {
  const DemoNote({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.only(top: 10),
    child: Text('Demo only · use sample details, not real credentials.',
      textAlign: TextAlign.center, style: TextStyle(color: muted, fontSize: 11)),
  );
}

class GoogleButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  const GoogleButton(this.text, this.onPressed, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(width: double.infinity,
    child: OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(backgroundColor: Colors.white,
        foregroundColor: forest, side: const BorderSide(color: sage),
        shape: const StadiumBorder(), minimumSize: const Size(0, 48),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Image.asset('${assets}google-mark.png', width: 20, height: 20,
          excludeFromSemantics: true),
        const SizedBox(width: 8),
        Flexible(child: Text(text, textAlign: TextAlign.center)),
      ]),
    ),
  );
}

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});
  @override
  Widget build(BuildContext context) => const Padding(
    padding: EdgeInsets.symmetric(vertical: 9),
    child: Row(children: [
      Expanded(child: Divider()),
      Padding(padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text('or', style: TextStyle(fontSize: 11, color: muted))),
      Expanded(child: Divider()),
    ]),
  );
}

class SuccessShell extends StatelessWidget {
  final String first, emphasis, message, button;
  final VoidCallback onNext;
  final IconData icon;
  final bool celebrate;
  const SuccessShell({super.key, required this.first, required this.emphasis,
    required this.message, required this.button, required this.onNext,
    this.icon = Icons.check, this.celebrate = false});
  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    final animatedWelcome = celebrate && !reduced;
    final mark = CircleAvatar(radius: 44, backgroundColor: gold,
      child: Icon(icon, color: forest, size: 46));
    final title = EditorialTitle(first, emphasis, size: 40, textAlign: TextAlign.center);
    final description = Text(message, textAlign: TextAlign.center,
      style: const TextStyle(color: mist, fontSize: 14, height: 1.5));
    final content = Column(mainAxisSize: MainAxisSize.min, children: [
      if (animatedWelcome) const _WelcomeMark()
      else if (reduced) mark
      else TweenAnimationBuilder<double>(
        tween: Tween(begin: .4, end: 1),
        duration: const Duration(milliseconds: 650),
        curve: Curves.elasticOut,
        builder: (_, t, child) => Transform.scale(scale: t, child: child),
        child: mark),
      const SizedBox(height: 22),
      if (animatedWelcome)
        _WelcomeReveal(key: const ValueKey('welcome-heading-reveal'),
          delay: 650, duration: 1400, child: title)
      else title,
      const SizedBox(height: 12),
      if (animatedWelcome)
        _WelcomeReveal(delay: 1150, duration: 1000, child: description)
      else description,
    ]);
    return Scaffold(backgroundColor: forest, body: Stack(fit: StackFit.expand, children: [
      if (reduced) Image.asset('${assets}swat-lodge.jpg', fit: BoxFit.cover)
      else const ZoomPhoto('swat-lodge.jpg'),
      DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [forest.withValues(alpha: .72), forest]))),
      SafeArea(child: LayoutBuilder(builder: (context, bounds) =>
        SingleChildScrollView(child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: bounds.maxHeight),
          child: Padding(padding: const EdgeInsets.all(23), child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Brand(width: 155),
              Padding(padding: const EdgeInsets.symmetric(vertical: 24),
                child: animatedWelcome ? content : _AuthRise(child: content),
              ),
              if (animatedWelcome)
                _WelcomeReveal(delay: 550, duration: 1200,
                  minimumOpacity: .65, distance: 8,
                  child: GoldButton(button, onNext))
              else GoldButton(button, onNext),
            ],
          )),
        )),
      )),
    ]));
  }
}

/// One finite entrance; a visible CTA never waits for the animation to finish.
class _WelcomeReveal extends StatelessWidget {
  final int delay, duration;
  final double minimumOpacity, distance;
  final Widget child;

  const _WelcomeReveal({
    super.key, required this.delay, required this.duration, required this.child,
    this.minimumOpacity = 0, this.distance = 18,
  });

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0.0, end: 1.0),
    duration: Duration(milliseconds: delay + duration),
    child: child,
    builder: (_, value, child) {
      final t = Interval(delay / (delay + duration), 1,
        curve: Curves.easeInOutSine).transform(value);
      return Opacity(
        opacity: minimumOpacity + (1 - minimumOpacity) * t,
        child: Transform.translate(offset: Offset(0, distance * (1 - t)),
          child: child),
      );
    },
  );
}

/// Keeps the original 88dp mark footprint; ripples briefly extend around it.
class _WelcomeMark extends StatelessWidget {
  const _WelcomeMark();

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Demo account verified',
    child: SizedBox(width: 88, height: 88,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: const Duration(milliseconds: 2600),
        builder: (_, t, _) => Stack(clipBehavior: Clip.none, children: [
          Positioned(left: -22, top: -22, width: 132, height: 132,
            child: CustomPaint(
              key: const ValueKey('welcome-mark-paint'),
              painter: _WelcomeMarkPainter(t),
            ),
          ),
        ]),
      ),
    ),
  );
}

class _WelcomeMarkPainter extends CustomPainter {
  final double progress;
  const _WelcomeMarkPainter(this.progress);

  double _stage(int start, int duration, {Curve curve = Curves.easeInOutSine}) =>
      Interval(start / 2600, (start + duration) / 2600, curve: curve)
        .transform(progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    for (final start in [600, 850]) {
      final t = _stage(start, 1500, curve: Curves.easeOut);
      if (t > 0 && t < 1) {
        canvas.drawCircle(center, 44 + 20 * t, Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.6
          ..color = gold.withValues(alpha: .65 * (1 - t)));
      }
    }

    final scale = .35 + .65 * _stage(300, 1200, curve: Curves.easeOutBack);
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(scale);
    canvas.drawCircle(Offset.zero, 44, Paint()..color = gold);

    final check = Path()..moveTo(-15, 0)..lineTo(-5, 10)..lineTo(15, -11);
    final metric = check.computeMetrics().first;
    final draw = _stage(950, 800);
    if (draw > 0) {
      canvas.drawPath(metric.extractPath(0, metric.length * draw), Paint()
        ..color = forest
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.5
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _WelcomeMarkPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
