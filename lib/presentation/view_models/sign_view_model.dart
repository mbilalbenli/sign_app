import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sign_app/core/errors/failures.dart';
import 'package:sign_app/core/injection/providers.dart';
import 'package:sign_app/core/utils/logger.dart';
import 'package:sign_app/domain/entities/display_settings.dart';
import 'package:sign_app/domain/entities/message.dart';
import 'package:sign_app/domain/entities/user_preferences.dart';
import 'package:sign_app/domain/use_cases/load_message.dart';
import 'package:sign_app/domain/use_cases/save_message.dart';

class SignViewState {
  const SignViewState({
    required this.message,
    required this.displaySettings,
    required this.userPreferences,
    this.isLoading = false,
    this.errorMessage,
  });

  factory SignViewState.initial() {
    return const SignViewState(
      message: Message(
        text: '',
        fontSize: 24,
        isFitToScreen: false,
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        alignment: TextAlign.center,
      ),
      displaySettings: DisplaySettings(
        previousBrightness: -1,
        currentOrientation: DeviceOrientation.portraitUp,
        isWakeLockEnabled: false,
        isImmersiveMode: false,
      ),
      userPreferences: UserPreferences(appLaunchCount: 1),
    );
  }

  final Message message;
  final DisplaySettings displaySettings;
  final UserPreferences userPreferences;
  final bool isLoading;
  final String? errorMessage;

  SignViewState copyWith({
    Message? message,
    DisplaySettings? displaySettings,
    UserPreferences? userPreferences,
    bool? isLoading,
    String? errorMessage,
  }) {
    return SignViewState(
      message: message ?? this.message,
      displaySettings: displaySettings ?? this.displaySettings,
      userPreferences: userPreferences ?? this.userPreferences,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }
}

class SignViewModel extends StateNotifier<SignViewState> {
  SignViewModel({
    required SaveMessage saveMessage,
    required LoadMessage loadMessage,
  })  : _saveMessage = saveMessage,
        _loadMessage = loadMessage,
        super(SignViewState.initial()) {
    _initializeApp();
  }

  final SaveMessage _saveMessage;
  final LoadMessage _loadMessage;

  Future<void> _initializeApp() async {
    AppLogger.info('Initializing Sign App', tag: 'INIT');
    state = state.copyWith(isLoading: true);

    AppLogger.debug('Loading saved message from storage', tag: 'INIT');
    final result = await _loadMessage();
    result.fold(
      (failure) {
        AppLogger.error('Failed to load message', error: failure, tag: 'INIT');
        state = state.copyWith(
          isLoading: false,
          errorMessage: _mapFailureToMessage(failure),
        );
      },
      (message) {
        if (message != null) {
          AppLogger.success('Message loaded from storage', tag: 'INIT');
          AppLogger.messageUpdate(
            text: message.text,
            fontSize: message.fontSize,
            isFitToScreen: message.isFitToScreen,
          );
          state = state.copyWith(
            message: message,
            isLoading: false,
          );
        } else {
          AppLogger.info('No saved message found, using defaults', tag: 'INIT');
          state = state.copyWith(isLoading: false);
        }
      },
    );
  }

  Future<void> updateMessage(Message message) async {
    AppLogger.messageUpdate(
      text: message.text != state.message.text ? message.text : null,
      fontSize: message.fontSize != state.message.fontSize ? message.fontSize : null,
      isFitToScreen: message.isFitToScreen != state.message.isFitToScreen
          ? message.isFitToScreen : null,
      alignment: message.alignment != state.message.alignment
          ? message.alignment.toString() : null,
      textColor: message.foregroundColor != state.message.foregroundColor
          ? '#${message.foregroundColor.toARGB32().toRadixString(16).toUpperCase()}' : null,
      backgroundColor: message.backgroundColor != state.message.backgroundColor
          ? '#${message.backgroundColor.toARGB32().toRadixString(16).toUpperCase()}' : null,
    );

    state = state.copyWith(message: message);
    await _saveCurrentMessage();
  }

  Future<void> updateDisplaySettings(DisplaySettings settings) async {
    AppLogger.displaySettingsUpdate(
      immersiveMode: settings.isImmersiveMode != state.displaySettings.isImmersiveMode
          ? settings.isImmersiveMode : null,
      keepAwake: settings.isWakeLockEnabled != state.displaySettings.isWakeLockEnabled
          ? settings.isWakeLockEnabled : null,
      brightness: settings.previousBrightness != state.displaySettings.previousBrightness
          ? settings.previousBrightness : null,
      orientation: settings.currentOrientation != state.displaySettings.currentOrientation
          ? settings.currentOrientation.toString() : null,
    );

    state = state.copyWith(displaySettings: settings);
  }

  Future<void> updateUserPreferences(UserPreferences preferences) async {
    AppLogger.debug('User preferences updated', tag: 'PREFS');
    state = state.copyWith(userPreferences: preferences);
  }

  Future<void> clearMessage() async {
    AppLogger.action('Clearing message', tag: 'CLEAR');
    state = state.copyWith(
      message: SignViewState.initial().message,
    );
    await _saveCurrentMessage();
    AppLogger.success('Message cleared', tag: 'CLEAR');
  }

  Future<void> _saveCurrentMessage() async {
    AppLogger.debug('Saving message to storage', tag: 'SAVE');
    final result = await _saveMessage(state.message);
    result.fold(
      (failure) {
        AppLogger.error('Failed to save message', error: failure, tag: 'SAVE');
        state = state.copyWith(
          errorMessage: _mapFailureToMessage(failure),
        );
      },
      (_) {
        AppLogger.storage('Message saved');
      },
    );
  }

  String _mapFailureToMessage(Failure failure) {
    if (failure is StorageFailure) {
      return failure.message;
    } else if (failure is ParseFailure) {
      return failure.message;
    } else {
      return 'An unexpected error occurred';
    }
  }

  void clearError() {
    // ignore: avoid_redundant_argument_values
    state = state.copyWith(errorMessage: null);
  }
}

final signViewModelProvider =
    StateNotifierProvider<SignViewModel, SignViewState>((ref) {
  final saveMessage = ref.watch(saveMessageUseCaseProvider);
  final loadMessage = ref.watch(loadMessageUseCaseProvider);

  return SignViewModel(
    saveMessage: saveMessage,
    loadMessage: loadMessage,
  );
});
