import 'package:equatable/equatable.dart';

class AuthUser extends Equatable {
  final String username;
  final String? accessToken;

  const AuthUser({
    required this.username,
    this.accessToken,
  });

  @override
  List<Object?> get props => [username, accessToken];
}