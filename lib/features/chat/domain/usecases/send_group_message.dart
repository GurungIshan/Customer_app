// domain/usecases/send_group_message.dart
import '../entities/chat_message_entity.dart';
import '../repositories/chat_repository.dart';

class SendGroupMessage {
  final ChatRepository repository;

  SendGroupMessage(this.repository);

  Future<void> call(ChatMessageEntity message) async {
    await repository.sendGroupMessage(message);
  }
}
