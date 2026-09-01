// presentation/blocs/chat_event.dart

import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';

abstract class ChatEvent {}

class LoadPrivateChatEvent extends ChatEvent {
  final int reciverID;
  LoadPrivateChatEvent(this.reciverID);
}

class SendPrivateMessageEvent extends ChatEvent {
  final ChatMessageEntity message;
  SendPrivateMessageEvent(this.message);
}

class NewIncomingPrivateMessageEvent extends ChatEvent {
  final ChatMessageEntity message;
  NewIncomingPrivateMessageEvent(this.message);
}
