import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';
import 'package:sign_app/domain/use_cases/save_message.dart';

class MockMessageRepository extends Mock implements MessageRepository {}

void main() {
  late SaveMessage useCase;
  late MockMessageRepository mockRepository;

  setUp(() {
    mockRepository = MockMessageRepository();
    useCase = SaveMessage(mockRepository);
  });

  group('SaveMessage Use Case', () {
    const testMessage = Message(
      text: 'Test Message',
      fontSize: 24,
      isFitToScreen: false,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      alignment: TextAlign.center,
    );

    test('should save message through repository when called', () async {
      // Arrange
      when(() => mockRepository.saveMessage(testMessage))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(testMessage);

      // Assert
      expect(result.isRight(), true);
      verify(() => mockRepository.saveMessage(testMessage)).called(1);
      verifyNoMoreInteractions(mockRepository);
    });

    test('should return failure when repository fails', () async {
      // Arrange
      const failure = StorageFailure('Failed to save');
      when(() => mockRepository.saveMessage(testMessage))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await useCase(testMessage);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f, equals(failure)),
        (_) => fail('Should not succeed'),
      );
    });

    test('should handle empty text message', () async {
      // Arrange
      const emptyMessage = Message(
        text: '',
        fontSize: 24,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.center,
      );

      when(() => mockRepository.saveMessage(emptyMessage))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(emptyMessage);

      // Assert
      expect(result.isRight(), true);
      verify(() => mockRepository.saveMessage(emptyMessage)).called(1);
    });

    test('should handle message with emoji', () async {
      // Arrange
      const emojiMessage = Message(
        text: 'Hello 👋 World 🌍',
        fontSize: 24,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.center,
      );

      when(() => mockRepository.saveMessage(emojiMessage))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(emojiMessage);

      // Assert
      expect(result.isRight(), true);
      verify(() => mockRepository.saveMessage(emojiMessage)).called(1);
    });

    test('should handle message with fit to screen enabled', () async {
      // Arrange
      const fitMessage = Message(
        text: 'Big Text',
        fontSize: 100,
        isFitToScreen: true,
        foregroundColor: Colors.red,
        backgroundColor: Colors.blue,
        alignment: TextAlign.center,
      );

      when(() => mockRepository.saveMessage(fitMessage))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await useCase(fitMessage);

      // Assert
      expect(result.isRight(), true);
      verify(() => mockRepository.saveMessage(fitMessage)).called(1);
    });
  });
}
