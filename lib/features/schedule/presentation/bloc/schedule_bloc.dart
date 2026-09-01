import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/add_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/delete_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/get_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/domain/usecases/update_schedule_usecase.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_event.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_state.dart';

class ScheduleBloc extends Bloc<ScheduleEvent, ScheduleState> {
  final GetSchedulesUseCase getSchedules;
  final AddScheduleUseCase addSchedule;
  final DeleteScheduleUsecase deleteSchedule;
  final UpdateScheduleUsecase updateSchedule;

  ScheduleBloc(
    this.getSchedules,
    this.addSchedule,
    this.deleteSchedule,
    this.updateSchedule,
  ) : super(ScheduleInitial()) {
    on<LoadSchedules>((event, emit) async {
      emit(ScheduleLoading());
      try {
        final schedules = await getSchedules(
          event.fromDate,
          event.toDate,
          event.teamInfoID,
        );
        emit(GetScheduleLoaded(schedules));
      } catch (e) {
        emit(ScheduleError(e.toString()));
      }
    });

    on<AddNewSchedule>((event, emit) async {
      try {
        await addSchedule(event.schedule);
        emit(ScheduleSuccess());
        // add(LoadSchedules());
      } catch (e) {
        emit(ScheduleError(e.toString()));
      }
    });
    on<DeleteSchedule>((event, emit) async {
      emit(ScheduleLoading());
      try {
        final response = await deleteSchedule.execute(event.scheduleID);
        if (response.success) {
          emit(ScheduleSuccess());
        } else {
          emit(ScheduleError(response.message));
        }
      } catch (e) {
        emit(ScheduleError(e.toString()));
      }
    });
    on<UpdateSchedule>((event, emit) async {
      emit(ScheduleLoading());
      try {
        final response = await updateSchedule.execute(event.scheduleEntity);
        if (response.success) {
          emit(ScheduleSuccess());
        } else {
          emit(ScheduleError(response.message));
        }
      } catch (e) {
        emit(ScheduleError(e.toString()));
      }
    });
  }
}
