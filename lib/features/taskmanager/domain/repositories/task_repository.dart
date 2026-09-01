// import 'package:mero_din_app/features/taskmanager/data/models/employee_model.dart';

import 'dart:io';
import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/employee_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/task_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/timeline_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import '../entities/task_entity.dart';
import '../entities/priority_entity.dart';

abstract class TaskRepository {
  /// Get projects for dropdown
  Future<List<TaskEntity>> getProjects();

  /// Get priorities for dropdown
  Future<List<PriorityEntity>> getPriorities();

  Future<TaskModel> addTask({
    required String title,
    required String cluster,
    required int projectHeadId,
    required String startDate,
    required int duration,
    required String remarks,
    required int priority,
  });

  Future<void> updateTask({
    required int id,
    required String title,
    required int projectHeadId,
    required String startDate,
    required int duration,
    required String remarks,
    required int priority,
  });

  Future<bool> deleteTask(int id);

  Future<List<EmployeeModel>> getEmployees();

  // Future<List<TimelineModel>> getTimeline(int id);
  // Future<List<KanbanStageModel>> getKanban(int id);

  Future<List<TaskInfoEntity>> getTaskInfo(int projectId);

  Future<void> createTaskInfo(AddSubTaskModel model);
  Future<void> updateTaskInfo(AddSubTaskModel model);
  Future<bool> deleteTaskInfo(int id);
  Future<String?> uploadFile(File file);

  // Future<TimelineDataModel> getTimeline(int projectId);

  Future<KanbanResponseModel> getKanban(int projectId);

  Future<List<SubTaskEntity>> getSubTasks(int taskInfoId);

  Future<bool> createSubTask(CreateSubTaskEntity entity);

  Future<bool> saveSubTask(CreateSubTaskEntity entity);

  Future<bool> deleteSubTask(int id);
}
