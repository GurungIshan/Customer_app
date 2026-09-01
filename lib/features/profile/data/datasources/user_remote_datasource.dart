import 'package:dio/dio.dart';
import 'package:mero_din_app/features/profile/data/models/current_user_model.dart';
import 'package:mero_din_app/features/profile/domain/enitities/current_user_entity.dart';

import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/services/auth_service.dart';

abstract class UserRemoteDataSource {
  Future<CurrentUserModel> fetchCurentUser();
  Future<ApiResponse<void>> editCurentUser(CurrentUserEntity updatedUser);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final Dio dio;
  final AuthService authService;

  UserRemoteDataSourceImpl(this.dio, this.authService);
  @override
  Future<CurrentUserModel> fetchCurentUser() async {
    try {
      final token = authService.token ?? '';
      final response = await dio.get(
        '${ApiConstants.baseUrl}/Users/GetUserInfo',
        options: Options(
          // headers: {'Authorization': 'Bearer $token'}
        ),
      );
      if (response.statusCode == 200) {
        final apiResponse = ApiResponse.fromJson(
          response.data,
          (json) => CurrentUserModel.fromJson(json),
        );
        if (apiResponse.success && apiResponse.data != null) {
          if (authService.userId == null || authService.userId!.isEmpty) {
            await authService.saveUserId(apiResponse.data!.userId.toString());
          }
          return apiResponse.data!;
        } else {
          throw Exception(apiResponse.message);
        }
      } else {
        throw Exception('Failed to load Logged in User');
      }
    } on DioException catch (e) {
      throw Exception('Dio error: ${e.message}');
    }
  }

  @override
  Future<ApiResponse<void>> editCurentUser(
    CurrentUserEntity updatedUser,
  ) async {
    try {
      final token = authService.token ?? '';
      final payload = {
        "id": updatedUser.userId,
        "username": updatedUser.username,
        "firstName": updatedUser.firstName,
        "lastName": updatedUser.lastName,
        "email": updatedUser.email,
        "password": "",
        "userGroupId": updatedUser.userGroupId,
        "userGroupName": "",
        "userGroupCode": "",
        "imgUrl": updatedUser.imgUrl,
      };
      final response = await dio.put(
        '${ApiConstants.baseUrl}/Users/UpdateUser',
        data: payload,
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        final success = response.data['success'] as bool? ?? true;
        final message =
            response.data['message'] as String? ?? 'Updated successfully';
        return ApiResponse<void>(success: success, message: message);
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
