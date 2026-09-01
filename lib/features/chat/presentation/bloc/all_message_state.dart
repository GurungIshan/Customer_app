import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';

abstract class AllMessageState {}

class ChatListInitial extends AllMessageState {}

class ChatListLoading extends AllMessageState {}

class ChatListLoaded extends AllMessageState {
  final List<ChatEntity> messages;
  ChatListLoaded(this.messages);
}

class ChatListError extends AllMessageState {
  final String message;
  ChatListError(this.message);
}
