import 'hotel.dart';
import 'room.dart';

/// A local preview only; it does not reserve a room or charge a customer.
class BookingDraft {
  const BookingDraft({
    required this.hotel,
    required this.room,
    required this.checkIn,
    required this.checkOut,
    required this.guests,
    required this.quantity,
    this.notes = '',
  });

  final Hotel hotel;
  final Room room;
  final DateTime? checkIn, checkOut;
  final int guests, quantity;
  final String notes;

  static DateTime day(DateTime date) => DateTime.utc(date.year, date.month, date.day);

  String? validate({DateTime? today}) {
    final start = checkIn;
    final end = checkOut;
    if (start == null || end == null || day(start).isBefore(day(today ?? DateTime.now())) ||
        !day(end).isAfter(day(start))) {
      return 'Choose valid check-in and check-out dates.';
    }
    if (!hotel.rooms.contains(room) || room.nightlyRate <= 0 || room.capacity <= 0) {
      return 'Choose a valid sample room.';
    }
    if (guests < 1 || guests > 12 || quantity < 1 || quantity > 6 || quantity > guests) {
      return 'Choose 1–12 guests and 1–6 rooms, with at least one guest per room.';
    }
    if (quantity > room.sampleQuantity) {
      return 'Only ${room.sampleQuantity} rooms of this category are in the demo inventory.';
    }
    if (guests > room.capacity * quantity) {
      return 'This room fits ${room.capacity} guests. Increase rooms or select a larger room.';
    }
    if (notes.length > 300) return 'Use at most 300 characters for notes.';
    return null;
  }

  PriceQuote? quote({DateTime? today}) {
    if (validate(today: today) != null) return null;
    return PriceQuote(
      nightlyRate: room.nightlyRate,
      nights: day(checkOut!).difference(day(checkIn!)).inDays,
      quantity: quantity,
    );
  }
}

class PriceQuote {
  const PriceQuote({required this.nightlyRate, required this.nights, required this.quantity});
  final int nightlyRate, nights, quantity;
  int get total => nightlyRate * nights * quantity;
}
