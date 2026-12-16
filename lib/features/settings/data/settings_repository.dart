import 'package:sanad/core/permissions/app_permissions.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers what the user chose in Settings (the switches).
/// A switch is only really ON when this preference is true AND the OS
/// permission is granted — see SettingsScreen.
class SettingsRepository {
  SettingsRepository({SharedPreferencesAsync? preferences})
    : _prefs = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _prefs;

  static String _key(AppPermission permission) => 'setting_${permission.name}';

  Future<bool> isEnabled(AppPermission permission) async {
    try {
      return await _prefs.getBool(_key(permission)) ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> setEnabled(AppPermission permission, bool enabled) async {
    try {
      await _prefs.setBool(_key(permission), enabled);
    } catch (_) {
      // Losing a preference is not critical; the switch just resets.
    }
  }
}
