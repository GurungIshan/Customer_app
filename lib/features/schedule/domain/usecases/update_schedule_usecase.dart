import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/schedule/domain/entities/schedule_entity.dart';
import 'package:mero_din_app/features/schedule/domain/repositories/schedule_repository.dart';

class UpdateScheduleUsecase {
  final ScheduleRepository repository;

  UpdateScheduleUsecase(this.repository);

  Future<ApiResponse> execute(ScheduleEntity schedule) async {
    return await repository.updateSchedule(schedule);
  }
}
