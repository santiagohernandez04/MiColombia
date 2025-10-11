/// Modelo que representa un Aeropuerto de Colombia
class Airport {
  final int id;
  final String name;
  final String? oaciCode;
  final String? iataCode;
  final String? type;
  final int? departmentId;
  final int? cityId;
  final String? latitude;
  final String? longitude;

  Airport({
    required this.id,
    required this.name,
    this.oaciCode,
    this.iataCode,
    this.type,
    this.departmentId,
    this.cityId,
    this.latitude,
    this.longitude,
  });

  /// Constructor de fábrica para crear un Aeropuerto desde JSON
  factory Airport.fromJson(Map<String, dynamic> json) {
    return Airport(
      id: json['id'] as int,
      name: json['name'] as String,
      oaciCode: json['oaciCode'] as String?,
      iataCode: json['iataCode'] as String?,
      type: json['type'] as String?,
      departmentId: _extractId(json['departmentId']),
      cityId: _extractId(json['cityId']),
      latitude: _extractCoordinate(json['latitude']),
      longitude: _extractCoordinate(json['longitude']),
    );
  }

  /// Método auxiliar para extraer ID desde un int o un objeto anidado
  static int? _extractId(dynamic value) {
    if (value == null) return null;
    if (value is int) return value;
    if (value is Map<String, dynamic>) return value['id'] as int?;
    return null;
  }

  /// Método auxiliar para extraer coordenada desde un String o double
  static String? _extractCoordinate(dynamic value) {
    if (value == null) return null;
    if (value is String) return value;
    if (value is double) return value.toString();
    if (value is int) return value.toString();
    return null;
  }

  /// Convertir Aeropuerto a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'oaciCode': oaciCode,
      'iataCode': iataCode,
      'type': type,
      'departmentId': departmentId,
      'cityId': cityId,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  /// Obtener códigos del aeropuerto como una cadena formateada
  String get codes {
    final List<String> codesList = [];
    if (iataCode != null) codesList.add('IATA: $iataCode');
    if (oaciCode != null) codesList.add('OACI: $oaciCode');
    return codesList.isEmpty ? 'No disponible' : codesList.join(' | ');
  }

  /// Verificar si el aeropuerto tiene coordenadas
  bool get hasCoordinates => latitude != null && longitude != null;
}

