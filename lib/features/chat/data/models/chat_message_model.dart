import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';

class ChatMessageModel extends ChatMessageEntity {
  ChatMessageModel({
    required super.id,
    required super.senderId,
    super.receiverId,
    super.groupId,
    required super.messageText,
    required super.sentAt,
    super.isRead,
  });

  factory ChatMessageModel.fromJson(Map<String, dynamic> json) {
    return ChatMessageModel(
      id: json['id'],
      senderId: json['senderId'],
      receiverId: json['receiverId'],
      groupId: json['groupId'],
      messageText: json['messageText'],
      sentAt: DateTime.parse(json['sentAt']),
      isRead: json['isRead'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "senderId": senderId,
      "receiverId": receiverId,
      "groupId": groupId,
      "messageText": messageText,
      "sentAt": sentAt.toIso8601String(),
      "isRead": isRead,
    };
  }
}

class ChatGroupModel extends ChatGroupEntity {
  ChatGroupModel({
    required super.id,
    required super.groupName,
    required super.memberIds,
  });

  factory ChatGroupModel.fromJson(Map<String, dynamic> json) {
    return ChatGroupModel(
      id: json['id'],
      groupName: json['groupName'],
      memberIds: List<int>.from(json['memberIds']),
    );
  }

  Map<String, dynamic> toJson() {
    return {"id": id, "groupName": groupName, "memberIds": memberIds};
  }
}
