import '../../domain/entities/auth_user.dart';

enum AuthStatus { initial, loading, authenticated, failure }

final class AuthState {
  final AuthStatus status;
  final AuthUser? user;
  final String? errorMessage;

  const AuthState._({
    required this.status,
    this.user,
    this.errorMessage,
  });

  const AuthState.initial() : this._(status: AuthStatus.initial);

  const AuthState.loading() : this._(status: AuthStatus.loading);

  const AuthState.authenticated(AuthUser user)
      : this._(status: AuthStatus.authenticated, user: user);

  const AuthState.failure(String message)
      : this._(status: AuthStatus.failure, errorMessage: message);
}
