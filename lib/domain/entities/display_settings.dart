import 'package:flutter/services.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'display_settings.freezed.dart';

@freezed
class DisplaySettings with _$DisplaySettings {
  const factory DisplaySettings({
    required double previousBrightness,
    required DeviceOrientation currentOrientation,
    required bool isWakeLockEnabled,
    required bool isImmersiveMode,
  }) = _DisplaySettings;

  const DisplaySettings._();
}
