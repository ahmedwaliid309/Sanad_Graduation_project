import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/features/account/domain/validators.dart';

void main() {
  group('validateEgyptianMobile', () {
    test('accepts 010 / 011 / 012 / 015 numbers', () {
      for (final n in [
        '01012345678',
        '01112345678',
        '01212345678',
        '01512345678',
      ]) {
        expect(validateEgyptianMobile(n), isNull, reason: n);
      }
    });

    test('accepts Arabic-Indic digits', () {
      expect(validateEgyptianMobile('٠١٠١٢٣٤٥٦٧٨'), isNull);
    });

    test('rejects wrong prefix, wrong length, letters and empty', () {
      for (final n in [
        '01312345678',
        '0101234567',
        '010123456789',
        '01xxxxxxxxx',
        '',
        '  ',
      ]) {
        expect(validateEgyptianMobile(n), isNotNull, reason: n);
      }
      expect(validateEgyptianMobile(null), isNotNull);
    });
  });

  group('validateName', () {
    test('requires at least 2 characters after trimming', () {
      expect(validateName('أحمد'), isNull);
      expect(validateName(' ا '), isNotNull);
      expect(validateName(''), isNotNull);
      expect(validateName(null), isNotNull);
    });
  });
}
