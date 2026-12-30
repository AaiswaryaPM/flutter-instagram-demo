// Connects events -> repository -> states

import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/failures/auth_failure.dart';
import '../../domain/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository _authRepository;

  AuthBloc(this._authRepository) : super(const AuthState.initial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  // Handling Login
  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());
    try {
      final user = await _authRepository.signIn(
        username: event.username,
        password: event.password,
      );
      emit(AuthState.authenticated(user));
    } on AuthFailure catch (e) {
      emit(AuthState.failure(e.message));
    } catch (_) {
      emit(const AuthState.failure('Network error. Please try again.'));
    }
  }

  void _onLogoutRequested(
    LogoutRequested event,
    Emitter<AuthState> emit,
  ) {
    emit(const AuthState.initial());
  }
}
