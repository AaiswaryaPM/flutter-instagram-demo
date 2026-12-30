class AuthUser {
  final String username;
  final String? accessToken;

  const AuthUser({
    required this.username,
    this.accessToken,
  });
}