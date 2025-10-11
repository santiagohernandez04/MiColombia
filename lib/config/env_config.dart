import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Clase de configuración para acceder a variables de entorno
class EnvConfig {
  /// URL base para la API de Colombia
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? 'https://api-colombia.com/api/v1';
}

