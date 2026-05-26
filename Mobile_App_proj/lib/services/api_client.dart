import 'dart:convert';

import 'package:http/http.dart' as http;

import '../config/api_config.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, [this.statusCode]);

  @override
  String toString() => message;
}

class ApiClient {
  static Future<Map<String, dynamic>> get(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse(ApiConfig.url(path)).replace(queryParameters: query);
    final res = await http.get(uri).timeout(const Duration(seconds: 15));
    return _decode(res);
  }

  static Future<Map<String, dynamic>> post(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final res = await http
        .post(
          Uri.parse(ApiConfig.url(path)),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body ?? {}),
        )
        .timeout(const Duration(seconds: 15));
    return _decode(res);
  }

  static Future<Map<String, dynamic>> put(
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final res = await http
        .put(
          Uri.parse(ApiConfig.url(path)),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(body ?? {}),
        )
        .timeout(const Duration(seconds: 15));
    return _decode(res);
  }

  static Future<Map<String, dynamic>> delete(
    String path, {
    Map<String, String>? query,
  }) async {
    final uri = Uri.parse(ApiConfig.url(path)).replace(queryParameters: query);
    final res = await http.delete(uri).timeout(const Duration(seconds: 15));
    return _decode(res);
  }

  static Map<String, dynamic> _decode(http.Response res) {
    Map<String, dynamic> json;
    try {
      json = jsonDecode(res.body) as Map<String, dynamic>;
    } catch (_) {
      throw ApiException(
        'Server error (${res.statusCode}). Is XAMPP running?',
        res.statusCode,
      );
    }
    if (res.statusCode >= 400 || json['success'] == false) {
      throw ApiException(
        json['message']?.toString() ?? 'Request failed',
        res.statusCode,
      );
    }
    return json;
  }
}
