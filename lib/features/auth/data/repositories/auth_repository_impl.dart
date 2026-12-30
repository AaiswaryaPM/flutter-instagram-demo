import 'dart:async';
import 'package:login_page/features/auth/domain/failures/auth_failure.dart';

import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;

  const AuthRepositoryImpl(this._remoteDataSource);

  @override
  Future<AuthUser> signIn({
    required String username,
    required String password,
  })
  async {
    try {
      final model = await _remoteDataSource.login(
        username: username, 
        password: password
      );
      return model.toEntity();
    }
    on ServerException catch (e) {
      throw AuthFailure(e.message);
    }
    on TimeoutException {
      throw const AuthFailure('Request timed out. Please try again.');
    }
    catch(_) {
      throw const AuthFailure('Network error. Please try again.');
    }
  }
}