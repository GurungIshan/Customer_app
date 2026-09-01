import 'package:mero_din_app/features/auth/domain/repositories/auth_repository.dart';

class ForgetPasswordUsecase {
  final AuthRepository repository;

  ForgetPasswordUsecase(this.repository);
  Future<String> call(String email) {
    return repository.forgetPassword(email);
  }
}
