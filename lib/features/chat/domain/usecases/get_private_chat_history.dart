// domain/usecases/get_private_chat_history.dart
import '../entities/chat_message_entity.dart';
import '../repositories/chat_repository.dart';

class GetPrivateChatHistory {
  final ChatRepository repository;

  GetPrivateChatHistory(this.repository);

  Future<List<ChatMessageEntity>> call(int reciverID) async {
    return await repository.getPrivateHistory(reciverID);
  }
}
