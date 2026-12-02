import '../../domain/entities/notice_entity.dart';

class NoticeModel extends NoticeEntity {
  const NoticeModel({
    super.noticeInfoID,
    super.title,
    super.description,
    super.validFrom,
    super.validTo,
    super.orderKey,
    super.status,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      noticeInfoID: json['NoticeInfoID'],
      title: json['Title'],
      description: json['Description'],
      validFrom: json['ValidFrom'],
      validTo: json['ValidTo'],
      orderKey: json['OrderKey'],
      status: json['Status'],
    );
  }
}