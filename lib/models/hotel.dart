enum Destination {
  swat('Swat'),
  kalam('Kalam'),
  malamJabba('Malam Jabba'),
  bahrain('Bahrain'),
  mingora('Mingora');

  const Destination(this.label);
  final String label;
}

class Hotel {
  const Hotel({
    required this.id,
    required this.name,
    required this.destination,
    required this.nightlyRate,
    required this.image,
    required this.mountainView,
    required this.photoPreview,
  });

  final String id, name, image;
  final Destination destination;
  final int nightlyRate;
  final bool mountainView, photoPreview;
}
