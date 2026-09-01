import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

import '../entities/task_info_entity.dart';

class GetTaskInfoUseCase {
  final TaskRepository repository;

  GetTaskInfoUseCase(this.repository);

  Future<List<TaskInfoEntity>> call(int projectId) {
    return repository.getTaskInfo(projectId);
  }
}
