import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';

// Mock implementation for testing
class MockMessageRepository extends Mock implements MessageRepository {}

void main() {
  late MockMessageRepository repository;

  setUp(() {
    repository = MockMessageRepository();
  });

  group('MessageRepository', () {
    const testMessage = Message(
      text: 'Test Message',
      fontSize: 24,
      isFitToScreen: false,
      foregroundColor: Colors.black,
      backgroundColor: Colors.white,
      alignment: TextAlign.center,
    );

    test('loadLastMessage should return Right(Message) when successful', () async {
      // Arrange
      when(() => repository.loadLastMessage())
          .thenAnswer((_) async => const Right(testMessage));

      // Act
      final result = await repository.loadLastMessage();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) => expect(message, equals(testMessage)),
      );
      verify(() => repository.loadLastMessage()).called(1);
    });

    test('loadLastMessage should return Right(null) when no message exists', () async {
      // Arrange
      when(() => repository.loadLastMessage())
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await repository.loadLastMessage();

      // Assert
      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not return failure'),
        (message) => expect(message, isNull),
      );
    });

    test('loadLastMessage should return Left(Failure) when error occurs', () async {
      // Arrange
      const failure = StorageFailure('Failed to load message');
      when(() => repository.loadLastMessage())
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await repository.loadLastMessage();

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f, equals(failure)),
        (message) => fail('Should not return message'),
      );
    });

    test('saveMessage should return Right(void) when successful', () async {
      // Arrange
      when(() => repository.saveMessage(testMessage))
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await repository.saveMessage(testMessage);

      // Assert
      expect(result.isRight(), true);
      verify(() => repository.saveMessage(testMessage)).called(1);
    });

    test('saveMessage should return Left(Failure) when error occurs', () async {
      // Arrange
      const failure = StorageFailure('Failed to save message');
      when(() => repository.saveMessage(testMessage))
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await repository.saveMessage(testMessage);

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f.message, 'Failed to save message'),
        (_) => fail('Should not succeed'),
      );
    });

    test('clearMessage should return Right(void) when successful', () async {
      // Arrange
      when(() => repository.clearMessage())
          .thenAnswer((_) async => const Right(null));

      // Act
      final result = await repository.clearMessage();

      // Assert
      expect(result.isRight(), true);
      verify(() => repository.clearMessage()).called(1);
    });

    test('clearMessage should return Left(Failure) when error occurs', () async {
      // Arrange
      const failure = StorageFailure('Failed to clear message');
      when(() => repository.clearMessage())
          .thenAnswer((_) async => const Left(failure));

      // Act
      final result = await repository.clearMessage();

      // Assert
      expect(result.isLeft(), true);
      result.fold(
        (f) => expect(f.message, 'Failed to clear message'),
        (_) => fail('Should not succeed'),
      );
    });
  });
}
