import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';

class ScheduleModel extends ScheduleEntity {
  ScheduleModel({
    required super.id,
    required super.title,
    required super.endTime,
    required super.scheduleDate,
    required super.scheduleTime,
    required super.guest,
    required super.priority,
    required super.visibility,
    required super.description,
    required super.teamInfoId,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      endTime: json['endTime'] ?? '',
      scheduleDate: json['scheduleDate'] ?? '',
      scheduleTime: json['scheduleTime'] ?? '',
      guest: json['guest'] ?? '',
      priority: json['priority'] ?? 0,
      visibility: json['visibility'] ?? 0,
      description: json['description'] ?? '',
      teamInfoId: json['teamInfoId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "title": title,
      "endTime": endTime,
      "scheduleDate": scheduleDate,
      "scheduleTime": scheduleTime,
      "guest": guest,
      "priority": priority,
      "visibility": visibility,
      "description": description,
      "teamInfoId": teamInfoId,
    };
  }
}
