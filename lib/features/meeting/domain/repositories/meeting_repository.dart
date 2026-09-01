import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';

abstract class MeetingsRepository {
  Future<List<MeetingGroupEntity>> getMeetings(
    String fromDate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addMeeting(MeetingEntity meeting);
  Future<ApiResponse<void>> deleteMeeting(int meetingId);
  Future<ApiResponse<void>> updateMeeting(MeetingEntity meeting);
}
