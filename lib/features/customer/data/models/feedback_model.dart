
import '../../domain/entities/feedback_entity.dart';

class FeedbackModel extends FeedbackEntity {
  const FeedbackModel({
    required super.name,
    required super.phone,
    required super.email,
    required super.feedbackType,
    required super.statement,
    required super.cardNo,
    required super.cluster,
    required super.ward,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      name: json['FullName']?.toString() ?? '',
      phone: json['ContactNo']?.toString() ?? '',
      email: json['Email']?.toString() ?? '',
      feedbackType: (json['FeedbackType'] as num?)?.toInt() ?? 0,
      statement: json['Statement']?.toString() ?? '',
      cardNo: json['CardNo']?.toString() ?? '',
      cluster: json['Cluster']?.toString() ?? '',
      ward: (json['Ward'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "CustomerFeedbackID": 0,
      "CardNo": cardNo,
      "FullName": name,
      "ContactNo": phone,
      "Email": email,
      "FeedbackType": feedbackType,
      "Statement": statement,
      "Status": 0,
      "CreatedDate": DateTime.now().toIso8601String(),
      "SubmitNo": "",
      "Ward": 0,
    };
  }
}
