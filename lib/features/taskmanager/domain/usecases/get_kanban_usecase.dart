

import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

class GetKanbanUseCase {
  final TaskRepository repository;

  GetKanbanUseCase(this.repository);

  Future<KanbanResponseModel> call(int projectId) {
    return repository.getKanban(projectId);
  }
}