import 'package:flutter/foundation.dart';
import '../data/mock_hotels.dart';
import '../models/hotel.dart';
import '../models/search_query.dart';

class TravellerController extends ChangeNotifier {
  SearchQuery _query = const SearchQuery();
  final Set<String> _saved = {};
  SearchQuery get query => _query;
  List<Hotel> get hotels => mockHotels;
  List<Hotel> get savedHotels =>
      hotels.where((hotel) => _saved.contains(hotel.id)).toList(growable: false);
  bool isSaved(String id) => _saved.contains(id);

  List<Hotel> get visibleHotels => hotels.where((hotel) {
    if (_query.destination != Destination.swat &&
        hotel.destination != _query.destination) {
      return false;
    }
    return switch (_query.category) {
      DiscoveryCategory.all => true,
      DiscoveryCategory.roomPreview => hotel.photoPreview,
      DiscoveryCategory.mountain => hotel.mountainView,
      DiscoveryCategory.budget => hotel.nightlyRate <= 4000,
    };
  }).toList(growable: false);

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
    );
    notifyListeners();
  }
}
