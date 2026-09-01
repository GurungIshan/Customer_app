import 'package:mero_din_app/features/taskmanager/domain/entities/subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class GetSubTasksUseCase {
  final TaskRepository repository;

  GetSubTasksUseCase(this.repository);

  Future<List<SubTaskEntity>> call(int taskInfoId) {
    return repository.getSubTasks(taskInfoId);
  }
}