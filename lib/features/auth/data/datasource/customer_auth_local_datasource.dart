
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/services/auth_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class CustomerAuthLocalDataSource {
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

class CustomerAuthLocalDataSourceImpl
    implements CustomerAuthLocalDataSource {
  final SharedPreferences sharedPreferences;
  final AuthService authService;

  CustomerAuthLocalDataSourceImpl({
    required this.sharedPreferences,
    required this.authService,
  });

  @override
  Future<void> saveToken(
    String token,
    String refreshToken,
    String tokenExpire,
  ) async {
    if (token.isEmpty) return;

    // Save access token through AuthService.
    await authService.saveToken(token);

    // Save additional authentication information.
    await sharedPreferences.setString(
      ApiConstants.refreshToken,
      refreshToken,
    );

    await sharedPreferences.setString(
      ApiConstants.tokenExpire,
      tokenExpire,
    );

    await sharedPreferences.setString(
      ApiConstants.adminToken,
      "",
    );
  }

  @override
  Future<void> saveCredentials(
    String cardNo,
    String mobileNo,
    String clientID,
    String grantType,
  ) async {
    await sharedPreferences.setString(
      ApiConstants.cardNo,
      cardNo,
    );

    await sharedPreferences.setString(
      ApiConstants.mobileNo,
      mobileNo,
    );

    await sharedPreferences.setString(
      ApiConstants.clientID,
      clientID,
    );

    await sharedPreferences.setString(
      ApiConstants.grantType,
      grantType,
    );
  }

  @override
  Future<String> getToken() async {
    return authService.token ?? "";
  }

  @override
  Future<bool> clearSession() async {
    // Clear access token and user session.
    await authService.clearToken();

    // Clear customer-specific authentication data.
    await sharedPreferences.remove(ApiConstants.refreshToken);
    await sharedPreferences.remove(ApiConstants.tokenExpire);
    await sharedPreferences.remove(ApiConstants.cardNo);
    await sharedPreferences.remove(ApiConstants.mobileNo);
    await sharedPreferences.remove(ApiConstants.clientID);
    await sharedPreferences.remove(ApiConstants.grantType);
    await sharedPreferences.remove(ApiConstants.adminToken);

    return true;
  }
}
