
import 'package:mero_din_app/features/customer/data/datasource/feedback_remote_datasource.dart';
import 'package:mero_din_app/features/customer/domain/repo/feedback_repository.dart';

import '../../domain/entities/feedback_entity.dart';
import '../../domain/entities/feedback_result_entity.dart';
import '../models/feedback_model.dart';

class FeedbackRepositoryImpl implements FeedbackRepository {
  final FeedbackRemoteDataSource remoteDataSource;

  FeedbackRepositoryImpl({
    required this.remoteDataSource,
  });

  FeedbackModel _toModel(FeedbackEntity feedback) {
    return FeedbackModel(
      name: feedback.name,
      phone: feedback.phone,
      email: feedback.email,
      feedbackType: feedback.feedbackType,
      statement: feedback.statement,
      cardNo: feedback.cardNo,
      cluster: feedback.cluster,
      ward: feedback.ward,
    );
  }

  @override
  Future<FeedbackResultEntity> saveFeedback(
    FeedbackEntity feedback,
  ) async {
    return remoteDataSource.saveFeedback(_toModel(feedback));
  }

  @override
  Future<List<FeedbackEntity>> filterFeedback({
    required String cardNo,
  }) async {
    return remoteDataSource.filterFeedback(
      cardNo: cardNo,
    );
  }
}
