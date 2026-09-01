import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:http/http.dart' as client;
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/taskmanager/data/models/add_subtask_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/employee_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/subtask_model.dart';
// import 'package:mero_din_app/features/taskmanager/data/models/kanban_model.dart';
// import 'package:mero_din_app/features/taskmanager/data/models/kanban_stage_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/task_info_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/task_model.dart';
import 'package:mero_din_app/features/taskmanager/data/models/timeline_model.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/create_subtask_entity.dart';
// import 'package:mero_din_app/features/taskmanager/data/models/timeline_model.dart';
// import '../models/project_model.dart';
import '../models/priority_model.dart';

class TaskRemoteDataSource {
  final Dio dio;
  final AuthService authService;

  TaskRemoteDataSource(this.dio, this.authService);

  /// Fetch tasks
  Future<List<TaskModel>> getProjects({int? id}) async {
    try {
      final body = {
        "model": {
          "draw": 2,
          "start": 0,
          "length": 100,
          "search": {"value": "", "regex": ""},
        },
        "param": {
          "id": 0,
          "title": "",
          "projectHeadId": 0,
          "startDate": "",
          "duration": 0,
          "remarks": "",
          "priority": 0,
        },
      };
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.getProjects}',
        data: body,
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData == null ||
            responseData['data'] == null ||
            responseData['data']['data'] == null) {
          return [];
        }

        final List<dynamic> dataList = responseData['data']['data'];

        return dataList
            .map((e) => TaskModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(
          'Failed to fetch projects, status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error (getProjects): ${e.message}');
    }
  }

  Future<List<EmployeeModel>> fetchEmployees() async {
    try {
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.fetchEmployees}',
        queryParameters: {'clientCode': 'c6', 'pageNumber': 1, 'pageSize': 50},
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode == 200 && response.data['data'] != null) {
        final dataList = response.data['data'] as List<dynamic>;

        return dataList
            .map((e) => EmployeeModel.fromJson(e as Map<String, dynamic>))
            .toList();
      }

      return [];
    } on DioException catch (e) {
      throw Exception('Dio error (fetchEmployees): ${e.message}');
    }
  }

  // Add task
  Future<TaskModel> addTask({
    required String title,
    required String cluster,
    required int projectHeadId,
    required String startDate,
    required int duration,
    String? remarks,
    required int priority,
    // int? employeeId,
  }) async {
    try {
      final payload = {
        "id": 0,
        "title": title,
        "cluster": cluster,
        "projectHeadId": projectHeadId,
        "startDate": startDate,
        "duration": duration,
        "remarks": remarks ?? "",
        "priority": priority,
        // "employeeId": employeeId ?? 0,
      };

      final response = await dio.post(
        '${ApiConstants.taskbaseUrl}${ApiConstants.addProject}',
        data: payload,
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        // Assuming the API returns the created task as JSON in response.data
        return TaskModel.fromJson(response.data);
      } else {
        throw Exception(
          'Failed to add task, status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error (addTask): ${e.message}');
    }
  }

  // Update task

  Future<void> updateTask({
    required int id,
    required String title,
    required int projectHeadId,
    required String startDate,
    required int duration,
    String? remarks,
    required int priority,
  }) async {
    try {
      final payload = {
        "id": id,
        "title": title,
        "projectHeadId": projectHeadId,
        "startDate": startDate,
        "duration": duration,
        "remarks": remarks ?? "",
        "priority": priority,
      };

      final response = await dio.post(
        '${ApiConstants.taskbaseUrl}${ApiConstants.addProject}', // Assuming the same endpoint is used for update
        data: payload,
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode == 200) {
        if (response.data["success"] != true) {
          throw Exception(response.data["message"]);
        }
      } else {
        throw Exception("Update failed");
      }
    } catch (e) {
      throw Exception("UpdateTask Error: $e");
    }
  }

  /// ✅ DELETE TASK
  Future<bool> deleteTask(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.deleteProject}',
        queryParameters: {"ProjectInfoID": id},
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception("Delete failed");
      }
      return true;
    } catch (e) {
      throw Exception("DeleteTask Error: $e");
    }
  }

  /// Fetch Priorities
  Future<List<PriorityModel>> getPriorities() async {
    try {
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.getPriorities}', // API URL
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode == 200) {
        final data =
            response.data as List; // since priority API returns List directly
        return data.map((e) => PriorityModel.fromJson(e)).toList();
      } else {
        throw Exception(
          'Failed to fetch priorities, status code: ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error (getPriorities): ${e.message}');
    }
  }

  // @override
  // Future<List<TimelineModel>> getTimeline(int id) async {
  //   final response = await dio.get(
  //     '${ApiConstants.taskbaseUrl}${ApiConstants.getTimeline}',
  //     queryParameters: {"ProjectInfoID": id},
  //     options: Options(extra: {'useSecondaryToken': true}),
  //   );

  //   final list = response.data['data']['timelineItems'] as List;

  //   return list.map((e) => TimelineModel.fromJson(e)).toList();
  // }

  // @override
  // Future<List<KanbanStageModel>> getKanban(int id) async {
  //   final response = await dio.get(
  //     '${ApiConstants.taskbaseUrl}${ApiConstants.getKanban}',
  //     queryParameters: {"ProjectInfoID": id},
  //     options: Options(extra: {'useSecondaryToken': true}),
  //   );

  //   return (response.data as List)
  //       .map((e) => KanbanStageModel.fromJson(e))
  //       .toList();
  // }

  Future<List<TaskInfoModel>> getTaskInfo(int projectId) async {
    try {
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.getTaskInfo}',
        queryParameters: {
          'CurrentPage': 1,
          'PageSize': 10,
          'Cluster': 'c6',
          'Title': '',
          'WorkStage': '',
          'Employee': '',
          'ProjectHeadId': '',
          'ProjectInfoId': projectId,
        },
        options: Options(extra: {'useSecondaryToken': true}),
      );

      if (response.statusCode != 200) {
        throw Exception(
          response.data['message'] ?? 'Failed to fetch task info',
        );
      }

      final responseData = response.data;

      if (responseData['success'] != true) {
        throw Exception(responseData['message'] ?? 'Failed to fetch task info');
      }

      final List<dynamic> list = responseData['data']?['data'] ?? [];

      return list.map((e) => TaskInfoModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['message'] ?? e.message ?? 'Network error',
      );
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<void> createTaskInfo(AddSubTaskModel model) async {
    await dio.post(
      '${ApiConstants.taskbaseUrl}${ApiConstants.addTaskInfo}',
      options: Options(extra: {'useSecondaryToken': true}),
      data: model.toJson(),
    );
  }

  Future<void> updateTaskInfo(AddSubTaskModel model) async {
    try {
      final response = await dio.post(
        '${ApiConstants.taskbaseUrl}${ApiConstants.addTaskInfo}', // same endpoint
        options: Options(extra: {'useSecondaryToken': true}),
        data: model.toJson(), // must contain id for update
      );

      if (response.statusCode == 200) {
        if (response.data["success"] != true) {
          throw Exception(response.data["message"] ?? "Update failed");
        }
      } else {
        throw Exception("Update failed with status: ${response.statusCode}");
      }
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['errorMessage'] ?? e.message ?? "Update error",
      );
    } catch (e) {
      throw Exception("Unexpected update error: $e");
    }
  }

  Future<bool> deleteTaskInfo(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.taskbaseUrl}${ApiConstants.deleteTaskInfo}',
        queryParameters: {
          "TaskInfoID": id, // ✅ exact param from your API
        },
        options: Options(extra: {'useSecondaryToken': true}),
      );

      final data = response.data;

      if (response.statusCode == 200 && data["success"] == true) {
        return true;
      } else {
        throw Exception(data["message"] ?? "Delete failed");
      }
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?["message"] ?? e.message ?? "Delete sub task failed",
      );
    } catch (e) {
      throw Exception("Unexpected delete error: $e");
    }
  }

  Future<String?> uploadFile(File file) async {
    try {
      final formData = FormData.fromMap({
        "Image": await MultipartFile.fromFile(file.path), // ✅ correct key
        "UserId": 1, // or dynamic user id
      });

      final response = await dio.post(
        '${ApiConstants.taskbaseUrl}${ApiConstants.uploadFile}',
        options: Options(extra: {'useSecondaryToken': true}),
        data: formData,
      );

      print("UPLOAD RESPONSE => ${response.data}");

      final data = response.data;

      if (data is Map && data["success"] == true) {
        return data["data"]?["basePath"];
      }

      return null;
    } catch (e) {
      print("UPLOAD ERROR => $e");
      return null;
    }
  }

  // Future<TimelineResponseModel> getTimeline(int projectId) async {
  //   final response = await dio.get(
  //     '${ApiConstants.taskbaseUrl}${ApiConstants.getTimeline}?projectId=$projectId',
  //     options: Options(extra: {'useSecondaryToken': true}),
  //   );

  //   if (response.statusCode == 200) {
  //     return TimelineResponseModel.fromJson(response.data);
  //   } else {
  //     throw Exception("Failed to load timeline");
  //   }
  // }

  Future<KanbanResponseModel> getKanban(int projectId) async {
    final response = await dio.get(
      "${ApiConstants.taskbaseUrl}${ApiConstants.getKanban}",
      queryParameters: {"ProjectInfoID": projectId, "cluster": "c6"},
      options: Options(extra: {'useSecondaryToken': true}),
    );

    if (response.statusCode == 200) {
      return KanbanResponseModel.fromJson(response.data);
    } else {
      throw Exception("Failed to load kanban");
    }
  }

  Future<List<SubTaskModel>> getSubTask(int taskInfoId) async {
    try {
      final response = await dio.post(
        '${ApiConstants.taskbaseUrl}${ApiConstants.getSubTask}',
        options: Options(extra: {'useSecondaryToken': true}),
        data: {
          "model": {
            "draw": 1,
            "start": 0,
            "length": 10,
            "columns": [
              {
                "data": "sn",
                "name": "SN",
                "searchable": true,
                "orderable": true,
                "search": {"value": "", "regex": ""},
              },
            ],
            "search": {"value": "", "regex": ""},
            "order": [],
            "hasUserRightToApprove": false,
          },
          "param": {
            "id": 0,
            "title": "",
            "headId": 0,
            "workStage": 0,
            "involvedEmployees": "",
            "taskInfoId": taskInfoId,
          },
        },
      );

      if (response.statusCode != 200) {
        throw Exception(
          response.data['errorMessage'] ?? 'Failed to fetch sub tasks',
        );
      }

      final data = response.data;

      final List<dynamic> list = data['data'] ?? [];

      return list.map((e) => SubTaskModel.fromJson(e)).toList();
    } on DioException catch (e) {
      throw Exception(
        e.response?.data?['errorMessage'] ?? e.message ?? "Network error",
      );
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }

  Future<bool> createSubTask(CreateSubTaskEntity entity) async {
    final response = await dio.post(
      '${ApiConstants.taskbaseUrl}${ApiConstants.addSubTask}',
      options: Options(extra: {'useSecondaryToken': true}),
      data: {
        "id": 0,
        "taskInfoId": entity.taskInfoId,
        "title": entity.title,
        "headId": entity.headId,
        "involvedEmployees": entity.involvedEmployees,
        "workPriority": entity.workPriority,
        "workStage": entity.workStage,
        "remarks": entity.remarks,
        "fileUpload": entity.fileUpload,
      },
    );

    if (response.statusCode == 200) {
      return response.data["success"] == true;
    } else {
      throw Exception(response.data["message"] ?? "Failed to create subtask");
    }
  }

  Future<bool> saveSubTask(CreateSubTaskEntity entity) async {
    final response = await dio.post(
      '${ApiConstants.taskbaseUrl}${ApiConstants.addSubTask}',
      options: Options(extra: {'useSecondaryToken': true}),
      data: {
        "id": entity.id ?? 0,
        "taskInfoId": entity.taskInfoId,
        "title": entity.title,
        "headId": entity.headId,
        "involvedEmployees": entity.involvedEmployees,
        "workPriority": entity.workPriority,
        "workStage": entity.workStage,
        "remarks": entity.remarks,
        "fileUpload": entity.fileUpload,
      },
    );

    if (response.statusCode == 200) {
      return response.data["success"] == true;
    } else {
      throw Exception(response.data["message"] ?? "Failed to save subtask");
    }
  }

  Future<bool> deleteSubTask(int id) async {
    final response = await dio.post(
      '${ApiConstants.taskbaseUrl}/api/TaskManagement/SubTaskInfo/Delete',
      queryParameters: {"SubTaskInfoID": id},
      options: Options(extra: {'useSecondaryToken': true}),
    );

    if (response.statusCode == 200) {
      return response.data["success"] == true;
    } else {
      throw Exception(response.data["message"] ?? "Failed to delete subtask");
    }
  }
}
