import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';

class ChatModel extends ChatEntity {
  ChatModel({
    super.isRead,
    required super.chatId,
    required super.chatType,
    required super.chatName,
    required super.lastMessage,
    required super.lastMessageAt,
    required super.receiverId,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json) {
    return ChatModel(
      isRead: json['isRead'] ?? false,
      chatId: json['chatId'],
      chatType: json['chatType'],
      chatName: json['chatName'],
      lastMessage: json['lastMessage'],
      lastMessageAt: json['lastMessageAt'],
      receiverId: json['receiverId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "chatType": chatType,
      "chatId": chatId,
      "chatName": chatName,
      "lastMessage": lastMessage,
      "lastMessageAt": lastMessageAt,
      "isRead": isRead,
      "receiverId": receiverId,
    };
  }
}
