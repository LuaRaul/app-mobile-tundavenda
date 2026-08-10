import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

/// Serviço central de comunicação com a API Laravel.
///
/// Responsabilidades:
/// - GET
/// - POST
/// - PUT
/// - PATCH
/// - DELETE
/// - Bearer Token
/// - JSON
/// - tratamento de erros HTTP
/// - timeout
/// - URL base da API
class ApiService {
  ApiService({http.Client? client, String? baseUrl})
    : _client = client ?? http.Client(),
      _baseUrl = (baseUrl ?? _defaultBaseUrl).replaceAll(RegExp(r'/$'), '');

  final http.Client _client;
  final String _baseUrl;

  /// URL utilizada quando o aplicativo está rodando no Android
  /// e o Laravel está rodando no computador local.
  ///
  /// Android Emulator:
  /// 10.0.2.2 aponta para o localhost do computador.
  ///
  /// Se estiver usando um telefone físico, altere para o IP
  /// da máquina na rede local.
  static const String _defaultBaseUrl = 'http://192.168.0.229:8000/api/v1';

  String? _token;

  Duration timeout = const Duration(seconds: 30);

  // ============================================================
  // TOKEN
  // ============================================================

  /// Define o token Sanctum.
  void setToken(String? token) {
    _token = token?.trim().isEmpty == true ? null : token?.trim();
  }

  /// Retorna o token atualmente configurado.
  String? get token => _token;

  /// Remove o token atual.
  void clearToken() {
    _token = null;
  }

  /// Verifica se existe token.
  bool get isAuthenticated => _token != null;

  // ============================================================
  // URL
  // ============================================================

  Uri _buildUri(String path, {Map<String, dynamic>? queryParameters}) {
    final normalizedPath = path.startsWith('/') ? path.substring(1) : path;

    final uri = Uri.parse('$_baseUrl/$normalizedPath');

    if (queryParameters == null || queryParameters.isEmpty) {
      return uri;
    }

    final parameters = <String, String>{};

    queryParameters.forEach((key, value) {
      if (value == null) return;

      if (value is List) {
        parameters[key] = value.join(',');
      } else {
        parameters[key] = value.toString();
      }
    });

    return uri.replace(queryParameters: parameters);
  }

  // ============================================================
  // HEADERS
  // ============================================================

  Map<String, String> _headers({
    bool authenticated = true,
    Map<String, String>? additionalHeaders,
  }) {
    final headers = <String, String>{
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (authenticated && _token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }

    if (additionalHeaders != null) {
      headers.addAll(additionalHeaders);
    }

    return headers;
  }

  // ============================================================
  // GET
  // ============================================================

  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    bool authenticated = true,
    Map<String, String>? headers,
  }) async {
    final response = await _client
        .get(
          _buildUri(path, queryParameters: queryParameters),
          headers: _headers(
            authenticated: authenticated,
            additionalHeaders: headers,
          ),
        )
        .timeout(timeout);

    return _handleResponse(response);
  }

  // ============================================================
  // POST
  // ============================================================

  Future<dynamic> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    bool authenticated = true,
    Map<String, String>? headers,
  }) async {
    final response = await _client
        .post(
          _buildUri(path, queryParameters: queryParameters),
          headers: _headers(
            authenticated: authenticated,
            additionalHeaders: headers,
          ),
          body: body == null ? null : jsonEncode(body),
        )
        .timeout(timeout);

    return _handleResponse(response);
  }

  // ============================================================
  // PUT
  // ============================================================

  Future<dynamic> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    bool authenticated = true,
    Map<String, String>? headers,
  }) async {
    final response = await _client
        .put(
          _buildUri(path, queryParameters: queryParameters),
          headers: _headers(
            authenticated: authenticated,
            additionalHeaders: headers,
          ),
          body: body == null ? null : jsonEncode(body),
        )
        .timeout(timeout);

    return _handleResponse(response);
  }

  // ============================================================
  // PATCH
  // ============================================================

  Future<dynamic> patch(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    bool authenticated = true,
    Map<String, String>? headers,
  }) async {
    final response = await _client
        .patch(
          _buildUri(path, queryParameters: queryParameters),
          headers: _headers(
            authenticated: authenticated,
            additionalHeaders: headers,
          ),
          body: body == null ? null : jsonEncode(body),
        )
        .timeout(timeout);

    return _handleResponse(response);
  }

  // ============================================================
  // DELETE
  // ============================================================

  Future<dynamic> delete(
    String path, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? queryParameters,
    bool authenticated = true,
    Map<String, String>? headers,
  }) async {
    final response = await _client
        .delete(
          _buildUri(path, queryParameters: queryParameters),
          headers: _headers(
            authenticated: authenticated,
            additionalHeaders: headers,
          ),
          body: body == null ? null : jsonEncode(body),
        )
        .timeout(timeout);

    return _handleResponse(response);
  }

  // ============================================================
  // RESPONSE
  // ============================================================

  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;

    dynamic data;

    if (response.body.trim().isNotEmpty) {
      try {
        data = jsonDecode(response.body);
      } catch (_) {
        data = response.body;
      }
    }

    if (statusCode >= 200 && statusCode < 300) {
      return data;
    }

    throw ApiException(
      statusCode: statusCode,
      message: _extractMessage(data),
      data: data,
    );
  }

  String _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      final message = data['message'];

      if (message is String && message.trim().isNotEmpty) {
        return message;
      }

      final error = data['error'];

      if (error is String && error.trim().isNotEmpty) {
        return error;
      }

      final errors = data['errors'];

      if (errors is Map) {
        final messages = <String>[];

        errors.forEach((key, value) {
          if (value is List) {
            messages.addAll(value.map((item) => item.toString()));
          } else {
            messages.add(value.toString());
          }
        });

        if (messages.isNotEmpty) {
          return messages.join('\n');
        }
      }
    }

    if (data is String && data.trim().isNotEmpty) {
      return data;
    }

    return 'Erro de comunicação com o servidor.';
  }

  // ============================================================
  // UTILITÁRIOS
  // ============================================================

  Future<bool> checkConnection() async {
    try {
      await get('/auth/me', authenticated: true);

      return true;
    } on ApiException catch (e) {
      // 401 significa que o servidor respondeu.
      // Portanto, existe conexão, mas a autenticação pode ser inválida.
      if (e.statusCode == 401) {
        return true;
      }

      return false;
    } on TimeoutException {
      return false;
    } on Exception {
      return false;
    }
  }

  void dispose() {
    _client.close();
  }
}

/// Exceção específica da API.
class ApiException implements Exception {
  ApiException({required this.statusCode, required this.message, this.data});

  final int statusCode;
  final String message;
  final dynamic data;

  bool get isUnauthorized => statusCode == 401;

  bool get isForbidden => statusCode == 403;

  bool get isNotFound => statusCode == 404;

  bool get isValidationError => statusCode == 422;

  bool get isServerError => statusCode >= 500;

  @override
  String toString() {
    return 'ApiException($statusCode): $message';
  }
}
