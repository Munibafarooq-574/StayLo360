import 'hotel.dart';

enum DiscoveryCategory { all, roomPreview, mountain, budget }
enum HotelSort { recommended, priceLow, priceHigh, highestRating }

class DiscoveryFilters {
  const DiscoveryFilters({
    this.maxPrice,
    this.minimumRating,
    this.propertyType,
    this.photoPreview = false,
    this.parking = false,
  });

  final int? maxPrice;
  final double? minimumRating;
  final PropertyType? propertyType;
  final bool photoPreview, parking;

  int get count => [
    maxPrice != null, minimumRating != null, propertyType != null,
    photoPreview, parking,
  ].where((value) => value).length;
}

class SearchQuery {
  const SearchQuery({
    this.destination = Destination.swat,
    this.location = 'Swat',
    this.checkIn,
    this.checkOut,
    this.guests = 2,
    this.rooms = 1,
    this.category = DiscoveryCategory.all,
    this.filters = const DiscoveryFilters(),
    this.sort = HotelSort.recommended,
  });

  final Destination destination;
  final String location;
  final DateTime? checkIn, checkOut;
  final int guests, rooms;
  final DiscoveryCategory category;
  final DiscoveryFilters filters;
  final HotelSort sort;

  SearchQuery copyWith({
    Destination? destination,
    String? location,
    DateTime? checkIn,
    DateTime? checkOut,
    int? guests,
    int? rooms,
    DiscoveryCategory? category,
    DiscoveryFilters? filters,
    HotelSort? sort,
  }) => SearchQuery(
    destination: destination ?? this.destination,
    location: location ?? (destination != null ? destination.label : this.location),
    checkIn: checkIn ?? this.checkIn,
    checkOut: checkOut ?? this.checkOut,
    guests: guests ?? this.guests,
    rooms: rooms ?? this.rooms,
    category: category ?? this.category,
    filters: filters ?? this.filters,
    sort: sort ?? this.sort,
  );
}
