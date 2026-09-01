import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/chat/domain/entities/chat_entity.dart';
import 'package:mero_din_app/features/chat/domain/usecases/get_chat_list.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_event.dart';
import 'package:mero_din_app/features/chat/presentation/bloc/all_message_state.dart';

class AllMessageBloc extends Bloc<AllMessageEvent, AllMessageState> {
  final GetMessageListUseCase getMessageListUseCase;
  AllMessageBloc(this.getMessageListUseCase) : super(ChatListInitial()) {
    on<LoadMessageList>((event, emit) async {
      emit(ChatListLoading());
      final List<ChatEntity> data = await getMessageListUseCase.call();
      emit(ChatListLoaded(data));
    });
  }
}
