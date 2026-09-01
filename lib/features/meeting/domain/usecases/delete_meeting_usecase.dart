import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';

class DeleteMeetingUsecase {
  final MeetingsRepository repository;

  DeleteMeetingUsecase(this.repository);

  Future<ApiResponse> execute(int meetingID) async {
    return await repository.deleteMeeting(meetingID);
  }
}
