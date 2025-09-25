import 'package:fpdart/fpdart.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/data/data_sources/local_storage.dart';
import 'package:sign_app/data/models/message_model.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';

class MessageRepositoryImpl implements MessageRepository {
  final LocalStorage localStorage;

  MessageRepositoryImpl(this.localStorage);

  @override
  Future<Either<Failure, Message?>> loadLastMessage() async {
    try {
      final model = await localStorage.loadMessage();
      return Right(model?.toEntity());
    } on FormatException catch (e) {
      return Left(ParseFailure(e.message));
    } catch (e) {
      return Left(StorageFailure('Failed to load message: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> saveMessage(Message message) async {
    try {
      final model = MessageModel.fromEntity(message);
      final success = await localStorage.saveMessage(model);
      if (success) {
        return const Right(null);
      } else {
        return const Left(StorageFailure('Failed to save message'));
      }
    } catch (e) {
      return Left(StorageFailure('Failed to save message: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearMessage() async {
    try {
      final success = await localStorage.clearMessage();
      if (success) {
        return const Right(null);
      } else {
        return const Left(StorageFailure('Failed to clear message'));
      }
    } catch (e) {
      return Left(StorageFailure('Failed to clear message: $e'));
    }
  }
}