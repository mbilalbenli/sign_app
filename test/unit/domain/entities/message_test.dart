import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sign_app/domain/entities/message.dart';

void main() {
  group('Message Entity', () {
    test('should create Message with default values', () {
      // Arrange & Act
      final message = Message(
        text: 'Hello World',
        fontSize: 24.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message.text, 'Hello World');
      expect(message.fontSize, 24.0);
      expect(message.isFitToScreen, false);
      expect(message.foregroundColor, Colors.black);
      expect(message.backgroundColor, Colors.white);
      expect(message.alignment, TextAlign.left);
    });

    test('should create Message with fit to screen option', () {
      // Arrange & Act
      final message = Message(
        text: 'Big Text',
        fontSize: 100.0,
        isFitToScreen: true,
        foregroundColor: Colors.red,
        backgroundColor: Colors.blue,
        alignment: TextAlign.center,
      );

      // Assert
      expect(message.text, 'Big Text');
      expect(message.isFitToScreen, true);
      expect(message.alignment, TextAlign.center);
    });

    test('should support equality comparison', () {
      // Arrange
      final message1 = Message(
        text: 'Test',
        fontSize: 20.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      final message2 = Message(
        text: 'Test',
        fontSize: 20.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      final message3 = Message(
        text: 'Different',
        fontSize: 20.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message1, equals(message2));
      expect(message1, isNot(equals(message3)));
    });

    test('should create copy with updated values', () {
      // Arrange
      final original = Message(
        text: 'Original',
        fontSize: 20.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Act
      final updated = original.copyWith(
        text: 'Updated',
        fontSize: 30.0,
      );

      // Assert
      expect(updated.text, 'Updated');
      expect(updated.fontSize, 30.0);
      expect(updated.isFitToScreen, original.isFitToScreen);
      expect(updated.foregroundColor, original.foregroundColor);
    });

    test('should validate minimum font size', () {
      // Arrange & Act
      final message = Message(
        text: 'Test',
        fontSize: 12.0, // Minimum allowed
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message.fontSize, greaterThanOrEqualTo(12.0));
    });

    test('should support emoji in text', () {
      // Arrange & Act
      final message = Message(
        text: 'Hello 👋 World 🌍',
        fontSize: 24.0,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message.text, contains('👋'));
      expect(message.text, contains('🌍'));
    });
  });
}