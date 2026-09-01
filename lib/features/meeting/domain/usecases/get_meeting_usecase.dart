import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';

class GetMeetingUseCase {
  final MeetingsRepository repository;

  GetMeetingUseCase(this.repository);

  Future<List<MeetingGroupEntity>> call(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    return await repository.getMeetings(fromDate, toDate, teamInfoID);
  }
}
