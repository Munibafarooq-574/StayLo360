import 'room.dart';

enum Destination {
  swat('Swat', 'Swat'),
  kalam('Kalam', 'Swat'),
  malamJabba('Malam Jabba', 'Swat'),
  bahrain('Bahrain', 'Swat'),
  mingora('Mingora', 'Swat'),
  naran('Naran', 'Kaghan'),
  hunza('Hunza', 'Gilgit-Baltistan');

  const Destination(this.label, this.region);
  final String label, region;
}

enum PropertyType {
  hotel('Hotel'),
  lodge('Lodge'),
  resort('Resort'),
  guesthouse('Guesthouse');

  const PropertyType(this.label);
  final String label;
}

class Hotel {
  const Hotel({
    required this.id,
    required this.name,
    required this.destination,
    required this.image,
    required this.mountainView,
    required this.photoPreview,
    required this.type,
    required this.amenities,
    required this.sampleRatings,
    required this.rooms,
  });

  final String id, name, image;
  final Destination destination;
  final bool mountainView, photoPreview;
  final PropertyType type;
  final List<String> amenities;
  final List<int> sampleRatings;
  final List<Room> rooms;

  int get nightlyRate => rooms.map((room) => room.nightlyRate)
      .reduce((a, b) => a < b ? a : b);
  double get rating => sampleRatings.isEmpty ? 0 :
      sampleRatings.reduce((a, b) => a + b) / sampleRatings.length;
  String get location => '${destination.label}, ${destination.region}';
}
