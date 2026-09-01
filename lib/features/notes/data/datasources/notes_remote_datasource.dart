import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/notes/data/models/notes_model.dart';

abstract class NotesRemoteDatasource {
  Future<List<NotesModel>> getNotes(
    // String fromdate,
    // String toDate,
    int teamInfoID,
  );
  Future<ApiResponse> addNotes(NotesModel notes);
  Future<ApiResponse> deleteNotes(int notesId);
  Future<ApiResponse> updateNotes(NotesModel notes);
}

class NotesRemoteDataSourceImpl implements NotesRemoteDatasource {
  final Dio dio;
  final AuthService authService;
  NotesRemoteDataSourceImpl(this.dio, this.authService);

  @override
  Future<ApiResponse> addNotes(NotesModel notes) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "title": notes.title,
        "description": notes.description,
        "remainderDate": notes.remainderDate,
        "remainderTime": notes.remainderTime,
        "privacy": notes.privacy,
        "photoLoc": notes.photoLoc,
        "pdfLoc": notes.pdfLoc,
        "voiceDoc": notes.voiceDoc,
        "teamInfoId": notes.teamInfoId,
      };

      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.notes}',
        data: payload,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint('✅ Notes added successfully: ${response.data}');
        return ApiResponse<void>(
          success: true,
          message: 'Notes added successfully',
        );
      } else {
        throw Exception('Failed to add Notes (Status: ${response.statusCode})');
      }
    } on DioException catch (dioError) {
      debugPrint(' Dio error: ${dioError.message}');
      if (dioError.response != null) {
        debugPrint('Response data: ${dioError.response?.data}');
        debugPrint('Status code: ${dioError.response?.statusCode}');
      }
      throw Exception('Failed to add Notes: ${dioError.message}');
    } catch (e) {
      debugPrint(' Unexpected error: $e');
      throw Exception('Failed to add Notes: $e');
    }
  }

  @override
  Future<List<NotesModel>> getNotes(
    // String fromdate,
    // String toDate,
    int teamInfoID,
  ) async {
    try {
      final token = authService.token ?? '';
      // final payload = {
      //   "title": "",
      //   "NotesManagementDateFrom": fromdate,
      //   "NotesManagementDateTo": toDate,
      //   "teamInfoId": teamInfoID,
      // };
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.getNotes}/$teamInfoID',
        // data: payload,
        options: Options(
          headers: {'accept': '*/*', 'Authorization': 'Bearer $token'},
        ),
      );
      if (response.statusCode == 200) {
        // Since response.data is a List, map it properly
        final List<dynamic> jsonList = response.data['data'];
        return jsonList.map((e) => NotesModel.fromJson(e)).toList();
      }
      throw Exception('Failed to load Notes');
    } on DioException catch (e) {
      if (e.response != null) {
        final data = e.response?.data;
        // final values = data['data'];

        return [];
      } else {
        throw Exception('Dio error: ${e.message}');
      }
    }
  }

  @override
  Future<ApiResponse> deleteNotes(int notesId) async {
    try {
      final token = authService.token ?? '';

      final response = await dio.delete(
        '${ApiConstants.baseUrl}${ApiConstants.notes}/$notesId',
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
  Future<ApiResponse> updateNotes(NotesModel notes) async {
    try {
      final token = authService.token ?? '';

      final payload = {
        "id": notes.id,
        "updateKey": notes.updateKey,
        "title": notes.title,
        "description": notes.description,
        "remainderDate": notes.remainderDate,
        "remainderTime": notes.remainderTime,
        "privacy": notes.privacy,
        "photoLoc": notes.photoLoc,
        "pdfLoc": notes.pdfLoc,
        "voiceDoc": notes.voiceDoc,
        "teamInfoId": notes.teamInfoId,
      };

      final response = await dio.put(
        '${ApiConstants.baseUrl}${ApiConstants.notes}/${notes.id}',
        data: payload,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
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
