import 'package:mero_din_app/core/network/api_response.dart';
import 'package:mero_din_app/features/auth/domain/models/reset_payload.dart';
import 'package:mero_din_app/features/auth/domain/repositories/auth_repository.dart';

class ResetPasswordUsecase {
  final AuthRepository repository;

  ResetPasswordUsecase(this.repository);
  Future<ApiResponse<void>> call(ResetPayload payload) {
    return repository.resetPassword(payload);
  }
}
