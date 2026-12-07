import '../../domain/entities/feedback_result_entity.dart';

class SaveFeedbackResponseModel extends FeedbackResultEntity {
  const SaveFeedbackResponseModel({
    required super.isSuccess,
    required super.message,
    super.submitId,
  });

  factory SaveFeedbackResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['Data'];

    return SaveFeedbackResponseModel(
      isSuccess: json['Success'] == true,
      message: json['Message']?.toString() ?? '',
      submitId: data is Map ? data['SubmitNo']?.toString() ?? '' : '',
    );
  }
}
