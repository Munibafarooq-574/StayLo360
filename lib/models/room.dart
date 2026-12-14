/// Illustrative inventory only; no live availability is checked.
class Room {
  const Room({
    required this.id,
    required this.name,
    required this.nightlyRate,
    required this.capacity,
    required this.image,
    this.sampleQuantity = 6,
  });

  final String id, name, image;
  final int nightlyRate, capacity, sampleQuantity;
}
