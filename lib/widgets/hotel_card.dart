import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';
import '../models/hotel.dart';

String nightlyPrice(int rate) {
  final digits = rate.toString();
  final groups = <String>[];
  for (var end = digits.length; end > 0; end -= 3) {
    groups.insert(0, digits.substring(end > 3 ? end - 3 : 0, end));
  }
  return 'PKR ${groups.join(',')} / night';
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
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    color: Colors.white,
    elevation: 0,
    clipBehavior: Clip.antiAlias,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),
      side: const BorderSide(color: sage)),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Stack(
          children: [
            InkWell(
              onTap: onOpen,
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.asset(assets + hotel.image,
                  fit: BoxFit.cover,
                  semanticLabel: 'Illustrative photo for ${hotel.name}',
                  errorBuilder: (_, error, stack) => const ColoredBox(
                    color: sage, child: Center(child: Icon(Icons.image_not_supported_outlined, color: forest))),
                ),
              ),
            ),
            Positioned(
              right: 8, top: 8,
              child: IconButton(
                key: ValueKey('save-${hotel.id}'),
                tooltip: saved ? 'Remove ${hotel.name} from saved' : 'Save ${hotel.name}',
                onPressed: onToggleSaved,
                style: IconButton.styleFrom(backgroundColor: mist, foregroundColor: forest,
                  minimumSize: const Size(48, 48)),
                icon: Icon(saved ? Icons.favorite : Icons.favorite_border),
              ),
            ),
          ],
        ),
        InkWell(
          onTap: onOpen,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (hotel.photoPreview)
                  const Text('Room preview planned',
                    style: TextStyle(color: forest, fontSize: 12, fontWeight: FontWeight.w600)),
                Text(hotel.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: forest)),
                const SizedBox(height: 4),
                Text('${hotel.destination.label}, Swat', style: const TextStyle(color: muted)),
                const SizedBox(height: 8),
                Row(children: [
                  Expanded(child: Text(nightlyPrice(hotel.nightlyRate),
                    style: const TextStyle(color: forest, fontWeight: FontWeight.w700))),
                  const Icon(Icons.arrow_forward, color: forest),
                ]),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
