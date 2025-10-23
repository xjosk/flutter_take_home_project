import 'package:flutter_take_home_project/flutter_take_home_project.dart';
import 'package:hive_ce/hive.dart';
import 'package:image_picker/image_picker.dart';

part 'chat_message_hive_model.g.dart';

@HiveType(typeId: 0)
class ChatMessageHiveModel extends HiveObject implements ChatMessage {
  @HiveField(0)
  @override
  final String id;

  @HiveField(1)
  @override
  final String message;

  @HiveField(2)
  @override
  final String name;

  @HiveField(3)
  @override
  final String role;

  @HiveField(4)
  final String? attachmentPath;

  ChatMessageHiveModel({
    required this.id,
    required this.message,
    required this.name,
    required this.role,
    this.attachmentPath,
  });

  ChatMessageState toState() => ChatMessageState(
    id: id,
    message: message,
    name: name,
    role: role,
    attachment: attachmentPath != null ? XFile(attachmentPath!) : null,
  );
}
