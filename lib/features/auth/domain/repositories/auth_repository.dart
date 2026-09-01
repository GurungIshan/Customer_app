import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/auth/domain/models/change_password_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/reset_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/sign_up_payload.dart';

import '../entities/user.dart';
import '../models/auth_payload.dart';

abstract class AuthRepository {
  Future<User> login(AuthPayload payload);
  Future<ApiResponse<void>> signUp(SignUpPayload payload);
  Future<ApiResponse<void>> changePassword(ChangePasswordPayload payload);
  Future<ApiResponse<void>> resetPassword(ResetPayload payload);
  Future<String> forgetPassword(String email);
}
