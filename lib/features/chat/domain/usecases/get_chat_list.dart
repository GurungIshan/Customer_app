// domain/usecases/get_private_chat_history.dart
import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';

import '../repositories/chat_repository.dart';

class GetMessageListUseCase {
  final ChatRepository repository;

  GetMessageListUseCase(this.repository);

  Future<List<ChatEntity>> call() async {
    return await repository.getMessageList();
  }
}
