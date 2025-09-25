// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UserPreferences {
  Message? get lastMessage => throw _privateConstructorUsedError;
  DateTime? get lastUsedTimestamp => throw _privateConstructorUsedError;
  int get appLaunchCount => throw _privateConstructorUsedError;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UserPreferencesCopyWith<UserPreferences> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserPreferencesCopyWith<$Res> {
  factory $UserPreferencesCopyWith(
    UserPreferences value,
    $Res Function(UserPreferences) then,
  ) = _$UserPreferencesCopyWithImpl<$Res, UserPreferences>;
  @useResult
  $Res call({
    Message? lastMessage,
    DateTime? lastUsedTimestamp,
    int appLaunchCount,
  });

  $MessageCopyWith<$Res>? get lastMessage;
}

/// @nodoc
class _$UserPreferencesCopyWithImpl<$Res, $Val extends UserPreferences>
    implements $UserPreferencesCopyWith<$Res> {
  _$UserPreferencesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastMessage = freezed,
    Object? lastUsedTimestamp = freezed,
    Object? appLaunchCount = null,
  }) {
    return _then(
      _value.copyWith(
            lastMessage: freezed == lastMessage
                ? _value.lastMessage
                : lastMessage // ignore: cast_nullable_to_non_nullable
                      as Message?,
            lastUsedTimestamp: freezed == lastUsedTimestamp
                ? _value.lastUsedTimestamp
                : lastUsedTimestamp // ignore: cast_nullable_to_non_nullable
                      as DateTime?,
            appLaunchCount: null == appLaunchCount
                ? _value.appLaunchCount
                : appLaunchCount // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageCopyWith<$Res>? get lastMessage {
    if (_value.lastMessage == null) {
      return null;
    }

    return $MessageCopyWith<$Res>(_value.lastMessage!, (value) {
      return _then(_value.copyWith(lastMessage: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserPreferencesImplCopyWith<$Res>
    implements $UserPreferencesCopyWith<$Res> {
  factory _$$UserPreferencesImplCopyWith(
    _$UserPreferencesImpl value,
    $Res Function(_$UserPreferencesImpl) then,
  ) = __$$UserPreferencesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    Message? lastMessage,
    DateTime? lastUsedTimestamp,
    int appLaunchCount,
  });

  @override
  $MessageCopyWith<$Res>? get lastMessage;
}

/// @nodoc
class __$$UserPreferencesImplCopyWithImpl<$Res>
    extends _$UserPreferencesCopyWithImpl<$Res, _$UserPreferencesImpl>
    implements _$$UserPreferencesImplCopyWith<$Res> {
  __$$UserPreferencesImplCopyWithImpl(
    _$UserPreferencesImpl _value,
    $Res Function(_$UserPreferencesImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? lastMessage = freezed,
    Object? lastUsedTimestamp = freezed,
    Object? appLaunchCount = null,
  }) {
    return _then(
      _$UserPreferencesImpl(
        lastMessage: freezed == lastMessage
            ? _value.lastMessage
            : lastMessage // ignore: cast_nullable_to_non_nullable
                  as Message?,
        lastUsedTimestamp: freezed == lastUsedTimestamp
            ? _value.lastUsedTimestamp
            : lastUsedTimestamp // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        appLaunchCount: null == appLaunchCount
            ? _value.appLaunchCount
            : appLaunchCount // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$UserPreferencesImpl extends _UserPreferences {
  const _$UserPreferencesImpl({
    this.lastMessage,
    this.lastUsedTimestamp,
    required this.appLaunchCount,
  }) : super._();

  @override
  final Message? lastMessage;
  @override
  final DateTime? lastUsedTimestamp;
  @override
  final int appLaunchCount;

  @override
  String toString() {
    return 'UserPreferences(lastMessage: $lastMessage, lastUsedTimestamp: $lastUsedTimestamp, appLaunchCount: $appLaunchCount)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserPreferencesImpl &&
            (identical(other.lastMessage, lastMessage) ||
                other.lastMessage == lastMessage) &&
            (identical(other.lastUsedTimestamp, lastUsedTimestamp) ||
                other.lastUsedTimestamp == lastUsedTimestamp) &&
            (identical(other.appLaunchCount, appLaunchCount) ||
                other.appLaunchCount == appLaunchCount));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, lastMessage, lastUsedTimestamp, appLaunchCount);

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UserPreferencesImplCopyWith<_$UserPreferencesImpl> get copyWith =>
      __$$UserPreferencesImplCopyWithImpl<_$UserPreferencesImpl>(
        this,
        _$identity,
      );
}

abstract class _UserPreferences extends UserPreferences {
  const factory _UserPreferences({
    final Message? lastMessage,
    final DateTime? lastUsedTimestamp,
    required final int appLaunchCount,
  }) = _$UserPreferencesImpl;
  const _UserPreferences._() : super._();

  @override
  Message? get lastMessage;
  @override
  DateTime? get lastUsedTimestamp;
  @override
  int get appLaunchCount;

  /// Create a copy of UserPreferences
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UserPreferencesImplCopyWith<_$UserPreferencesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
