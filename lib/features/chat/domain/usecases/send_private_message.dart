// domain/usecases/send_private_message.dart
import '../entities/chat_message_entity.dart';
import '../repositories/chat_repository.dart';

class SendPrivateMessage {
  final ChatRepository repository;

  SendPrivateMessage(this.repository);

  Future<void> call(ChatMessageEntity message) async {
    await repository.sendPrivateMessage(message);
  }
}
