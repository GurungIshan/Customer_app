import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';

import '../entities/chat_message_entity.dart';

abstract class ChatRepository {
  // Private chat
  Future<List<ChatMessageEntity>> getPrivateHistory(int reciverID);
  Stream<ChatMessageEntity> getPrivateMessagesStream();
  Future<void> sendPrivateMessage(ChatMessageEntity msg);

  // Group chat
  Future<List<ChatMessageEntity>> getGroupHistory(int groupId);
  Stream<ChatMessageEntity> getGroupMessagesStream();
  Future<void> sendGroupMessage(ChatMessageEntity msg);
  Future<List<ChatEntity>> getMessageList();
}
