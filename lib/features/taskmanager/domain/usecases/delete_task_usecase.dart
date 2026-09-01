import '../repositories/task_repository.dart';

class DeleteTaskUseCase {
  final TaskRepository repository;

  DeleteTaskUseCase(this.repository);

  /// Executes the delete operation for a given task ID
  Future<bool> call(int taskId) async {
    return await repository.deleteTask(taskId);
  }
}
