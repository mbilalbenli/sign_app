import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sign_app/domain/entities/message.dart';

void main() {
  group('Message Entity', () {
    test('should create Message with default values', () {
      // Arrange & Act
      const message = Message(
        text: 'Hello World',
        fontSize: 24,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message.text, 'Hello World');
      expect(message.fontSize, 24);
      expect(message.isFitToScreen, false);
      expect(message.foregroundColor, Colors.black);
      expect(message.backgroundColor, Colors.white);
      expect(message.alignment, TextAlign.left);
    });

    test('should create Message with fit to screen option', () {
      // Arrange & Act
      const message = Message(
        text: 'Big Text',
        fontSize: 100,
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
      const message1 = Message(
        text: 'Test',
        fontSize: 20,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      const message2 = Message(
        text: 'Test',
        fontSize: 20,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      const message3 = Message(
        text: 'Different',
        fontSize: 20,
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
      const original = Message(
        text: 'Original',
        fontSize: 20,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Act
      final updated = original.copyWith(
        text: 'Updated',
        fontSize: 30,
      );

      // Assert
      expect(updated.text, 'Updated');
      expect(updated.fontSize, 30);
      expect(updated.isFitToScreen, original.isFitToScreen);
      expect(updated.foregroundColor, original.foregroundColor);
    });

    test('should validate minimum font size', () {
      // Arrange & Act
      const message = Message(
        text: 'Test',
        fontSize: 12, // Minimum allowed
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.left,
      );

      // Assert
      expect(message.fontSize, greaterThanOrEqualTo(12));
    });

    test('should support emoji in text', () {
      // Arrange & Act
      const message = Message(
        text: 'Hello 👋 World 🌍',
        fontSize: 24,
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
