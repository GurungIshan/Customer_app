import 'package:mero_din_app/features/feedback/data/datasource/feedback_remote_datasource.dart';
import 'package:mero_din_app/features/feedback/data/models/feedback_model.dart';
import 'package:mero_din_app/features/feedback/data/models/save_feedback_response_model.dart';
import 'package:mero_din_app/features/feedback/domain/entities/feedback_entity.dart';
import 'package:mero_din_app/features/feedback/domain/entities/save_feedback_entity.dart';
import 'package:mero_din_app/features/feedback/domain/repo/feedback_repository.dart';

class FeedbackRepositoryPublicImpl implements FeedbackPublicRepository {
  final FeedbackPublicRemoteDataSource remoteDataSource;

  FeedbackRepositoryPublicImpl({required this.remoteDataSource});

  @override
  Future<String> savePublicFeedback(SaveFeedbackEntity feedback) async {
    final response = await remoteDataSource.savePublicFeedback({
      "CustomerFeedbackID": 0,
      "CardNo": feedback.cardNo,
      "FullName": feedback.name,
      "ContactNo": feedback.phone,
      "Email": feedback.email,
      "FeedbackType": feedback.feedbackType,
      "Statement": feedback.statement,
      "Status": 0,
      "CreatedDate": DateTime.now().toIso8601String(),
      "SubmitNo": "",
      "Ward": feedback.ward,
    }, feedback.cluster);

    if (response.statusCode != 200) {
      throw Exception('Failed to submit feedback');
    }

    final Map<String, dynamic> json = Map<String, dynamic>.from(response.data);

    final result = SaveFeedbackResponseModel.fromJson(json);

    if (!result.success) {
      throw Exception(result.message);
    }

    return result.submitNo;
  }

  @override
  Future<List<FeedbackEntity>> getCustomerFeedback(String cardNo) async {
    final response = await remoteDataSource.getCustomerFeedback(cardNo);

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch feedback');
    }

    final Map<String, dynamic> json = Map<String, dynamic>.from(response.data);

    if (json['Success'] != true) {
      throw Exception(json['Message'] ?? 'Failed to fetch feedback');
    }

    final List<dynamic> data = json['Data'] ?? [];

    return data
        .map((item) => FeedbackModel.fromJson(Map<String, dynamic>.from(item)))
        .toList();
  }
}
