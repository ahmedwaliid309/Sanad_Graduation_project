import 'package:flutter/foundation.dart';
import 'package:sanad/features/places/domain/place.dart';

enum CategoryFilter { all, clinics, pharmacies, craftsmen }

@immutable
class Filters {
  const Filters({
    this.category = CategoryFilter.all,
    this.maxDistanceKm = 10,
    this.minRating = 0,
    this.tier,
  });

  /// No restriction at all.
  static const none = Filters();

  /// Initial selection shown in the design (C02).
  static const design = Filters(
    maxDistanceKm: 3,
    minRating: 4,
    tier: PriceTier.medium,
  );

  final CategoryFilter category;
  final int maxDistanceKm;
  final double minRating;
  final PriceTier? tier;

  Filters copyWith({
    CategoryFilter? category,
    int? maxDistanceKm,
    double? minRating,
    PriceTier? tier,
  }) => Filters(
    category: category ?? this.category,
    maxDistanceKm: maxDistanceKm ?? this.maxDistanceKm,
    minRating: minRating ?? this.minRating,
    tier: tier ?? this.tier,
  );

  bool matches(Place p) {
    final categoryOk = switch (category) {
      CategoryFilter.all => true,
      CategoryFilter.clinics => p.kind == PlaceKind.clinic,
      CategoryFilter.pharmacies => p.kind == PlaceKind.pharmacy,
      CategoryFilter.craftsmen => false, // no craftsmen in mock data yet
    };
    return categoryOk &&
        p.distanceKm <= maxDistanceKm &&
        p.rating >= minRating &&
        (tier == null || p.tier == tier);
  }

  String get resultsTitle => switch (category) {
    CategoryFilter.all => 'نتائج قريبة',
    CategoryFilter.clinics => 'عيادات قريبة',
    CategoryFilter.pharmacies => 'صيدليات قريبة',
    CategoryFilter.craftsmen => 'حرفيين قريبين',
  };
}
