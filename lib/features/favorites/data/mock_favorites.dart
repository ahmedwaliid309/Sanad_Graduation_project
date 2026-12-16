import 'package:sanad/features/places/data/mock_places.dart';
import 'package:sanad/features/places/domain/place.dart';

// TODO: replace with the user's real favorites (backend / local storage).
const Set<String> _favoriteIds = {'c1', 'p1', 'w1', 'w2'};

final List<Place> kFavorites = kPlaces
    .where((p) => _favoriteIds.contains(p.id))
    .toList();
