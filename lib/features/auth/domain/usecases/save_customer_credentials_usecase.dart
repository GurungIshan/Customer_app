import '../repositories/customer_auth_repository.dart';

class SaveCustomerCredentialsUseCase {
  final CustomerAuthRepository repository;

  SaveCustomerCredentialsUseCase({required this.repository});

  Future<void> call(
    String cardNo,
    String mobileNo,
    String clientID,
    String grantType,
  ) {
    return repository.saveCredentials(
      cardNo,
      mobileNo,
      clientID,
      grantType,
    );
  }
}