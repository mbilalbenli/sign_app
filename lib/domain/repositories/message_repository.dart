import 'package:fpdart/fpdart.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/domain/entities/message.dart';

abstract class MessageRepository {
  Future<Either<Failure, Message?>> loadLastMessage();
  Future<Either<Failure, void>> saveMessage(Message message);
  Future<Either<Failure, void>> clearMessage();
}
