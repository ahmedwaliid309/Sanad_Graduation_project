import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/router/routes.dart';
import 'package:sanad/core/theme/app_colors.dart';
import 'package:sanad/core/widgets/action_row.dart';
import 'package:sanad/core/widgets/app_bottom_nav.dart';
import 'package:sanad/core/widgets/avatar_circle.dart';
import 'package:sanad/core/widgets/snack.dart';
import 'package:sanad/features/account/data/profile_store.dart';
import 'package:sanad/features/account/domain/user_profile.dart';

/// Figma frame: C18 Account
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  /// Logout stays OFF until the login screen exists.
  /// When it is ready: set to true and finish the TODO in [_logout].
  static const bool _logoutEnabled = false;

  final ProfileStore _store = ProfileStore.instance;

  void _open(String route) => Navigator.of(context).pushNamed(route);

  Future<void> _openEditProfile() async {
    // The edit screen saves into the store and pops with true.
    final saved = await Navigator.of(context)
        .pushNamed(Routes.editProfile, arguments: _store.profile.value);
    if (saved != true || !mounted) return;
    showAppSnack(context, 'تم حفظ التغييرات');
  }

  Future<void> _logout() async {
    if (!_logoutEnabled) {
      showAppSnack(context, 'قريبًا');
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text('متأكد إنك عايز تخرج من حسابك؟'),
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
              foregroundColor: AppColors.danger,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: const Text('خروج'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    // TODO(login): when the login screen is ready:
    //   1) clear the saved session/token (auth service),
    //   2) Navigator.of(context).pushNamedAndRemoveUntil(
    //        Routes.login, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: AppBottomNav(
        currentIndex: 3,
        onTap: (i) => handleBottomNavTap(context, i, current: 3),
      ),
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          children: [
            // Only this block rebuilds when the profile changes.
            ValueListenableBuilder<UserProfile>(
              valueListenable: _store.profile,
              builder: (_, profile, _) => Column(
                children: [
                  AvatarCircle(size: 68, image: profile.photo),
                  const SizedBox(height: 14),
                  Text(
                    profile.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    profile.phone,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ActionRow(
              icon: Icons.person_outline_rounded,
              label: 'بياناتي',
              onTap: _openEditProfile,
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.favorite_border_rounded,
              label: 'المفضلة',
              onTap: () => _open(Routes.favorites),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.settings_outlined,
              label: 'الإعدادات',
              onTap: () => _open(Routes.settings),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.help_outline_rounded,
              label: 'المساعدة والدعم',
              onTap: () => _open(Routes.help),
            ),
            const SizedBox(height: 10),
            ActionRow(
              icon: Icons.logout_rounded,
              label: 'تسجيل الخروج',
              destructive: true,
              onTap: _logout,
            ),
          ],
        ),
      ),
    );
  }
}
