import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';
import 'package:mero_din_app/features/chat/domain/repositories/chat_repository.dart';

class StreamGroupMessages {
  final ChatRepository repository;
  StreamGroupMessages(this.repository);
  Stream<ChatMessageEntity> call() {
    return repository.getGroupMessagesStream();
  }
}
