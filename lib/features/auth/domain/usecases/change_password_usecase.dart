import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/auth/domain/repositories/auth_repository.dart';

import '../models/change_password_payload.dart';

class ChangePasswordUsecase {
  final AuthRepository repository;

  ChangePasswordUsecase(this.repository);
  Future<ApiResponse<void>> call(ChangePasswordPayload payload) {
    return repository.changePassword(payload);
  }
}
