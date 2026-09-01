abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class LoginSuccess extends AuthState {}

class SignUpSuccess extends AuthState {}

class ChangePasswordSuccess extends AuthState {}

class ResetPasswordSuccess extends AuthState {}

class ForgetPasswordSuccess extends AuthState {
  final String message;
  ForgetPasswordSuccess(this.message);
}

class LoginFailure extends AuthState {
  final String message;

  LoginFailure(this.message);
}

class SignUpFailure extends AuthState {
  final String message;

  SignUpFailure(this.message);
}

class ChangePasswordFailure extends AuthState {
  final String message;

  ChangePasswordFailure(this.message);
}

class ResetPasswordFailure extends AuthState {
  final String message;

  ResetPasswordFailure(this.message);
}

class ForgetPasswordFailure extends AuthState {
  final String message;

  ForgetPasswordFailure(this.message);
}

class Unauthenticated extends AuthState {}

class LoginNoInternet extends AuthState {
  final String message;

  LoginNoInternet(this.message);
}
