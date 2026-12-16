import 'package:flutter/foundation.dart';

/// Taking a photo with the camera only works on phones/tablets
/// (not on web / desktop).
bool get isCameraSupported =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS);
