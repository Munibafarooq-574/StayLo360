import 'hotel.dart';

enum DiscoveryCategory { all, roomPreview, mountain, budget }

class SearchQuery {
  const SearchQuery({
    this.destination = Destination.swat,
    this.checkIn,
    this.checkOut,
    this.guests = 2,
    this.rooms = 1,
    this.category = DiscoveryCategory.all,
  });

  final Destination destination;
  final DateTime? checkIn, checkOut;
  final int guests, rooms;
  final DiscoveryCategory category;

  SearchQuery copyWith({
    Destination? destination,
    DateTime? checkIn,
    DateTime? checkOut,
    int? guests,
    int? rooms,
    DiscoveryCategory? category,
  }) => SearchQuery(
    destination: destination ?? this.destination,
    checkIn: checkIn ?? this.checkIn,
    checkOut: checkOut ?? this.checkOut,
    guests: guests ?? this.guests,
    rooms: rooms ?? this.rooms,
    category: category ?? this.category,
  );
}
