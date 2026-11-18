import 'package:mero_din_app/features/welcome_screen/domain/entities/activity_entity.dart';

enum ActivityStatus { initial, loading, success, failure }

class ActivityState {
  final ActivityStatus status;
  final List<ActivityEntity> activities;
  final String errorMessage;

  const ActivityState({
    this.status = ActivityStatus.initial,
    this.activities = const [],
    this.errorMessage = '',
  });

  ActivityState copyWith({
    ActivityStatus? status,
    List<ActivityEntity>? activities,
    String? errorMessage,
  }) {
    return ActivityState(
      status: status ?? this.status,
      activities: activities ?? this.activities,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
