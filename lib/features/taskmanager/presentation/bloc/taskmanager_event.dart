import 'dart:io';
import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
import '../../domain/entities/task_entity.dart';

abstract class TaskManagerEvent {}

/// Load all data: tasks, projects, priorities
class LoadTaskData extends TaskManagerEvent {}

/// Add a new task
class AddTaskEvent extends TaskManagerEvent {
  final TaskEntity task;
  AddTaskEvent(this.task);
}

class UpdateTaskEvent extends TaskManagerEvent {
  final TaskEntity task;
  UpdateTaskEvent(this.task);
}

class DeleteTaskEvent extends TaskManagerEvent {
  final int taskId;
  DeleteTaskEvent(this.taskId);
}

@override
List<Object?> get props => [];

/// Event to fetch all employees
class FetchEmployees extends TaskManagerEvent {}

class FilterTasksEvent extends TaskManagerEvent {
  final String? query;
  final int? priority;
  final int? employeeId;

  FilterTasksEvent({this.query, this.priority, this.employeeId});
}

class LoadFilterDataEvent extends TaskManagerEvent {}

abstract class PriorityEvent {}

class LoadPriorities extends PriorityEvent {}

class LoadTaskDetailEvent extends TaskManagerEvent {
  final TaskEntity task;

  LoadTaskDetailEvent(this.task);
}

class LoadTimeline extends TaskManagerEvent {
  final int taskId;
  LoadTimeline(this.taskId);
}

class LoadKanban extends TaskManagerEvent {
  final int taskId;
  LoadKanban(this.taskId);
}

class TaskInfoEvent extends TaskManagerEvent {
  final int projectId;

  TaskInfoEvent(this.projectId);

  @override
  List<Object?> get props => [projectId];
}

class CreateTaskInfoEvent extends TaskManagerEvent {
  final AddSubTaskModel model;

  CreateTaskInfoEvent(this.model);
}

class UploadFileEvent extends TaskManagerEvent {
  final File file;

  UploadFileEvent(this.file);
}

class UpdateTaskInfoEvent extends TaskInfoEvent {
  final AddSubTaskModel model;
  final int id;

  UpdateTaskInfoEvent(this.model, this.id) : super(0);
}

class DeleteTaskInfoEvent extends TaskManagerEvent {
  final int id;

  DeleteTaskInfoEvent(this.id);
}

class FetchTimelineEvent extends TaskManagerEvent {
  final int projectId;

  FetchTimelineEvent(this.projectId);
}

class DeleteTimelineItemEvent extends TaskManagerEvent {
  final int id;
  final int projectId;

  DeleteTimelineItemEvent({required this.id, required this.projectId});
}

class FetchKanbanEvent extends TaskManagerEvent {
  final int projectId;

  FetchKanbanEvent(this.projectId);
}

class FetchSubTasksEvent extends TaskManagerEvent {
  final int taskInfoId;

  FetchSubTasksEvent(this.taskInfoId);
}


class CreateSubTaskEvent extends TaskManagerEvent {
  final CreateSubTaskEntity entity;

  CreateSubTaskEvent(this.entity);
}


class SaveSubTaskEvent extends TaskManagerEvent {
  final CreateSubTaskEntity entity;

  SaveSubTaskEvent(this.entity);
}


class DeleteSubTaskEvent extends TaskManagerEvent {
  final int subTaskId;
  final int taskInfoId;

  DeleteSubTaskEvent({
    required this.subTaskId,
    required this.taskInfoId,
  });
}
