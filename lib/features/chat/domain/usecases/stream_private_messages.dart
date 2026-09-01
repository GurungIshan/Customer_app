import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';
import 'package:mero_din_app/features/chat/domain/repositories/chat_repository.dart';

class StreamPrivateMessages {
  final ChatRepository repository;
  StreamPrivateMessages(this.repository);

  Stream<ChatMessageEntity> call() {
    return repository.getPrivateMessagesStream();
  }
}
