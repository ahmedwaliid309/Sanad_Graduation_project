import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/features/places/data/mock_places.dart';
import 'package:sanad/features/places/domain/filters.dart';

void main() {
  test('Filters.none matches every place', () {
    expect(kPlaces.where(Filters.none.matches).length, kPlaces.length);
  });

  test('design defaults keep only close, high-rated, medium-price places', () {
    final ids = kPlaces.where(Filters.design.matches).map((p) => p.id);
    expect(ids, ['c1', 'c2']);
  });

  test('craftsmen category has no mock results', () {
    const f = Filters(category: CategoryFilter.craftsmen);
    expect(kPlaces.where(f.matches), isEmpty);
  });
}
