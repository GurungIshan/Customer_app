import '../repositories/customer_auth_repository.dart';

class GetCustomerTokenUseCase {
  final CustomerAuthRepository repository;

  GetCustomerTokenUseCase({required this.repository});

  Future<String> call() {
    return repository.getToken();
  }
}