// Explicit user actions (events)

// sealed means only classes in this exact same file can extend 'AuthEvent'
sealed class AuthEvent {
  const AuthEvent();
}

// Login Event
final class LoginSubmitted extends AuthEvent {
  final String username;
  final String password;

  const LoginSubmitted({
    required this.username,
    required this.password,
  });
}

// Logout Event
final class LogoutRequested extends AuthEvent {
  const LogoutRequested();
}