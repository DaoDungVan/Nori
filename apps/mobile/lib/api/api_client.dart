import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_config.dart';

enum ApiError { unauthorized, network, invalidInput, server }

class ApiException implements Exception {
  const ApiException(this.error);

  final ApiError error;
}

/// Query of the list routes. `from` is included, `to` is not.
Map<String, String> rangeQuery(DateTime from, DateTime to) => {
  'from': from.toUtc().toIso8601String(),
  'to': to.toUtc().toIso8601String(),
};

/// JSON requests to apps/api on behalf of the signed-in user.
class ApiClient {
  ApiClient({required this.token, http.Client? client, this.baseUrl = apiUrl})
    : _client = client ?? http.Client();

  static const _timeout = Duration(seconds: 15);

  final String token;
  final String baseUrl;
  final http.Client _client;

  /// Null when the record does not exist.
  Future<Object?> get(String path, {Map<String, String>? query}) =>
      _send('GET', path, query: query);

  Future<Object?> post(String path, Object body, {Duration? timeout}) =>
      _send('POST', path, body: body, timeout: timeout);

  Future<Object?> put(String path, Object body, {Duration? timeout}) =>
      _send('PUT', path, body: body, timeout: timeout);

  Future<Object?> patch(String path, Object body) =>
      _send('PATCH', path, body: body);

  /// A record that is already gone counts as deleted.
  Future<void> delete(String path) => _send('DELETE', path);

  Future<Object?> _send(
    String method,
    String path, {
    Object? body,
    Map<String, String>? query,
    Duration? timeout,
  }) async {
    final url = Uri.parse('$baseUrl/api/$path').replace(queryParameters: query);
    final request = http.Request(method, url)
      ..headers['authorization'] = 'Bearer $token';
    if (body != null) {
      request.headers['content-type'] = 'application/json';
      request.body = jsonEncode(body);
    }

    final http.Response response;
    try {
      final wait = timeout ?? _timeout;
      final streamed = await _client.send(request).timeout(wait);
      response = await http.Response.fromStream(streamed).timeout(wait);
    } on TimeoutException {
      throw const ApiException(ApiError.network);
    } on http.ClientException {
      throw const ApiException(ApiError.network);
    }

    final missing = response.statusCode == 404;
    if (missing && (method == 'GET' || method == 'DELETE')) return null;
    return switch (response.statusCode) {
      200 || 201 => _decode(response),
      204 => null,
      401 => throw const ApiException(ApiError.unauthorized),
      400 => throw const ApiException(ApiError.invalidInput),
      _ => throw const ApiException(ApiError.server),
    };
  }

  Object? _decode(http.Response response) {
    try {
      return jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      throw const ApiException(ApiError.server);
    }
  }
}
