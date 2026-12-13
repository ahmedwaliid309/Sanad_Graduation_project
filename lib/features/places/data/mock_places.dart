import 'package:sanad/features/places/domain/place.dart';

// TODO: replace with a real repository (API) when the backend is ready.
const List<Place> kPlaces = [
  Place(
    id: 'c1',
    name: 'عيادة [الاسم]',
    kind: PlaceKind.clinic,
    rating: 4.8,
    distanceKm: 0.8,
    status: 'مفتوح الآن',
    tier: PriceTier.medium,
    price: 150,
  ),
  Place(
    id: 'c2',
    name: 'عيادة [الاسم]',
    kind: PlaceKind.clinic,
    rating: 4.5,
    distanceKm: 0.8,
    status: 'مفتوح الآن',
    tier: PriceTier.medium,
    price: 120,
  ),
  Place(
    id: 'c3',
    name: 'عيادة [الاسم]',
    kind: PlaceKind.clinic,
    rating: 4.7,
    distanceKm: 1.3,
    status: 'يفتح ٤ م',
    tier: PriceTier.high,
    price: 200,
  ),
  Place(
    id: 'c4',
    name: 'عيادة [الاسم]',
    kind: PlaceKind.clinic,
    rating: 4.2,
    distanceKm: 2.1,
    status: 'مفتوح الآن',
    tier: PriceTier.economy,
    price: 100,
  ),
  Place(
    id: 'c5',
    name: 'عيادة [الاسم]',
    kind: PlaceKind.clinic,
    rating: 4.6,
    distanceKm: 3.4,
    status: 'مفتوح الآن',
    tier: PriceTier.high,
    price: 180,
  ),
  Place(
    id: 'p1',
    name: 'صيدلية [الاسم]',
    kind: PlaceKind.pharmacy,
    rating: 4.6,
    distanceKm: 1.2,
    status: '٢٤ ساعة',
    tier: PriceTier.economy,
  ),
];

/// Home -> "الأقرب ليك": one clinic + one pharmacy.
final List<Place> kNearby = [kPlaces.first, kPlaces.last];
