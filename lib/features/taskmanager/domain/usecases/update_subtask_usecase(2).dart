import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class SaveSubTaskUseCase {
  final TaskRepository repository;

  SaveSubTaskUseCase(this.repository);

  Future<bool> call(CreateSubTaskEntity entity) {
    return repository.saveSubTask(entity);
  }
}