import 'package:flutter/foundation.dart';
import 'package:sanad/features/places/domain/place.dart';

@immutable
class BookingRequest {
  const BookingRequest({
    required this.place,
    required this.service,
    required this.dateTime,
    required this.notes,
  });

  final Place place;
  final ServiceItem service;
  final DateTime dateTime;
  final String notes;

  int get total => service.price;
}
