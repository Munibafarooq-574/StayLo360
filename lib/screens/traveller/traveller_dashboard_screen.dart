import 'package:material_ui/material_ui.dart';
import '../../controllers/traveller_controller.dart';
import '../../core/flow.dart';
import '../../core/theme.dart';
import '../../models/hotel.dart';
import '../../widgets/app_bottom_nav.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/motion.dart';
import '../../widgets/search_controls.dart';
import 'home_screen.dart';
import 'booking_preview_sheet.dart';
import '../../widgets/stay_results.dart';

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

  void _openHotel(Hotel hotel) {
    showModalBottomSheet<void>(
      context: context, isScrollControlled: true, useSafeArea: true,
      builder: (context) => BookingPreviewSheet(hotel: hotel, onSubmit: _controller.submitDemo),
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

  Widget _searchPanel() => _panel(TravellerTab.search, [
    _heading('Search stays'),
    LocationSearch(controller: _controller),
    const SizedBox(height: 16),
    StayResults(controller: _controller, onOpen: _openHotel),
  ]);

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
    if (_controller.requests.isEmpty) ...[
      const Icon(Icons.calendar_today_outlined, size: 48, color: forest),
      const SizedBox(height: 12),
      const Text('No trips yet.', textAlign: TextAlign.center),
      const Text('Booking and trip management will be added in a later phase.', textAlign: TextAlign.center),
    ] else ...[
      const Text('Demo requests · not confirmed reservations', style: TextStyle(color: muted)),
      for (final draft in _controller.requests)
        ListTile(
          title: Text(draft.hotel.name),
          subtitle: Text('${draft.room.name} · ${draft.guests} guests · ${draft.quantity} rooms'),
          trailing: const Icon(Icons.receipt_long_outlined, color: forest),
        ),
    ],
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
        appBar: _tab == TravellerTab.explore ? null : AppBar(
          backgroundColor: forest, foregroundColor: mist,
          automaticallyImplyLeading: false,
          title: const Brand(width: 112),
          actions: [
            IconButton(tooltip: 'Open account', onPressed: () => _select(TravellerTab.account),
              icon: const Icon(Icons.person_outline)),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(top: _tab == TravellerTab.explore, bottom: false,
          child: IndexedStack(index: _tab.index, children: [
            TickerMode(enabled: _tab == TravellerTab.explore,
              child: HomeScreen(controller: _controller, onOpenAccount: () => _select(TravellerTab.account), onOpenHotel: _openHotel)),
            TickerMode(enabled: _tab == TravellerTab.search, child: _searchPanel()),
            TickerMode(enabled: _tab == TravellerTab.trips, child: _tripsPanel()),
            TickerMode(enabled: _tab == TravellerTab.saved, child: _savedPanel()),
            TickerMode(enabled: _tab == TravellerTab.account, child: _accountPanel()),
          ]),
        ),
        bottomNavigationBar: AppBottomNav(selected: _tab, onSelect: _select),
      ),
    ),
  );
}
