import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class UpdateTaskInfoUseCase {
  final TaskRepository repository;

  UpdateTaskInfoUseCase(this.repository);

  Future<void> call(AddSubTaskModel model) {
    return repository.updateTaskInfo(model);
  }
}