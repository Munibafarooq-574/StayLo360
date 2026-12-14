import 'package:flutter/foundation.dart';
import '../data/mock_hotels.dart';
import '../models/hotel.dart';
import '../models/booking.dart';
import '../models/search_query.dart';

class TravellerController extends ChangeNotifier {
  SearchQuery _query = const SearchQuery();
  final Set<String> _saved = {};
  final List<BookingDraft> _requests = [];
  List<BookingDraft> get requests => List.unmodifiable(_requests);
  SearchQuery get query => _query;
  List<Hotel> get hotels => mockHotels;
  List<Hotel> get savedHotels =>
      hotels.where((hotel) => _saved.contains(hotel.id)).toList(growable: false);
  bool isSaved(String id) => _saved.contains(id);

  bool matchesLocation(Hotel hotel, String location) {
    final query = location.trim().toLowerCase();
    return query.isEmpty ||
        hotel.destination.label.toLowerCase().contains(query) ||
        hotel.destination.region.toLowerCase().contains(query);
  }

  List<Hotel> get visibleHotels {
    final filters = _query.filters;
    final result = hotels.where((hotel) {
      if (!matchesLocation(hotel, _query.location) ||
          (filters.maxPrice != null && hotel.nightlyRate > filters.maxPrice!) ||
          (filters.minimumRating != null && hotel.rating < filters.minimumRating!) ||
          (filters.propertyType != null && hotel.type != filters.propertyType) ||
          (filters.photoPreview && !hotel.photoPreview) ||
          (filters.parking && !hotel.amenities.contains('Parking'))) {
        return false;
      }
      return switch (_query.category) {
        DiscoveryCategory.all => true,
        DiscoveryCategory.roomPreview => hotel.photoPreview,
        DiscoveryCategory.mountain => hotel.mountainView,
        DiscoveryCategory.budget => hotel.nightlyRate <= 4000,
      };
    }).toList();
    switch (_query.sort) {
      case HotelSort.recommended: break;
      case HotelSort.priceLow: result.sort((a, b) => a.nightlyRate.compareTo(b.nightlyRate));
      case HotelSort.priceHigh: result.sort((a, b) => b.nightlyRate.compareTo(a.nightlyRate));
      case HotelSort.highestRating: result.sort((a, b) => b.rating.compareTo(a.rating));
    }
    return List.unmodifiable(result);
  }

  void searchLocation(String value) {
    final location = value.trim();
    final match = Destination.values.where((d) => d.label.toLowerCase() == location.toLowerCase());
    _query = _query.copyWith(destination: match.isEmpty ? null : match.first, location: location);
    notifyListeners();
  }

  void applyFilters(DiscoveryFilters filters) {
    _query = _query.copyWith(filters: filters, category: DiscoveryCategory.all);
    notifyListeners();
  }

  void sortBy(HotelSort sort) {
    _query = _query.copyWith(sort: sort);
    notifyListeners();
  }

  bool submitDemo(BookingDraft draft) {
    if (!hotels.contains(draft.hotel) || draft.validate() != null || _requests.contains(draft)) return false;
    _requests.add(draft);
    notifyListeners();
    return true;
  }

  void selectDestination(Destination destination) {
    _query = _query.copyWith(destination: destination);
    notifyListeners();
  }

  void selectCategory(DiscoveryCategory category) {
    _query = _query.copyWith(category: category);
    notifyListeners();
  }

  bool setDates(DateTime start, DateTime end, {DateTime? today}) {
    final now = today ?? DateTime.now();
    final first = DateTime(start.year, start.month, start.day);
    final last = DateTime(end.year, end.month, end.day);
    if (first.isBefore(DateTime(now.year, now.month, now.day)) ||
        !last.isAfter(first)) {
      return false;
    }
    _query = _query.copyWith(checkIn: first, checkOut: last);
    notifyListeners();
    return true;
  }

  bool setParty(int guests, int rooms) {
    if (guests < 1 || guests > 12 || rooms < 1 || rooms > 6 || rooms > guests) {
      return false;
    }
    _query = _query.copyWith(guests: guests, rooms: rooms);
    notifyListeners();
    return true;
  }

  void toggleSaved(String id) {
    if (!hotels.any((hotel) => hotel.id == id)) return;
    if (!_saved.add(id)) {
      _saved.remove(id);
    }
    notifyListeners();
  }

  void resetFilters() {
    _query = _query.copyWith(
      destination: Destination.swat,
      category: DiscoveryCategory.all,
      filters: const DiscoveryFilters(),
      sort: HotelSort.recommended,
    );
    notifyListeners();
  }
}
