import 'package:material_ui/material_ui.dart';
import '../../controllers/traveller_controller.dart';
import '../../core/theme.dart';
import '../../models/hotel.dart';
import '../../models/search_query.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/motion.dart';
import '../../widgets/search_controls.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key, required this.controller, required this.onSearch,
    required this.onOpenHotel,
  });
  final TravellerController controller;
  final VoidCallback onSearch;
  final ValueChanged<Hotel> onOpenHotel;

  void _category(DiscoveryCategory value) {
    controller.selectCategory(value);
    onSearch();
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: DecoratedBox(
            decoration: const BoxDecoration(color: forest),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AspectRatio(
                  aspectRatio: 2.1,
                  child: Image.asset('${assets}swat-lodge.jpg', fit: BoxFit.cover,
                    semanticLabel: 'Illustrative Swat mountain landscape',
                    errorBuilder: (_, error, stack) => const ColoredBox(color: sage,
                      child: Center(child: Icon(Icons.landscape_outlined, color: forest))),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Hello, Traveller!', style: TextStyle(color: warm, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      const EditorialTitle('Find your next ', 'escape.', size: 32, inlineEmphasis: true),
                      const SizedBox(height: 16),
                      SearchSummary(controller: controller, onSearch: onSearch),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: [
            ActionChip(avatar: const Icon(Icons.location_on_outlined, color: forest),
              label: const Text('Nearby (sample)'), backgroundColor: sage,
              onPressed: () async {
                final selected = await chooseSampleDestination(
                  context, controller.query.destination, nearby: true);
                if (context.mounted && selected != null) {
                  controller.selectDestination(selected);
                  _category(DiscoveryCategory.all);
                }
              }),
            ActionChip(avatar: const Icon(Icons.panorama_outlined, color: forest),
              label: const Text('360° Tours (planned)'), backgroundColor: sage,
              onPressed: () => _category(DiscoveryCategory.roomPreview)),
            ActionChip(avatar: const Icon(Icons.landscape_outlined, color: forest),
              label: const Text('Mountain'), backgroundColor: sage,
              onPressed: () => _category(DiscoveryCategory.mountain)),
            ActionChip(avatar: const Icon(Icons.account_balance_wallet_outlined, color: forest),
              label: const Text('Budget'), backgroundColor: sage,
              onPressed: () => _category(DiscoveryCategory.budget)),
          ],
        ),
        const SizedBox(height: 24),
        const Text('Explore destinations', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: forest)),
        const SizedBox(height: 12),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final destination in Destination.values)
            ActionChip(
              key: ValueKey('destination-${destination.name}'),
              label: Text(destination.label),
              avatar: const Icon(Icons.place_outlined, size: 18, color: forest),
              onPressed: () {
                controller.selectDestination(destination);
                _category(DiscoveryCategory.all);
              },
            ),
        ]),
        const SizedBox(height: 24),
        Row(children: [
          const Expanded(child: Text('Recommended stays', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: forest))),
          TextButton(onPressed: () { controller.resetFilters(); onSearch(); }, child: const Text('View all')),
        ]),
        const Text('Fictional stays · sample prices and images', style: TextStyle(color: muted, fontSize: 12)),
        const SizedBox(height: 12),
        for (final hotel in controller.hotels) ...[
          HotelCard(hotel: hotel, saved: controller.isSaved(hotel.id),
            onOpen: () => onOpenHotel(hotel), onToggleSaved: () => controller.toggleSaved(hotel.id)),
          const SizedBox(height: 16),
        ],
      ],
    );
    return SingleChildScrollView(
      key: const PageStorageKey('traveller-home-scroll'),
      padding: const EdgeInsets.all(16),
      child: Center(child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: MediaQuery.disableAnimationsOf(context) ? content : Rise(child: content),
      )),
    );
  }
}
