import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';

/// Bell button in the Home header (next to the "قريب منك" pill).
/// TODO: show an unread dot once notifications come from the backend.
class NotificationButton extends StatelessWidget {
  const NotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'الإشعارات',
      child: Material(
        color: Colors.white,
        clipBehavior: Clip.antiAlias,
        shape: const CircleBorder(side: BorderSide(color: AppColors.border)),
        child: InkWell(
          onTap: () => Navigator.of(context).pushNamed(Routes.notifications),
          child: const SizedBox.square(
            dimension: 40,
            child: Icon(
              Icons.notifications_none_rounded,
              size: 20,
              color: AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}
