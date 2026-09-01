import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class DeleteSubTaskUseCase {
  final TaskRepository repository;

  DeleteSubTaskUseCase(this.repository);

  Future<bool> call(int id) {
    return repository.deleteSubTask(id);
  }
}