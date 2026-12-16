import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

/// Compact switch matching the design (blue when on, pale when off).
/// Pass `onChanged: null` to show it disabled.
/// Forced LTR so "on" = thumb on the right, exactly like the Figma.
class AppSwitch extends StatelessWidget {
  const AppSwitch({super.key, required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool>? onChanged;

  static const _offTrack = Color(0xFFDDE3F0);
  static const _disabledTrack = Color(0xFFEEF1F7);
  static const _disabledThumb = Color(0xFFC9D1E3);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SizedBox(
        width: 42,
        height: 26,
        child: FittedBox(
          child: Switch(
            value: value,
            onChanged: onChanged,
            thumbColor: WidgetStateProperty.resolveWith<Color>(
              (states) => states.contains(WidgetState.disabled)
                  ? _disabledThumb
                  : Colors.white,
            ),
            trackColor: WidgetStateProperty.resolveWith<Color>((states) {
              if (states.contains(WidgetState.disabled)) {
                return _disabledTrack;
              }
              return states.contains(WidgetState.selected)
                  ? AppColors.primary
                  : _offTrack;
            }),
            trackOutlineColor: const WidgetStatePropertyAll(Colors.transparent),
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
    );
  }
}
