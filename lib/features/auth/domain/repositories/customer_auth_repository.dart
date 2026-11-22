import '../entities/customer_login_entity.dart';
import '../entities/customer_auth_entity.dart';

abstract class CustomerAuthRepository {
  Future<CustomerAuthEntity> login(
    CustomerLoginEntity loginEntity,
  );

  Future<void> saveToken(
    String token,
    String refreshToken,
    String tokenExpire,
  );

  Future<void> saveCredentials(
    String cardNo,
    String mobileNo,
    String clientID,
    String grantType,
  );

  Future<String> getToken();

  Future<bool> clearSession();
}