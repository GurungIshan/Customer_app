class NoticeEntity {
  final int noticeInfoID;
  final String title;
  final String description;
  final String validFrom;
  final String validTo;
  final int orderKey;
  final int status;

  const NoticeEntity({
    required this.noticeInfoID,
    required this.title,
    required this.description,
    required this.validFrom,
    required this.validTo,
    required this.orderKey,
    required this.status,
  });
}
