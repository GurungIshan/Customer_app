class SaveFeedbackEntity {
  final String name;
  final String phone;
  final String email;
  final int feedbackType;
  final String statement;
  final String cardNo;
  final String cluster;
  final int ward;

  const SaveFeedbackEntity({
    required this.name,
    required this.phone,
    required this.email,
    required this.feedbackType,
    required this.statement,
    required this.cardNo,
    required this.cluster,
    required this.ward,
  });
}