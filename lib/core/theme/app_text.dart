import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

abstract final class AppText {
  static const hero = TextStyle(
    fontSize: 28,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    height: 1.25,
  );
  static const title = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
  );
  static const body = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
  );
  static const caption = TextStyle(fontSize: 12, color: AppColors.muted);
}
