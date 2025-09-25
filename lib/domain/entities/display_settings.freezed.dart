// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$DisplaySettings {
  double get previousBrightness => throw _privateConstructorUsedError;
  DeviceOrientation get currentOrientation =>
      throw _privateConstructorUsedError;
  bool get isWakeLockEnabled => throw _privateConstructorUsedError;
  bool get isImmersiveMode => throw _privateConstructorUsedError;

  /// Create a copy of DisplaySettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DisplaySettingsCopyWith<DisplaySettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DisplaySettingsCopyWith<$Res> {
  factory $DisplaySettingsCopyWith(
    DisplaySettings value,
    $Res Function(DisplaySettings) then,
  ) = _$DisplaySettingsCopyWithImpl<$Res, DisplaySettings>;
  @useResult
  $Res call({
    double previousBrightness,
    DeviceOrientation currentOrientation,
    bool isWakeLockEnabled,
    bool isImmersiveMode,
  });
}

/// @nodoc
class _$DisplaySettingsCopyWithImpl<$Res, $Val extends DisplaySettings>
    implements $DisplaySettingsCopyWith<$Res> {
  _$DisplaySettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DisplaySettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousBrightness = null,
    Object? currentOrientation = null,
    Object? isWakeLockEnabled = null,
    Object? isImmersiveMode = null,
  }) {
    return _then(
      _value.copyWith(
            previousBrightness: null == previousBrightness
                ? _value.previousBrightness
                : previousBrightness // ignore: cast_nullable_to_non_nullable
                      as double,
            currentOrientation: null == currentOrientation
                ? _value.currentOrientation
                : currentOrientation // ignore: cast_nullable_to_non_nullable
                      as DeviceOrientation,
            isWakeLockEnabled: null == isWakeLockEnabled
                ? _value.isWakeLockEnabled
                : isWakeLockEnabled // ignore: cast_nullable_to_non_nullable
                      as bool,
            isImmersiveMode: null == isImmersiveMode
                ? _value.isImmersiveMode
                : isImmersiveMode // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DisplaySettingsImplCopyWith<$Res>
    implements $DisplaySettingsCopyWith<$Res> {
  factory _$$DisplaySettingsImplCopyWith(
    _$DisplaySettingsImpl value,
    $Res Function(_$DisplaySettingsImpl) then,
  ) = __$$DisplaySettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double previousBrightness,
    DeviceOrientation currentOrientation,
    bool isWakeLockEnabled,
    bool isImmersiveMode,
  });
}

/// @nodoc
class __$$DisplaySettingsImplCopyWithImpl<$Res>
    extends _$DisplaySettingsCopyWithImpl<$Res, _$DisplaySettingsImpl>
    implements _$$DisplaySettingsImplCopyWith<$Res> {
  __$$DisplaySettingsImplCopyWithImpl(
    _$DisplaySettingsImpl _value,
    $Res Function(_$DisplaySettingsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DisplaySettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? previousBrightness = null,
    Object? currentOrientation = null,
    Object? isWakeLockEnabled = null,
    Object? isImmersiveMode = null,
  }) {
    return _then(
      _$DisplaySettingsImpl(
        previousBrightness: null == previousBrightness
            ? _value.previousBrightness
            : previousBrightness // ignore: cast_nullable_to_non_nullable
                  as double,
        currentOrientation: null == currentOrientation
            ? _value.currentOrientation
            : currentOrientation // ignore: cast_nullable_to_non_nullable
                  as DeviceOrientation,
        isWakeLockEnabled: null == isWakeLockEnabled
            ? _value.isWakeLockEnabled
            : isWakeLockEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        isImmersiveMode: null == isImmersiveMode
            ? _value.isImmersiveMode
            : isImmersiveMode // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc

class _$DisplaySettingsImpl extends _DisplaySettings {
  const _$DisplaySettingsImpl({
    required this.previousBrightness,
    required this.currentOrientation,
    required this.isWakeLockEnabled,
    required this.isImmersiveMode,
  }) : super._();

  @override
  final double previousBrightness;
  @override
  final DeviceOrientation currentOrientation;
  @override
  final bool isWakeLockEnabled;
  @override
  final bool isImmersiveMode;

  @override
  String toString() {
    return 'DisplaySettings(previousBrightness: $previousBrightness, currentOrientation: $currentOrientation, isWakeLockEnabled: $isWakeLockEnabled, isImmersiveMode: $isImmersiveMode)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DisplaySettingsImpl &&
            (identical(other.previousBrightness, previousBrightness) ||
                other.previousBrightness == previousBrightness) &&
            (identical(other.currentOrientation, currentOrientation) ||
                other.currentOrientation == currentOrientation) &&
            (identical(other.isWakeLockEnabled, isWakeLockEnabled) ||
                other.isWakeLockEnabled == isWakeLockEnabled) &&
            (identical(other.isImmersiveMode, isImmersiveMode) ||
                other.isImmersiveMode == isImmersiveMode));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    previousBrightness,
    currentOrientation,
    isWakeLockEnabled,
    isImmersiveMode,
  );

  /// Create a copy of DisplaySettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DisplaySettingsImplCopyWith<_$DisplaySettingsImpl> get copyWith =>
      __$$DisplaySettingsImplCopyWithImpl<_$DisplaySettingsImpl>(
        this,
        _$identity,
      );
}

abstract class _DisplaySettings extends DisplaySettings {
  const factory _DisplaySettings({
    required final double previousBrightness,
    required final DeviceOrientation currentOrientation,
    required final bool isWakeLockEnabled,
    required final bool isImmersiveMode,
  }) = _$DisplaySettingsImpl;
  const _DisplaySettings._() : super._();

  @override
  double get previousBrightness;
  @override
  DeviceOrientation get currentOrientation;
  @override
  bool get isWakeLockEnabled;
  @override
  bool get isImmersiveMode;

  /// Create a copy of DisplaySettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DisplaySettingsImplCopyWith<_$DisplaySettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
