// Explicit user actions (events)

sealed class AuthEvent {
  const AuthEvent();
}

final class LoginSubmitted extends AuthEvent {
  final String username;
  final String password;

  const LoginSubmitted({
    required this.username,
    required this.password,
  });
}

final class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}