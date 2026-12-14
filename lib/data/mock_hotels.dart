import '../models/hotel.dart';
import '../models/room.dart';

// Fictional properties, illustrative existing StayLo photos and sample PKR rates.
const mockHotels = [
  Hotel(
    id: 'kalam-escape', name: 'Mountain Escape Lodge',
    destination: Destination.kalam, image: 'swat-lodge.jpg',
    mountainView: true, photoPreview: true, type: PropertyType.lodge,
    amenities: ['Wi-Fi', 'Mountain view', 'Parking'],
    sampleRatings: [5, 5, 4, 5, 4, 5, 5, 4, 5, 5],
    rooms: [
      Room(id: 'kalam-standard', name: 'Standard room', nightlyRate: 6500, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'kalam-suite', name: 'Mountain suite', nightlyRate: 9200, capacity: 4, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
  Hotel(
    id: 'mingora-retreat', name: 'Valley Haven',
    destination: Destination.mingora, image: 'role-partner.jpg',
    mountainView: false, photoPreview: false, type: PropertyType.hotel,
    amenities: ['Wi-Fi', 'Parking'], sampleRatings: [4, 4, 5, 4, 5, 4, 4, 5],
    rooms: [
      Room(id: 'mingora-standard', name: 'Standard room', nightlyRate: 3800, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'mingora-family', name: 'Family room', nightlyRate: 5800, capacity: 4, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
  Hotel(
    id: 'malam-pines', name: 'Pine Ridge Retreat',
    destination: Destination.malamJabba, image: 'room-window.jpg',
    mountainView: true, photoPreview: true, type: PropertyType.resort,
    amenities: ['Wi-Fi', 'Mountain view'], sampleRatings: [5, 5, 4, 5, 5, 4],
    rooms: [
      Room(id: 'malam-double', name: 'Double room', nightlyRate: 5200, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'malam-suite', name: 'Panoramic suite', nightlyRate: 8500, capacity: 3, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
  Hotel(
    id: 'bahrain-river', name: 'Riverlight Stay',
    destination: Destination.bahrain, image: 'room-bed.jpg',
    mountainView: true, photoPreview: false, type: PropertyType.guesthouse,
    amenities: ['Wi-Fi', 'Mountain view'], sampleRatings: [4, 5, 4, 4, 5],
    rooms: [
      Room(id: 'bahrain-double', name: 'Double room', nightlyRate: 3900, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'bahrain-family', name: 'Family room', nightlyRate: 6000, capacity: 4, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
  Hotel(
    id: 'naran-meadow', name: 'Alpine Meadow Retreat',
    destination: Destination.naran, image: 'role-partner.jpg',
    mountainView: true, photoPreview: true, type: PropertyType.lodge,
    amenities: ['Wi-Fi', 'Parking', 'Mountain view'], sampleRatings: [4, 5, 5, 4, 5],
    rooms: [
      Room(id: 'naran-double', name: 'Garden double', nightlyRate: 7100, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'naran-suite', name: 'Family suite', nightlyRate: 10300, capacity: 4, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
  Hotel(
    id: 'hunza-grove', name: 'Apricot Grove Stay',
    destination: Destination.hunza, image: 'swat-lodge.jpg',
    mountainView: true, photoPreview: false, type: PropertyType.guesthouse,
    amenities: ['Wi-Fi', 'Mountain view'], sampleRatings: [5, 4, 5, 5, 4],
    rooms: [
      Room(id: 'hunza-double', name: 'Valley double', nightlyRate: 5700, capacity: 2, image: 'room-bed.jpg'),
      Room(id: 'hunza-suite', name: 'Terrace suite', nightlyRate: 7900, capacity: 3, image: 'room-360.jpg', sampleQuantity: 3),
    ],
  ),
];
