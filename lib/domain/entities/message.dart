import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message.freezed.dart';

@freezed
class Message with _$Message {
  const factory Message({
    required String text,
    required double fontSize,
    required bool isFitToScreen,
    required Color foregroundColor,
    required Color backgroundColor,
    required TextAlign alignment,
  }) = _Message;

  const Message._();
}
