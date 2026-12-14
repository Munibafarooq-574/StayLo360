import 'package:material_ui/material_ui.dart';
import '../controllers/traveller_controller.dart';
import '../core/theme.dart';
import '../models/hotel.dart';
import '../models/search_query.dart';
import 'motion.dart';

String _dateLabel(BuildContext context, DateTime? value) =>
    value == null ? 'Select dates' : MaterialLocalizations.of(context).formatShortDate(value);

Future<Destination?> chooseSampleDestination(BuildContext context, Destination current, {bool nearby = false}) async {
  return showModalBottomSheet<Destination>(
      context: context, isScrollControlled: true, useSafeArea: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(nearby ? 'Choose a sample nearby area' : 'Choose a sample destination',
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: forest)),
              if (nearby) const Text('No GPS or live distance is used.'),
              for (final destination in Destination.values)
                ListTile(
                  title: Text(destination.label),
                  leading: const Icon(Icons.location_on_outlined),
                  trailing: current == destination ? const Icon(Icons.check) : null,
                  onTap: () => Navigator.pop(context, destination),
                ),
            ],
          ),
        ),
      ),
  );
}

class SearchSummary extends StatelessWidget {
  const SearchSummary({
    super.key, required this.controller, required this.onSearch,
  });
  final TravellerController controller;
  final VoidCallback onSearch;

  Future<void> chooseDestination(BuildContext context) async {
    final value = await chooseSampleDestination(context, controller.query.destination);
    if (context.mounted && value != null) controller.selectDestination(value);
  }

  Future<void> _chooseDates(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final query = controller.query;
    final start = query.checkIn;
    final end = query.checkOut;
    final last = today.add(const Duration(days: 365));
    final initial = start != null && end != null && !start.isBefore(today) &&
        !end.isAfter(last) ? DateTimeRange(start: start, end: end) : null;
    final value = await showDateRangePicker(context: context,
      firstDate: today, lastDate: last, initialDateRange: initial);
    if (context.mounted && value != null) {
      if (!controller.setDates(value.start, value.end)) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Check-out must be after check-in.')));
      }
    }
  }

  Future<void> _chooseParty(BuildContext context) async {
    var guests = controller.query.guests;
    var rooms = controller.query.rooms;
    final result = await showModalBottomSheet<(int, int)>(
      context: context, useSafeArea: true, isScrollControlled: true,
      builder: (context) => StatefulBuilder(builder: (context, setState) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Guests and rooms', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: forest)),
              _PartyRow(label: 'Guests', value: guests,
                minus: guests > rooms ? () => setState(() => guests--) : null,
                plus: guests < 12 ? () => setState(() => guests++) : null),
              _PartyRow(label: 'Rooms', value: rooms,
                minus: rooms > 1 ? () => setState(() => rooms--) : null,
                plus: rooms < 6 && rooms < guests ? () => setState(() => rooms++) : null),
              const SizedBox(height: 16),
              GoldButton('Apply', () => Navigator.pop(context, (guests, rooms)), dark: true),
            ],
          ),
        ),
      )),
    );
    if (context.mounted && result != null) controller.setParty(result.$1, result.$2);
  }

  @override
  Widget build(BuildContext context) {
    final query = controller.query;
    return Card(
      margin: EdgeInsets.zero, color: Colors.white, elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            ListTile(
              key: const ValueKey('choose-destination'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.location_on_outlined, color: forest),
              title: const Text('Destination', style: TextStyle(color: muted, fontSize: 12)),
              subtitle: Text(query.destination.label, style: const TextStyle(color: forest, fontWeight: FontWeight.w700)),
              trailing: const Icon(Icons.expand_more),
              onTap: () => chooseDestination(context),
            ),
            const Divider(height: 1),
            ListTile(
              key: const ValueKey('choose-dates'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.date_range_outlined, color: forest),
              title: const Text('Check-in / Check-out', style: TextStyle(color: muted, fontSize: 12)),
              subtitle: Text(query.checkIn == null ? 'Select dates' :
                '${_dateLabel(context, query.checkIn)} – ${_dateLabel(context, query.checkOut)}',
                style: const TextStyle(color: forest, fontWeight: FontWeight.w600)),
              trailing: const Icon(Icons.expand_more),
              onTap: () => _chooseDates(context),
            ),
            const Divider(height: 1),
            ListTile(
              key: const ValueKey('choose-party'),
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.people_outline, color: forest),
              title: const Text('Guests and rooms', style: TextStyle(color: muted, fontSize: 12)),
              subtitle: Text('${query.guests} guests · ${query.rooms} ${query.rooms == 1 ? 'room' : 'rooms'}',
                style: const TextStyle(color: forest, fontWeight: FontWeight.w600)),
              trailing: const Icon(Icons.expand_more),
              onTap: () => _chooseParty(context),
            ),
            const SizedBox(height: 8),
            GoldButton('Search stays', onSearch, dark: true),
          ],
        ),
      ),
    );
  }
}

class _PartyRow extends StatelessWidget {
  const _PartyRow({required this.label, required this.value, this.minus, this.plus});
  final String label;
  final int value;
  final VoidCallback? minus, plus;
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Text(label)),
    IconButton(tooltip: 'Fewer ${label.toLowerCase()}', onPressed: minus, icon: const Icon(Icons.remove_circle_outline)),
    Text('$value', style: const TextStyle(fontWeight: FontWeight.bold)),
    IconButton(tooltip: 'More ${label.toLowerCase()}', onPressed: plus, icon: const Icon(Icons.add_circle_outline)),
  ]);
}

/// A manually typed location, not GPS. Unknown cities return empty results.
class LocationSearch extends StatefulWidget {
  const LocationSearch({super.key, required this.controller});
  final TravellerController controller;

  @override
  State<LocationSearch> createState() => _LocationSearchState();
}

class _LocationSearchState extends State<LocationSearch> {
  late final TextEditingController _text;
  final _focus = FocusNode();
  late String _lastLocation;

  @override
  void initState() {
    super.initState();
    _lastLocation = widget.controller.query.location;
    _text = TextEditingController(text: _lastLocation);
    _focus.addListener(_changed);
  }

  void _changed() {
    if (mounted) setState(() {});
  }

  @override
  void didUpdateWidget(covariant LocationSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    final value = widget.controller.query.location;
    if (_lastLocation != value) {
      _lastLocation = value;
      _text.text = value;
    }
  }

  void _submit(String value) {
    widget.controller.searchLocation(value);
    _focus.unfocus();
  }

  @override
  void dispose() {
    _focus.removeListener(_changed);
    _focus.dispose();
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final matching = Destination.values.where((value) =>
      value.label.toLowerCase().contains(_text.text.trim().toLowerCase()));
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Row(children: [
              const Padding(padding: EdgeInsets.symmetric(horizontal: 8),
                child: Icon(Icons.location_on_outlined, color: forest)),
              Expanded(child: TextField(
                key: const ValueKey('location-input'),
                controller: _text, focusNode: _focus,
                textInputAction: TextInputAction.search,
                onSubmitted: _submit, onChanged: (_) => _changed(),
                decoration: const InputDecoration(
                  hintText: 'Search any city or destination',
                  border: InputBorder.none, enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none, filled: false,
                  contentPadding: EdgeInsets.symmetric(vertical: 12)),
                style: const TextStyle(color: forest, fontWeight: FontWeight.w600),
              )),
              IconButton(
                key: const ValueKey('submit-location'),
                tooltip: 'Search hotels', onPressed: () => _submit(_text.text),
                style: IconButton.styleFrom(backgroundColor: gold, foregroundColor: forest,
                  minimumSize: const Size(48, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                icon: const Icon(Icons.search),
              ),
            ]),
          ),
        ),
        if (_focus.hasFocus && matching.isNotEmpty)
          Material(
            color: mist, borderRadius: BorderRadius.circular(12),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              for (final destination in matching.take(5))
                ListTile(
                  title: Text(destination.label),
                  subtitle: Text('${widget.controller.hotels.where((h) => widget.controller.matchesLocation(h, destination.label)).length} demo stays'),
                  leading: const Icon(Icons.location_on_outlined),
                  onTap: () => _submit(destination.label),
                ),
            ]),
          ),
      ],
    );
  }
}

class DiscoveryFilterButton extends StatelessWidget {
  const DiscoveryFilterButton({super.key, required this.controller});
  final TravellerController controller;

  @override
  Widget build(BuildContext context) => FilledButton.tonalIcon(
    key: const ValueKey('explore-filters'),
    onPressed: () async {
      final result = await showModalBottomSheet<DiscoveryFilters>(
        context: context, useSafeArea: true, isScrollControlled: true,
        builder: (context) => _DiscoveryFilterSheet(initial: controller.query.filters),
      );
      if (context.mounted && result != null) controller.applyFilters(result);
    },
    style: FilledButton.styleFrom(backgroundColor: sage, foregroundColor: forest,
      minimumSize: const Size(0, 48),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    icon: const Icon(Icons.tune, size: 19),
    label: Text(controller.query.filters.count == 0
        ? 'Filters' : 'Filters (${controller.query.filters.count})'),
  );
}

class _DiscoveryFilterSheet extends StatefulWidget {
  const _DiscoveryFilterSheet({required this.initial});
  final DiscoveryFilters initial;

  @override
  State<_DiscoveryFilterSheet> createState() => _DiscoveryFilterSheetState();
}

class _DiscoveryFilterSheetState extends State<_DiscoveryFilterSheet> {
  late final _price = TextEditingController(text: widget.initial.maxPrice?.toString() ?? '');
  late double? _rating = widget.initial.minimumRating;
  late PropertyType? _type = widget.initial.propertyType;
  late bool _preview = widget.initial.photoPreview;
  late bool _parking = widget.initial.parking;
  String? _error;

  @override
  void dispose() {
    _price.dispose();
    super.dispose();
  }

  void _apply() {
    final price = int.tryParse(_price.text.trim());
    if (_price.text.trim().isNotEmpty && (price == null || price <= 0)) {
      setState(() => _error = 'Enter a positive PKR amount.');
      return;
    }
    Navigator.pop(context, DiscoveryFilters(maxPrice: price, minimumRating: _rating,
      propertyType: _type, photoPreview: _preview, parking: _parking));
  }

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Filter stays', style: TextStyle(fontFamily: 'serif', color: forest, fontSize: 26)),
          const SizedBox(height: 16),
          TextField(controller: _price, keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'Maximum price per night (PKR)',
              hintText: 'Any price', errorText: _error)),
          const SizedBox(height: 12),
          const Text('Minimum sample rating'),
          Wrap(spacing: 8, children: [
            for (final value in <double?>[null, 4, 4.5])
              ChoiceChip(label: Text(value == null ? 'Any' : '${value.toStringAsFixed(1)}+'),
                selected: _rating == value, onSelected: (_) => setState(() => _rating = value)),
          ]),
          const SizedBox(height: 12),
          const Text('Property type'),
          Wrap(spacing: 8, children: [
            for (final type in <PropertyType?>[null, ...PropertyType.values])
              ChoiceChip(label: Text(type?.label ?? 'Any'), selected: _type == type,
                onSelected: (_) => setState(() => _type = type)),
          ]),
          CheckboxListTile(contentPadding: EdgeInsets.zero,
            title: const Text('Room photo-angle preview'), value: _preview,
            onChanged: (value) => setState(() => _preview = value ?? false)),
          CheckboxListTile(contentPadding: EdgeInsets.zero,
            title: const Text('Parking'), value: _parking,
            onChanged: (value) => setState(() => _parking = value ?? false)),
          Row(children: [
            Expanded(child: OutlinedButton(
              onPressed: () => setState(() {
                _price.clear(); _rating = null; _type = null; _preview = false;
                _parking = false; _error = null;
              }), child: const Text('Reset'))),
            const SizedBox(width: 12),
            Expanded(child: GoldButton('Apply', _apply, dark: true)),
          ]),
        ],
      ),
    ),
  );
}
