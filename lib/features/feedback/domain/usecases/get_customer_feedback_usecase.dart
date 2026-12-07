import 'package:mero_din_app/features/feedback/domain/repo/feedback_repository.dart';

import '../entities/feedback_entity.dart';

class GetCustomerFeedbackUseCase {
  final FeedbackPublicRepository repository;

  GetCustomerFeedbackUseCase({required this.repository});

  Future<List<FeedbackEntity>> call(String cardNo) {
    return repository.getCustomerFeedback(cardNo);
  }
}
