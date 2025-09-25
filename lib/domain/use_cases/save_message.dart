import 'package:fpdart/fpdart.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';

class SaveMessage {
  SaveMessage(this.repository);
  final MessageRepository repository;

  Future<Either<Failure, void>> call(Message message) {
    return repository.saveMessage(message);
  }
}
