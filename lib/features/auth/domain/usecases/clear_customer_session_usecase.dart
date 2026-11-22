import '../repositories/customer_auth_repository.dart';

class ClearCustomerSessionUseCase {
  final CustomerAuthRepository repository;

  ClearCustomerSessionUseCase({required this.repository});

  Future<bool> call() {
    return repository.clearSession();
  }
}