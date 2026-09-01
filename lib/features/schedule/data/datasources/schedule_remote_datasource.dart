import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/schedule/data/models/get_schedule_model.dart';
import '../models/schedule_model.dart';

abstract class ScheduleRemoteDataSource {
  Future<List<ScheduleGroupModel>> getSchedules(
    String fromdate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addSchedule(ScheduleModel schedule);
  Future<ApiResponse> deleteSchedule(int scheduleId);
  Future<ApiResponse> updateSchedule(ScheduleModel schedule);
}

class ScheduleRemoteDataSourceImpl implements ScheduleRemoteDataSource {
  final Dio dio;
  final AuthService authService;
  ScheduleRemoteDataSourceImpl(this.dio, this.authService);

  @override
  Future<void> addSchedule(ScheduleModel schedule) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "title": schedule.title,
        "endTime": schedule.endTime,
        "scheduleDate": schedule.scheduleDate,
        "scheduleTime": schedule.scheduleTime,
        "guest": schedule.guest,
        "priority": schedule.priority,
        "visibility": schedule.visibility,
        "description": schedule.description,
        "teamInfoId": schedule.teamInfoId,
        "remarks": "a",
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.scheduleInfo}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint('✅ Schedule added successfully: ${response.data}');
      } else {
        throw Exception(
          'Failed to add schedule (Status: ${response.statusCode})',
        );
      }
    } on DioException catch (dioError) {
      debugPrint(' Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to add schedule: ${dioError.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add schedule: $e');
    }
  }

  @override
  Future<List<ScheduleGroupModel>> getSchedules(
    String fromdate,
    String toDate,
    int teamInfoID,
  ) async {
    final token = authService.token ?? '';
    final payload = {
      "id": 0,
      "title": "",
      "scheduleDateFrom": fromdate,
      "scheduleDateTo": toDate,
      "teamInfoId": teamInfoID,
    };
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.getScheduleByDateRange}',
      data: payload,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    if (response.statusCode == 200) {
      // Since response.data is a List, map it properly
      final List<dynamic> jsonList = response.data['data'];
      return jsonList.map((e) => ScheduleGroupModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load schedules');
  }

  @override
  Future<ApiResponse> deleteSchedule(int scheduleId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}/api/v1/ScheduleInfo/$scheduleId',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final success = response.data['success'] as bool? ?? true;
        final message =
            response.data['message'] as String? ?? 'Deleted successfully';
        return ApiResponse<void>(success: success, message: message);
      } else if (response.statusCode == 204) {
        return ApiResponse<void>(
          success: true,
          message: 'Deleted successfully',
        );
      } else {
        return ApiResponse<void>(
          success: false,
          message: 'Failed with status ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add schedule: $e');
    }
  }

  @override
  Future<ApiResponse> updateSchedule(ScheduleModel schedule) async {
    try {
      final token = authService.token ?? '';

      // if (schedule.updateKey == null) {
      //   throw Exception('UpdateKey is required to update product');
      // }

      final payload = {
        "id": schedule.id,
        "updateKey": "",
        "title": schedule.title,
        "endTime": schedule.endTime,
        "scheduleDate": schedule.scheduleDate,
        "scheduleTime": schedule.scheduleTime,
        "guest": schedule.guest,
        "priority": schedule.priority,
        "visibility": schedule.visibility,
        "description": schedule.description,
        "teamInfoId": schedule.teamInfoId,
        "remarks": "a",
      };
      final response = await dio.put(
        '${ApiConstants.baseUrl}/api/v1/ScheduleInfo/${schedule.id}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        // final success = response.data['success'];
        // final message = response.data['message'];
        // return ApiResponse<void>(
        //   success: success,
        //   message: message,
        // );
        return ApiResponse<void>(
          success: true,
          message: 'Successfully Updated',
        );
      } else {
        return ApiResponse<void>(
          success: false,
          message: 'Failed with status ${response.statusCode}',
        );
      }
    } on DioException catch (e) {
      debugPrint(' Unexpected error: $e');
      rethrow;
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      rethrow;
    }
  }
}
