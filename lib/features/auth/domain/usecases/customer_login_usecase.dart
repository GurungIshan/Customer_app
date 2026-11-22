import '../entities/customer_login_entity.dart';
import '../entities/customer_auth_entity.dart';
import '../repositories/customer_auth_repository.dart';

class CustomerLoginUseCase {
  final CustomerAuthRepository repository;

  CustomerLoginUseCase({required this.repository});

  Future<CustomerAuthEntity> call(
    CustomerLoginEntity loginEntity,
  ) {
    return repository.login(loginEntity);
  }
}