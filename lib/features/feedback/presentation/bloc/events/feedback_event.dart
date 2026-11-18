import 'package:mero_din_app/features/feedback/domain/entities/save_feedback_entity.dart';

abstract class FeedbackEvent {}

class SavePublicFeedbackEvent extends FeedbackEvent {
  final SaveFeedbackEntity feedback;

  SavePublicFeedbackEvent(this.feedback);
}

class GetCustomerFeedbackEvent extends FeedbackEvent {
  final String cardNo;

  GetCustomerFeedbackEvent(this.cardNo);
}
