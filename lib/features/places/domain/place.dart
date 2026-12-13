import 'package:flutter/foundation.dart';

enum PlaceKind { clinic, pharmacy }

enum PriceTier { economy, medium, high }

@immutable
class Place {
  const Place({
    required this.id,
    required this.name,
    required this.kind,
    required this.rating,
    required this.distanceKm,
    required this.status,
    required this.tier,
    this.price,
  });

  final String id;
  final String name;
  final PlaceKind kind;
  final double rating;
  final double distanceKm;
  final String status;
  final PriceTier tier;
  final int? price;
}
