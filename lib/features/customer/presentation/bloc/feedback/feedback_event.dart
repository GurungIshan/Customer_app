

import 'package:mero_din_app/features/customer/domain/entities/feedback_entity.dart';

abstract class FeedbackEvent {}

class SaveFeedbackEvent extends FeedbackEvent {
  final FeedbackEntity feedback;

  SaveFeedbackEvent(this.feedback);
}

class SavePublicFeedbackEvent extends FeedbackEvent {
  final FeedbackEntity feedback;

  SavePublicFeedbackEvent(this.feedback);
}

class FilterFeedbackEvent extends FeedbackEvent {
  final String cardNo;

  FilterFeedbackEvent(this.cardNo);
}
