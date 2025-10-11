/// Modelo que representa un Departamento de Colombia
class Department {
  final int id;
  final String name;
  final String? description;
  final String? cityCapitalId;
  final int? municipalities;
  final int? surface;
  final int? population;
  final String? phonePrefix;
  final int? countryId;
  final int? cityCapital;
  final int? regionId;

  Department({
    required this.id,
    required this.name,
    this.description,
    this.cityCapitalId,
    this.municipalities,
    this.surface,
    this.population,
    this.phonePrefix,
    this.countryId,
    this.cityCapital,
    this.regionId,
  });

  /// Constructor de fábrica para crear un Departamento desde JSON
  factory Department.fromJson(Map<String, dynamic> json) {
    return Department(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      cityCapitalId: json['cityCapitalId']?.toString(),
      municipalities: json['municipalities'] as int?,
      surface: json['surface'] as int?,
      population: json['population'] as int?,
      phonePrefix: json['phonePrefix'] as String?,
      countryId: _extractId(json['countryId']),
      cityCapital: _extractId(json['cityCapital']),
      regionId: _extractId(json['regionId']),
    );
  }

  /// Método auxiliar para extraer ID desde un int o un objeto anidado
  static int? _extractId(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is Map<String, dynamic>) return value['id'] as int?;
    return null;
  }

  /// Convertir Departamento a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'cityCapitalId': cityCapitalId,
      'municipalities': municipalities,
      'surface': surface,
      'population': population,
      'phonePrefix': phonePrefix,
      'countryId': countryId,
      'cityCapital': cityCapital,
      'regionId': regionId,
    };
  }
}

