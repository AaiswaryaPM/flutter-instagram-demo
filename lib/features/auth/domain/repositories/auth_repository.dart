import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  Future<AuthUser> signIn({
    required String username,
    required String password,
  });

  Future<void> signOut();
}