import '../../domain/entities/auth_user.dart';

class AuthUserModel {
  final String username;
  final String? accessToken;

  const AuthUserModel({
    required this.username,
    this.accessToken,
  });

  // Parsing JSON
  factory AuthUserModel.fromJson(Map<String, dynamic> json, String fallback) {
    return AuthUserModel(
      username: (json['username'] as String?) ?? fallback,
      accessToken: json['accessToken'] as String? ?? json['token'] as String?,
    );
  }

  // Converting to Domain Entity
  AuthUser toEntity() => AuthUser(username: username, accessToken: accessToken);
}