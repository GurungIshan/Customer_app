
import 'package:mero_din_app/features/customer/domain/repo/feedback_repository.dart';

import '../entities/feedback_entity.dart';
import '../entities/feedback_result_entity.dart';

class SaveFeedbackUseCase {
  final FeedbackRepository repository;

  SaveFeedbackUseCase(this.repository);

  Future<FeedbackResultEntity> call(FeedbackEntity feedback) {
    return repository.saveFeedback(feedback);
  }
}
