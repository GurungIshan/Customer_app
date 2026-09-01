import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';

import '../entities/schedule_entity.dart';

// It defines what operations are possible but not how they are performed.

abstract class ScheduleRepository {
  Future<List<ScheduleGroupEntity>> getSchedules(
    String fromDate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addSchedule(ScheduleEntity schedule);
  Future<ApiResponse<void>> deleteSchedule(int scheduleId);
  Future<ApiResponse<void>> updateSchedule(ScheduleEntity schedule);
}
