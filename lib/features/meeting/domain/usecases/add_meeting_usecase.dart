import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/domain/repositories/meeting_repository.dart';

class AddMeetingUseCase {
  final MeetingsRepository repository;

  AddMeetingUseCase(this.repository);

  Future<void> call(MeetingEntity meeting) async {
    await repository.addMeeting(meeting);
  }
}
