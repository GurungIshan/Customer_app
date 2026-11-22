import '../repositories/customer_auth_repository.dart';

class SaveCustomerTokenUseCase {
  final CustomerAuthRepository repository;

  SaveCustomerTokenUseCase({required this.repository});

  Future<void> call(
    String token,
    String refreshToken,
    String tokenExpire,
  ) {
    return repository.saveToken(
      token,
      refreshToken,
      tokenExpire,
    );
  }
}