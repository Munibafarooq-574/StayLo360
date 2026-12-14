import 'package:material_ui/material_ui.dart';
import '../controllers/traveller_controller.dart';
import '../core/theme.dart';
import '../models/hotel.dart';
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
