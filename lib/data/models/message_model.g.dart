// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageModelImpl _$$MessageModelImplFromJson(Map<String, dynamic> json) =>
    $checkedCreate(
      r'_$MessageModelImpl',
      json,
      ($checkedConvert) {
        final val = _$MessageModelImpl(
          text: $checkedConvert('text', (v) => v as String),
          fontSize: $checkedConvert('font_size', (v) => (v as num).toDouble()),
          isFitToScreen: $checkedConvert('is_fit_to_screen', (v) => v as bool),
          foregroundColor: $checkedConvert(
            'foreground_color',
            (v) => (v as num).toInt(),
          ),
          backgroundColor: $checkedConvert(
            'background_color',
            (v) => (v as num).toInt(),
          ),
          alignment: $checkedConvert('alignment', (v) => v as String),
        );
        return val;
      },
      fieldKeyMap: const {
        'fontSize': 'font_size',
        'isFitToScreen': 'is_fit_to_screen',
        'foregroundColor': 'foreground_color',
        'backgroundColor': 'background_color',
      },
    );

Map<String, dynamic> _$$MessageModelImplToJson(_$MessageModelImpl instance) =>
    <String, dynamic>{
      'text': instance.text,
      'font_size': instance.fontSize,
      'is_fit_to_screen': instance.isFitToScreen,
      'foreground_color': instance.foregroundColor,
      'background_color': instance.backgroundColor,
      'alignment': instance.alignment,
    };
