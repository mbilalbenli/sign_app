import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sign_app/domain/entities/message.dart';

part 'user_preferences.freezed.dart';

@freezed
class UserPreferences with _$UserPreferences {
  const factory UserPreferences({
    required int appLaunchCount,
    Message? lastMessage,
    DateTime? lastUsedTimestamp,
  }) = _UserPreferences;

  const UserPreferences._();
}
