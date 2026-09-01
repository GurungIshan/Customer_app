import '../repositories/schedule_repository.dart';
import '../entities/schedule_entity.dart';

// acts as a middleman between the Bloc and the Repository

class AddScheduleUseCase {
  final ScheduleRepository repository;

  AddScheduleUseCase(this.repository);

  Future<void> call(ScheduleEntity schedule) async {
    await repository.addSchedule(schedule); // calls the repository's addSchedule() method
  }
}
// Repositories handle the API or database call to add the schedule
