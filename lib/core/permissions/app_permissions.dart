import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';

/// The permissions the app asks for. Keep the plugin details in this file only.
enum AppPermission { notifications, location, camera, gallery }

enum PermissionOutcome {
  granted,

  /// User tapped "Don't allow" — we can ask again next time.
  denied,

  /// "Don't ask again" / restricted by the OS — only the system settings can fix it.
  blocked,

  /// Not supported on this platform/device (or the plugin failed).
  unavailable,
}

int? _cachedAndroidSdk;

Future<int> _androidSdkInt() async =>
    _cachedAndroidSdk ??= (await DeviceInfoPlugin().androidInfo).version.sdkInt;

/// Photos permission depends on the OS version:
///   Android 12L (API 32) and below -> storage (READ_EXTERNAL_STORAGE)
///   Android 13+ (API 33+)          -> photos  (READ_MEDIA_IMAGES)
///   iOS                            -> photos
///   Web / desktop                  -> none needed (null)
Future<Permission?> _galleryPermission() async {
  if (kIsWeb) return null;
  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      try {
        return await _androidSdkInt() <= 32
            ? Permission.storage
            : Permission.photos;
      } catch (_) {
        return Permission.photos; // can't read the version -> assume modern
      }
    case TargetPlatform.iOS:
      return Permission.photos;
    default:
      return null;
  }
}

/// null = this permission is not needed on the current platform.
Future<Permission?> _toPlugin(AppPermission permission) async {
  switch (permission) {
    case AppPermission.notifications:
      return Permission.notification;
    case AppPermission.location:
      return Permission.locationWhenInUse;
    case AppPermission.camera:
      return Permission.camera;
    case AppPermission.gallery:
      return _galleryPermission();
  }
}

bool _isOk(PermissionStatus status) =>
    status.isGranted || status.isLimited || status.isProvisional;

/// Current OS state, without showing any dialog.
Future<bool> isPermissionGranted(AppPermission permission) async {
  try {
    final plugin = await _toPlugin(permission);
    if (plugin == null) return true; // not needed here
    return _isOk(await plugin.status);
  } catch (_) {
    return false;
  }
}

/// Shows the system permission dialog (if the OS still allows it).
Future<PermissionOutcome> requestPermission(AppPermission permission) async {
  try {
    final plugin = await _toPlugin(permission);
    if (plugin == null) return PermissionOutcome.granted; // not needed here
    final status = await plugin.request();
    if (_isOk(status)) return PermissionOutcome.granted;
    if (status.isPermanentlyDenied || status.isRestricted) {
      return PermissionOutcome.blocked;
    }
    return PermissionOutcome.denied;
  } catch (_) {
    return PermissionOutcome.unavailable;
  }
}

/// Is the device GPS switched on? (Permission granted != GPS enabled.)
Future<bool> isLocationServiceEnabled() async {
  try {
    final status = await Permission.locationWhenInUse.serviceStatus;
    return status.isEnabled;
  } catch (_) {
    return true; // unknown -> don't nag the user
  }
}

Future<void> openSystemSettings() async {
  try {
    await openAppSettings();
  } catch (_) {
    // Nothing else we can do.
  }
}
