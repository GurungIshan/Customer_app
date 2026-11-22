
import 'package:mero_din_app/features/auth/domain/entities/customer_auth_entity.dart';
import 'package:mero_din_app/features/auth/domain/entities/customer_login_entity.dart';

abstract class CustomerAuthState {}

class CustomerAuthInitial extends CustomerAuthState {}

class CustomerAuthLoading extends CustomerAuthState {}

class CustomerAuthSuccess extends CustomerAuthState {
  final CustomerAuthEntity auth;
  final CustomerLoginEntity login;

  CustomerAuthSuccess({
    required this.auth,
    required this.login,
  });
}

class CustomerSessionSaving extends CustomerAuthState {}

class CustomerSessionSaved extends CustomerAuthState {}

class CustomerAuthFailure extends CustomerAuthState {
  final String message;

  CustomerAuthFailure(this.message);
}

class CustomerLoggedOut extends CustomerAuthState {}
