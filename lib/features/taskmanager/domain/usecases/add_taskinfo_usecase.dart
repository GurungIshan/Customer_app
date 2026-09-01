import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';

import '../repositories/task_repository.dart';


class CreateTaskInfoUseCase {
  final TaskRepository repository;

  CreateTaskInfoUseCase(this.repository);

  Future<void> call(AddSubTaskModel model) {
    return repository.createTaskInfo(model);
  }
}