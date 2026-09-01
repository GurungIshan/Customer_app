import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';

abstract class MeetingState {}

class MeetingInitial extends MeetingState {}

class MeetingLoading extends MeetingState {}

class MeetingLoaded extends MeetingState {
  final List<MeetingEntity> meetings;
  MeetingLoaded(this.meetings);
}

class GetMeetingLoaded extends MeetingState {
  final List<MeetingGroupEntity> meetings;
  GetMeetingLoaded(this.meetings);
}

class MeetingSuccess extends MeetingState {}

class MeetingError extends MeetingState {
  final String message;
  MeetingError(this.message);
}
