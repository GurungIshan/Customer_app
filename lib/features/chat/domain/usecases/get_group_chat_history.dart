// domain/usecases/get_group_chat_history.dart
import '../entities/chat_message_entity.dart';
import '../repositories/chat_repository.dart';

class GetGroupChatHistory {
  final ChatRepository repository;

  GetGroupChatHistory(this.repository);

  Future<List<ChatMessageEntity>> call(int groupId) async {
    return await repository.getGroupHistory(groupId);
  }
}
