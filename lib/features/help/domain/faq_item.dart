import 'package:flutter/foundation.dart';

@immutable
class FaqItem {
  const FaqItem({required this.question, required this.answer});

  final String question;
  final String answer;
}
