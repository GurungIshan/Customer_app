import '../../domain/entities/notice_entity.dart';

class NoticeModel extends NoticeEntity {
  const NoticeModel({
    required super.noticeInfoID,
    required super.title,
    required super.description,
    required super.validFrom,
    required super.validTo,
    required super.orderKey,
    required super.status,
  });

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      noticeInfoID: (json['noticeInfoID'] as num?)?.toInt() ?? 0,
      title: json['title']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      validFrom: json['validFrom']?.toString() ?? '',
      validTo: json['validTo']?.toString() ?? '',
      orderKey: (json['orderKey'] as num?)?.toInt() ?? 0,
      status: (json['status'] as num?)?.toInt() ?? 0,
    );
  }
}
