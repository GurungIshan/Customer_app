import '../entities/feedback_entity.dart';
import '../entities/save_feedback_entity.dart';

abstract class FeedbackPublicRepository {
  Future<String> savePublicFeedback(SaveFeedbackEntity feedback);

  Future<List<FeedbackEntity>> getCustomerFeedback(String cardNo);
}