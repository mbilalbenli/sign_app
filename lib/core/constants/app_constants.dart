import 'package:flutter/material.dart';

class AppConstants {
  AppConstants._();

  // Font Sizes
  static const double minFontSize = 12;
  static const double defaultFontSize = 24;
  static const double maxManualFontSize = 200;

  // Padding & Margins
  static const double paddingSmall = 8;
  static const double paddingMedium = 16;
  static const double paddingLarge = 24;
  static const double paddingXLarge = 32;

  // Border Radius
  static const double borderRadiusSmall = 8;
  static const double borderRadiusMedium = 12;
  static const double borderRadiusLarge = 16;

  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  // Mode Switch Transition
  static const Duration modeSwitchDuration = Duration(milliseconds: 100);

  // Predefined Text Colors
  static const List<Color> textColors = [
    Colors.black,
    Colors.white,
    Colors.red,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.purple,
    Colors.orange,
    Colors.pink,
    Colors.cyan,
  ];

  // Predefined Background Colors
  static const List<Color> backgroundColors = [
    Colors.white,
    Colors.black,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.red,
    Colors.purple,
    Colors.grey,
    Colors.orange,
    Colors.teal,
  ];

  // Storage Keys
  static const String lastMessageKey = 'last_message';
  static const String preferencesKey = 'user_preferences';
  static const String launchCountKey = 'app_launch_count';

  // Screen Brightness
  static const double maxBrightness = 1;
  static const double defaultBrightness = -1; // System default

  // Text Field
  static const int maxTextLength = 500;
  static const String defaultHintText = 'Enter your message here...';

  // Slider
  static const int sliderDivisions = 50;
}
