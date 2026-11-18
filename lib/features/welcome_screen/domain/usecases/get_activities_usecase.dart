import 'package:mero_din_app/features/welcome_screen/domain/repositories/activity_repo.dart';
import '../entities/activity_entity.dart';

class GetActivitiesUseCase {
  final ActivityRepository repository;

  GetActivitiesUseCase(this.repository);

  Future<List<ActivityEntity>> call() async {
    return await repository.getActivities();
  }
}
