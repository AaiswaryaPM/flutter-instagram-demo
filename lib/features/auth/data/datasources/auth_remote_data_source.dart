import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/auth_user_model.dart';

class ServerException implements Exception {
  final String message;
  const ServerException(this.message);

  @override
  String toString() => 'ServerException: $message';
}

abstract interface class AuthRemoteDataSource {
  Future<AuthUserModel> login({
    required String username,
    required String password,
  });

  void dispose();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    http.Client? client,
    this.baseUrl = 'https://dummyjson.com',
    this.timeout = const Duration(seconds: 10),
  })  : _client = client ?? http.Client(),
        _ownsClient = client == null;

  final http.Client _client;
  final String baseUrl;
  final Duration timeout;
  final bool _ownsClient;

  @override
  Future<AuthUserModel> login({
    required String username,
    required String password,
  }) async {
    final trimmed = username.trim();
    final normalizedBaseUrl = baseUrl.endsWith('/')
        ? baseUrl.substring(0, baseUrl.length - 1)
        : baseUrl;

    final response = await _client
        .post(
          Uri.parse('$normalizedBaseUrl/auth/login'),
          headers: const {'Content-Type': 'application/json'},
          body: jsonEncode({
            'username': trimmed,
            'password': password,
            'expiresInMins': 30,
          }),
        )
        .timeout(timeout);

    final data = _decodeObject(response.body, response.statusCode);

    if (response.statusCode == 200) {
      return AuthUserModel.fromJson(data, trimmed);
    }

    final message = (data['message'] as String?)?.trim();
    throw ServerException(
      (message != null && message.isNotEmpty)
          ? message
          : 'Invalid credentials.',
    );
  }

  Map<String, dynamic> _decodeObject(String body, int statusCode) {
    if (body.trim().isEmpty) return <String, dynamic>{};
    try {
      final decoded = jsonDecode(body);
      if (decoded is Map<String, dynamic>) return decoded;
      return <String, dynamic>{'message': decoded.toString()};
    } on FormatException {
      return <String, dynamic>{
        'message': 'Unexpected server response (HTTP $statusCode).',
      };
    }
  }

  @override
  void dispose() {
    if (_ownsClient) {
      _client.close();
    }
  }
}
