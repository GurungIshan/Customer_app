class RunningNoticeEntity {
  final int noticeInfoID;
  final String title;
  final String description;
  final String validFrom;
  final String validTo;
  final int order;
  final int sn;

  const RunningNoticeEntity({
    required this.noticeInfoID,
    required this.title,
    required this.description,
    required this.validFrom,
    required this.validTo,
    required this.order,
    required this.sn,
  });
}
