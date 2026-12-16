import 'package:flutter/foundation.dart';

enum NotificationKind { accepted, onTheWay, rate, offer }

@immutable
class AppNotification {
  const AppNotification({
    required this.kind,
    required this.title,
    required this.body,
    required this.time,
  });

  final NotificationKind kind;
  final String title;
  final String body;

  /// Already formatted ("منذ ٥ دقايق", "أمس"). TODO: compute from a DateTime.
  final String time;
}
