import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';

// events - what user does
// It defines all possible events that can occur in schedule feature

abstract class ScheduleEvent {}

class LoadSchedules extends ScheduleEvent {
  String fromDate;
  String toDate;
  int teamInfoID;
  LoadSchedules(this.fromDate, this.toDate, this.teamInfoID);
}

class AddNewSchedule extends ScheduleEvent {
  final ScheduleEntity schedule;
  AddNewSchedule(this.schedule);
}

class DeleteSchedule extends ScheduleEvent {
  final int scheduleID;

  DeleteSchedule(this.scheduleID);
}

class UpdateSchedule extends ScheduleEvent {
  final ScheduleEntity scheduleEntity;

  UpdateSchedule(this.scheduleEntity);
}
