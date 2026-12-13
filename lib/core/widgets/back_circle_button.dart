import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';

/// White circular back button used in headers and over maps/images.
class BackCircleButton extends StatelessWidget {
  const BackCircleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'رجوع',
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          onTap: () => Navigator.of(context).maybePop(),
          child: const SizedBox.square(
            dimension: 40,
            child: Icon(
              Icons.chevron_left,
              size: 22,
              color: AppColors.ink,
              textDirection: TextDirection.ltr, // keep "‹" like the design
            ),
          ),
        ),
      ),
    );
  }
}
