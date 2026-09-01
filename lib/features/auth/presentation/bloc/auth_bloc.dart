import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/errors/no_internet_exception.dart';
import 'package:mero_din_app/features/auth/domain/usecases/forget_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/login_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/signup_usecase.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/usecases/change_password_usecase.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUsecase loginUseCase;
  final SignupUsecase signupUsecase;
  final ChangePasswordUsecase changePasswordUsecase;
  final ResetPasswordUsecase resetPasswordUsecase;
  final ForgetPasswordUsecase forgetPasswordUsecase;

  AuthBloc(
    this.loginUseCase,
    this.signupUsecase,
    this.changePasswordUsecase,
    this.resetPasswordUsecase,
    this.forgetPasswordUsecase,
  ) : super(AuthInitial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        await loginUseCase(event.payload);
        emit(LoginSuccess());
      } on NoInternetException catch (_) {
        emit(LoginNoInternet("No Internet Connection"));
      } catch (e) {
        emit(LoginFailure(e.toString()));
      }
    });
    on<SignUpSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        final response = await signupUsecase(event.payload);
        if (response.success) {
          emit(SignUpSuccess());
        } else {
          emit(SignUpFailure(response.message));
        }
      } on NoInternetException catch (_) {
        emit(LoginNoInternet("No Internet Connection"));
      } catch (e) {
        emit(SignUpFailure(e.toString()));
      }
    });
    on<ChangePasswordSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        await changePasswordUsecase(event.payload);
        emit(ChangePasswordSuccess());
      } on NoInternetException catch (_) {
        emit(LoginNoInternet("No Internet Connection"));
      } catch (e) {
        emit(SignUpFailure(e.toString()));
      }
    });
    on<ResetPasswordSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        await resetPasswordUsecase(event.payload);
        emit(ResetPasswordSuccess());
      } on NoInternetException catch (_) {
        emit(LoginNoInternet("No Internet Connection"));
      } catch (e) {
        emit(SignUpFailure(e.toString()));
      }
    });
    on<ForgetPasswordSubmitted>((event, emit) async {
      emit(AuthLoading());
      try {
        final message = await forgetPasswordUsecase(event.email);
        emit(ForgetPasswordSuccess(message));
      } on NoInternetException catch (_) {
        emit(LoginNoInternet("No Internet Connection"));
      } catch (e) {
        emit(SignUpFailure(e.toString()));
      }
    });
    on<LogoutEvent>((event, emit) async {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('token');
      await prefs.remove('user_group');
      await prefs.remove('user_id');
      emit(Unauthenticated());
    });
  }
}
