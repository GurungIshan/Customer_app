import '../entities/priority_entity.dart';
import '../repositories/task_repository.dart';

class GetPrioritiesUseCase {
  final TaskRepository repository;

  GetPrioritiesUseCase(this.repository);

  Future<List<PriorityEntity>> call() {
    return repository.getPriorities();
  }
}