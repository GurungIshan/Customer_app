class FeedbackResultEntity {
  final bool isSuccess;
  final String message;
  final String submitId;

  const FeedbackResultEntity({
    required this.isSuccess,
    required this.message,
    this.submitId = '',
  });
}
