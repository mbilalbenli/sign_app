import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';
import 'package:sign_app/domain/use_cases/load_message.dart';

class MockMessageRepository extends Mock implements MessageRepository {}

void main() {
  late LoadMessage useCase;
  late MockMessageRepository mockRepository;

  setUp(() {
    mockRepository = MockMessageRepository();
    useCase = LoadMessage(mockRepository);
  });

  group('LoadMessage Use Case', () {
    const testMessage = Message(
      text: 'Saved Message',
      fontSize: 30,
      isFitToScreen: false,
      foregroundColor: Colors.blue,
      backgroundColor: Colors.yellow,
      alignment: TextAlign.left,
    );

    test('should load message from repository when called', () async {
      // Arrange
      when(() => mockRepository.loadLastMessage())
          .thenAnswer((_) async => const Right(testMessage));

      // Act
      final result = await useCase();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) => expect(message, equals(testMessage)),
      );
      verify(() => mockRepository.loadLastMessage()).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return null when no message is saved', () async {
      // Arrange
      when(() => mockRepository.loadLastMessage())
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) => expect(message, isNull),
      );
    });

    test('should return failure when repository fails', () async {
      // Arrange
      const failure = StorageFailure('Failed to load');
      when(() => mockRepository.loadLastMessage())
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase();

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f, equals(failure)),
        (message) => fail('Should not return message'),
      );
    });

    test('should handle loading message with emoji', () async {
      // Arrange
      const emojiMessage = Message(
        text: 'Hello 👋 World 🌍',
        fontSize: 24,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.center,
      );

      when(() => mockRepository.loadLastMessage())
          .thenAnswer((_) async => const Right(emojiMessage));

      // Act
      final result = await useCase();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) {
          expect(message?.text, contains('👋'));
          expect(message?.text, contains('🌍'));
        },
      );
    });

    test('should handle loading message with fit to screen', () async {
      // Arrange
      const fitMessage = Message(
        text: 'Big Display',
        fontSize: 200,
        isFitToScreen: true,
        foregroundColor: Colors.red,
        backgroundColor: Colors.black,
        alignment: TextAlign.center,
      );

      when(() => mockRepository.loadLastMessage())
          .thenAnswer((_) async => const Right(fitMessage));

      // Act
      final result = await useCase();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) {
          expect(message?.isFitToScreen, true);
          expect(message?.fontSize, 200);
        },
      );
    });
  });
}
