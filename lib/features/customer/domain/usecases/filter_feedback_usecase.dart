import 'package:mero_din_app/features/customer/domain/repo/feedback_repository.dart';
import '../entities/feedback_entity.dart';

class FilterFeedbackUseCase {
  final FeedbackRepository repository;

  FilterFeedbackUseCase(this.repository);

  Future<List<FeedbackEntity>> call({
    required String cardNo,
  }) {
    return repository.filterFeedback(cardNo: cardNo);
  }
}
