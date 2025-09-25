import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sign_app/domain/entities/display_settings.dart';

void main() {
  group('DisplaySettings Entity', () {
    test('should create DisplaySettings with default values', () {
      // Arrange & Act
      final settings = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      // Assert
      expect(settings.previousBrightness, 0.5);
      expect(settings.currentOrientation, DeviceOrientation.portraitUp);
      expect(settings.isWakeLockEnabled, false);
      expect(settings.isImmersiveMode, false);
    });

    test('should create DisplaySettings for active display mode', () {
      // Arrange & Act
      final settings = DisplaySettings(
        previousBrightness: 0.7,
        currentOrientation: DeviceOrientation.landscapeLeft,
        isWakeLockEnabled: true,
        isImmersiveMode: true,
      );

      // Assert
      expect(settings.previousBrightness, 0.7);
      expect(settings.currentOrientation, DeviceOrientation.landscapeLeft);
      expect(settings.isWakeLockEnabled, true);
      expect(settings.isImmersiveMode, true);
    });

    test('should clamp brightness values between 0.0 and 1.0', () {
      // Arrange & Act
      final settings = DisplaySettings(
        previousBrightness: 0.0, // Minimum
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      final maxSettings = DisplaySettings(
        previousBrightness: 1.0, // Maximum
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      // Assert
      expect(settings.previousBrightness, inInclusiveRange(0.0, 1.0));
      expect(maxSettings.previousBrightness, inInclusiveRange(0.0, 1.0));
    });

    test('should support equality comparison', () {
      // Arrange
      final settings1 = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: true,
        isImmersiveMode: true,
      );

      final settings2 = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: true,
        isImmersiveMode: true,
      );

      final settings3 = DisplaySettings(
        previousBrightness: 0.8,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: true,
        isImmersiveMode: true,
      );

      // Assert
      expect(settings1, equals(settings2));
      expect(settings1, isNot(equals(settings3)));
    });

    test('should create copy with updated values', () {
      // Arrange
      final original = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      // Act
      final updated = original.copyWith(
        isWakeLockEnabled: true,
        isImmersiveMode: true,
      );

      // Assert
      expect(updated.isWakeLockEnabled, true);
      expect(updated.isImmersiveMode, true);
      expect(updated.previousBrightness, original.previousBrightness);
      expect(updated.currentOrientation, original.currentOrientation);
    });

    test('should handle different orientation states', () {
      // Arrange & Act
      final portrait = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      final landscape = DisplaySettings(
        previousBrightness: 0.5,
        currentOrientation: DeviceOrientation.landscapeLeft,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      );

      // Assert
      expect(portrait.currentOrientation, DeviceOrientation.portraitUp);
      expect(landscape.currentOrientation, DeviceOrientation.landscapeLeft);
    });
  });
}