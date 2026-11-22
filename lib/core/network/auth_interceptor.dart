import 'package:dio/dio.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/core/router/router_helper.dart';
import 'package:mero_din_app/core/services/auth_service.dart';

class AuthInterceptor extends Interceptor {
  final AuthService authService;

  AuthInterceptor(this.authService);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (options.extra['skipAuth'] == true) {
      return handler.next(options);
    }
    if (options.extra['useSecondaryToken'] == true) {
      options.headers['Authorization'] =
          'Bearer eyJhbGciOiJIUzUxMiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiIyIiwidW5pcXVlX25hbWUiOiJrbWNlbnZAZ21haWwuY29tIiwiQ2xpZW50R3JvdXBJRCI6IjEiLCJuYmYiOjE3ODcwMjk2NTgsImV4cCI6MTc4NzAzMzI1OCwiaWF0IjoxNzg3MDI5NjU4LCJpc3MiOiJodHRwOi8vbG9jYWxob3N0OjQyMDAvIiwiYXVkIjoiaHR0cDovL2xvY2FsaG9zdDo0MjAwLyJ9.c7RT6yMuGnjxsmYjY8GmQwk5PNnnpLVJBO_qQeVN_M_CwmmxHX7YHJb7BEcI4atHQ1pn92Xdv_b3xsyReLms5Q';
      return handler.next(options);
    }
    final token = authService.token;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401) {
      authService.clearToken();
      // RouterHelper.router.replace(const LoginRoute());
      // navigatorKey.currentState?.pushNamedAndRemoveUntil(
      //   '/login',
      //   (route) => false,
      // );
    }

    super.onError(err, handler);
  }
}
