import 'dart:convert';

import 'package:http/http.dart' as http;

import 'session_service.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;

  const ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  ApiClient._();

  // Replace with the real server address from the backend team.
  // On a real phone this must be reachable from the phone (not localhost).
  static const String baseUrl = 'http://YOUR_SERVER_IP:8000/api';

  static const Duration _timeout = Duration(seconds: 15);

  static Future<Map<String, String>> _headers({bool auth = true}) async {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };
    if (auth) {
      final token = await SessionService.getToken();
      if (token != null) headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  static Uri _uri(String path, Map<String, String>? query) {
    return Uri.parse('$baseUrl$path').replace(queryParameters: query);
  }

  static Future<dynamic> get(
    String path, {
    Map<String, String>? query,
    bool auth = true,
  }) async {
    final response = await http
        .get(_uri(path, query), headers: await _headers(auth: auth))
        .timeout(_timeout);
    return _handle(response);
  }

  static Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    bool auth = true,
  }) async {
    final response = await http
        .post(
          _uri(path, null),
          headers: await _headers(auth: auth),
          body: jsonEncode(body ?? {}),
        )
        .timeout(_timeout);
    return _handle(response);
  }

  static Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final response = await http
        .patch(
          _uri(path, null),
          headers: await _headers(),
          body: jsonEncode(body ?? {}),
        )
        .timeout(_timeout);
    return _handle(response);
  }

  static Future<dynamic> delete(String path) async {
    final response = await http
        .delete(_uri(path, null), headers: await _headers())
        .timeout(_timeout);
    return _handle(response);
  }

  static dynamic _handle(http.Response response) {
    final bool ok = response.statusCode >= 200 && response.statusCode < 300;

    dynamic body;
    if (response.body.isNotEmpty) {
      try {
        body = jsonDecode(utf8.decode(response.bodyBytes));
      } catch (_) {
        body = null;
      }
    }

    if (ok) return body;

    String message = 'Request failed (${response.statusCode})';
    if (body is Map && body['message'] is String) {
      message = body['message'] as String;
    }
    throw ApiException(message, statusCode: response.statusCode);
  }
}
