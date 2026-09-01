import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/employee_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/priority_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/repositories/task_repository.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/add_task_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/add_taskinfo_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/create_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_subtask.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/delete_task_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/employee_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_kanban_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_priorities_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_projects_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_task_info_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_tasks_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/get_timeline_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/update_subtask_usecase(2).dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/update_subtask_usecase.dart';
import 'package:mero_din_app/features/taskmanager/domain/usecases/upload_file_usecase.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';

class TaskmanagerBloc extends Bloc<TaskManagerEvent, TaskManagerState> {
  final GetTasksUseCase getTasks;
  final AddTaskUseCase addTask;
  final GetProjectsUseCase getProjects;
  final GetPrioritiesUseCase getPriorities;
  final DeleteTaskUseCase deleteTaskUseCase;
  final TaskRepository repository;
  final GetEmployeesUseCase getEmployeesUseCase;
  final GetTaskInfoUseCase getTaskInfoUseCase;
  final CreateTaskInfoUseCase createTaskInfoUseCase;
  final UploadFileUseCase uploadFileUseCase;
  final DeleteTaskInfoUseCase deleteTaskInfoUseCase;
  final UpdateTaskInfoUseCase updateTaskInfoUseCase;
  final GetTimelineUseCase getTimelineUseCase;
  final GetKanbanUseCase getKanbanUseCase;
  final GetSubTasksUseCase getSubTasksUseCase;
  final CreateSubTaskUseCase createSubTaskUseCase;
  final SaveSubTaskUseCase saveSubTaskUseCase;
  final DeleteSubTaskUseCase deleteSubTaskUseCase;

  TaskEntity? currentTask;

  TaskmanagerBloc(
    this.getTasks,
    this.addTask,
    this.getProjects,
    this.getPriorities,
    this.repository,
    this.deleteTaskUseCase,
    this.getEmployeesUseCase,
    this.getTaskInfoUseCase,
    this.createTaskInfoUseCase,
    this.uploadFileUseCase,
    this.deleteTaskInfoUseCase,
    this.updateTaskInfoUseCase,
    this.getTimelineUseCase,
    this.getKanbanUseCase,
    this.getSubTasksUseCase,
    this.createSubTaskUseCase,
    this.saveSubTaskUseCase,
    this.deleteSubTaskUseCase,
  ) : super(TaskManagerInitial()) {
    /// ---------------- LOAD ALL DATA ----------------

    on<LoadTaskData>((event, emit) async {
      emit(TaskManagerLoading());

      try {
        final results = await Future.wait([
          getTasks(),
          getProjects(),
          getPriorities(),
          getEmployeesUseCase.execute(),
        ]);

        emit(
          TaskDataLoaded(
            tasks: results[0] as List<TaskEntity>,
            projects: results[1] as List<TaskEntity>,
            priorities: results[2] as List<PriorityEntity>,
            employees: results[3] as List<Employee>,
          ),
        );
      } catch (e) {
        emit(TaskManagerError("Failed to load data: $e"));
      }
    });

    /// ---------------- ADD TASK ----------------

    on<AddTaskEvent>((event, emit) async {
      if (state is TaskDataLoaded) {
        final currentState = state as TaskDataLoaded;

        try {
          emit(TaskActionLoading());

          await repository.addTask(
            title: event.task.title,
            cluster: event.task.cluster,
            projectHeadId: event.task.projectHeadId,
            startDate: event.task.startDate,
            duration: event.task.duration,
            remarks: event.task.remarks,
            priority: event.task.priority,
          );

          emit(TaskActionSuccess("Task Added Successfully"));

          final tasks = await getTasks();

          emit(
            TaskDataLoaded(
              tasks: tasks,
              projects: currentState.projects,
              priorities: currentState.priorities,
              employees: currentState.employees,
            ),
          );
        } catch (e) {
          emit(TaskManagerError("Failed to add task"));
        }
      }
    });

    /// ---------------- UPDATE TASK ----------------

    on<UpdateTaskEvent>((event, emit) async {
      if (state is TaskDataLoaded) {
        final currentState = state as TaskDataLoaded;

        try {
          emit(TaskActionLoading());

          await repository.updateTask(
            id: event.task.id,
            title: event.task.title,
            projectHeadId: event.task.projectHeadId,
            startDate: event.task.startDate,
            duration: event.task.duration,
            remarks: event.task.remarks,
            priority: event.task.priority,
          );

          emit(TaskActionSuccess("Task Updated Successfully"));

          final tasks = await getTasks();

          emit(
            TaskDataLoaded(
              tasks: tasks,
              projects: currentState.projects,
              priorities: currentState.priorities,
              employees: currentState.employees,
            ),
          );
        } catch (e) {
          emit(TaskManagerError("Failed to update task"));
        }
      }
    });

    /// ---------------- DELETE TASK ----------------

    on<DeleteTaskEvent>((event, emit) async {
      if (state is TaskDataLoaded) {
        final currentState = state as TaskDataLoaded;

        try {
          emit(TaskActionLoading());

          await repository.deleteTask(event.taskId);

          emit(TaskActionSuccess("Task Deleted Successfully"));

          final tasks = await getTasks();

          emit(
            TaskDataLoaded(
              tasks: tasks,
              projects: currentState.projects,
              priorities: currentState.priorities,
              employees: currentState.employees,
            ),
          );
        } catch (e) {
          emit(TaskManagerError("Failed to delete task"));
        }
      }
    });

    /// ---------------- TASK DETAIL ----------------

    on<LoadTaskDetailEvent>((event, emit) async {
      emit(TaskManagerLoading());

      try {
        currentTask = event.task;
        emit(TaskDetailLoaded(event.task));
      } catch (e) {
        emit(TaskManagerError(e.toString()));
      }
    });

    /// ---------------- LOAD SUBTASKS ----------------

    on<TaskInfoEvent>((event, emit) async {
      emit(TaskInfoLoading());

      try {
        final result = await getTaskInfoUseCase(event.projectId);
        emit(TaskInfoLoaded(result));
      } catch (e) {
        emit(TaskInfoError(e.toString()));
      }
    });

    /// ---------------- CREATE SUBTASK ----------------

    on<CreateTaskInfoEvent>((event, emit) async {
      try {
        await createTaskInfoUseCase(event.model);

        final updated = await getTaskInfoUseCase(event.model.projectInfoId);

        emit(TaskInfoLoaded(updated));
      } catch (e) {
        emit(TaskInfoError(e.toString()));
      }
    });

    /// ---------------- UPDATE SUBTASK ----------------

    on<UpdateTaskInfoEvent>((event, emit) async {
      try {
        await updateTaskInfoUseCase(event.model);

        final updated = await getTaskInfoUseCase(event.model.projectInfoId);

        emit(TaskInfoLoaded(updated));
      } catch (e) {
        emit(TaskInfoError(e.toString()));
      }
    });

    /// ---------------- DELETE SUBTASK ----------------

    on<DeleteTaskInfoEvent>((event, emit) async {
      try {
        final success = await deleteTaskInfoUseCase(event.id);

        if (!success) {
          emit(TaskInfoError("Delete failed"));
          return;
        }
        final updated = await getTaskInfoUseCase(event.id);

        emit(TaskInfoLoaded(updated));
      } catch (e) {
        emit(TaskInfoError(e.toString()));
      }
    });

    // on<FetchTimelineEvent>((event, emit) async {
    //   try {
    //     emit(TaskInfoLoading());

    //     final result = await getTimelineUseCase(event.projectId);

    //     emit(TimelineLoaded(result));
    //   } catch (e) {
    //     emit(TaskInfoError(e.toString()));
    //   }
    // });

    on<FetchKanbanEvent>((event, emit) async {
      try {
        emit(TaskInfoLoading());

        final result = await getKanbanUseCase(event.projectId);

        emit(KanbanLoaded(result));
      } catch (e) {
        emit(TaskInfoError(e.toString()));
      }
    });

    on<FetchSubTasksEvent>(_onFetchSubTasks);

    on<CreateSubTaskEvent>(_onCreateSubTask);

    on<SaveSubTaskEvent>(_onSaveSubTask);

    on<UploadFileEvent>(_onUploadFile);

    on<DeleteSubTaskEvent>((event, emit) async {
      emit(SubTaskLoading());

      try {
        final result = await deleteSubTaskUseCase(event.subTaskId);

        if (result) {
          add(FetchSubTasksEvent(event.taskInfoId));
        } else {
          emit(SubTaskError("Delete failed"));
        }
      } catch (e) {
        emit(SubTaskError(e.toString()));
      }
    });
  }

  Future<void> _onFetchSubTasks(
    FetchSubTasksEvent event,
    Emitter<TaskManagerState> emit,
  ) async {
    emit(SubTaskLoading());

    try {
      final data = await getSubTasksUseCase(event.taskInfoId);
      emit(SubTaskLoaded(data));
    } catch (e) {
      emit(SubTaskError(e.toString()));
    }
  }

  Future<void> _onCreateSubTask(
    CreateSubTaskEvent event,
    Emitter<TaskManagerState> emit,
  ) async {
    emit(SubTaskCreating());

    try {
      final result = await createSubTaskUseCase(event.entity);

      if (result) {
        emit(SubTaskCreated());
      } else {
        emit(SubTaskError("Failed to create subtask"));
      }
    } catch (e) {
      emit(SubTaskError(e.toString()));
    }
  }

  Future<void> _onSaveSubTask(
    SaveSubTaskEvent event,
    Emitter<TaskManagerState> emit,
  ) async {
    emit(SubTaskLoading());

    try {
      final result = await saveSubTaskUseCase(event.entity);
      emit(SubTaskSuccess(result));
    } catch (e) {
      emit(SubTaskError(e.toString()));
    }
  }

  Future<void> _onUploadFile(
    UploadFileEvent event,
    Emitter<TaskManagerState> emit,
  ) async {
    emit(FileUploadLoading());

    try {
      final basePath = await uploadFileUseCase(event.file);
      if (basePath != null && basePath.isNotEmpty) {
        final fullPath = basePath.startsWith("http")
            ? basePath
            : "${ApiConstants.taskbaseUrl}/$basePath";

        emit(FileUploadSuccess(fullPath));
      } else {
        emit(FileUploadError("File upload failed"));
      }
    } catch (e) {
      emit(FileUploadError(e.toString()));
    }
  }
}
