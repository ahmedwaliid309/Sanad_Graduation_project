import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/core/utils/arabic_digits.dart';

void main() {
  test('converts digits and decimal point', () {
    expect(arDigits(4.8), '٤٫٨');
    expect(arDigits(150), '١٥٠');
    expect(arDigits('0.8'), '٠٫٨');
  });
}
