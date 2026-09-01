import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/call_log_entity.dart';
import '../../domain/usecases/get_recent_calls_usecase.dart';

class CallLogState {
  final bool isLoading;
  final List<PhoneCallLogEntity> calls;
  final String? error;

  CallLogState({this.isLoading = false, this.calls = const [], this.error});

  CallLogState copyWith({
    bool? isLoading,
    List<PhoneCallLogEntity>? calls,
    String? error,
  }) {
    return CallLogState(
      isLoading: isLoading ?? this.isLoading,
      calls: calls ?? this.calls,
      error: error ?? this.error,
    );
  }
}

class CallLogCubit extends Cubit<CallLogState> {
  final GetRecentCallsUseCase getRecentCallsUseCase;

  CallLogCubit(this.getRecentCallsUseCase) : super(CallLogState());

  Future<void> fetchCallLogs() async {
    emit(state.copyWith(isLoading: true));
    try {
      final result = await getRecentCallsUseCase();
      emit(state.copyWith(isLoading: false, calls: result));
    } catch (e) {
      emit(state.copyWith(isLoading: false, error: e.toString()));
    }
  }
}
