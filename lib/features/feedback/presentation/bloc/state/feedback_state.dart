import 'package:mero_din_app/features/feedback/domain/entities/feedback_entity.dart';

abstract class FeedbackState {}

class FeedbackInitial extends FeedbackState {}

class FeedbackLoading extends FeedbackState {}

class FeedbackSuccess extends FeedbackState {
  final String message;
  final String submitId;

  FeedbackSuccess({required this.message, required this.submitId});
}

class FeedbackFailure extends FeedbackState {
  final String message;

  FeedbackFailure(this.message);
}

class CustomerFeedbackLoaded extends FeedbackState {
  final List<FeedbackEntity> feedbackList;

  CustomerFeedbackLoaded(this.feedbackList);
}
