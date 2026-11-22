
import 'package:mero_din_app/features/auth/domain/entities/customer_login_entity.dart';
import 'package:mero_din_app/features/auth/domain/entities/customer_auth_entity.dart';

abstract class CustomerAuthEvent {}

class CustomerLoginSubmitted extends CustomerAuthEvent {
  final CustomerLoginEntity loginEntity;

  CustomerLoginSubmitted({
    required this.loginEntity,
  });
}

class CustomerSaveSessionRequested extends CustomerAuthEvent {
  final CustomerAuthEntity auth;
  final CustomerLoginEntity login;

  CustomerSaveSessionRequested({
    required this.auth,
    required this.login,
  });
}

class CustomerLogoutRequested extends CustomerAuthEvent {}
