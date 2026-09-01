// domain/entities/chat_message.dart
class ChatMessageEntity {
  final int id;
  final int senderId;
  final int? receiverId;
  final int? groupId;
  final String messageText;
  final DateTime sentAt;
  final bool isRead;

  ChatMessageEntity({
    required this.id,
    required this.senderId,
    this.receiverId,
    this.groupId,
    required this.messageText,
    required this.sentAt,
    this.isRead = false,
  });
}

class ChatGroupEntity {
  final int id;
  final String groupName;
  final List<int> memberIds;

  ChatGroupEntity({
    required this.id,
    required this.groupName,
    required this.memberIds,
  });
}
