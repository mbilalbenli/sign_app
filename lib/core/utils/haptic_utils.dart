import 'package:flutter/services.dart';

class HapticUtils {
  HapticUtils._();

  /// Light haptic feedback - use for subtle interactions
  static Future<void> lightImpact() async {
    await HapticFeedback.lightImpact();
  }

  /// Medium haptic feedback - use for standard button taps
  static Future<void> mediumImpact() async {
    await HapticFeedback.mediumImpact();
  }

  /// Heavy haptic feedback - use for important actions
  static Future<void> heavyImpact() async {
    await HapticFeedback.heavyImpact();
  }

  /// Selection click - use for picker selections
  static Future<void> selectionClick() async {
    await HapticFeedback.selectionClick();
  }

  /// Vibrate - standard vibration
  static Future<void> vibrate() async {
    await HapticFeedback.vibrate();
  }

  /// Feedback for mode switch
  static Future<void> modeSwitchFeedback() async {
    await HapticFeedback.mediumImpact();
  }

  /// Feedback for color selection
  static Future<void> colorSelectionFeedback() async {
    await HapticFeedback.selectionClick();
  }

  /// Feedback for alignment change
  static Future<void> alignmentChangeFeedback() async {
    await HapticFeedback.selectionClick();
  }

  /// Feedback for slider adjustment
  static Future<void> sliderFeedback() async {
    await HapticFeedback.selectionClick();
  }

  /// Feedback for text input
  static Future<void> textInputFeedback() async {
    await HapticFeedback.lightImpact();
  }

  /// Feedback for save action
  static Future<void> saveFeedback() async {
    await HapticFeedback.heavyImpact();
  }

  /// Feedback for error
  static Future<void> errorFeedback() async {
    await HapticFeedback.vibrate();
  }

  /// Feedback for success
  static Future<void> successFeedback() async {
    await HapticFeedback.mediumImpact();
  }
}
