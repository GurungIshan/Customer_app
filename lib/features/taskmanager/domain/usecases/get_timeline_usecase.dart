import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';

import '../../data/models/timeline_model.dart';

class GetTimelineUseCase {
  final TaskRepository repository;

  GetTimelineUseCase(this.repository);

  // Future<TimelineDataModel> call(int projectId) {
  //   return repository.getTimeline(projectId);
  // }
}
