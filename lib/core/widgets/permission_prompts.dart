import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/permissions/app_permissions.dart';
import 'package:sanad/core/widgets/snack.dart';

/// "Permission is blocked" dialog with a shortcut to the phone settings.
Future<void> showPermissionBlockedDialog(BuildContext context) async {
  final openSettings = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('الصلاحية مقفولة'),
      content: const Text('فعّل الصلاحية من إعدادات الموبايل عشان نقدر نكمل.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 12),
          ),
          child: const Text('فتح الإعدادات'),
        ),
      ],
    ),
  );
  if (openSettings == true) await openSystemSettings();
}

/// Asks the user for [permission] (system dialog).
/// Returns true only when it is granted; otherwise it already told the user
/// why (message / "open settings" dialog) and returns false.
Future<bool> ensurePermission(
  BuildContext context,
  AppPermission permission, {
  required String deniedMessage,
}) async {
  final outcome = await requestPermission(permission);
  if (!context.mounted) return false;

  switch (outcome) {
    case PermissionOutcome.granted:
      return true;
    case PermissionOutcome.denied:
      showAppSnack(context, deniedMessage);
      return false;
    case PermissionOutcome.blocked:
      await showPermissionBlockedDialog(context);
      return false;
    case PermissionOutcome.unavailable:
      showAppSnack(context, 'الخاصية دي مش متاحة على الجهاز ده');
      return false;
  }
}
