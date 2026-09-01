class GetScheduleEntity {
  final int id;
  final String title;
  final String endTime;
  final String scheduleDate;
  final String scheduleTime;
  final String guest;
  final int priority;
  final int visibility;
  final String description;

  GetScheduleEntity({
    required this.id,
    required this.title,
    required this.endTime,
    required this.scheduleDate,
    required this.scheduleTime,
    required this.guest,
    required this.priority,
    required this.visibility,
    required this.description,
  });
}

class ScheduleGroupEntity {
  final String date;
  final int callCount;
  final List<GetScheduleEntity> schedules;

  ScheduleGroupEntity({
    required this.date,
    required this.callCount,
    required this.schedules,
  });
}
