const _arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

/// 4.8 -> ٤٫٨ , 150 -> ١٥٠
String arDigits(Object value) {
  final buffer = StringBuffer();
  for (final c in value.toString().runes) {
    if (c >= 48 && c <= 57) {
      buffer.write(_arabicDigits[c - 48]);
    } else if (c == 46) {
      buffer.write('٫');
    } else {
      buffer.writeCharCode(c);
    }
  }
  return buffer.toString();
}
