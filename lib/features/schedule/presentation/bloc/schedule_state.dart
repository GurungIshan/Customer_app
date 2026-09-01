import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';
import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';

// outputs from Bloc to UI
// state - what actually happens
// It defines all possible UI states for schedule feature

abstract class ScheduleState {}
 // parent class for all schedule states
 // It allows the Bloc to emit any type of schedule state

class ScheduleInitial extends ScheduleState {}
// The default state when the Bloc is first created 

class ScheduleLoading extends ScheduleState {}
// indicates that a schedule related operation is in progress.
// Loading schedules from API, deleting a schedule

class ScheduleLoaded extends ScheduleState {
  final List<ScheduleEntity> schedules;
  ScheduleLoaded(this.schedules);
}
// holds a list of ScheduleEntity objects.
// used when schedules are succesfully fetched as individual schedules.
// UI can display these schedules in a list or calendar

class GetScheduleLoaded extends ScheduleState {
  final List<ScheduleGroupEntity> schedules;
  GetScheduleLoaded(this.schedules);
}

class ScheduleSuccess extends ScheduleState {}
// indicates that a schedule operation completed successfully.
// used after adding, updating, or deleting a schedule.


class ScheduleError extends ScheduleState {
  final String message;
  ScheduleError(this.message);
}
