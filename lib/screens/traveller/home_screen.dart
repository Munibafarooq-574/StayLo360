import 'package:material_ui/material_ui.dart';
import '../../controllers/traveller_controller.dart';
import '../../core/theme.dart';
import '../../models/hotel.dart';
import '../../widgets/motion.dart';
import '../../widgets/search_controls.dart';
import '../../widgets/stay_results.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key, required this.controller, required this.onOpenAccount,
    required this.onOpenHotel,
  });
  final TravellerController controller;
  final VoidCallback onOpenAccount;
  final ValueChanged<Hotel> onOpenHotel;

  static const _valleys = [
    (Destination.kalam, 'swat-lodge.jpg'),
    (Destination.malamJabba, 'role-traveller.jpg'),
    (Destination.bahrain, 'room-window.jpg'),
    (Destination.mingora, 'role-partner.jpg'),
    (Destination.naran, 'role-traveller.jpg'),
    (Destination.hunza, 'swat-lodge.jpg'),
  ];

  Widget _header() => ClipRRect(
    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
    child: Stack(children: [
      Positioned.fill(child: Image.asset('${assets}swat-lodge.jpg',
        fit: BoxFit.cover, alignment: Alignment.centerRight,
        errorBuilder: (_, error, stack) => const ColoredBox(color: forest))),
      Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
        gradient: LinearGradient(colors: [forest, forest.withValues(alpha: .8), forest.withValues(alpha: .4)])))),
      Padding(
        padding: const EdgeInsets.fromLTRB(22, 20, 22, 23),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            const Brand(width: 104), const SizedBox(width: 8),
            Expanded(child: Align(alignment: Alignment.centerRight, child: TextButton(
              onPressed: onOpenAccount,
              style: TextButton.styleFrom(foregroundColor: mist),
              child: const Row(mainAxisSize: MainAxisSize.min, children: [
                Flexible(child: Text('Traveller', style: TextStyle(fontSize: 12))),
                SizedBox(width: 6),
                CircleAvatar(radius: 18, backgroundColor: warm,
                  foregroundColor: forest, child: Text('T')),
              ]),
            ))),
          ]),
          const SizedBox(height: 15),
          const EditorialTitle('Assalam-o-Alaikum!', 'Kahan chalna hai?', size: 30),
          const SizedBox(height: 8),
          const Text('Apne aglay safar ke liye stay dhoondein.',
            style: TextStyle(color: mist, fontSize: 13)),
          const SizedBox(height: 16),
          LocationSearch(controller: controller),
        ]),
      ),
    ]),
  );

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    key: const PageStorageKey('traveller-home-scroll'),
    keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
    child: Center(child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        _header(),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 18, 22, 10),
          child: Wrap(alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center, spacing: 8, children: [
              const Text('Explore the valleys', style: TextStyle(fontFamily: 'serif',
                color: forest, fontSize: 22)),
              const Text('Sample destinations', style: TextStyle(color: muted, fontSize: 10)),
            ]),
        ),
        SizedBox(
          height: 110 + (MediaQuery.textScalerOf(context).scale(12) - 12).clamp(0, 20).toDouble(),
          child: ListView.separated(
            scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 22),
            itemCount: _valleys.length, separatorBuilder: (_, index) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final (destination, image) = _valleys[index];
              final selected = controller.query.location.toLowerCase() == destination.label.toLowerCase();
              return Semantics(selected: selected, button: true, child: SizedBox(
                width: 94,
                child: Material(
                  color: forest,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: selected ? gold : Colors.transparent, width: 2),
                    borderRadius: const BorderRadius.only(topLeft: Radius.circular(27),
                      topRight: Radius.circular(6), bottomLeft: Radius.circular(6), bottomRight: Radius.circular(6))),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    key: ValueKey('destination-${destination.name}'),
                    onTap: () => controller.selectDestination(destination),
                    child: Stack(children: [
                      Positioned.fill(child: Image.asset(assets + image, fit: BoxFit.cover,
                        semanticLabel: 'Illustrative destination photograph',
                        errorBuilder: (_, error, stack) => const ColoredBox(color: forest))),
                      const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
                        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter,
                          colors: [Colors.transparent, forest])))),
                      Positioned(left: 8, right: 5, bottom: 8, child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(destination.label, maxLines: 2, overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: mist, fontWeight: FontWeight.w700, fontSize: 12)),
                          Text('${controller.hotels.where((h) => controller.matchesLocation(h, destination.label)).length} demo stay',
                            style: const TextStyle(color: mist, fontSize: 10)),
                        ],
                      )),
                    ]),
                  ),
                ),
              ));
            },
          ),
        ),
        Padding(padding: const EdgeInsets.fromLTRB(22, 20, 22, 16),
          child: StayResults(controller: controller, onOpen: onOpenHotel)),
      ]),
    )),
  );
}
