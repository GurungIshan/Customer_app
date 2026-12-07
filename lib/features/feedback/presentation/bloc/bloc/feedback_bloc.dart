import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/get_customer_feedback_usecase.dart';
import 'package:mero_din_app/features/feedback/domain/usecases/save_public_feedback_usecase.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/events/feedback_event.dart';
import 'package:mero_din_app/features/feedback/presentation/bloc/state/feedback_state.dart';

class FeedbackPublicBloc extends Bloc<FeedbackEvent, FeedbackState> {
  final SavePublicFeedbackUseCase savePublicFeedbackUseCase;
  final GetCustomerFeedbackUseCase getCustomerFeedbackUseCase;

  FeedbackPublicBloc({
    required this.savePublicFeedbackUseCase,
    required this.getCustomerFeedbackUseCase,
  }) : super(FeedbackInitial()) {
    on<SavePublicFeedbackEvent>(_onSavePublicFeedback);
    on<GetCustomerFeedbackEvent>(_onGetCustomerFeedback);
  }

  Future<void> _onSavePublicFeedback(
    SavePublicFeedbackEvent event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(FeedbackLoading());

    try {
      final submitId = await savePublicFeedbackUseCase(event.feedback);

      emit(
        FeedbackSuccess(
          message: 'Feedback submitted successfully',
          submitId: submitId,
        ),
      );
    } catch (e) {
      emit(FeedbackFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }

  Future<void> _onGetCustomerFeedback(
    GetCustomerFeedbackEvent event,
    Emitter<FeedbackState> emit,
  ) async {
    emit(FeedbackLoading());

    try {
      final feedbackList = await getCustomerFeedbackUseCase(event.cardNo);

      emit(CustomerFeedbackLoaded(feedbackList));
    } catch (e) {
      emit(FeedbackFailure(e.toString().replaceFirst('Exception: ', '')));
    }
  }
}
