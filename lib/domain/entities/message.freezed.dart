// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$Message {
  String get text => throw _privateConstructorUsedError;
  double get fontSize => throw _privateConstructorUsedError;
  bool get isFitToScreen => throw _privateConstructorUsedError;
  Color get foregroundColor => throw _privateConstructorUsedError;
  Color get backgroundColor => throw _privateConstructorUsedError;
  TextAlign get alignment => throw _privateConstructorUsedError;

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageCopyWith<Message> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageCopyWith<$Res> {
  factory $MessageCopyWith(Message value, $Res Function(Message) then) =
      _$MessageCopyWithImpl<$Res, Message>;
  @useResult
  $Res call({
    String text,
    double fontSize,
    bool isFitToScreen,
    Color foregroundColor,
    Color backgroundColor,
    TextAlign alignment,
  });
}

/// @nodoc
class _$MessageCopyWithImpl<$Res, $Val extends Message>
    implements $MessageCopyWith<$Res> {
  _$MessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? fontSize = null,
    Object? isFitToScreen = null,
    Object? foregroundColor = null,
    Object? backgroundColor = null,
    Object? alignment = null,
  }) {
    return _then(
      _value.copyWith(
            text: null == text
                ? _value.text
                : text // ignore: cast_nullable_to_non_nullable
                      as String,
            fontSize: null == fontSize
                ? _value.fontSize
                : fontSize // ignore: cast_nullable_to_non_nullable
                      as double,
            isFitToScreen: null == isFitToScreen
                ? _value.isFitToScreen
                : isFitToScreen // ignore: cast_nullable_to_non_nullable
                      as bool,
            foregroundColor: null == foregroundColor
                ? _value.foregroundColor
                : foregroundColor // ignore: cast_nullable_to_non_nullable
                      as Color,
            backgroundColor: null == backgroundColor
                ? _value.backgroundColor
                : backgroundColor // ignore: cast_nullable_to_non_nullable
                      as Color,
            alignment: null == alignment
                ? _value.alignment
                : alignment // ignore: cast_nullable_to_non_nullable
                      as TextAlign,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MessageImplCopyWith<$Res> implements $MessageCopyWith<$Res> {
  factory _$$MessageImplCopyWith(
    _$MessageImpl value,
    $Res Function(_$MessageImpl) then,
  ) = __$$MessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String text,
    double fontSize,
    bool isFitToScreen,
    Color foregroundColor,
    Color backgroundColor,
    TextAlign alignment,
  });
}

/// @nodoc
class __$$MessageImplCopyWithImpl<$Res>
    extends _$MessageCopyWithImpl<$Res, _$MessageImpl>
    implements _$$MessageImplCopyWith<$Res> {
  __$$MessageImplCopyWithImpl(
    _$MessageImpl _value,
    $Res Function(_$MessageImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? text = null,
    Object? fontSize = null,
    Object? isFitToScreen = null,
    Object? foregroundColor = null,
    Object? backgroundColor = null,
    Object? alignment = null,
  }) {
    return _then(
      _$MessageImpl(
        text: null == text
            ? _value.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        fontSize: null == fontSize
            ? _value.fontSize
            : fontSize // ignore: cast_nullable_to_non_nullable
                  as double,
        isFitToScreen: null == isFitToScreen
            ? _value.isFitToScreen
            : isFitToScreen // ignore: cast_nullable_to_non_nullable
                  as bool,
        foregroundColor: null == foregroundColor
            ? _value.foregroundColor
            : foregroundColor // ignore: cast_nullable_to_non_nullable
                  as Color,
        backgroundColor: null == backgroundColor
            ? _value.backgroundColor
            : backgroundColor // ignore: cast_nullable_to_non_nullable
                  as Color,
        alignment: null == alignment
            ? _value.alignment
            : alignment // ignore: cast_nullable_to_non_nullable
                  as TextAlign,
      ),
    );
  }
}

/// @nodoc

class _$MessageImpl extends _Message {
  const _$MessageImpl({
    required this.text,
    required this.fontSize,
    required this.isFitToScreen,
    required this.foregroundColor,
    required this.backgroundColor,
    required this.alignment,
  }) : super._();

  @override
  final String text;
  @override
  final double fontSize;
  @override
  final bool isFitToScreen;
  @override
  final Color foregroundColor;
  @override
  final Color backgroundColor;
  @override
  final TextAlign alignment;

  @override
  String toString() {
    return 'Message(text: $text, fontSize: $fontSize, isFitToScreen: $isFitToScreen, foregroundColor: $foregroundColor, backgroundColor: $backgroundColor, alignment: $alignment)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageImpl &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.fontSize, fontSize) ||
                other.fontSize == fontSize) &&
            (identical(other.isFitToScreen, isFitToScreen) ||
                other.isFitToScreen == isFitToScreen) &&
            (identical(other.foregroundColor, foregroundColor) ||
                other.foregroundColor == foregroundColor) &&
            (identical(other.backgroundColor, backgroundColor) ||
                other.backgroundColor == backgroundColor) &&
            (identical(other.alignment, alignment) ||
                other.alignment == alignment));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    text,
    fontSize,
    isFitToScreen,
    foregroundColor,
    backgroundColor,
    alignment,
  );

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageImplCopyWith<_$MessageImpl> get copyWith =>
      __$$MessageImplCopyWithImpl<_$MessageImpl>(this, _$identity);
}

abstract class _Message extends Message {
  const factory _Message({
    required final String text,
    required final double fontSize,
    required final bool isFitToScreen,
    required final Color foregroundColor,
    required final Color backgroundColor,
    required final TextAlign alignment,
  }) = _$MessageImpl;
  const _Message._() : super._();

  @override
  String get text;
  @override
  double get fontSize;
  @override
  bool get isFitToScreen;
  @override
  Color get foregroundColor;
  @override
  Color get backgroundColor;
  @override
  TextAlign get alignment;

  /// Create a copy of Message
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageImplCopyWith<_$MessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
