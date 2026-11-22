import 'package:mero_din_app/features/auth/data/datasource/customer_auth_local_datasource.dart';
import 'package:mero_din_app/features/auth/data/datasource/customer_auth_remote_datasource.dart';
import '../../domain/entities/customer_auth_entity.dart';
import '../../domain/entities/customer_login_entity.dart';
import '../../domain/repositories/customer_auth_repository.dart';

class CustomerAuthRepositoryImpl
    implements CustomerAuthRepository {
  final CustomerAuthRemoteDataSource remoteDataSource;
  final CustomerAuthLocalDataSource localDataSource;

  CustomerAuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<CustomerAuthEntity> login(
    CustomerLoginEntity loginEntity,
  ) {
    return remoteDataSource.login(loginEntity);
  }

  @override
  Future<void> saveToken(
    String token,
    String refreshToken,
    String tokenExpire,
  ) {
    return localDataSource.saveToken(
      token,
      refreshToken,
      tokenExpire,
    );
  }

  @override
  Future<void> saveCredentials(
    String cardNo,
    String mobileNo,
    String clientID,
    String grantType,
  ) {
    return localDataSource.saveCredentials(
      cardNo,
      mobileNo,
      clientID,
      grantType,
    );
  }

  @override
  Future<String> getToken() {
    return localDataSource.getToken();
  }

  @override
  Future<bool> clearSession() {
    return localDataSource.clearSession();
  }
}