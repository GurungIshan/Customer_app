import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/event/data/models/get_event_model.dart';
import '../models/event_model.dart';

abstract class EventRemoteDatasource {
  Future<List<EventGroupModel>> getEvent(
    String fromdate,
    String toDate,
    int teamInfoID,
  );
  Future<void> addEvent(EventModel event);
  Future<ApiResponse> deleteEvent(int eventId);
  Future<ApiResponse> updateEvent(EventModel event);
}

class EventRemoteDataSourceImpl implements EventRemoteDatasource {
  final Dio dio;
  final AuthService authService;
  EventRemoteDataSourceImpl(this.dio, this.authService);

  @override
  Future<void> addEvent(EventModel event) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "title": event.title,
        "photoLoc": event.photoLoc,
        "pdfLoc": event.pdfLoc,
        "voiceDoc": event.voiceDoc,
        "priority": event.priority,
        "workStatusID": event.workStatusID,
        "eventDate": event.eventDate,
        "eventTime": event.eventTime,
        "eventEndTime": event.eventEndTime,
        "eventManagerId": event.eventManagerId,
        "eventLocation": event.eventLocation,
        "latitude": event.latitude,
        "longitude": event.longitude,
        "customLocation": event.customLocation,
        "customRecomend": event.customRecomend,
        "recomendByContactNo": event.recomendByContactNo,
        "organizerName": event.organizerName,
        "organizerContactNo": event.organizerContactNo,
        "otherGuest": event.otherGuest,
        "guestTypeID": event.guestTypeID,
        "teamInfoId": event.teamInfoId,
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.eventInfo}',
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
  Future<List<EventGroupModel>> getEvent(
    String fromdate,
    String toDate,
    int teamInfoID,
  ) async {
    final token = authService.token ?? '';
    final payload = {
      "title": "",
      "eventManagementDateFrom": fromdate,
      "eventManagementDateTo": toDate,
      "teamInfoId": teamInfoID,
    };
    final response = await dio.post(
      '${ApiConstants.baseUrl}${ApiConstants.getEventByDateRange}',
      data: payload,
      options: Options(headers: {'Authorization': 'Bearer $token'}),
    );
    if (response.statusCode == 200) {
      // Since response.data is a List, map it properly
      final List<dynamic> jsonList = response.data['data'];
      return jsonList.map((e) => EventGroupModel.fromJson(e)).toList();
    }
    throw Exception('Failed to load event');
  }

  @override
  Future<ApiResponse> deleteEvent(int eventId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.eventInfo}/$eventId',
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
  Future<ApiResponse> updateEvent(EventModel event) async {
    try {
      final token = authService.token ?? '';

      // if (schedule.updateKey == null) {
      //   throw Exception('UpdateKey is required to update product');
      // }

      final payload = {
        "id": event.id,
        "title": event.title,
        "photoLoc": event.photoLoc,
        "pdfLoc": event.pdfLoc,
        "voiceDoc": event.voiceDoc,
        "priority": event.priority,
        "workStatusID": event.workStatusID,
        "eventDate": event.eventDate,
        "eventTime": event.eventTime,
        "eventEndTime": event.eventEndTime,
        "eventManagerId": event.eventManagerId,
        "eventLocation": event.eventLocation,
        "latitude": event.latitude,
        "longitude": event.longitude,
        "customLocation": event.customLocation,
        "customRecomend": event.customRecomend,
        "recomendByContactNo": event.recomendByContactNo,
        "organizerName": event.organizerName,
        "organizerContactNo": event.organizerContactNo,
        "otherGuest": event.otherGuest,
        "guestTypeID": event.guestTypeID,
        "teamInfoId": event.teamInfoId,
        "updateKey": "",
      };

      final response = await dio.put(
        '${ApiConstants.baseUrl}${ApiConstants.eventInfo}/${event.id}',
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
