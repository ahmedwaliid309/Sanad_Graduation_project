import 'package:flutter/foundation.dart';
import 'package:sanad/features/account/data/mock_user.dart';
import 'package:sanad/features/account/domain/user_profile.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Where the profile is saved between app launches.
abstract interface class ProfileStorage {
  Future<UserProfile?> read();
  Future<void> write(UserProfile profile);
}

/// Saves name / phone / area on the device.
/// The photo is NOT saved here (kept in memory only) — TODO: upload it to the
/// backend (or save a file) and store its URL/path instead.
class PrefsProfileStorage implements ProfileStorage {
  PrefsProfileStorage({SharedPreferencesAsync? preferences})
    : _prefs = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _prefs;

  static const _nameKey = 'profile_name';
  static const _phoneKey = 'profile_phone';
  static const _areaKey = 'profile_area';

  @override
  Future<UserProfile?> read() async {
    try {
      final name = await _prefs.getString(_nameKey);
      final phone = await _prefs.getString(_phoneKey);
      if (name == null || phone == null) return null; // nothing saved yet
      return UserProfile(
        name: name,
        phone: phone,
        area: await _prefs.getString(_areaKey),
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> write(UserProfile profile) async {
    try {
      await _prefs.setString(_nameKey, profile.name);
      await _prefs.setString(_phoneKey, profile.phone);
      final area = profile.area;
      if (area == null) {
        await _prefs.remove(_areaKey);
      } else {
        await _prefs.setString(_areaKey, area);
      }
    } catch (_) {
      // Not critical: the in-memory profile is still updated.
    }
  }
}

/// The single source of truth for the signed-in user's profile.
/// Screens listen to [profile]; the edit screen calls [update].
///
/// TODO: when the backend / state management (Riverpod, Bloc...) is chosen,
/// replace this class — the screens only use `profile` and `update`.
class ProfileStore {
  ProfileStore({ProfileStorage? storage, UserProfile initial = kMockUser})
    : _storage = storage ?? PrefsProfileStorage(),
      profile = ValueNotifier<UserProfile>(initial);

  static final ProfileStore instance = ProfileStore();

  final ProfileStorage _storage;
  final ValueNotifier<UserProfile> profile;

  /// Call once at startup (before runApp).
  Future<void> load() async {
    final saved = await _storage.read();
    if (saved == null) return;
    profile.value = UserProfile(
      name: saved.name,
      phone: saved.phone,
      area: saved.area,
      photo: profile.value.photo,
    );
  }

  Future<void> update(UserProfile next) async {
    profile.value = next; // UI updates immediately
    await _storage.write(next);
  }
}
