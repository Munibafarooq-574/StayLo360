import 'package:material_ui/material_ui.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../widgets/motion.dart';

class RoleScreen extends StatelessWidget {
  final FlowController flow;
  const RoleScreen(this.flow, {super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: forest,
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 540),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 14, 22, 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                RoundBack(() => flow.go(PageId.login)),
                const Expanded(child: Center(child: Brand())),
                const SizedBox(width: 48),
              ]),
              const SizedBox(height: 18),
              const EditorialTitle('Make StayLo', 'yours.', size: 35),
              const SizedBox(height: 8),
              const Text('Choose your role to create your account.',
                style: TextStyle(color: mist, fontSize: 13, height: 1.4)),
              const SizedBox(height: 18),
              _RoleCard(
                photo: 'role-traveller.jpg',
                title: 'I’m a traveller',
                caption: 'Discover and book remarkable stays.',
                icon: Icons.person_outline,
                delay: 100,
                onTap: () => flow.selectRole(Role.traveller),
              ),
              const SizedBox(height: 12),
              _RoleCard(
                photo: 'role-partner.jpg',
                title: 'I’m a hotel partner',
                caption: 'Manage rooms, tours and reservations.',
                icon: Icons.business_outlined,
                delay: 350,
                onTap: () => flow.selectRole(Role.partner),
              ),
              const SizedBox(height: 6),
              TextButton(
                onPressed: () => flow.go(PageId.login),
                child: const Text.rich(TextSpan(
                  text: 'Already have an account? ',
                  style: TextStyle(color: mist, fontSize: 12),
                  children: [TextSpan(text: 'Log in', style: TextStyle(
                    color: warm, fontWeight: FontWeight.bold,
                    decoration: TextDecoration.underline,
                    decorationColor: warm))],
                ), textAlign: TextAlign.center),
              ),
            ]),
          ),
        ),
      ),
    ),
  );
}

class _RoleCard extends StatelessWidget {
  final String photo, title, caption;
  final IconData icon;
  final int delay;
  final VoidCallback onTap;
  const _RoleCard({required this.photo, required this.title,
    required this.caption, required this.icon, required this.delay,
    required this.onTap});

  @override
  Widget build(BuildContext context) {
    final reduced = MediaQuery.disableAnimationsOf(context);
    return LayoutBuilder(builder: (context, bounds) {
      final card = Material(
        color: forest,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Colors.white24)),
        clipBehavior: Clip.antiAlias,
        child: Stack(children: [
          Positioned.fill(child: reduced
            ? Image.asset(assets + photo, fit: BoxFit.cover, excludeFromSemantics: true)
            : ZoomPhoto(photo, duration: const Duration(seconds: 12), zoomOutFirst: true)),
          Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
            gradient: LinearGradient(begin: Alignment.topCenter,
              end: Alignment.bottomCenter, colors: [
                forest.withValues(alpha: .25),
                forest.withValues(alpha: .48),
                forest.withValues(alpha: .97),
              ], stops: const [0, .42, 1]),
          ))),
          Material(
            type: MaterialType.transparency,
            child: InkWell(
              onTap: onTap,
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(minHeight: (bounds.maxWidth * .70).clamp(180.0, 310.0).toDouble()),
                padding: const EdgeInsets.all(15),
                child: Column(mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Container(
                      width: 34, height: 34,
                      decoration: BoxDecoration(color: gold,
                        borderRadius: BorderRadius.circular(10)),
                      child: Icon(icon, color: forest, size: 20),
                    ),
                    const SizedBox(height: 9),
                    Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(title, style: const TextStyle(color: mist,
                            fontWeight: FontWeight.w800, fontSize: 18, height: 1.15)),
                          const SizedBox(height: 6),
                          Text(caption, style: const TextStyle(color: mist,
                            fontSize: 12, height: 1.35)),
                        ])),
                      const SizedBox(width: 10),
                      const CircleAvatar(radius: 16, backgroundColor: mist,
                        child: Icon(Icons.arrow_forward_ios, size: 15, color: forest)),
                    ]),
                  ]),
              ),
            ),
          ),
        ]),
      );
      if (reduced) return card;
      return TweenAnimationBuilder<double>(
        tween: Tween(begin: 0.0, end: 1.0),
        duration: Duration(milliseconds: delay + 1300),
        child: card,
        builder: (_, value, child) {
          final t = Interval(delay / (delay + 1300), 1,
            curve: Curves.easeInOutSine).transform(value);
          return Opacity(opacity: .55 + .45 * t,
            child: Transform.translate(offset: Offset(0, 12 * (1 - t)), child: child));
        },
      );
    });
  }
}
