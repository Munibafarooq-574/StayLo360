import 'package:material_ui/material_ui.dart';
import '../../core/theme.dart';
import '../../models/booking.dart';
import '../../models/hotel.dart';
import '../../models/room.dart';
import '../../widgets/hotel_card.dart';
import '../../widgets/motion.dart';

enum _Step { room, plan, review, saved }

/// T01's small, single-category booking preview. The full booking routes,
/// payment, actual availability and reservation management are not included.
class BookingPreviewSheet extends StatefulWidget {
  const BookingPreviewSheet({super.key, required this.hotel, required this.onSubmit});
  final Hotel hotel;
  final bool Function(BookingDraft) onSubmit;

  @override
  State<BookingPreviewSheet> createState() => _BookingPreviewSheetState();
}

class _BookingPreviewSheetState extends State<BookingPreviewSheet> {
  _Step _step = _Step.room;
  Room? _room;
  DateTime? _start, _end;
  final _guests = TextEditingController(text: '2');
  final _rooms = TextEditingController(text: '1');
  final _notes = TextEditingController();
  BookingDraft? _review;
  String? _error;
  bool _submitting = false;

  @override
  void dispose() {
    _guests.dispose(); _rooms.dispose(); _notes.dispose();
    super.dispose();
  }

  BookingDraft get _draft => BookingDraft(hotel: widget.hotel, room: _room!,
    checkIn: _start, checkOut: _end, guests: int.tryParse(_guests.text) ?? 0,
    quantity: int.tryParse(_rooms.text) ?? 0, notes: _notes.text.trim());

  void _choose(Room room) => setState(() {
    _room = room;
    _step = _Step.plan;
    _error = null;
    _review = null;
  });

  void _back() => setState(() {
    _error = null;
    _step = switch (_step) {
      _Step.plan => _Step.room,
      _Step.review => _Step.plan,
      _ => _step,
    };
  });

  Future<void> _pickDate(bool checkIn) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final first = checkIn || _start == null ? today : _start!.add(const Duration(days: 1));
    // Allow a checkout even if check-in is at the end of the selection horizon.
    final last = today.add(Duration(days: checkIn ? 365 : 366));
    final existing = checkIn ? _start : _end;
    final date = await showDatePicker(
      context: context, firstDate: first, lastDate: last,
      initialDate: existing != null && !existing.isBefore(first) && !existing.isAfter(last)
        ? existing : first,
    );
    if (!mounted || date == null) return;
    setState(() {
      if (checkIn) {
        _start = date;
        if (_end != null && !_end!.isAfter(date)) _end = null;
      } else {
        _end = date;
      }
      _error = null;
    });
  }

  void _reviewRequest() {
    final draft = _draft;
    final error = draft.validate();
    setState(() {
      _error = error;
      if (error == null) {
        _review = draft;
        _step = _Step.review;
      }
    });
  }

  void _submit() {
    if (_submitting || _review == null) return;
    setState(() => _submitting = true);
    final passed = widget.onSubmit(_review!);
    if (!mounted) return;
    setState(() {
      _submitting = false;
      if (passed) {
        _step = _Step.saved;
        _error = null;
      } else {
        _error = 'The demo request could not be saved. Check your dates and room.';
      }
    });
  }

  String _date(DateTime? value) => value == null ? 'Select date' :
      MaterialLocalizations.of(context).formatShortDate(value);

  Widget _photo(String file, {double height = 172}) => SizedBox(
    height: height, child: ClipRRect(
      borderRadius: const BorderRadius.only(topLeft: Radius.circular(35),
        topRight: Radius.circular(12), bottomLeft: Radius.circular(12), bottomRight: Radius.circular(12)),
      child: HotelPhoto(image: file, label: 'Illustrative property or room photograph'),
    ),
  );

  List<Widget> _roomPicker() => [
    _photo(widget.hotel.image),
    const SizedBox(height: 14),
    Text(widget.hotel.name, style: const TextStyle(fontFamily: 'serif', color: forest, fontSize: 24)),
    Text('${widget.hotel.location} · ${widget.hotel.rating.toStringAsFixed(1)} (${widget.hotel.sampleRatings.length} sample reviews)',
      style: const TextStyle(color: muted, fontSize: 12)),
    const SizedBox(height: 16),
    const Text('Pick a room that suits your stay.'),
    const SizedBox(height: 8),
    for (final room in widget.hotel.rooms)
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Material(
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: sage)),
          child: InkWell(
            key: ValueKey('room-${room.id}'),
            borderRadius: BorderRadius.circular(12),
            onTap: room.sampleQuantity > 0 ? () => _choose(room) : null,
            child: Padding(padding: const EdgeInsets.all(10), child: Row(children: [
              SizedBox(width: 82, height: 84,
                child: ClipRRect(borderRadius: BorderRadius.circular(10),
                  child: Image.asset(assets + room.image, fit: BoxFit.cover,
                    semanticLabel: 'Illustrative ${room.name}',
                    errorBuilder: (_, error, stack) => const ColoredBox(color: sage)))),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(room.name, style: const TextStyle(color: forest, fontWeight: FontWeight.w700)),
                Text('Up to ${room.capacity} guests per room',
                  style: const TextStyle(color: muted, fontSize: 12)),
                Text(nightlyPrice(room.nightlyRate),
                  style: const TextStyle(color: forest, fontWeight: FontWeight.w700)),
                if (room.sampleQuantity == 0) const Text('Not in demo inventory'),
              ])),
              const Icon(Icons.arrow_forward, color: forest),
            ])),
          ),
        ),
      ),
    const Text('All rooms and photographs are illustrative demo inventory.',
      style: TextStyle(color: muted, fontSize: 12)),
  ];

  Widget _dateField(String label, DateTime? date, bool checkIn) => OutlinedButton(
    key: ValueKey(checkIn ? 'booking-checkin' : 'booking-checkout'),
    onPressed: () => _pickDate(checkIn),
    style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(12),
      minimumSize: const Size(0, 62), foregroundColor: forest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(color: muted, fontSize: 12)),
      Text(_date(date), style: const TextStyle(fontWeight: FontWeight.w700)),
    ]),
  );

  Widget _field(String label, TextEditingController controller, String key) => TextField(
    key: ValueKey(key), controller: controller, keyboardType: TextInputType.number,
    decoration: InputDecoration(labelText: label),
    onChanged: (_) => setState(() => _error = null),
  );

  Widget _total(PriceQuote? quote) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: forest, borderRadius: BorderRadius.circular(13)),
    child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(quote == null ? 'Select valid stay details' : '${quote.nights} nights × ${quote.quantity} rooms',
          style: const TextStyle(color: sage, fontSize: 11)),
        const Text('Estimated total', style: TextStyle(color: mist)),
      ])),
      Flexible(child: Text(quote == null ? '—' : pkr(quote.total), textAlign: TextAlign.end,
        style: const TextStyle(color: mist, fontSize: 20, fontWeight: FontWeight.w700))),
    ]),
  );

  List<Widget> _plan() {
    final room = _room!;
    final quote = _draft.quote();
    return [
      Align(alignment: Alignment.centerLeft, child: TextButton(onPressed: _back,
        child: const Text('← Change room'))),
      Container(padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          SizedBox(width: 76, height: 68, child: ClipRRect(borderRadius: BorderRadius.circular(9),
            child: Image.asset(assets + room.image, fit: BoxFit.cover,
              errorBuilder: (_, error, stack) => const ColoredBox(color: forest)))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(room.name, style: const TextStyle(color: forest, fontWeight: FontWeight.w700)),
            Text(widget.hotel.name, style: const TextStyle(fontSize: 12)),
            Text('${nightlyPrice(room.nightlyRate)} · ${room.capacity} guests per room',
              style: const TextStyle(fontSize: 11, color: muted)),
          ])),
        ]),
      ),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: _dateField('Check-in', _start, true)),
        const SizedBox(width: 10),
        Expanded(child: _dateField('Check-out', _end, false)),
      ]),
      const SizedBox(height: 12),
      Row(children: [
        Expanded(child: _field('Guests', _guests, 'booking-guests')),
        const SizedBox(width: 10),
        Expanded(child: _field('Number of rooms', _rooms, 'booking-rooms')),
      ]),
      const SizedBox(height: 16),
      TextField(key: const ValueKey('booking-notes'), controller: _notes,
        maxLength: 300, minLines: 2, maxLines: 4,
        decoration: const InputDecoration(labelText: 'Special requests (optional)',
          hintText: 'E.g. quiet room or late arrival'),
        onChanged: (_) => setState(() => _error = null)),
      if (_error != null) Text(_error!, style: const TextStyle(color: validationError)),
      const SizedBox(height: 12),
      _total(quote),
      const SizedBox(height: 8),
      const Text('Demo estimate only. No payment, live availability or real reservation.',
        style: TextStyle(color: muted, fontSize: 12)),
      const SizedBox(height: 12),
      GoldButton('Review request', _reviewRequest, dark: true),
    ];
  }

  Widget _summary(BookingDraft draft) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: sage, borderRadius: BorderRadius.circular(12)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final entry in [
        ('Hotel', draft.hotel.name), ('Room', draft.room.name),
        ('Check-in', _date(draft.checkIn)), ('Check-out', _date(draft.checkOut)),
        ('Guests / rooms', '${draft.guests} / ${draft.quantity}'),
        if (draft.notes.isNotEmpty) ('Notes', draft.notes),
      ]) Padding(padding: const EdgeInsets.only(bottom: 8), child: Row(
        crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(child: Text(entry.$1)),
          const SizedBox(width: 8),
          Expanded(child: Text(entry.$2, textAlign: TextAlign.end,
            style: const TextStyle(color: forest, fontWeight: FontWeight.w700))),
        ],
      )),
    ]),
  );

  List<Widget> _reviewContent(bool saved) => [
    if (saved) const Text('Your stay details were saved in this demo session. No hotel was contacted.')
    else const Text('This is a simulated request, not a confirmed reservation.'),
    const SizedBox(height: 12),
    _summary(_review!),
    const SizedBox(height: 12),
    _total(_review!.quote()),
    if (_error != null) Text(_error!, style: const TextStyle(color: validationError)),
    const SizedBox(height: 16),
    if (saved) GoldButton('Back to Explore', () => Navigator.pop(context), dark: true)
    else Row(children: [
      Expanded(child: OutlinedButton(onPressed: _back, child: const Text('Edit'))),
      const SizedBox(width: 10),
      Expanded(child: GoldButton('Submit demo', _submitting ? null : _submit, dark: true)),
    ]),
  ];

  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      key: ValueKey(_step),
      padding: EdgeInsets.fromLTRB(20, 16, 20, 24 + MediaQuery.viewInsetsOf(context).bottom),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(children: [
            Expanded(child: Text(switch (_step) {
              _Step.room => 'Choose your room',
              _Step.plan => 'Plan your stay',
              _Step.review => 'Review your request',
              _Step.saved => 'Demo request saved',
            }, style: const TextStyle(fontFamily: 'serif', color: forest, fontSize: 26))),
            IconButton(tooltip: 'Close', onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.close)),
          ]),
          const SizedBox(height: 12),
          ...(switch (_step) {
            _Step.room => _roomPicker(),
            _Step.plan => _plan(),
            _Step.review => _reviewContent(false),
            _Step.saved => _reviewContent(true),
          }),
        ],
      ),
    ),
  );
}
