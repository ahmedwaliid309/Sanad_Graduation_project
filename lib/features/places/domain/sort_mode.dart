import 'package:sanad/features/places/domain/place.dart';

enum SortMode {
  nearest('الأقرب', 'مرتبة من الأقرب للأبعد'),
  topRated('الأعلى تقييمًا', 'مرتبة من الأعلى تقييمًا'),
  cheapest('الأرخص', 'مرتبة من الأرخص للأغلى');

  const SortMode(this.label, this.caption);
  final String label;
  final String caption;

  int compare(Place a, Place b) => switch (this) {
    SortMode.nearest => a.distanceKm.compareTo(b.distanceKm),
    SortMode.topRated => b.rating.compareTo(a.rating),
    SortMode.cheapest => (a.price ?? 1 << 30).compareTo(b.price ?? 1 << 30),
  };
}
