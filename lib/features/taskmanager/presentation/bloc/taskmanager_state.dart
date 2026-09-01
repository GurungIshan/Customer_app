import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/timeline_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/employee_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/priority_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/subtask_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_info_entity.dart';

abstract class TaskManagerState {}

/// ---------------- BASE ----------------
class TaskManagerInitial extends TaskManagerState {}

class TaskManagerLoading extends TaskManagerState {}

class TaskManagerError extends TaskManagerState {
  final String message;
  TaskManagerError(this.message);
}

/// ---------------- MAIN DATA ----------------
class TaskDataLoaded extends TaskManagerState {
  final List<TaskEntity> tasks;
  final List<TaskEntity> projects;
  final List<PriorityEntity> priorities;
  final List<Employee> employees;

  TaskDataLoaded({
    required this.tasks,
    required this.projects,
    required this.priorities,
    required this.employees,
  });
}

/// ---------------- TASK DETAIL ----------------
class TaskDetailLoaded extends TaskManagerState {
  final TaskEntity task;

  TaskDetailLoaded(this.task);
}

/// ---------------- SUBTASK (TASK INFO) ----------------
class TaskInfoLoading extends TaskManagerState {}

class TaskInfoLoaded extends TaskManagerState {
  final List<TaskInfoEntity> tasks;

  TaskInfoLoaded(this.tasks);
}

class TaskInfoError extends TaskManagerState {
  final String message;
  TaskInfoError(this.message);
}

/// ---------------- ACTION ----------------
class TaskActionLoading extends TaskManagerState {}

class TaskActionSuccess extends TaskManagerState {
  final String message;
  TaskActionSuccess(this.message);
}

class FileUploadLoading extends TaskManagerState {}

class FileUploadSuccess extends TaskManagerState {
  final String basePath;

  FileUploadSuccess(this.basePath);
}

class FileUploadError extends TaskManagerState {
  final String message;

  FileUploadError(this.message);
}

class TaskInfoUpdateLoading extends TaskManagerState {}

class TaskInfoUpdateSuccess extends TaskManagerState {
  final String message;

  TaskInfoUpdateSuccess(this.message);
}

class TaskInfoUpdateError extends TaskManagerState {
  final String error;

  TaskInfoUpdateError(this.error);
}

class TaskInfoDeleteLoading extends TaskManagerState {}

class TaskInfoDeleteSuccess extends TaskManagerState {
  final String message;

  TaskInfoDeleteSuccess(this.message);
}

class TaskInfoDeleteError extends TaskManagerState {
  final String message;

  TaskInfoDeleteError(this.message);
}

class TimelineInitial extends TaskManagerState {}

class TimelineLoading extends TaskManagerState {}

class TimelineLoaded extends TaskManagerState {
  final TimelineDataModel data;

  TimelineLoaded(this.data);
}

class TimelineError extends TaskManagerState {
  final String message;

  TimelineError(this.message);
}

class KanbanInitial extends TaskManagerState {}

class KanbanLoading extends TaskManagerState {}

class KanbanLoaded extends TaskManagerState {
  final KanbanResponseModel data;

  KanbanLoaded(this.data);
}

class KanbanError extends TaskManagerState {
  final String message;

  KanbanError(this.message);
}

class SubTaskInitial extends TaskManagerState {}

class SubTaskLoading extends TaskManagerState {}

class SubTaskLoaded extends TaskManagerState {
  final List<SubTaskEntity> subTasks;

  SubTaskLoaded(this.subTasks);
}

class SubTaskSuccess extends TaskManagerState {
  final bool success;

  SubTaskSuccess(this.success);
}

class SubTaskError extends TaskManagerState {
  final String message;

  SubTaskError(this.message);
}

class SubTaskCreating extends TaskManagerState {}

class SubTaskCreated extends TaskManagerState {}


