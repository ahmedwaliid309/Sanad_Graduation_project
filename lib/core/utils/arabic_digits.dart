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

/// ٠١٠١٢٣ -> 010123 (Arabic-Indic and Persian digits -> ASCII).
/// Use before validating / saving numbers typed by the user.
String enDigits(String value) {
  final buffer = StringBuffer();
  for (final c in value.runes) {
    if (c >= 0x0660 && c <= 0x0669) {
      buffer.writeCharCode(c - 0x0660 + 48);
    } else if (c >= 0x06F0 && c <= 0x06F9) {
      buffer.writeCharCode(c - 0x06F0 + 48);
    } else {
      buffer.writeCharCode(c);
    }
  }
  return buffer.toString();
}
