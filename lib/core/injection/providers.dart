import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sign_app/data/data_sources/local_storage.dart';
import 'package:sign_app/data/repositories/message_repository_impl.dart';
import 'package:sign_app/domain/repositories/message_repository.dart';
import 'package:sign_app/domain/use_cases/load_message.dart';
import 'package:sign_app/domain/use_cases/save_message.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

final localStorageProvider = Provider<LocalStorage>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorage(prefs);
});

final messageRepositoryProvider = Provider<MessageRepository>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  return MessageRepositoryImpl(localStorage);
});

final saveMessageUseCaseProvider = Provider<SaveMessage>((ref) {
  final repository = ref.watch(messageRepositoryProvider);
  return SaveMessage(repository);
});

final loadMessageUseCaseProvider = Provider<LoadMessage>((ref) {
  final repository = ref.watch(messageRepositoryProvider);
  return LoadMessage(repository);
});
