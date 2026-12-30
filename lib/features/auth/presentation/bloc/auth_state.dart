import 'package:equatable/equatable.dart';
import '../../domain/entities/auth_user.dart';

enum AuthStatus { initial, loading, authenticated, failure }

final class AuthState extends Equatable {
  final AuthStatus status;
  final AuthUser? user;
  final String? errorMessage;

  // Private named constructor
  const AuthState._({
    required this.status,
    this.user,
    this.errorMessage,   // Nullable (?) because they only exist in specific states ('user' only exists when 'authenticated', and 'errorMessage' only exists on 'failure')
  });

  // Public named constructors (State Factories)
  const AuthState.initial() : this._(status: AuthStatus.initial);

  const AuthState.loading() : this._(status: AuthStatus.loading);

  const AuthState.authenticated(AuthUser user)
      : this._(status: AuthStatus.authenticated, user: user);

  const AuthState.failure(String message)
      : this._(status: AuthStatus.failure, errorMessage: message);

  @override
  List<Object?> get props => [status, user, errorMessage];
}
