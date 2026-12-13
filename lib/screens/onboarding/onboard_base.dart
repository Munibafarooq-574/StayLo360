import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/motion.dart';

/// Shared cinematic navigation and responsive frame; each scene owns its art.
class OnboardBase extends StatelessWidget {
  final FlowController flow;
  final int step;
  final PageId back, next;
  final Widget scene;
  final Widget? scrollScene;
  final Widget? background;
  final bool darkButton;
  final String button;

  const OnboardBase({
    super.key,
    required this.flow,
    required this.step,
    required this.back,
    required this.next,
    required this.scene,
    this.scrollScene,
    this.background,
    this.darkButton = false,
    this.button = 'Continue',
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: forest,
    body: SafeArea(
      child: LayoutBuilder(builder: (context, bounds) {
        // Preserve a usable layout on short screens and with larger text.
        final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
        // The editorial layouts use flex only at normal sizes. Large text and
        // short viewports use a natural-height scene instead of fitting text
        // into a guessed fixed height.
        if (scrollScene != null && (scale > 1.15 || bounds.maxHeight < 560)) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: bounds.maxHeight),
              child: Stack(children: [
                if (background != null) Positioned.fill(child: background!),
                Padding(
                  padding: const EdgeInsets.fromLTRB(23, 16, 23, 19),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _CinemaNav(flow: flow, step: step, back: back),
                      scrollScene!,
                      const SizedBox(height: 17),
                      CinemaReveal(
                        delay: const Duration(milliseconds: 550),
                        duration: const Duration(milliseconds: 1200),
                        minimumOpacity: .65, distance: 8,
                        child: GoldButton(button, () => flow.go(next),
                            dark: darkButton),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
          );
        }
        final minimum = (step == 0 ? 570.0 : 660.0) +
            240 * math.max(0.0, scale - 1);
        final height = math.max(bounds.maxHeight, minimum);
        return SingleChildScrollView(
          child: SizedBox(
            height: height,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ?background,
                Padding(
                  padding: const EdgeInsets.fromLTRB(23, 16, 23, 19),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _CinemaNav(flow: flow, step: step, back: back),
                      Expanded(child: scene),
                      const SizedBox(height: 17),
                      CinemaReveal(
                        delay: const Duration(milliseconds: 550),
                        duration: const Duration(milliseconds: 1200),
                        minimumOpacity: .65, distance: 8,
                        child: GoldButton(button, () => flow.go(next),
                            dark: darkButton),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    ),
  );
}

class _CinemaNav extends StatelessWidget {
  final FlowController flow;
  final int step;
  final PageId back;
  const _CinemaNav({required this.flow, required this.step, required this.back});

  @override
  Widget build(BuildContext context) {
    const pages = [PageId.discover, PageId.roomTour, PageId.bookingIntro];
    final reduced = MediaQuery.disableAnimationsOf(context);
    final controlStyle = TextButton.styleFrom(
      foregroundColor: mist,
      backgroundColor: forest.withValues(alpha: .38),
      side: BorderSide(color: mist.withValues(alpha: .34)),
      shape: const StadiumBorder(),
      padding: EdgeInsets.zero,
      minimumSize: const Size(48, 38),
      tapTargetSize: MaterialTapTargetSize.padded,
      textStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
    );
    return Column(children: [
      Row(children: [
        for (var index = 0; index < pages.length; index++) ...[
          if (index > 0) const SizedBox(width: 5),
          Expanded(
            child: Semantics(
              button: true,
              selected: index == step,
              label: 'Onboarding slide ${index + 1} of 3',
              child: GestureDetector(
                onTap: () => flow.go(pages[index]),
                child: SizedBox(
                  height: 14,
                  child: Center(child: ClipRRect(
                    borderRadius: BorderRadius.circular(3),
                    child: SizedBox(
                      height: 3,
                      child: Stack(fit: StackFit.expand, children: [
                        ColoredBox(color: index <= step
                            ? warm : mist.withValues(alpha: .27)),
                        if (index == step)
                          TweenAnimationBuilder<double>(
                            tween: Tween(begin: reduced ? 1.0 : 0.0, end: 1.0),
                            duration: reduced ? Duration.zero :
                                const Duration(milliseconds: 2200),
                            curve: Curves.easeInOut,
                            builder: (_, value, _) => FractionallySizedBox(
                              alignment: Alignment.centerLeft,
                              widthFactor: value,
                              child: const ColoredBox(color: mist),
                            ),
                          ),
                      ]),
                    ),
                  )),
                ),
              ),
            ),
          ),
        ],
      ]),
      const SizedBox(height: 7),
      Row(children: [
        SizedBox(width: 48, child: IconButton(
          onPressed: () => flow.go(back),
          tooltip: 'Previous screen',
          style: IconButton.styleFrom(
            backgroundColor: forest.withValues(alpha: .38),
            side: BorderSide(color: mist.withValues(alpha: .34)),
            foregroundColor: mist,
          ),
          icon: const Icon(Icons.arrow_back, size: 20),
        )),
        const Expanded(child: Center(child: Brand())),
        SizedBox(width: 48, child: TextButton(
          style: controlStyle,
          onPressed: () => flow.go(PageId.login),
          child: const Text('Skip'),
        )),
      ]),
    ]);
  }
}

/// Same editorial rhythm and delayed entrance as the approved web scene.
class CinemaCopy extends StatelessWidget {
  final String tag, first, emphasis;
  final String? description;
  final bool centered, inlineEmphasis, large;
  const CinemaCopy({
    super.key,
    required this.tag,
    required this.first,
    required this.emphasis,
    this.description,
    this.centered = false,
    this.inlineEmphasis = false,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) => LayoutBuilder(builder: (_, bounds) {
    final width = bounds.maxWidth;
    final size = (width * (large ? .132 : .108))
        .clamp(large ? 39.0 : 32.0, large ? 53.0 : 43.0).toDouble();
    return CinemaReveal(
      delay: const Duration(milliseconds: 380),
      duration: const Duration(milliseconds: 1400),
      distance: 24,
      child: Column(
        crossAxisAlignment: centered
            ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Text(tag, textAlign: centered ? TextAlign.center : TextAlign.start,
              style: const TextStyle(color: warm, fontSize: 11,
                letterSpacing: 1.6, fontWeight: FontWeight.w700)),
          const SizedBox(height: 10),
          EditorialTitle(first, emphasis, size: size,
            inlineEmphasis: inlineEmphasis,
            textAlign: centered ? TextAlign.center : TextAlign.start,
            letterSpacing: -1.7, lineHeight: 1.02),
          if (description != null) ...[
            const SizedBox(height: 12),
            CinemaDescription(description!, centered: centered),
          ],
        ],
      ),
    );
  });
}

class CinemaDescription extends StatelessWidget {
  final String text;
  final bool centered;
  const CinemaDescription(this.text, {super.key, this.centered = false});
  @override
  Widget build(BuildContext context) => Text(text,
      textAlign: centered ? TextAlign.center : TextAlign.start,
      style: TextStyle(color: mist.withValues(alpha: .91),
          fontSize: 14, height: 1.48));
}

/// Delay is part of the timeline rather than an asynchronous timer.
class CinemaReveal extends StatelessWidget {
  final Widget child;
  final Duration delay, duration;
  final double distance, startScale, startRotation, minimumOpacity;
  final bool ticket;
  const CinemaReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 1400),
    this.distance = 15,
    this.startScale = 1,
    this.startRotation = 0,
    this.minimumOpacity = 0,
    this.ticket = false,
  });
  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    final total = delay + duration;
    final begin = delay.inMicroseconds / total.inMicroseconds;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0), duration: total,
      child: child,
      builder: (_, value, child) {
        final t = Interval(begin, 1, curve: Curves.easeInOutSine)
            .transform(value);
        final motion = ticket ? Curves.easeOutBack.transform(t) : t;
        return Opacity(opacity: minimumOpacity + (1 - minimumOpacity) * t,
          child: Transform.translate(
          offset: Offset(0, distance * (1 - motion)),
          child: Transform.rotate(
            angle: startRotation * (1 - motion),
            child: Transform.scale(
              scale: startScale + (1 - startScale) * motion,
              child: child,
            ),
          ),
        ));
      },
    );
  }
}

/// Shared photo animation, with a still fallback for reduced motion.
class CinemaPhoto extends StatelessWidget {
  final String file;
  final Alignment alignment;
  final Duration duration;
  const CinemaPhoto(this.file, {super.key, this.alignment = Alignment.center,
    this.duration = const Duration(seconds: 12)});
  @override
  Widget build(BuildContext context) => MediaQuery.disableAnimationsOf(context)
      ? Image.asset(assets + file, width: double.infinity,
          height: double.infinity, fit: BoxFit.cover, alignment: alignment)
      : ZoomPhoto(file, alignment: alignment, duration: duration);
}
