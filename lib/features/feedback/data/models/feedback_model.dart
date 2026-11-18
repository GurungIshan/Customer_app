import 'package:mero_din_app/features/feedback/domain/entities/feedback_entity.dart';

class FeedbackModel extends FeedbackEntity {
  const FeedbackModel({
    super.customerFeedbackID,
    super.cardNo,
    super.fullName,
    super.contactNo,
    super.email,
    super.feedbackType,
    super.statement,
    super.status,
    super.createdDate,
    super.submitNo,
    super.ward,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      customerFeedbackID: json['CustomerFeedbackID'],
      cardNo: json['CardNo'],
      fullName: json['FullName'],
      contactNo: json['ContactNo'],
      email: json['Email'],
      feedbackType: json['FeedbackType'],
      statement: json['Statement'],
      status: json['Status'],
      createdDate: json['CreatedDate'],
      submitNo: json['SubmitNo'],
      ward: json['Ward'],
    );
  }
}
