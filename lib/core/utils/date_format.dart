import 'package:sanad/core/utils/arabic_digits.dart';

String _two(int n) => n.toString().padLeft(2, '0');

/// 15/12/2026 -> ١٥/١٢/٢٠٢٦
String formatDate(DateTime d) =>
    arDigits('${_two(d.day)}/${_two(d.month)}/${d.year}');

/// 16:05 -> ٠٤:٠٥ م   |   00:00 -> ١٢:٠٠ ص
String formatTime(DateTime d) {
  final hour12 = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final suffix = d.hour >= 12 ? 'م' : 'ص';
  return '${arDigits('${_two(hour12)}:${_two(d.minute)}')} $suffix';
}

String formatDateTime(DateTime d) => '${formatDate(d)} · ${formatTime(d)}';
