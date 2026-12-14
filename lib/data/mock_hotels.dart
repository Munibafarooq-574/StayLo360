import '../models/hotel.dart';

// Fictional properties, illustrative existing StayLo images and sample PKR rates.
const mockHotels = [
  Hotel(
    id: 'kalam-escape',
    name: 'Mountain Escape Lodge',
    destination: Destination.kalam,
    nightlyRate: 6500,
    image: 'swat-lodge.jpg',
    mountainView: true,
    photoPreview: true,
  ),
  Hotel(
    id: 'mingora-retreat',
    name: 'Valley Haven',
    destination: Destination.mingora,
    nightlyRate: 3800,
    image: 'role-partner.jpg',
    mountainView: false,
    photoPreview: false,
  ),
  Hotel(
    id: 'malam-pines',
    name: 'Pine Ridge Retreat',
    destination: Destination.malamJabba,
    nightlyRate: 5200,
    image: 'room-window.jpg',
    mountainView: true,
    photoPreview: true,
  ),
  Hotel(
    id: 'bahrain-river',
    name: 'Riverlight Stay',
    destination: Destination.bahrain,
    nightlyRate: 3900,
    image: 'room-bed.jpg',
    mountainView: true,
    photoPreview: false,
  ),
];
