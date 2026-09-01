import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/meeting/data/models/meeting_model.dart';

abstract class MeetingRemoteDatasource {
  Future<List<MeetingGroupModel>> getMeeting(
    String fromdate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addMeeting(MeetingModel meeting);
  Future<ApiResponse> deleteMeeting(int meetingId);
  Future<ApiResponse> updateMeeting(MeetingModel meeting);
}

class MeetingRemoteDatasourceImpl implements MeetingRemoteDatasource {
  final Dio dio;
  final AuthService authService;
  MeetingRemoteDatasourceImpl(this.dio, this.authService);

  @override
  Future<void> addMeeting(MeetingModel meeting) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "meetingTitle": meeting.meetingTitle,
        "meetingDate": meeting.meetingDate,
        "startTime": meeting.startTime,
        "endTime": meeting.endTime,
        "companyName": meeting.companyName,
        "personName": meeting.personName,
        "personEmail": meeting.personEmail,
        "personAddress": meeting.personAddress,
        "personPhone": meeting.personPhone,
        "personDesignation": meeting.personDesignation,
        "no_of_Persons": meeting.noOfPersons,
        "photo": meeting.photo,
        "pdf": meeting.pdf,
        "voiceDoc": meeting.voiceDoc,
        "latitude": meeting.latitude,
        "longitude": meeting.longitude,
        "meetingType": meeting.meetingType,
        "locationID": meeting.locationID,
        "customLocation": meeting.customLocation,
        "customRecomend": meeting.customRecomend,
        "recomendByContactNo": meeting.recomendByContactNo,
        "moduleID": meeting.moduleID,
        "offMeetingPurpose": meeting.offMeetingPurpose,
        "organizerName": meeting.organizerName,
        "remarks": meeting.remarks,
        "recommendedBy": meeting.recommendedBy,
        "workStatusID": meeting.workStatusID,
        "teamInfoId": meeting.teamInfoId,
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.meetingInfo}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint('✅ meeting added successfully: ${response.data}');
      } else {
        throw Exception(
          'Failed to add meeting (Status: ${response.statusCode})',
        );
      }
    } on DioException catch (dioError) {
      debugPrint(' Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to add meeting: ${dioError.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add meeting: $e');
    }
  }

  @override
  Future<List<MeetingGroupModel>> getMeeting(
    String fromdate,
    String toDate,
    int teamInfoID,
  ) async {
    final token = authService.token ?? '';
    final payload = {
      "title": "",
      "meetingDateFrom": fromdate,
      "meetingDateTo": toDate,
      "teamInfoId": teamInfoID,
    };
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.getMeetingByDateRange}',
      data: payload,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    if (response.statusCode == 200) {
      // Since response.data is a List, map it properly
      final List<dynamic> jsonList = response.data['data'];
      return jsonList.map((e) => MeetingGroupModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load meeting');
  }

  @override
  Future<ApiResponse> deleteMeeting(int meetingId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.meetingInfo}/$meetingId',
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
  Future<ApiResponse> updateMeeting(MeetingModel meeting) async {
    try {
      final token = authService.token ?? '';

      // if (meeting.updateKey == null) {
      //   throw Exception('UpdateKey is required to update product');
      // }

      final payload = {
        "id": meeting.id,
        "updateKey": "",
        "meetingTitle": meeting.meetingTitle,
        "meetingDate": meeting.meetingDate,
        "startTime": meeting.startTime,
        "endTime": meeting.endTime,
        "companyName": meeting.companyName,
        "personName": meeting.personName,
        "personEmail": meeting.personEmail,
        "personAddress": meeting.personAddress,
        "personPhone": meeting.personPhone,
        "personDesignation": meeting.personDesignation,
        "no_of_Persons": meeting.noOfPersons,
        "photo": meeting.photo,
        "pdf": meeting.pdf,
        "voiceDoc": meeting.voiceDoc,
        "latitude": meeting.latitude,
        "longitude": meeting.longitude,
        "meetingType": meeting.meetingType,
        "locationID": meeting.locationID,
        "customLocation": meeting.customLocation,
        "customRecomend": meeting.customRecomend,
        "recomendByContactNo": meeting.recomendByContactNo,
        "moduleID": meeting.moduleID,
        "offMeetingPurpose": meeting.offMeetingPurpose,
        "organizerName": meeting.organizerName,
        "remarks": meeting.remarks,
        "recommendedBy": meeting.recommendedBy,
        "workStatusID": meeting.workStatusID,
        "teamInfoId": meeting.teamInfoId,
      };

      final response = await dio.put(
        '${ApiConstants.baseUrl}${ApiConstants.meetingInfo}/${meeting.id}',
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
