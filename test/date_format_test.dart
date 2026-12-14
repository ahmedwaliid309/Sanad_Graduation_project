import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/core/utils/date_format.dart';

void main() {
  test('formatDate uses Arabic digits and 2-digit day/month', () {
    expect(formatDate(DateTime(2026, 12, 5)), '٠٥/١٢/٢٠٢٦');
  });

  test('formatTime handles PM, AM, midnight and noon', () {
    expect(formatTime(DateTime(2026, 12, 15, 16, 5)), '٠٤:٠٥ م');
    expect(formatTime(DateTime(2026, 12, 15, 9, 30)), '٠٩:٣٠ ص');
    expect(formatTime(DateTime(2026, 12, 15, 0, 0)), '١٢:٠٠ ص');
    expect(formatTime(DateTime(2026, 12, 15, 12, 0)), '١٢:٠٠ م');
  });

  test('formatDateTime joins date and time', () {
    expect(
      formatDateTime(DateTime(2026, 12, 15, 16, 5)),
      '١٥/١٢/٢٠٢٦ · ٠٤:٠٥ م',
    );
  });
}
