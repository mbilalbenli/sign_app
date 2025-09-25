import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_app/data/models/message_model.dart';

class LocalStorage {
  static const String _messageKey = 'last_message';
  final SharedPreferences _prefs;

  LocalStorage(this._prefs);

  Future<bool> saveMessage(MessageModel message) async {
    try {
      final json = message.toJson();
      final jsonString = jsonEncode(json);
      return await _prefs.setString(_messageKey, jsonString);
    } catch (e) {
      throw Exception('Failed to save message: $e');
    }
  }

  Future<MessageModel?> loadMessage() async {
    try {
      final jsonString = _prefs.getString(_messageKey);
      if (jsonString == null) return null;

      final json = jsonDecode(jsonString) as Map<String, dynamic>;
      return MessageModel.fromJson(json);
    } catch (e) {
      throw FormatException('Failed to load message: $e');
    }
  }

  Future<bool> clearMessage() async {
    try {
      return await _prefs.remove(_messageKey);
    } catch (e) {
      throw Exception('Failed to clear message: $e');
    }
  }
}