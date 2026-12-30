import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_user_model.dart';

class ServerException implements Exception {
  final String message;
  const ServerException(this.message);
}

abstract interface class AuthRemoteDataSource {
  Future<AuthUserModel> login({
    required String username,
    required String password,
  });
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    http.Client? client,
    this.baseUrl = 'https://dummyjson.com',
  }) : _client = client ?? http.Client();

  final http.Client _client;
  final String baseUrl;

  @override
  Future<AuthUserModel> login({
    required String username,
    required String password,
  })
  async {
    final trimmed = username.trim();
    final response = await _client.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type' : 'application/json'},
      body: jsonEncode({
        'username': trimmed,
        'password': password,
        'expiresInMins': 30,
      }),
    )
    .timeout(const Duration(seconds: 10));

    final data = response.body.isNotEmpty 
      ? jsonDecode(response.body) as Map<String, dynamic>
      : <String, dynamic>{};

    if (response.statusCode == 200) {
      return AuthUserModel.fromJson(data, trimmed);
    }

    throw ServerException(
      (data['message'] as String?) ?? 'Invalid credentials.'
    );
  }
}