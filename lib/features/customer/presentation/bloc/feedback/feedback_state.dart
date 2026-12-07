import 'package:mero_din_app/features/customer/domain/entities/feedback_entity.dart';
import 'package:mero_din_app/features/customer/domain/entities/feedback_result_entity.dart';

enum FeedbackStatus { initial, loading, success, failure }

class FeedbackState {
  final FeedbackStatus status;
  final FeedbackResultEntity? result;
  final List<FeedbackEntity> feedbackList;
  final String errorMessage;

  const FeedbackState({
    this.status = FeedbackStatus.initial,
    this.result,
    this.feedbackList = const [],
    this.errorMessage = '',
  });

  bool get isLoading => status == FeedbackStatus.loading;

  FeedbackState copyWith({
    FeedbackStatus? status,
    FeedbackResultEntity? result,
    List<FeedbackEntity>? feedbackList,
    String? errorMessage,
  }) {
    return FeedbackState(
      status: status ?? this.status,
      result: result ?? this.result,
      feedbackList: feedbackList ?? this.feedbackList,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
