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

const kFieldErrorBorder = OutlineInputBorder(
  borderRadius: BorderRadius.all(Radius.circular(14)),
  borderSide: BorderSide(color: AppColors.danger),
);

/// Shared look for every text field in forms.
InputDecoration appFieldDecoration({String? hint}) {
  return InputDecoration(
    hintText: hint,
    hintStyle: const TextStyle(fontSize: 12, color: AppColors.muted),
    errorStyle: const TextStyle(fontSize: 11, color: AppColors.danger),
    filled: true,
    fillColor: Colors.white,
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: kFieldBorder,
    enabledBorder: kFieldBorder,
    focusedBorder: kFieldFocusedBorder,
    errorBorder: kFieldErrorBorder,
    focusedErrorBorder: kFieldErrorBorder,
  );
}
