import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/core/utils/arabic_digits.dart';

void main() {
  test('arDigits converts digits and decimal point', () {
    expect(arDigits(4.8), '٤٫٨');
    expect(arDigits(150), '١٥٠');
    expect(arDigits('0.8'), '٠٫٨');
  });

  test('enDigits converts Arabic-Indic and Persian digits to ASCII', () {
    expect(enDigits('٠١٠١٢٣٤٥٦٧٨'), '01012345678');
    expect(enDigits('۰۱۲'), '012');
    expect(enDigits('abc 123'), 'abc 123');
  });
}
