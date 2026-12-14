import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/features/booking/domain/booking_request.dart';
import 'package:sanad/features/places/data/mock_places.dart';

void main() {
  test('every mock place has at least one bookable service', () {
    for (final place in kPlaces) {
      expect(place.services, isNotEmpty, reason: place.id);
    }
  });

  test('clinic price matches its first service (the "كشف" price)', () {
    for (final place in kPlaces.where((p) => p.price != null)) {
      expect(place.services.first.price, place.price, reason: place.id);
    }
  });

  test('booking total equals the selected service price', () {
    final place = kPlaces.first;
    final service = place.services.last;
    final request = BookingRequest(
      place: place,
      service: service,
      dateTime: DateTime(2026, 12, 20, 10),
      notes: '',
    );
    expect(request.total, service.price);
  });
}
