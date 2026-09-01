// presentation/blocs/chat_state.dart

import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';
import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';

abstract class ChatState {}

class ChatInitialState extends ChatState {}

class ChatLoadingState extends ChatState {}

class ChatLoadedState extends ChatState {
  final List<ChatMessageEntity> messages;
  ChatLoadedState(this.messages);
}

class ChatListLoadedState extends ChatState {
  final List<ChatEntity> messages;
  ChatListLoadedState(this.messages);
}

class ChatErrorState extends ChatState {
  final String message;
  ChatErrorState(this.message);
}
