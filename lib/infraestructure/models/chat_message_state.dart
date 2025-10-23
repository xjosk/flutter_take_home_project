import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:image_picker/image_picker.dart';

class ChatMessageState extends ChatMessage {
  final bool sending;
  final bool errored;
  final XFile? attachment;

  ChatMessageState({
    required super.id,
    required super.message,
    required super.name,
    required super.role,
    this.sending = false,
    this.errored = false,
    this.attachment,
  });

  ChatMessageState copyWith({
    String? id,
    String? message,
    String? name,
    String? role,
    bool? sending,
    bool? errored,
    XFile? attachment,
  }) {
    return ChatMessageState(
      id: id ?? this.id,
      message: message ?? this.message,
      name: name ?? this.name,
      role: role ?? this.role,
      sending: sending ?? this.sending,
      errored: errored ?? this.errored,
      attachment: attachment ?? this.attachment,
    );
  }

  ChatMessageHiveModel toHiveModel() => ChatMessageHiveModel(
    id: id,
    message: message,
    name: name,
    role: role,
    attachmentPath: attachment?.path,
  );
}
