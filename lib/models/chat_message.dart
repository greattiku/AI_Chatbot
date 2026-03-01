enum MessageRole { user, assistant }

class ChatMessage {
  final String id;
  final MessageRole role;
  String content;

  ChatMessage({required this.id, required this.role, required this.content});
}
