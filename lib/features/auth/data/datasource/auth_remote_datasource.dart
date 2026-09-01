import 'package:dio/dio.dart';
import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:mero_din_app/features/auth/domain/models/auth_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/change_password_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/reset_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/sign_up_payload.dart';

import '../../../../core/constants/api_constants.dart';
import '../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> login(AuthPayload payload);
  Future<ApiResponse> signUp(SignUpPayload payload);
  Future<ApiResponse> changePassword(ChangePasswordPayload payload);
  Future<ApiResponse> resetPassword(ResetPayload payload);
  Future<ApiResponse> forgetPassword(String email);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final Dio dio;
  final AuthService authService;
  AuthRemoteDataSourceImpl(this.dio, this.authService);
  // @override
  // Future<UserModel> login(AuthPayload payload) async {
  //   try {
  //     final response = await dio.post(
  //       '${ApiConstants.baseUrl}${ApiConstants.generateToken}',
  //       data: {'username': payload.username, 'password': payload.password},
  //       options: Options(
  //         headers: {'Content-Type': 'application/json'},
  //         extra: {'skipAuth': true},
  //       ),
  //     );

  //     if (response.statusCode == 200) {
  //       if (response.data is Map && response.data.containsKey("erMsg")) {
  //         throw (response.data["erMsg"]);
  //       }
  //       return UserModel.fromJson(response.data);
  //     } else {
  //       throw Exception('Failed to login: ${response.statusCode}');
  //     }
  //   } catch (e) {
  //     throw Exception('$e');
  //   }
  // }

  @override
  Future<UserModel> login(AuthPayload payload) async {
    const staticUsername = 'admin';
    const staticPassword = '123456';

    if (payload.username != staticUsername ||
        payload.password != staticPassword) {
      throw Exception('Invalid username or password');
    }

    return UserModel.fromJson({
      'accessToken': 'static-token',
      'userGroupCode': 'ADMIN',
      'firstName': 'Admin',
      'lastName': 'User',
    });
  }

  @override
  Future<ApiResponse> signUp(SignUpPayload payload) async {
    try {
      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.signUp}',
        data: {
          "id": 0,
          "username": payload.username,
          "firstName": payload.firstName,
          "lastName": payload.lastName,
          "email": payload.email,
          "password": payload.password,
          "userGroupId": 1,
          "userGroupName": "",
          "userGroupCode": "",
          "imgUrl": "",
        },
        options: Options(
          headers: {'Content-Type': 'application/json'},
          extra: {'skipAuth': true},
        ),
      );

      if (response.statusCode == 200) {
        if (response.data is Map && response.data.containsKey("erMsg")) {
          throw (response.data["erMsg"]);
        }
        return ApiResponse.fromJson(response.data, (_) => null);
      } else {
        throw Exception('Failed to signup: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Signup error: $e');
    }
  }

  @override
  Future<ApiResponse> changePassword(ChangePasswordPayload payload) async {
    try {
      final token = authService.token ?? '';
      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.changePassword}',
        queryParameters: {
          'currentPassword': payload.oldPassword,
          'newPassword': payload.newPassword,
        },
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        final success = true;
        final message = 'Changed successfully';
        return ApiResponse<void>(success: success, message: message);
        // return ApiResponse.fromJson(response.data, (_) => null);
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  @override
  Future<ApiResponse> forgetPassword(String email) async {
    try {
      final token = authService.token ?? '';
      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.forgetPassword}',
        queryParameters: {'email': email},
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        var data = ApiResponse.fromJson(response.data, (_) => null);
        return data;
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }

  @override
  Future<ApiResponse> resetPassword(ResetPayload payload) async {
    try {
      final token = authService.token ?? '';
      final data = {
        "email": payload.email,
        "resetCode": payload.resetCode,
        "newPassword": payload.newPassword,
      };
      final response = await dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.resetPassword}',
        data: data,
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
        ),
      );

      if (response.statusCode == 200) {
        return ApiResponse.fromJson(response.data, (_) => null);
      } else {
        throw Exception('Failed to login: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Login error: $e');
    }
  }
}
