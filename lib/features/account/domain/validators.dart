import 'package:sanad/core/utils/arabic_digits.dart';

String? validateName(String? value) {
  final v = (value ?? '').trim();
  if (v.length < 2) return 'اكتب اسمك الكامل';
  return null;
}

// Egyptian mobile: 010 / 011 / 012 / 015 + 8 digits (11 digits total).
final RegExp _egyptianMobile = RegExp(r'^01[0125]\d{8}$');

String? validateEgyptianMobile(String? value) {
  final v = enDigits((value ?? '').trim());
  if (!_egyptianMobile.hasMatch(v)) return 'رقم الموبايل مش صحيح';
  return null;
}
