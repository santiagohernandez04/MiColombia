import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/env_config.dart';
import '../models/department.dart';
import 'api_exception.dart';

/// Clase de servicio para operaciones de API de Departamentos
class DepartmentService {
  static const String _endpoint = '/Department';

  /// Obtener todos los departamentos desde la API
  static Future<List<Department>> getDepartments() async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => Department.fromJson(json)).toList();
      } else {
        throw ApiException(
          message: 'Error al cargar los departamentos',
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

  /// Obtener un departamento por ID
  static Future<Department> getDepartmentById(int id) async {
    try {
      final url = Uri.parse('${EnvConfig.apiBaseUrl}$_endpoint/$id');
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final jsonData = json.decode(response.body);
        return Department.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        throw ApiException(
          message: 'Departamento no encontrado',
          statusCode: response.statusCode,
        );
      } else {
        throw ApiException(
          message: 'Error al cargar el departamento',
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

