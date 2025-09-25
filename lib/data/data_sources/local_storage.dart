import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/data/models/message_model.dart';

class LocalStorage {
  LocalStorage(this._prefs);

  static const String _messageKey = 'last_message';
  final SharedPreferences _prefs;

  Future<bool> saveMessage(MessageModel message) async {
    try {
      AppLogger.debug('Encoding message to JSON', tag: 'LOCAL_STORAGE');
      final json = message.toJson();
      final jsonString = jsonEncode(json);
      AppLogger.debug('Saving to SharedPreferences: ${jsonString.length} characters', tag: 'LOCAL_STORAGE');
      final success = await _prefs.setString(_messageKey, jsonString);
      AppLogger.storage('Save message', success: success, details: success ? 'Message persisted' : 'Failed to persist');
      return success;
    } catch (e) {
      AppLogger.error('Failed to save message', error: e, tag: 'LOCAL_STORAGE');
      throw Exception('Failed to save message: $e');
    }
  }

  Future<MessageModel?> loadMessage() async {
    try {
      AppLogger.debug('Loading message from SharedPreferences', tag: 'LOCAL_STORAGE');
      final jsonString = _prefs.getString(_messageKey);
      if (jsonString == null) {
        AppLogger.info('No message found in storage', tag: 'LOCAL_STORAGE');
        return null;
      }

      AppLogger.debug('Found message: ${jsonString.length} characters', tag: 'LOCAL_STORAGE');
      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      final model = MessageModel.fromJson(json);
      AppLogger.storage('Load message', details: 'Message retrieved');
      return model;
    } catch (e) {
      AppLogger.error('Failed to load message', error: e, tag: 'LOCAL_STORAGE');
      throw FormatException('Failed to load message: $e');
    }
  }

  Future<bool> clearMessage() async {
    try {
      AppLogger.debug('Clearing message from SharedPreferences', tag: 'LOCAL_STORAGE');
      final success = await _prefs.remove(_messageKey);
      AppLogger.storage('Clear message', success: success, details: success ? 'Message removed' : 'Nothing to clear');
      return success;
    } catch (e) {
      AppLogger.error('Failed to clear message', error: e, tag: 'LOCAL_STORAGE');
      throw Exception('Failed to clear message: $e');
    }
  }
}
