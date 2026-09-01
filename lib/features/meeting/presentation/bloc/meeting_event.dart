import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';

abstract class MeetingEvent {}

class LoadMeetings extends MeetingEvent {
  String fromDate;
  String toDate;
  int teamInfoID;
  LoadMeetings(this.fromDate, this.toDate, this.teamInfoID);
}

class AddNewMeeting extends MeetingEvent {
  final MeetingEntity meeting;
  AddNewMeeting(this.meeting);
}

class DeleteMeeting extends MeetingEvent {
  final int meetingID;

  DeleteMeeting(this.meetingID);
}

class UpdateMeeting extends MeetingEvent {
  final MeetingEntity meetingEntity;

  UpdateMeeting(this.meetingEntity);
}
