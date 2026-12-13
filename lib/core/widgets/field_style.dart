import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

const kFieldBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(14)),
  borderSide: BorderSide(color: AppColors.border),
);

const kFieldFocusedBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(14)),
  borderSide: BorderSide(color: AppColors.primary),
);
