class NoticeEntity {
  final int? noticeInfoID;
  final String? title;
  final String? description;
  final String? validFrom;
  final String? validTo;
  final int? orderKey;
  final int? status;

  const NoticeEntity({
    this.noticeInfoID,
    this.title,
    this.description,
    this.validFrom,
    this.validTo,
    this.orderKey,
    this.status,
  });
}