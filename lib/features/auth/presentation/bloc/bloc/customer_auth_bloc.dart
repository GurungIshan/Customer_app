import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:mero_din_app/features/auth/domain/usecases/clear_customer_session_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/customer_login_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/save_customer_credentials_usecase.dart';
import 'package:mero_din_app/features/auth/domain/usecases/save_customer_token_usecase.dart';

import 'package:mero_din_app/features/auth/presentation/bloc/event/customer_auth_event.dart';
import 'package:mero_din_app/features/auth/presentation/bloc/state/customer_auth_state.dart';

class CustomerAuthBloc extends Bloc<CustomerAuthEvent, CustomerAuthState> {
  final CustomerLoginUseCase loginUseCase;
  final SaveCustomerTokenUseCase saveTokenUseCase;
  final SaveCustomerCredentialsUseCase saveCredentialsUseCase;
  final ClearCustomerSessionUseCase clearSessionUseCase;

  CustomerAuthBloc({
    required this.loginUseCase,
    required this.saveTokenUseCase,
    required this.saveCredentialsUseCase,
    required this.clearSessionUseCase,
  }) : super(CustomerAuthInitial()) {
    on<CustomerLoginSubmitted>(_onLogin);
    on<CustomerSaveSessionRequested>(_onSaveSession);
    on<CustomerLogoutRequested>(_onLogout);
  }

  // LOGIN
  Future<void> _onLogin(
    CustomerLoginSubmitted event,
    Emitter<CustomerAuthState> emit,
  ) async {
    emit(CustomerAuthLoading());

    try {
      final result = await loginUseCase(event.loginEntity);

      if (result.error != null && result.error!.isNotEmpty) {
        emit(CustomerAuthFailure(result.errorDescription ?? result.error!));
        return;
      }

      emit(CustomerAuthSuccess(auth: result, login: event.loginEntity));
    } catch (e) {
      emit(CustomerAuthFailure(e.toString()));
    }
  }

  // SAVE COMPLETE CUSTOMER SESSION
  Future<void> _onSaveSession(
    CustomerSaveSessionRequested event,
    Emitter<CustomerAuthState> emit,
  ) async {
    emit(CustomerSessionSaving());

    try {
      final auth = event.auth;
      final login = event.login;

      final accessToken = auth.accessToken;
      final refreshToken = auth.refreshToken;
      final expires = auth.expires;

      if (accessToken == null || accessToken.isEmpty) {
        throw Exception('Access token is missing.');
      }

      if (refreshToken == null || refreshToken.isEmpty) {
        throw Exception('Refresh token is missing.');
      }

      if (expires == null || expires.isEmpty) {
        throw Exception('Token expiry is missing.');
      }

      await saveTokenUseCase(accessToken, refreshToken, expires);

      await saveCredentialsUseCase(
        login.cardNo,
        login.mobileNo,
        login.clientID,
        login.grantType,
      );

      emit(CustomerSessionSaved());
    } catch (e) {
      emit(CustomerAuthFailure(e.toString()));
    }
  }

  // LOGOUT
  Future<void> _onLogout(
    CustomerLogoutRequested event,
    Emitter<CustomerAuthState> emit,
  ) async {
    try {
      await clearSessionUseCase();
      emit(CustomerLoggedOut());
    } catch (e) {
      emit(CustomerAuthFailure(e.toString()));
    }
  }
}
