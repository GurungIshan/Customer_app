// domain/entities/chat_message.dart
class ChatEntity {
  final int chatId;
  final String chatType;
  final String? chatName;
  final int receiverId;
  final String? lastMessage;
  final String? lastMessageAt;

  final bool isRead;

  ChatEntity({
    required this.chatId,
    required this.chatType,
    required this.chatName,
    required this.receiverId,
    this.lastMessage,
    this.lastMessageAt,
    this.isRead = false,
  });
}
