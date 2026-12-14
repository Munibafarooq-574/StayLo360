import 'package:material_ui/material_ui.dart';
import '../../controllers/traveller_controller.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../models/hotel.dart';
import '../../models/search_query.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/motion.dart';
import '../../widgets/search_controls.dart';
import 'home_screen.dart';

class TravellerDashboardScreen extends StatefulWidget {
  const TravellerDashboardScreen(this.flow, {super.key});
  final FlowController flow;

  @override
  State<TravellerDashboardScreen> createState() => _TravellerDashboardScreenState();
}

class _TravellerDashboardScreenState extends State<TravellerDashboardScreen> {
  final _controller = TravellerController();
  TravellerTab _tab = TravellerTab.explore;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _select(TravellerTab value) {
    if (_tab != value) setState(() => _tab = value);
  }

  void _search() => _select(TravellerTab.search);

  void _openHotel(Hotel hotel) {
    showModalBottomSheet<void>(
      context: context, isScrollControlled: true, useSafeArea: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(borderRadius: BorderRadius.circular(16),
                child: AspectRatio(aspectRatio: 16 / 9,
                  child: Image.asset(assets + hotel.image, fit: BoxFit.cover,
                    semanticLabel: 'Illustrative hotel photo',
                    errorBuilder: (_, error, stack) => const ColoredBox(color: sage,
                      child: Icon(Icons.image_not_supported_outlined, color: forest))))),
              const SizedBox(height: 16),
              Text(hotel.name, style: const TextStyle(fontSize: 24, color: forest, fontWeight: FontWeight.w700)),
              Text('${hotel.destination.label}, Swat'),
              const SizedBox(height: 8),
              Text(nightlyPrice(hotel.nightlyRate), style: const TextStyle(color: forest, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              const Text('Sample listing. Full hotel details, availability and virtual tour are not part of this dashboard preview.'),
              const SizedBox(height: 16),
              GoldButton('Close', () => Navigator.pop(context), dark: true),
            ],
          ),
        ),
      ),
    );
  }

  Widget _list(List<Hotel> hotels) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final hotel in hotels) ...[
        HotelCard(hotel: hotel, saved: _controller.isSaved(hotel.id),
          onOpen: () => _openHotel(hotel), onToggleSaved: () => _controller.toggleSaved(hotel.id)),
        const SizedBox(height: 16),
      ],
    ],
  );

  Widget _panel(TravellerTab tab, List<Widget> children) => SingleChildScrollView(
    key: PageStorageKey('traveller-${tab.name}-scroll'),
    padding: const EdgeInsets.all(20),
    child: Center(child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 720),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children))),
  );

  Widget _heading(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Text(text, style: const TextStyle(fontSize: 24, color: forest, fontWeight: FontWeight.w700)),
  );

  Widget _searchPanel() {
    final items = _controller.visibleHotels;
    return _panel(TravellerTab.search, [
      _heading('Search stays'),
      SearchSummary(controller: _controller, onSearch: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${_controller.visibleHotels.length} sample stays found')));
      }),
      const SizedBox(height: 16),
      Wrap(spacing: 8, runSpacing: 8, children: [
        for (final entry in const [
          (DiscoveryCategory.all, 'All'),
          (DiscoveryCategory.roomPreview, 'Room preview planned'),
          (DiscoveryCategory.mountain, 'Mountain'),
          (DiscoveryCategory.budget, 'Under PKR 4,000'),
        ])
          ChoiceChip(label: Text(entry.$2), selected: _controller.query.category == entry.$1,
            onSelected: (_) => _controller.selectCategory(entry.$1)),
      ]),
      const SizedBox(height: 16),
      Text('${items.length} sample stays · dates and party are preferences only'),
      if (_controller.query.category == DiscoveryCategory.roomPreview)
        const Text('Interactive 360° tours are planned for a later phase.'),
      const SizedBox(height: 12),
      if (items.isEmpty) ...[
        const Text('No sample stays match. Try another destination or category.'),
        TextButton(onPressed: _controller.resetFilters, child: const Text('Clear filters')),
      ] else _list(items),
    ]);
  }

  Widget _savedPanel() => _panel(TravellerTab.saved, [
    _heading('Saved stays'),
    if (_controller.savedHotels.isEmpty) ...[
      const Icon(Icons.favorite_border, color: forest, size: 48),
      const SizedBox(height: 12),
      const Text('Save a sample stay to find it here later.', textAlign: TextAlign.center),
      const SizedBox(height: 16),
      GoldButton('Explore stays', () => _select(TravellerTab.explore), dark: true),
    ] else _list(_controller.savedHotels),
  ]);

  Widget _tripsPanel() => _panel(TravellerTab.trips, [
    _heading('My trips'),
    const Icon(Icons.calendar_today_outlined, size: 48, color: forest),
    const SizedBox(height: 12),
    const Text('No trips yet.', textAlign: TextAlign.center),
    const Text('Booking and trip management will be added in a later phase.', textAlign: TextAlign.center),
    const SizedBox(height: 20),
    GoldButton('Explore stays', () => _select(TravellerTab.explore), dark: true),
  ]);

  Widget _accountPanel() => _panel(TravellerTab.account, [
    _heading('Account'),
    const Icon(Icons.account_circle_outlined, size: 64, color: forest),
    const SizedBox(height: 12),
    const Text('Traveller · demo session', textAlign: TextAlign.center),
    const SizedBox(height: 20),
    const Text('Your saved stays and search preferences are temporary. Account settings will be added later.'),
    const SizedBox(height: 20),
    GoldButton('Log out', widget.flow.logoutTraveller, dark: true),
  ]);

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, _) => PopScope(
      canPop: _tab == TravellerTab.explore,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _tab != TravellerTab.explore) _select(TravellerTab.explore);
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: forest, foregroundColor: mist,
          automaticallyImplyLeading: false,
          title: const Brand(width: 112),
          actions: [
            IconButton(tooltip: 'Open account', onPressed: () => _select(TravellerTab.account),
              icon: const Icon(Icons.person_outline)),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(top: false, bottom: false,
          child: IndexedStack(index: _tab.index, children: [
            HomeScreen(controller: _controller, onSearch: _search, onOpenHotel: _openHotel),
            _searchPanel(),
            _tripsPanel(),
            _savedPanel(),
            _accountPanel(),
          ]),
        ),
        bottomNavigationBar: AppBottomNav(selected: _tab, onSelect: _select),
      ),
    ),
  );
}
