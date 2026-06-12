import 'package:flutter/foundation.dart';

/// Constantes de configuración de la API.
class ApiConstants {
  ApiConstants._();

  /// URL base del backend Flask.
  /// - Web: http://127.0.0.1:5000/api
  /// - Emulador Android: http://10.0.2.2:5000/api
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://127.0.0.1:5000/api';
    }
    return 'http://10.0.2.2:5000/api';
  }

  /// Timeout de conexión en segundos.
  static const int timeoutSeconds = 15;

  // ── Endpoints ──────────────────────────────────────────────
  static const String health = '/health';
  static const String login = '/auth/login';
  static const String productos = '/productos';
  static String producto(int id) => '/productos/$id';
  static const String buscarProductos = '/productos/buscar';
}
