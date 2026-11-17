import '../../domain/entities/running_notice_entity.dart';

class RunningNoticeModel extends RunningNoticeEntity {
  const RunningNoticeModel({
    required super.noticeInfoID,
    required super.title,
    required super.description,
    required super.validFrom,
    required super.validTo,
    required super.order,
    required super.sn,
  });

  factory RunningNoticeModel.fromJson(Map<String, dynamic> json) {
    return RunningNoticeModel(
      noticeInfoID: (json['NoticeInfoID'] as num?)?.toInt() ?? 0,
      title: json['Title']?.toString() ?? '',
      description: json['Description']?.toString() ?? '',
      validFrom: json['ValidFrom']?.toString() ?? '',
      validTo: json['ValidTo']?.toString() ?? '',
      order: (json['Order'] as num?)?.toInt() ?? 0,
      sn: (json['SN'] as num?)?.toInt() ?? 0,
    );
  }
}
