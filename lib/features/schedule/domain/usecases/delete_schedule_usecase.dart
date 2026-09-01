import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/schedule/domain/repositories/schedule_repository.dart';

// handles the business logic for deleting a schedule

// receives the schedule ID from the bloc.
// calls the repository's deleteSchedule() method with the provided ID.\
// returns an ApiResponse object: 
//      success == true -> emit ScheduleSuccess()
//      success == false -> emit ScheduleError(message)

class DeleteScheduleUsecase {
  final ScheduleRepository repository;

  DeleteScheduleUsecase(this.repository);

  Future<ApiResponse> execute(int scheduleID) async {
    return await repository.deleteSchedule(scheduleID);
  }
}
