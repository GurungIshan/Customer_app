class SaveFeedbackResponseModel {
  final bool success;
  final String message;
  final String submitNo;

  const SaveFeedbackResponseModel({
    required this.success,
    required this.message,
    required this.submitNo,
  });

  factory SaveFeedbackResponseModel.fromJson(
    Map<String, dynamic> json,
  ) {
    final data = json['Data'] as Map<String, dynamic>?;

    return SaveFeedbackResponseModel(
      success: json['Success'] == true,
      message: json['Message'] ?? 'Something went wrong',
      submitNo: data?['SubmitNo']?.toString() ?? '',
    );
  }
}