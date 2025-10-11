import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env_config.dart';
import '../models/touristic_attraction.dart';
import 'api_exception.dart';

/// Clase de servicio para operaciones de API de Atractivos Turísticos
class TouristicAttractionService {
  static const String _endpoint = '/TouristicAttraction';

  /// Obtener todos los atractivos turísticos desde la API
  static Future<List<TouristicAttraction>> getTouristicAttractions() async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData
            .map((json) => TouristicAttraction.fromJson(json))
            .toList();
      } else {
        throw ApiException(
          message: 'Error al cargar los atractivos turísticos',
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

  /// Obtener un atractivo turístico por ID
  static Future<TouristicAttraction> getTouristicAttractionById(int id) async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint/$id');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return TouristicAttraction.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw ApiException(
          message: 'Atractivo turístico no encontrado',
          statusCode: response.statusCode,
        );
      } else {
        throw ApiException(
          message: 'Error al cargar el atractivo turístico',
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

