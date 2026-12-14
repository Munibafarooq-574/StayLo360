import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';
import '../models/hotel.dart';
import 'motion.dart';

String pkr(int rate) {
  final digits = rate.toString();
  final groups = <String>[];
  for (var end = digits.length; end > 0; end -= 3) {
    groups.insert(0, digits.substring(end > 3 ? end - 3 : 0, end));
  }
  return 'PKR ${groups.join(',')}';
}

String nightlyPrice(int rate) => '${pkr(rate)} / night';

/// Reuse the cinematic onboarding photo motion, but keep the listing frame
/// fixed and respect reduced motion.
class HotelPhoto extends StatelessWidget {
  const HotelPhoto({super.key, required this.image, required this.label});
  final String image, label;

  @override
  Widget build(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context)
      ? Image.asset(assets + image, width: double.infinity, height: double.infinity,
          fit: BoxFit.cover, semanticLabel: label,
          errorBuilder: (_, error, stack) => const ColoredBox(color: sage,
            child: Center(child: Icon(Icons.image_not_supported_outlined, color: forest))))
      : ZoomPhoto(image, duration: const Duration(seconds: 7),
          zoomAmount: .14, semanticLabel: label);
}

class HotelCard extends StatelessWidget {
  const HotelCard({
    super.key, required this.hotel, required this.saved,
    required this.onOpen, required this.onToggleSaved,
  });

  final Hotel hotel;
  final bool saved;
  final VoidCallback onOpen, onToggleSaved;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        key: ValueKey('open-${hotel.id}'),
        onTap: onOpen,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(46), topRight: Radius.circular(12),
                bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
              child: Stack(
                children: [
                  // The content-height floor prevents large text from clipping.
                  Positioned.fill(child: HotelPhoto(image: hotel.image,
                    label: 'Illustrative photo for ${hotel.name}')),
                  const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black12, forest],
                      stops: [0, .42, 1])))),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(15, 68, 15, 14),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 100),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 40),
                          Text(hotel.name, style: const TextStyle(fontFamily: 'serif',
                            fontSize: 24, height: 1.1, color: mist)),
                          const SizedBox(height: 4),
                          Text('${hotel.location} · ${hotel.type.label}',
                            style: const TextStyle(fontSize: 11, color: mist)),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 8, top: 8,
                    child: IconButton(
                      key: ValueKey('save-${hotel.id}'),
                      tooltip: saved ? 'Remove ${hotel.name} from saved' : 'Save ${hotel.name}',
                      onPressed: onToggleSaved,
                      style: IconButton.styleFrom(
                        backgroundColor: saved ? warm : forest.withValues(alpha: .78),
                        foregroundColor: saved ? forest : mist,
                        side: const BorderSide(color: Colors.white54),
                        minimumSize: const Size(48, 48)),
                      icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(2, 12, 2, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 4, crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Icon(Icons.star, color: gold, size: 17),
                          Text(hotel.rating.toStringAsFixed(1),
                            style: const TextStyle(color: forest, fontWeight: FontWeight.w800)),
                          Text('(${hotel.sampleRatings.length} reviews)',
                            style: const TextStyle(color: muted, fontSize: 11)),
                        ]),
                      const SizedBox(height: 4),
                      Text(hotel.amenities.join(' · '),
                        style: const TextStyle(color: muted, fontSize: 11)),
                    ],
                  )),
                  const SizedBox(width: 8),
                  Flexible(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('Starting from', style: TextStyle(color: muted, fontSize: 10)),
                      Text(pkr(hotel.nightlyRate), textAlign: TextAlign.end,
                        style: const TextStyle(color: forest, fontSize: 19, fontWeight: FontWeight.w800)),
                      const Text('per night', style: TextStyle(color: muted, fontSize: 11)),
                    ],
                  )),
                ],
              ),
            ),
            const Divider(height: 1, color: sage),
          ],
        ),
      ),
    ),
  );
}
