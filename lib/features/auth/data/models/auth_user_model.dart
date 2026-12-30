import '../../domain/entities/auth_user.dart';

class AuthUserModel extends AuthUser {
  const AuthUserModel({
    required super.id,
    required super.username,
    super.email,
    super.firstName,
    super.lastName,
    super.image,
    super.accessToken,
  });

  factory AuthUserModel.fromJson(
    Map<String, dynamic> json, [
    String? fallbackUsername,
  ]) {
    final rawUsername = (json['username'] as String?)?.trim();
    final resolvedUsername = (rawUsername != null && rawUsername.isNotEmpty)
        ? rawUsername
        : (fallbackUsername ?? '');

    return AuthUserModel(
      id: (json['id'] as num?)?.toInt() ?? 0,
      username: resolvedUsername,
      email: json['email'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      image: json['image'] as String?,
      accessToken: (json['accessToken'] ?? json['token']) as String?,
    );
  }

  AuthUser toEntity() => this;
}
