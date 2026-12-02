import '../../domain/entities/customer_feedback_entity.dart';

class CustomerFeedbackModel extends CustomerFeedbackEntity {
  const CustomerFeedbackModel({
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

  factory CustomerFeedbackModel.fromJson(Map<String, dynamic> json) {
    return CustomerFeedbackModel(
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