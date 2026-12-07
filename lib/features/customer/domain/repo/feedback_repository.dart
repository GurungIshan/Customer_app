import '../entities/feedback_entity.dart';
import '../entities/feedback_result_entity.dart';

abstract class FeedbackRepository {
  Future<FeedbackResultEntity> saveFeedback(FeedbackEntity feedback);

  Future<List<FeedbackEntity>> filterFeedback({required String cardNo});
}
