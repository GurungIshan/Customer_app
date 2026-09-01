import 'dart:io';
import 'package:mero_din_app/features/taskmanager/data/datasources/task_local_datasource.dart';
import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/employee_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/task_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/timeline_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/upload_file.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/employee_repository.dart';

import '../../domain/entities/task_entity.dart';
import '../../domain/entities/priority_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../models/priority_model.dart';

class TaskRepositoryImpl implements TaskRepository, EmployeeRepository {
  final TaskRemoteDataSource remoteDataSource;

  TaskRepositoryImpl(this.remoteDataSource);

  /// Fetch tasks (projects) from API
  @override
  Future<List<TaskEntity>> getProjects() async {
    final List<TaskModel> tasks = await remoteDataSource.getProjects();

    return tasks.map((task) {
      return TaskEntity(
        id: task.id,
        // sn: task.sn,
        cluster: task.cluster,
        projectHeadId: task.projectHeadId,
        title: task.title,
        startDate: task.startDate,
        duration: task.duration,
        remarks: task.remarks,
        priority: task.priority,
        priorityName: task.priorityName,
        // status: task.status,
      );
    }).toList();
  }

  @override
  Future<TaskModel> addTask({
    required String title,
    required String cluster,
    required int projectHeadId,
    required String startDate,
    required int duration,
    required String remarks,
    required int priority,
  }) {
    return remoteDataSource.addTask(
      title: title,
      cluster: cluster,
      projectHeadId: projectHeadId,
      startDate: startDate,
      duration: duration,
      remarks: remarks,
      priority: priority,
    );
  }

  @override
  Future<void> updateTask({
    required int id,
    required String title,
    required int projectHeadId,
    required String startDate,
    required int duration,
    required String remarks,
    required int priority,
  }) {
    return remoteDataSource.updateTask(
      id: id,
      title: title,
      projectHeadId: projectHeadId,
      startDate: startDate,
      duration: duration,
      remarks: remarks,
      priority: priority,
    );
  }

  @override
  Future<bool> deleteTask(int id) {
    return remoteDataSource.deleteTask(id);
  }

  @override
  Future<List<EmployeeModel>> getEmployees() async {
    return await remoteDataSource.fetchEmployees();
  }

  /// Fetch priorities
  @override
  Future<List<PriorityEntity>> getPriorities() async {
    final List<PriorityModel> models = await remoteDataSource.getPriorities();

    return models
        .map((m) => PriorityEntity(key: m.key, value: m.value))
        .toList();
  }

  @override
  Future<List<TaskInfoEntity>> getTaskInfo(int projectId) async {
    final models = await remoteDataSource.getTaskInfo(projectId);

    return models.map((m) {
      return TaskInfoEntity(
        id: m.id,
        title: m.title,
        projectInfoId: m.projectInfoId,
        headId: m.headId,
        involvedEmployees: m.involvedEmployees,
        involvedEmployeeNames: m.involvedEmployeeNames,
        workStage: m.workStage,
        workStageName: m.workStageName,
        priority: m.priority,
        priorityName: m.priorityName,
        remarks: m.remarks,
        fileUpload: m.fileUpload,
        // status: m.status,
      );
    }).toList();
  }

  @override
  Future<void> createTaskInfo(AddSubTaskModel model) {
    return remoteDataSource.createTaskInfo(model);
  }

  @override
  Future<void> updateTaskInfo(AddSubTaskModel model) {
    return remoteDataSource.updateTaskInfo(model);
  }

  @override
  Future<bool> deleteTaskInfo(int id) {
    return remoteDataSource.deleteTaskInfo(id);
  }

  @override
  Future<String?> uploadFile(File file) {
    return remoteDataSource.uploadFile(file);
  }

  // @override
  // Future<TimelineDataModel> getTimeline(int projectId) async {
  //   final response = await remoteDataSource.getTimeline(projectId);
  //   return response.data;
  // }

  @override
  Future<KanbanResponseModel> getKanban(int projectId) {
    return remoteDataSource.getKanban(projectId);
  }

  @override
  Future<List<SubTaskEntity>> getSubTasks(int taskInfoId) async {
    final models = await remoteDataSource.getSubTask(taskInfoId);

    return models
        .map(
          (e) => SubTaskEntity(
            id: e.id,
            title: e.title,
            taskInfoId: e.taskInfoId,
            workStageName: e.workStageName,
            workPriorityName: e.workPriorityName,
            remarks: e.remarks,
            fileUpload: e.fileUpload,
            involvedEmployees: e.involvedEmployees,
          ),
        )
        .toList();
  }

  @override
  Future<bool> createSubTask(CreateSubTaskEntity entity) {
    return remoteDataSource.createSubTask(entity);
  }

  @override
  Future<bool> saveSubTask(CreateSubTaskEntity entity) {
    return remoteDataSource.saveSubTask(entity);
  }

  @override
  Future<bool> deleteSubTask(int id) {
    return remoteDataSource.deleteSubTask(id);
  }
}
