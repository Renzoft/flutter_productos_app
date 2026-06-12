import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';
import '../../core/errors/failures.dart';

/// Servicio HTTP centralizado para comunicarse con la API Flask.
class ApiService {
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  // ── Headers ───────────────────────────────────────────────────
  Map<String, String> _headers({String? token}) {
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  // ── Parseo de respuesta ───────────────────────────────────────
  Map<String, dynamic> _parseResponse(http.Response response) {
    final body = jsonDecode(response.body) as Map<String, dynamic>;

    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }

    final message = body['message'] as String? ?? 'Error desconocido';

    if (response.statusCode == 401) {
      throw AuthFailure(message, statusCode: 401);
    }

    throw ServerFailure(message, statusCode: response.statusCode);
  }

  // ── GET ───────────────────────────────────────────────────────
  Future<Map<String, dynamic>> get(
    String endpoint, {
    String? token,
    Map<String, String>? queryParams,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint')
          .replace(queryParameters: queryParams);

      final response = await _client
          .get(uri, headers: _headers(token: token))
          .timeout(Duration(seconds: ApiConstants.timeoutSeconds));

      return _parseResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on http.ClientException {
      throw const NetworkFailure();
    }
  }

  // ── POST ──────────────────────────────────────────────────────
  Future<Map<String, dynamic>> post(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await _client
          .post(uri,
              headers: _headers(token: token),
              body: body != null ? jsonEncode(body) : null)
          .timeout(Duration(seconds: ApiConstants.timeoutSeconds));

      return _parseResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on http.ClientException {
      throw const NetworkFailure();
    }
  }

  // ── PUT ───────────────────────────────────────────────────────
  Future<Map<String, dynamic>> put(
    String endpoint, {
    Map<String, dynamic>? body,
    String? token,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await _client
          .put(uri,
              headers: _headers(token: token),
              body: body != null ? jsonEncode(body) : null)
          .timeout(Duration(seconds: ApiConstants.timeoutSeconds));

      return _parseResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on http.ClientException {
      throw const NetworkFailure();
    }
  }

  // ── DELETE ────────────────────────────────────────────────────
  Future<Map<String, dynamic>> delete(
    String endpoint, {
    String? token,
  }) async {
    try {
      final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint');

      final response = await _client
          .delete(uri, headers: _headers(token: token))
          .timeout(Duration(seconds: ApiConstants.timeoutSeconds));

      return _parseResponse(response);
    } on SocketException {
      throw const NetworkFailure();
    } on http.ClientException {
      throw const NetworkFailure();
    }
  }
}
