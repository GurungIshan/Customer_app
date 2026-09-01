import 'package:mero_din_app/features/auth/domain/models/auth_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/change_password_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/reset_payload.dart';
import 'package:mero_din_app/features/auth/domain/models/sign_up_payload.dart';

abstract class AuthEvent {}

class LoginSubmitted extends AuthEvent {
  final AuthPayload payload;
  LoginSubmitted(this.payload);
}

class SignUpSubmitted extends AuthEvent {
  final SignUpPayload payload;
  SignUpSubmitted(this.payload);
}

class ChangePasswordSubmitted extends AuthEvent {
  final ChangePasswordPayload payload;
  ChangePasswordSubmitted(this.payload);
}

class ResetPasswordSubmitted extends AuthEvent {
  final ResetPayload payload;
  ResetPasswordSubmitted(this.payload);
}

class ForgetPasswordSubmitted extends AuthEvent {
  final String email;
  ForgetPasswordSubmitted(this.email);
}

class LogoutEvent extends AuthEvent {}
