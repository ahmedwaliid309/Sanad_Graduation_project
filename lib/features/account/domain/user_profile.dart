import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';

@immutable
class UserProfile {
  const UserProfile({
    required this.name,
    required this.phone,
    this.area,
    this.photo,
  });

  final String name;
  final String phone;
  final String? area;

  /// Profile picture. null = no picture (show the placeholder icon).
  /// TODO: upload to the backend and keep only a URL here.
  final ImageProvider? photo;
}
