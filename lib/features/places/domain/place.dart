import 'package:flutter/foundation.dart';

enum PlaceKind { clinic, pharmacy, craftsman }

enum PriceTier { economy, medium, high }

const String kAboutPlaceholder =
    'وصف مختصر عن النشاط وساعات العمل والتخصصات، بيتكتب هنا من مقدم الخدمة.';

@immutable
class ServiceItem {
  const ServiceItem({required this.name, required this.price});

  final String name;
  final int price;
}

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
    this.specialty = '',
    this.about = kAboutPlaceholder,
    this.services = const [],
  });

  final String id;
  final String name;
  final PlaceKind kind;
  final double rating;
  final double distanceKm;
  final String status;
  final PriceTier tier;
  final int? price;
  final String specialty;
  final String about;
  final List<ServiceItem> services;
}
