import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/domain/usecases/get_activities_usecase.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/events/activity_event.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/states/activity_state.dart';

class ActivityBloc extends Bloc<ActivityEvent, ActivityState> {
  final GetActivitiesUseCase getActivitiesUseCase;

  ActivityBloc({required this.getActivitiesUseCase})
    : super(const ActivityState()) {
    on<LoadActivitiesEvent>(_onLoadActivities);
    on<RefreshActivitiesEvent>(_onRefreshActivities);
  }

  Future<void> _onLoadActivities(
    LoadActivitiesEvent event,
    Emitter<ActivityState> emit,
  ) async {
    emit(state.copyWith(status: ActivityStatus.loading, errorMessage: ''));

    try {
      final activities = await getActivitiesUseCase();

      emit(
        state.copyWith(
          status: ActivityStatus.success,
          activities: activities,
          errorMessage: '',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ActivityStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> _onRefreshActivities(
    RefreshActivitiesEvent event,
    Emitter<ActivityState> emit,
  ) async {
    try {
      final activities = await getActivitiesUseCase();

      emit(
        state.copyWith(
          status: ActivityStatus.success,
          activities: activities,
          errorMessage: '',
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: ActivityStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
