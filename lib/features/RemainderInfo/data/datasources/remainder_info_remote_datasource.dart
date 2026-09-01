import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/RemainderInfo/data/models/remainder_info_model.dart';

abstract class RemainderInfoRemoteDatasource {
  Future<List<RemainderInfoGroupModel>> getRemainderInfo(
    String fromdate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addRemainderInfo(RemainderInfoModel remainderInfo);
  Future<ApiResponse> deleteRemainderInfo(int remainderInfoId);
  Future<ApiResponse> updateRemainderInfo(RemainderInfoModel remainderInfo);
}

class RemainderInfoRemoteDatasourceImpl
    implements RemainderInfoRemoteDatasource {
  final Dio dio;
  final AuthService authService;
  RemainderInfoRemoteDatasourceImpl(this.dio, this.authService);

  @override
  Future<void> addRemainderInfo(RemainderInfoModel remainderInfo) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "remindDate": remainderInfo.remindDate,
        "remindTime": remainderInfo.remindTime,
        "phoneNo": remainderInfo.phoneNo,
        "personName": remainderInfo.personName,
        "description": remainderInfo.description,
        "photoLoc": remainderInfo.photoLoc,
        "pdfLoc": remainderInfo.pdfLoc,
        "voiceDoc": remainderInfo.voiceDoc,
        "teamInfoId": remainderInfo.teamInfoId,
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.remainderInfo}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint('✅ RemainderInfo added successfully: ${response.data}');
      } else {
        throw Exception(
          'Failed to add RemainderInfo (Status: ${response.statusCode})',
        );
      }
    } on DioException catch (dioError) {
      debugPrint(' Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to add RemainderInfo: ${dioError.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add RemainderInfo: $e');
    }
  }

  @override
  Future<List<RemainderInfoGroupModel>> getRemainderInfo(
    String fromdate,
    String toDate,
    int teamInfoID,
  ) async {
    final token = authService.token ?? '';
    final payload = {
      "phoneNumber": "",

      "remainderDateFrom": fromdate,
      "remainderDateTo": toDate,
      "teamInfoId": teamInfoID,
    };
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.getremainderByDateRange}',
      data: payload,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    if (response.statusCode == 200) {
      // Since response.data is a List, map it properly
      final List<dynamic> jsonList = response.data['data'];
      return jsonList.map((e) => RemainderInfoGroupModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load RemainderInfo');
  }

  @override
  Future<ApiResponse> deleteRemainderInfo(int remainderInfoId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.remainderInfo}/$remainderInfoId',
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
  Future<ApiResponse> updateRemainderInfo(
    RemainderInfoModel remainderInfo,
  ) async {
    try {
      final token = authService.token ?? '';

      // if (RemainderInfo.updateKey == null) {
      //   throw Exception('UpdateKey is required to update product');
      // }

      final payload = {
        "id": remainderInfo.id,
        "updateKey": "",
        "remindDate": remainderInfo.remindDate,
        "remindTime": remainderInfo.remindTime,
        "phoneNo": remainderInfo.phoneNo,
        "personName": remainderInfo.personName,
        "description": remainderInfo.description,
        "photoLoc": remainderInfo.photoLoc,
        "pdfLoc": remainderInfo.pdfLoc,
        "voiceDoc": remainderInfo.voiceDoc,
        "teamInfoId": remainderInfo.teamInfoId,
      };

      final response = await dio.put(
        '${ApiConstants.baseUrl}${ApiConstants.remainderInfo}/${remainderInfo.id}',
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
