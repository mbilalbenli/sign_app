import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_app/data/data_sources/local_storage.dart';
import 'package:sign_app/data/models/message_model.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late LocalStorage localStorage;
  late MockSharedPreferences mockPrefs;

  setUp(() {
    mockPrefs = MockSharedPreferences();
    localStorage = LocalStorage(mockPrefs);
  });

  group('LocalStorage', () {
    const messageKey = 'last_message';
    final testModel = MessageModel(
      text: 'Test Message',
      fontSize: 24,
      isFitToScreen: false,
      foregroundColor: Colors.black.toARGB32(),
      backgroundColor: Colors.white.toARGB32(),
      alignment: 'center',
    );

    group('saveMessage', () {
      test('should save message to SharedPreferences', () async {
        // Arrange
        when(() => mockPrefs.setString(messageKey, any()))
            .thenAnswer((_) async => true);

        // Act
        final result = await localStorage.saveMessage(testModel);

        // Assert
        expect(result, true);
        verify(() => mockPrefs.setString(messageKey, any())).called(1);
      });

      test('should return false when save fails', () async {
        // Arrange
        when(() => mockPrefs.setString(messageKey, any()))
            .thenAnswer((_) async => false);

        // Act
        final result = await localStorage.saveMessage(testModel);

        // Assert
        expect(result, false);
      });

      test('should handle exception during save', () async {
        // Arrange
        when(() => mockPrefs.setString(messageKey, any()))
            .thenThrow(Exception('Storage error'));

        // Act & Assert
        expect(
          () => localStorage.saveMessage(testModel),
          throwsException,
        );
      });
    });

    group('loadMessage', () {
      test('should load message from SharedPreferences', () async {
        // Arrange
        final jsonString = '''
        {
          "text": "Loaded Message",
          "fontSize": 30,
          "isFitToScreen": false,
          "foregroundColor": ${Colors.blue.toARGB32()},
          "backgroundColor": ${Colors.yellow.toARGB32()},
          "alignment": "left"
        }
        ''';
        when(() => mockPrefs.getString(messageKey))
            .thenReturn(jsonString);

        // Act
        final result = await localStorage.loadMessage();

        // Assert
        expect(result, isNotNull);
        expect(result?.text, 'Loaded Message');
        expect(result?.fontSize, 30);
        verify(() => mockPrefs.getString(messageKey)).called(1);
      });

      test('should return null when no message exists', () async {
        // Arrange
        when(() => mockPrefs.getString(messageKey))
            .thenReturn(null);

        // Act
        final result = await localStorage.loadMessage();

        // Assert
        expect(result, isNull);
      });

      test('should handle invalid JSON', () async {
        // Arrange
        when(() => mockPrefs.getString(messageKey))
            .thenReturn('invalid json');

        // Act & Assert
        expect(
          () => localStorage.loadMessage(),
          throwsFormatException,
        );
      });
    });

    group('clearMessage', () {
      test('should clear message from SharedPreferences', () async {
        // Arrange
        when(() => mockPrefs.remove(messageKey))
            .thenAnswer((_) async => true);

        // Act
        final result = await localStorage.clearMessage();

        // Assert
        expect(result, true);
        verify(() => mockPrefs.remove(messageKey)).called(1);
      });

      test('should return false when clear fails', () async {
        // Arrange
        when(() => mockPrefs.remove(messageKey))
            .thenAnswer((_) async => false);

        // Act
        final result = await localStorage.clearMessage();

        // Assert
        expect(result, false);
      });
    });

    group('Message serialization', () {
      test('should correctly serialize message with emoji', () async {
        // Arrange
        final emojiModel = MessageModel(
          text: 'Hello 👋 World 🌍',
          fontSize: 24,
          isFitToScreen: false,
          foregroundColor: Colors.black.toARGB32(),
          backgroundColor: Colors.white.toARGB32(),
          alignment: 'center',
        );

        when(() => mockPrefs.setString(messageKey, any()))
            .thenAnswer((_) async => true);

        // Act
        final result = await localStorage.saveMessage(emojiModel);

        // Assert
        expect(result, true);
        final capturedJson = verify(
          () => mockPrefs.setString(messageKey, captureAny()),
        ).captured.first as String;
        expect(capturedJson, contains('👋'));
        expect(capturedJson, contains('🌍'));
      });

      test('should handle fit to screen serialization', () async {
        // Arrange
        final fitModel = MessageModel(
          text: 'Big Text',
          fontSize: 100,
          isFitToScreen: true,
          foregroundColor: Colors.red.toARGB32(),
          backgroundColor: Colors.blue.toARGB32(),
          alignment: 'center',
        );

        when(() => mockPrefs.setString(messageKey, any()))
            .thenAnswer((_) async => true);

        // Act
        final result = await localStorage.saveMessage(fitModel);

        // Assert
        expect(result, true);
        final capturedJson = verify(
          () => mockPrefs.setString(messageKey, captureAny()),
        ).captured.first as String;
        expect(capturedJson, contains('"isFitToScreen":true'));
      });
    });
  });
}
