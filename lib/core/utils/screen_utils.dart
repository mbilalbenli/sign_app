import 'package:flutter/services.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class ScreenUtils {
  ScreenUtils._();

  static final _screenBrightness = ScreenBrightness();

  /// Enable immersive mode (hide status and navigation bars)
  static Future<void> enableImmersiveMode() async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.immersiveSticky,
    );
  }

  /// Disable immersive mode (show status and navigation bars)
  static Future<void> disableImmersiveMode() async {
    await SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.edgeToEdge,
    );
  }

  /// Lock screen orientation to portrait
  static Future<void> lockPortraitOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  /// Lock screen orientation to landscape
  static Future<void> lockLandscapeOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  /// Unlock screen orientation
  static Future<void> unlockOrientation() async {
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  /// Set screen brightness (0.0 to 1.0)
  static Future<void> setBrightness(double brightness) async {
    assert(brightness >= 0.0 && brightness <= 1.0, 'brightness must be 0.0..1.0');
    await _screenBrightness.setScreenBrightness(brightness);
  }

  /// Reset screen brightness to system default
  static Future<void> resetBrightness() async {
    await _screenBrightness.resetScreenBrightness();
  }

  /// Get current screen brightness
  static Future<double> getBrightness() async {
    return _screenBrightness.current;
  }

  /// Enable wake lock (keep screen awake)
  static Future<void> enableWakeLock() async {
    await WakelockPlus.enable();
  }

  /// Disable wake lock
  static Future<void> disableWakeLock() async {
    await WakelockPlus.disable();
  }

  /// Check if wake lock is enabled
  static Future<bool> isWakeLockEnabled() async {
    return WakelockPlus.enabled;
  }

  /// Configure display mode with all settings
  static Future<void> configureDisplayMode({
    required bool immersiveMode,
    required bool keepAwake,
    required double? brightness,
    DeviceOrientation? orientation,
  }) async {
    // Configure immersive mode
    if (immersiveMode) {
      await enableImmersiveMode();
    } else {
      await disableImmersiveMode();
    }

    // Configure wake lock
    if (keepAwake) {
      await enableWakeLock();
    } else {
      await disableWakeLock();
    }

    // Configure brightness
    if (brightness != null) {
      await setBrightness(brightness);
    } else {
      await resetBrightness();
    }

    // Configure orientation if specified
    if (orientation != null) {
      if (orientation == DeviceOrientation.portraitUp ||
          orientation == DeviceOrientation.portraitDown) {
        await lockPortraitOrientation();
      } else if (orientation == DeviceOrientation.landscapeLeft ||
          orientation == DeviceOrientation.landscapeRight) {
        await lockLandscapeOrientation();
      }
    }
  }

  /// Reset all display settings to defaults
  static Future<void> resetDisplayMode() async {
    await disableImmersiveMode();
    await disableWakeLock();
    await resetBrightness();
    await unlockOrientation();
  }
}
