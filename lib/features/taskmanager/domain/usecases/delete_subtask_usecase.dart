import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class DeleteTaskInfoUseCase {
  final TaskRepository repository;

  DeleteTaskInfoUseCase(this.repository);

  Future<bool> call(int id) {
    return repository.deleteTaskInfo(id);
  }
}