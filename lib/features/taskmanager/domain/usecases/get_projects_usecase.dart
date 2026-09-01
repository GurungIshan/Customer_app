import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';

// import '../entities/project_entity.dart';
import '../repositories/task_repository.dart';

class GetProjectsUseCase {
  final TaskRepository repository;

  GetProjectsUseCase(this.repository);

  Future<List<TaskEntity>> call() {
    return repository.getProjects();
  }
}