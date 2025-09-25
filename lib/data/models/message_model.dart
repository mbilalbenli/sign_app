import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:sign_app/domain/entities/message.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@freezed
class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String text,
    required double fontSize,
    required bool isFitToScreen,
    required int foregroundColor,
    required int backgroundColor,
    required String alignment,
  }) = _MessageModel;

  const MessageModel._();

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);

  // Convert from domain entity
  factory MessageModel.fromEntity(Message message) {
    return MessageModel(
      text: message.text,
      fontSize: message.fontSize,
      isFitToScreen: message.isFitToScreen,
      foregroundColor: message.foregroundColor.toARGB32(),
      backgroundColor: message.backgroundColor.toARGB32(),
      alignment: message.alignment == TextAlign.center ? 'center' : 'left',
    );
  }

  // Convert to domain entity
  Message toEntity() {
    return Message(
      text: text,
      fontSize: fontSize,
      isFitToScreen: isFitToScreen,
      foregroundColor: Color(foregroundColor),
      backgroundColor: Color(backgroundColor),
      alignment: alignment == 'center' ? TextAlign.center : TextAlign.left,
    );
  }
}
