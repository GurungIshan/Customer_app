class CustomerFeedbackEntity {
  final int? customerFeedbackID;
  final String? cardNo;
  final String? fullName;
  final String? contactNo;
  final String? email;
  final int? feedbackType;
  final String? statement;
  final int? status;
  final String? createdDate;
  final String? submitNo;
  final int? ward;

  const CustomerFeedbackEntity({
    this.customerFeedbackID,
    this.cardNo,
    this.fullName,
    this.contactNo,
    this.email,
    this.feedbackType,
    this.statement,
    this.status,
    this.createdDate,
    this.submitNo,
    this.ward,
  });
}