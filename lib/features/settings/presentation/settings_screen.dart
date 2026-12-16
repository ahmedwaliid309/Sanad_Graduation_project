import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/permissions/app_permissions.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/widgets/action_row.dart';
import 'package:sanad/core/widgets/permission_prompts.dart';
import 'package:sanad/core/widgets/screen_header.dart';
import 'package:sanad/core/widgets/snack.dart';
import 'package:sanad/features/settings/data/settings_repository.dart';
import 'package:sanad/features/settings/presentation/widgets/app_switch.dart';

/// Figma frame: C21 Settings
///
/// Notifications and location are real switches: turning one ON asks the user
/// for the OS permission first, and it only stays ON if the permission is granted.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  final SettingsRepository _repository = SettingsRepository();

  bool _notifications = false;
  bool _location = false;

  bool _busy = false; // a permission dialog is open -> ignore extra taps
  int _epoch = 0; // bumped on every toggle so stale _load() results are dropped

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The user may change permissions in the phone settings and come back.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<bool> _effective(AppPermission permission) async =>
      await _repository.isEnabled(permission) &&
      await isPermissionGranted(permission);

  Future<void> _load() async {
    final epoch = _epoch;
    final notifications = await _effective(AppPermission.notifications);
    final location = await _effective(AppPermission.location);
    if (!mounted || epoch != _epoch) return;
    setState(() {
      _notifications = notifications;
      _location = location;
    });
  }

  // Only notifications and location have a switch on this screen.
  // Camera / gallery are asked on demand (Edit Profile), so they are ignored here.
  void _apply(AppPermission permission, bool value) {
    if (permission == AppPermission.notifications) {
      _notifications = value;
    } else if (permission == AppPermission.location) {
      _location = value;
    }
  }

  Future<void> _setEnabled(AppPermission permission, bool value) async {
    if (_busy) return;
    _busy = true;
    _epoch++;
    try {
      if (!value) {
        // Turning OFF only changes our preference (an app can't revoke an
        // OS permission by itself).
        await _repository.setEnabled(permission, false);
        if (mounted) setState(() => _apply(permission, false));
        return;
      }

      final outcome = await requestPermission(permission);
      if (!mounted) return;

      switch (outcome) {
        case PermissionOutcome.granted:
          await _repository.setEnabled(permission, true);
          if (!mounted) return;
          setState(() => _apply(permission, true));
          if (permission == AppPermission.location &&
              !await isLocationServiceEnabled()) {
            if (mounted) {
              showAppSnack(
                context,
                'شغّل الـ GPS من إعدادات الموبايل عشان تحديد الموقع يشتغل',
              );
            }
          }
        case PermissionOutcome.denied:
          showAppSnack(
            context,
            'لازم توافق على الصلاحية عشان نفعّل الخاصية دي',
          );
        case PermissionOutcome.blocked:
          await showPermissionBlockedDialog(context);
        case PermissionOutcome.unavailable:
          showAppSnack(context, 'الخاصية دي مش متاحة على الجهاز ده');
      }
    } finally {
      _busy = false;
      _epoch++;
    }
  }

  void _comingSoon() => showAppSnack(context, 'قريبًا');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            const ScreenHeader(title: 'الإعدادات'),
            const SizedBox(height: 16),
            ActionRow(
              icon: Icons.notifications_none_rounded,
              label: 'الإشعارات',
              onTap: () =>
                  _setEnabled(AppPermission.notifications, !_notifications),
              trailing: AppSwitch(
                value: _notifications,
                onChanged: (v) => _setEnabled(AppPermission.notifications, v),
              ),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.location_on_outlined,
              label: 'تحديد الموقع',
              onTap: () => _setEnabled(AppPermission.location, !_location),
              trailing: AppSwitch(
                value: _location,
                onChanged: (v) => _setEnabled(AppPermission.location, v),
              ),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.dark_mode_outlined,
              label: 'الوضع الليلي',
              onTap: _comingSoon,
              trailing: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SoonChip(),
                  SizedBox(width: 8),
                  AppSwitch(value: false, onChanged: null), // disabled
                ],
              ),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.language_rounded,
              label: 'اللغة: العربية',
              onTap: _comingSoon,
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.privacy_tip_outlined,
              label: 'الخصوصية والشروط',
              onTap: _comingSoon,
            ),
          ],
        ),
      ),
    );
  }
}

class _SoonChip extends StatelessWidget {
  const _SoonChip();

  @override
  Widget build(BuildContext context) {
    return const DecoratedBox(
      decoration: ShapeDecoration(
        color: AppColors.tint,
        shape: StadiumBorder(),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        child: Text(
          'قريبًا',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
      ),
    );
  }
}
