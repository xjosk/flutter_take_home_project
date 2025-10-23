abstract class ChatMessage {
  final String id;
  final String message;
  final String name;
  final String role;

  ChatMessage({
    required this.id,
    required this.message,
    required this.name,
    required this.role,
  });
}
