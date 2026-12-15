import 'package:material_ui/material_ui.dart';
import '../controllers/traveller_controller.dart';
import '../core/theme.dart';
import '../models/hotel.dart';
import '../models/search_query.dart';
import 'hotel_card.dart';
import 'search_controls.dart';

class StayResults extends StatelessWidget {
  const StayResults({super.key, required this.controller, required this.onOpen});
  final TravellerController controller;
  final ValueChanged<Hotel> onOpen;

  @override
  Widget build(BuildContext context) {
    final items = controller.visibleHotels;
    final location = controller.query.location;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(location.isEmpty ? 'Explore stays' : 'Stays in $location',
            style: const TextStyle(color: forest, fontSize: 20, fontWeight: FontWeight.w800)),
          Text('${items.length} ${items.length == 1 ? 'stay' : 'stays'} found',
            style: const TextStyle(color: muted, fontSize: 12)),
        ])),
        const SizedBox(width: 8),
        DiscoveryFilterButton(controller: controller),
      ]),
      const SizedBox(height: 4),
      LayoutBuilder(builder: (context, constraints) {
        final sortWidth = (180 * MediaQuery.textScalerOf(context).scale(12) / 12)
            .clamp(0.0, constraints.maxWidth).toDouble();
        return Wrap(alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center, spacing: 8,
          children: [
            const Text('Demo listings · sample reviews & rates',
              style: TextStyle(color: muted, fontSize: 11)),
            SizedBox(width: sortWidth, child: DropdownButton<HotelSort>(
              key: const ValueKey('explore-sort'),
              isExpanded: true,
              value: controller.query.sort,
              underline: const SizedBox.shrink(),
              style: const TextStyle(color: forest, fontSize: 12, fontWeight: FontWeight.w600),
              items: const [
                DropdownMenuItem(value: HotelSort.recommended, child: Text('Recommended',
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
                DropdownMenuItem(value: HotelSort.priceLow, child: Text('Price: low first',
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
                DropdownMenuItem(value: HotelSort.priceHigh, child: Text('Price: high first',
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
                DropdownMenuItem(value: HotelSort.highestRating, child: Text('Highest rated',
                  maxLines: 1, overflow: TextOverflow.ellipsis)),
              ],
              onChanged: (sort) { if (sort != null) controller.sortBy(sort); },
            )),
          ],
        );
      }),
      const SizedBox(height: 12),
      if (items.isEmpty) ...[
        const Text('Is location mein koi demo stay nahi mila.',
          style: TextStyle(color: forest, fontWeight: FontWeight.w700)),
        const Text('Try another city or clear your filters. This is sample inventory.'),
        TextButton(onPressed: controller.resetFilters, child: const Text('Explore Swat')),
      ] else
        for (final hotel in items) Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: HotelCard(hotel: hotel, saved: controller.isSaved(hotel.id),
            onOpen: () => onOpen(hotel), onToggleSaved: () => controller.toggleSaved(hotel.id)),
        ),
    ]);
  }
}
