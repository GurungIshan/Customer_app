import 'package:mero_din_app/features/feedback/domain/repo/feedback_repository.dart';

import '../entities/save_feedback_entity.dart';

class SavePublicFeedbackUseCase {
  final FeedbackPublicRepository repository;

  SavePublicFeedbackUseCase({required this.repository});

  Future<String> call(SaveFeedbackEntity feedback) {
    return repository.savePublicFeedback(feedback);
  }
}
