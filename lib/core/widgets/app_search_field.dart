import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({super.key, this.onTap});

  /// When set, the field is read-only and acts as a button (Home screen).
  final VoidCallback? onTap;

  static const _border = OutlineInputBorder(
    borderRadius: BorderRadius.all(Radius.circular(14)),
    borderSide: BorderSide(color: AppColors.border),
  );

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: onTap != null,
      onTap: onTap,
      textInputAction: TextInputAction.search,
      style: AppText.body,
      decoration: const InputDecoration(
        hintText: 'ابحث عن عيادة، صيدلية، حرفي…',
        hintStyle: TextStyle(fontSize: 12, color: AppColors.muted),
        filled: true,
        fillColor: Colors.white,
        isDense: true,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        suffixIcon: Icon(Icons.search, size: 20, color: AppColors.ink),
        border: _border,
        enabledBorder: _border,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
          borderSide: BorderSide(color: AppColors.primary),
        ),
      ),
    );
  }
}
