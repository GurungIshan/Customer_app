import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';


class GetScheduleModel extends GetScheduleEntity {
  GetScheduleModel({
    required super.id,
    required super.title,
    required super.endTime,
    required super.scheduleDate,
    required super.scheduleTime,
    required super.guest,
    required super.priority,
    required super.visibility,
    required super.description,
  });

  factory GetScheduleModel.fromJson(Map<String, dynamic> json) {
    return GetScheduleModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      endTime: json['endTime'] ?? '',
      scheduleDate: json['scheduleDate'] ?? '',
      scheduleTime: json['scheduleTime'] ?? '',
      guest: json['guest'] ?? '',
      priority: json['priority'] ?? 0,
      visibility: json['visibility'] ?? 0,
      description: json['description'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "endTime": endTime,
      "scheduleDate": scheduleDate,
      "scheduleTime": scheduleTime,
      "guest": guest,
      "priority": priority,
      "visibility": visibility,
      "description": description,
    };
  }
}

class ScheduleGroupModel extends ScheduleGroupEntity {
  ScheduleGroupModel({
    required super.date,
    required super.callCount,
    required super.schedules,
  });

  factory ScheduleGroupModel.fromJson(Map<String, dynamic> json) {
    final scheduleList =
        (json['callLogsInfoList'] as List?)
            ?.map((item) => GetScheduleModel.fromJson(item))
            .toList() ??
        [];
    return ScheduleGroupModel(
      date: json['date'] ?? '',
      callCount: json['callCount'] ?? 0,
      schedules: scheduleList,
    );
  }
  
}
