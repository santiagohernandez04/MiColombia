import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env_config.dart';
import '../models/president.dart';
import 'api_exception.dart';

/// Clase de servicio para operaciones de API de Presidentes
class PresidentService {
  static const String _endpoint = '/President';

  /// Obtener todos los presidentes desde la API
  static Future<List<President>> getPresidents() async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => President.fromJson(json)).toList();
      } else {
        throw ApiException(
          message: 'Error al cargar los presidentes',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(
        message: 'Error de conexión: ${e.toString()}',
      );
    }
  }

  /// Obtener un presidente por ID
  static Future<President> getPresidentById(int id) async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint/$id');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return President.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw ApiException(
          message: 'Presidente no encontrado',
          statusCode: response.statusCode,
        );
      } else {
        throw ApiException(
          message: 'Error al cargar el presidente',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(
        message: 'Error de conexión: ${e.toString()}',
      );
    }
  }
}

