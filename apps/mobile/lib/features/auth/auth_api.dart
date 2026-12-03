import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../../api/api_config.dart';

enum AuthError {
  wrongCredentials,
  emailTaken,
  invalidInput,
  tooManyAttempts,
  network,
  server,
  google,
  accountNotLinked,
}

class AuthException implements Exception {
  const AuthException(this.error);

  final AuthError error;
}

class Session {
  const Session({required this.token, required this.name, this.userId = ''});

  final String token;
  final String name;
  final String userId;
}

/// Calls the Better Auth routes of apps/api with a bearer token.
class AuthApi {
  AuthApi({http.Client? client, this.baseUrl = apiUrl})
    : client = client ?? http.Client();

  static const _timeout = Duration(seconds: 15);

  /// Shared with the data requests of the signed-in user.
  final http.Client client;
  final String baseUrl;

  Future<Session> signIn({required String email, required String password}) =>
      _authenticate('sign-in/email', {'email': email, 'password': password});

  Future<Session> signUp({
    required String name,
    required String email,
    required String password,
  }) => _authenticate('sign-up/email', {
    'name': name,
    'email': email,
    'password': password,
  });

  /// The server checks Google's signature before trusting the token.
  Future<Session> signInWithGoogle(String idToken) =>
      _authenticate('sign-in/social', {
        'provider': 'google',
        'idToken': {'token': idToken},
      });

  /// Null when the server no longer accepts the token.
  Future<Session?> restore(String token) async {
    final response = await _send(
      () => client.get(_url('get-session'), headers: _bearer(token)),
    );
    if (response.statusCode == 401) return null;
    if (response.statusCode != 200) throw const AuthException(AuthError.server);
    final user = _json(response)?['user'];
    if (user is! Map<String, Object?>) return null;
    return _session(token, user);
  }

  Future<void> signOut(String token) async {
    await _send(
      () => client.post(
        _url('sign-out'),
        headers: {..._bearer(token), 'content-type': 'application/json'},
        body: '{}',
      ),
    );
  }

  Future<Session> _authenticate(String path, Map<String, Object> body) async {
    final response = await _send(
      () => client.post(
        _url(path),
        headers: {'content-type': 'application/json'},
        body: jsonEncode(body),
      ),
    );
    final json = _json(response);
    if (response.statusCode != 200) {
      throw AuthException(_errorOf(response.statusCode, json?['code']));
    }
    final token = response.headers['set-auth-token'];
    final user = json?['user'];
    if (token == null || user is! Map<String, Object?>) {
      throw const AuthException(AuthError.server);
    }
    return _session(token, user);
  }

  static Session _session(String token, Map<String, Object?> user) => Session(
    token: token,
    name: user['name'] as String? ?? '',
    userId: user['id'] as String? ?? '',
  );

  static AuthError _errorOf(int status, Object? code) {
    if (code is String && code.startsWith('USER_ALREADY_EXISTS')) {
      return AuthError.emailTaken;
    }
    // An account made with a password is not joined to Google on its own.
    if (code == 'OAUTH_LINK_ERROR') return AuthError.accountNotLinked;
    return switch (status) {
      401 => AuthError.wrongCredentials,
      400 || 422 => AuthError.invalidInput,
      429 => AuthError.tooManyAttempts,
      _ => AuthError.server,
    };
  }

  Uri _url(String path) => Uri.parse('$baseUrl/api/auth/$path');

  Map<String, String> _bearer(String token) => {
    'authorization': 'Bearer $token',
  };

  Future<http.Response> _send(Future<http.Response> Function() request) async {
    try {
      return await request().timeout(_timeout);
    } on TimeoutException {
      throw const AuthException(AuthError.network);
    } on http.ClientException {
      throw const AuthException(AuthError.network);
    }
  }

  /// Null when the body is not a JSON object, such as `null` or an HTML page.
  Map<String, Object?>? _json(http.Response response) {
    try {
      final value = jsonDecode(utf8.decode(response.bodyBytes));
      return value is Map<String, Object?> ? value : null;
    } on FormatException {
      return null;
    }
  }
}
