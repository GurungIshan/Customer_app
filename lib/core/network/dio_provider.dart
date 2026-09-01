import 'package:dio/dio.dart';
import 'package:mero_din_app/core/network/auth_interceptor.dart';
import 'package:mero_din_app/core/services/auth_service.dart';

class DioProvider {
  static Dio createDio(AuthService authService) {
    final dio = Dio();
    dio.interceptors.add(AuthInterceptor(authService));
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
      ),
    );
    return dio;
  }
}
