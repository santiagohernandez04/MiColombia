import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env_config.dart';
import '../models/airport.dart';
import 'api_exception.dart';

/// Clase de servicio para operaciones de API de Aeropuertos
class AirportService {
  static const String _endpoint = '/Airport';

  /// Obtener todos los aeropuertos desde la API
  static Future<List<Airport>> getAirports() async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Airport.fromJson(json)).toList();
      } else {
        throw ApiException(
          message: 'Error al cargar los aeropuertos',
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

  /// Obtener un aeropuerto por ID
  static Future<Airport> getAirportById(int id) async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint/$id');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Airport.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw ApiException(
          message: 'Aeropuerto no encontrado',
          statusCode: response.statusCode,
        );
      } else {
        throw ApiException(
          message: 'Error al cargar el aeropuerto',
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

