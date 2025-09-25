import 'package:flutter/foundation.dart';

class AppLogger {
  AppLogger._();

  static const String _separator = '════════════════════════════════════════';

  // ANSI color codes for terminal output
  static const String _reset = '\x1B[0m';
  static const String _red = '\x1B[31m';
  static const String _green = '\x1B[32m';
  static const String _yellow = '\x1B[33m';
  static const String _blue = '\x1B[34m';
  static const String _magenta = '\x1B[35m';
  static const String _cyan = '\x1B[36m';

  static void info(String message, {String? tag}) {
    _log(message, level: 'INFO', color: _blue, tag: tag);
  }

  static void success(String message, {String? tag}) {
    _log(message, level: 'SUCCESS', color: _green, tag: tag);
  }

  static void warning(String message, {String? tag}) {
    _log(message, level: 'WARNING', color: _yellow, tag: tag);
  }

  static void error(String message, {dynamic error, StackTrace? stackTrace, String? tag}) {
    _log(message, level: 'ERROR', color: _red, tag: tag);
    if (error != null) {
      _log('Error details: $error', level: 'ERROR', color: _red, tag: tag);
    }
    if (stackTrace != null && kDebugMode) {
      _log('Stack trace:\n$stackTrace', level: 'ERROR', color: _red, tag: tag);
    }
  }

  static void debug(String message, {String? tag}) {
    if (kDebugMode) {
      _log(message, level: 'DEBUG', color: _cyan, tag: tag);
    }
  }

  static void action(String message, {String? tag}) {
    _log(message, level: 'ACTION', color: _magenta, tag: tag);
  }

  static void modeChange(String from, String to) {
    _log('Mode changed: $from → $to', level: 'MODE', color: _magenta, tag: 'MODE_SWITCH');
  }

  static void messageUpdate({
    String? text,
    double? fontSize,
    bool? isFitToScreen,
    String? alignment,
    String? textColor,
    String? backgroundColor,
  }) {
    final updates = <String>[];
    if (text != null) updates.add('text: "${text.length > 50 ? '${text.substring(0, 50)}...' : text}"');
    if (fontSize != null) updates.add('fontSize: $fontSize');
    if (isFitToScreen != null) updates.add('fitToScreen: $isFitToScreen');
    if (alignment != null) updates.add('alignment: $alignment');
    if (textColor != null) updates.add('textColor: $textColor');
    if (backgroundColor != null) updates.add('bgColor: $backgroundColor');

    if (updates.isNotEmpty) {
      _log('Message updated: ${updates.join(', ')}', level: 'UPDATE', color: _cyan, tag: 'MESSAGE');
    }
  }

  static void displaySettingsUpdate({
    bool? immersiveMode,
    bool? keepAwake,
    double? brightness,
    String? orientation,
  }) {
    final updates = <String>[];
    if (immersiveMode != null) updates.add('immersive: $immersiveMode');
    if (keepAwake != null) updates.add('keepAwake: $keepAwake');
    if (brightness != null) updates.add('brightness: ${brightness.toStringAsFixed(2)}');
    if (orientation != null) updates.add('orientation: $orientation');

    if (updates.isNotEmpty) {
      _log('Display settings: ${updates.join(', ')}', level: 'UPDATE', color: _cyan, tag: 'DISPLAY');
    }
  }

  static void storage(String operation, {bool success = true, String? details}) {
    final status = success ? '✓' : '✗';
    final message = '$operation $status${details != null ? ' - $details' : ''}';
    _log(message, level: 'STORAGE', color: success ? _green : _red, tag: 'STORAGE');
  }

  static void divider() {
    if (kDebugMode) {
      debugPrint(_separator);
    }
  }

  static void _log(String message, {required String level, required String color, String? tag}) {
    if (!kDebugMode) return;

    final timestamp = DateTime.now().toIso8601String().substring(11, 23);
    final tagStr = tag != null ? '[$tag]' : '';
    final formattedMessage = '$color[$timestamp] [$level]$tagStr $message$_reset';

    debugPrint(formattedMessage);
  }
}
