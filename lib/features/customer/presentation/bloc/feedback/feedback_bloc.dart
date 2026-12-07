import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/domain/usecases/filter_feedback_usecase.dart';
import 'package:mero_din_app/features/customer/domain/usecases/save_feedback_usecase.dart';

import 'feedback_event.dart';
import 'feedback_state.dart';

class FeedbackBloc extends Bloc<FeedbackEvent, FeedbackState> {
  final SaveFeedbackUseCase saveFeedbackUseCase;
  final FilterFeedbackUseCase filterFeedbackUseCase;

  FeedbackBloc({
    required this.saveFeedbackUseCase,
    required this.filterFeedbackUseCase,
  }) : super(const FeedbackState()) {
    on<SaveFeedbackEvent>(_onSaveFeedback);
    on<FilterFeedbackEvent>(_onFilterFeedback);
  }

  Future<void> _onSaveFeedback(
    SaveFeedbackEvent event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(state.copyWith(status: FeedbackStatus.loading, errorMessage: ''));

    try {
      final result = await saveFeedbackUseCase(event.feedback);

      emit(
        state.copyWith(
          status: result.isSuccess
              ? FeedbackStatus.success
              : FeedbackStatus.failure,
          result: result,
          errorMessage: result.isSuccess ? '' : result.message,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FeedbackStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onFilterFeedback(
    FilterFeedbackEvent event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(state.copyWith(status: FeedbackStatus.loading, errorMessage: ''));

    try {
      final feedbackList = await filterFeedbackUseCase(cardNo: event.cardNo);

      emit(
        state.copyWith(
          status: FeedbackStatus.success,
          feedbackList: feedbackList,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: FeedbackStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
