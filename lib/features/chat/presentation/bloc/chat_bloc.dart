// presentation/blocs/chat_bloc.dart
import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/chat/domain/entities/chat_message_entity.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_chat_list.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_group_chat_history.dart';
import 'package:mero_din_app/features/chat/domain/usecases/send_group_message.dart';
import 'package:mero_din_app/features/chat/domain/usecases/stream_group_messages.dart';

import '../../domain/usecases/get_private_chat_history.dart';
import '../../domain/usecases/send_private_message.dart';
import '../../domain/usecases/stream_private_messages.dart';
import 'chat_event.dart';
import 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetPrivateChatHistory getPrivateHistory;
  final GetGroupChatHistory getGroupChatHistory;
  final SendPrivateMessage sendPrivateMessage;
  final StreamPrivateMessages streamPrivateMessages;
  final SendGroupMessage sendGroupMessage;
  final StreamGroupMessages streamGroupMessages;
  final GetMessageListUseCase getMessageListUseCase;
  StreamSubscription<ChatMessageEntity>? _streamSub;

  ChatBloc(
    this.getPrivateHistory,
    this.sendPrivateMessage,
    this.streamPrivateMessages,
    this.getGroupChatHistory,
    this.sendGroupMessage,
    this.streamGroupMessages,
    this.getMessageListUseCase,
  ) : super(ChatInitialState()) {
    on<LoadPrivateChatEvent>((event, emit) async {
      emit(ChatLoadingState());
      try {
        final messages = await getPrivateHistory(event.reciverID);
        emit(ChatLoadedState(messages));
      } catch (e) {
        emit(ChatErrorState(e.toString()));
      }
    });
    on<SendPrivateMessageEvent>((event, emit) async {
      try {
        await sendPrivateMessage(event.message);
      } catch (e) {
        throw e.toString();
      }
      if (state is ChatLoadedState) {
        final prev = List<ChatMessageEntity>.from(
          (state as ChatLoadedState).messages,
        );
        prev.add(event.message);
        emit(ChatLoadedState(prev));
      }
    });
    on<NewIncomingPrivateMessageEvent>((event, emit) {
      if (state is ChatLoadedState) {
        final prev = (state as ChatLoadedState).messages;
        emit(ChatLoadedState([...prev, event.message]));
      }
    });

    _listenToIncomingMessages();
  }

  void _listenToIncomingMessages() {
    _streamSub = streamPrivateMessages().listen((msg) {
      add(NewIncomingPrivateMessageEvent(msg));
    });
  }

  @override
  Future<void> close() {
    _streamSub?.cancel();
    return super.close();
  }
}
