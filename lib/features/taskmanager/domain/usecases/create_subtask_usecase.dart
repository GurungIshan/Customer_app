import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class CreateSubTaskUseCase {
  final TaskRepository repository;

  CreateSubTaskUseCase(this.repository);

  Future<bool> call(CreateSubTaskEntity entity) {
    return repository.createSubTask(entity);
  }
}