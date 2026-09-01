import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';

import '../repositories/schedule_repository.dart';

class GetSchedulesUseCase {
  final ScheduleRepository repository;

  GetSchedulesUseCase(this.repository);

  Future<List<ScheduleGroupEntity>> call(
    String fromDate,
    String toDate,
    int teamInfoID,
  ) async {
    return await repository.getSchedules(fromDate, toDate, teamInfoID);
  }
}

// it is responsible for fetching schedules from data source (API or db) for a specific team and data range
// it doesnt care about how data is fetched, it just knows how to get the data.

//    How it works: 
//        1. Receives fromDate, toDate, and teamInfoID from the Bloc
//        2. Calls repository.getSchedules() -> repository fetches data from API. 
//        3. Converts API/DB response into list of ScheduleGroupEntity objects.
//        4. Returns the list used by Bloc to emit GetScheduleLoaded() state.