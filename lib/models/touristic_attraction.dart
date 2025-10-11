/// Modelo que representa un Atractivo Turístico de Colombia
class TouristicAttraction {
  final int id;
  final String name;
  final String? description;
  final List<String>? images;
  final String? latitude;
  final String? longitude;
  final int? cityId;

  TouristicAttraction({
    required this.id,
    required this.name,
    this.description,
    this.images,
    this.latitude,
    this.longitude,
    this.cityId,
  });

  /// Constructor de fábrica para crear un Atractivo Turístico desde JSON
  factory TouristicAttraction.fromJson(Map<String, dynamic> json) {
    return TouristicAttraction(
      id: json['id'] as int,
      name: json['name'] as String,
      description: json['description'] as String?,
      images: json['images'] != null
          ? List<String>.from(json['images'] as List)
          : null,
      latitude: _extractCoordinate(json['latitude']),
      longitude: _extractCoordinate(json['longitude']),
      cityId: _extractId(json['cityId']),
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

  /// Convertir Atractivo Turístico a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'images': images,
      'latitude': latitude,
      'longitude': longitude,
      'cityId': cityId,
    };
  }

  /// Obtener la URL de la primera imagen si está disponible
  String? get mainImage => images != null && images!.isNotEmpty ? images!.first : null;

  /// Verificar si el atractivo tiene coordenadas
  bool get hasCoordinates => latitude != null && longitude != null;
}

