import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';

class UpdateMeetingUsecase {
  final MeetingsRepository repository;

  UpdateMeetingUsecase(this.repository);

  Future<ApiResponse> execute(MeetingEntity meeting) async {
    return await repository.updateMeeting(meeting);
  }
}
