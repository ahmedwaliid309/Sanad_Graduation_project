import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/theme/app_text.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        _Logo(), // right side in RTL
        Spacer(),
        _LocationPill(), // left side in RTL
      ],
    );
  }
}

/// Placeholder wordmark — swap with your SVG/PNG logo.
class _Logo extends StatelessWidget {
  const _Logo();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'سند',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.w900,
            color: AppColors.primary,
            height: 1,
          ),
        ),
        Text(
          'بنوصلك لمساعدك',
          style: TextStyle(fontSize: 8, color: AppColors.primary),
        ),
      ],
    );
  }
}

class _LocationPill extends StatelessWidget {
  const _LocationPill();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: ShapeDecoration(color: Colors.white, shape: StadiumBorder()),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_on_outlined,
              size: 16,
              color: AppColors.primary,
            ),
            SizedBox(width: 4),
            Text('قريب منك', style: AppText.body),
          ],
        ),
      ),
    );
  }
}
