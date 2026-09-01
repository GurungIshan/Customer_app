import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/calls/data/models/call_log_model.dart';

abstract class CallLogRemoteDatasource {
  Future<List<CallLogGroupModel>> getCallLog(
    String fromdate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addCallLog(CallLogModel callLog);
  Future<ApiResponse> deleteCallLog(int callLogId);
  Future<ApiResponse> updateCallLog(CallLogModel callLog);
}

class CallLogRemoteDatasourceImpl implements CallLogRemoteDatasource {
  final Dio dio;
  final AuthService authService;
  CallLogRemoteDatasourceImpl(this.dio, this.authService);

  @override
  Future<void> addCallLog(CallLogModel callLog) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "phoneNo": callLog.phoneNo,
        "name": callLog.name,
        "address": callLog.address,
        "callDate": callLog.callDate,
        "callTime": callLog.callTime,
        "callReceiveBy": callLog.callRecieveBy,
        "callReceiveByName": callLog.callReceivedByName,
        "purpose": callLog.purpose,
        "callDateFrom": "",
        "callDateTo": "",
        "teamInfoId": callLog.teamInfoId,
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.callLogInfo}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint('CallLog added successfully: ${response.data}');
      } else {
        throw Exception(
          'Failed to add CallLog (Status: ${response.statusCode})',
        );
      }
    } on DioException catch (dioError) {
      debugPrint(' Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to add CallLog: ${dioError.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add CallLog: $e');
    }
  }

  @override
  Future<List<CallLogGroupModel>> getCallLog(
    String fromdate,
    String toDate,
    int teamInfoID,
  ) async {
    final token = authService.token ?? '';
    final payload = {
      "phoneNumber": "",

      "callLogDateFrom": fromdate,
      "callLogDateTo": toDate,
      "teamInfoId": teamInfoID,
    };
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.getcallLogByDateRange}',
      data: payload,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    if (response.statusCode == 200) {
      // Since response.data is a List, map it properly
      final List<dynamic> jsonList = response.data['data'];
      return jsonList.map((e) => CallLogGroupModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load CallLog');
  }

  @override
  Future<ApiResponse> deleteCallLog(int callLogId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.callLogInfo}/$callLogId',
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
    }
  }

  @override
  Future<ApiResponse> updateCallLog(CallLogModel callLog) async {
    try {
      final token = authService.token ?? '';

      // if (CallLog.updateKey == null) {
      //   throw Exception('UpdateKey is required to update product');
      // }

      final payload = {
        "id": callLog.id,
        "updateKey": "",
        "phoneNo": callLog.phoneNo,
        "name": callLog.name,
        "address": callLog.address,
        "callDate": callLog.callDate,
        "callTime": callLog.callTime,
        "callReceiveBy": callLog.callRecieveBy,
        "callReceiveByName": callLog.callReceivedByName,
        "purpose": callLog.purpose,
        "callDateFrom": "",
        "callDateTo": "",
        "teamInfoId": callLog.teamInfoId,
      };

      final response = await dio.put(
        '${ApiConstants.baseUrl}${ApiConstants.callLogInfo}/${callLog.id}',
        data: payload,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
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
      throw Exception('Dio error: ${e.message}');
    }
  }
}
