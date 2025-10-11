/// Modelo que representa un Presidente de Colombia
class President {
  final int id;
  final String name;
  final String? lastName;
  final String? startPeriodDate;
  final String? endPeriodDate;
  final String? politicalParty;
  final String? description;
  final String? image;
  final int? cityId;

  President({
    required this.id,
    required this.name,
    this.lastName,
    this.startPeriodDate,
    this.endPeriodDate,
    this.politicalParty,
    this.description,
    this.image,
    this.cityId,
  });

  /// Constructor de fábrica para crear un Presidente desde JSON
  factory President.fromJson(Map<String, dynamic> json) {
    return President(
      id: json['id'] as int,
      name: json['name'] as String,
      lastName: json['lastName'] as String?,
      startPeriodDate: json['startPeriodDate'] as String?,
      endPeriodDate: json['endPeriodDate'] as String?,
      politicalParty: json['politicalParty'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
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

  /// Convertir Presidente a JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'lastName': lastName,
      'startPeriodDate': startPeriodDate,
      'endPeriodDate': endPeriodDate,
      'politicalParty': politicalParty,
      'description': description,
      'image': image,
      'cityId': cityId,
    };
  }

  /// Obtener nombre completo del presidente
  String get fullName => lastName != null ? '$name $lastName' : name;

  /// Obtener el período como una cadena formateada
  String get period {
    if (startPeriodDate == null || endPeriodDate == null) {
      return 'Periodo no disponible';
    }
    return '$startPeriodDate - $endPeriodDate';
  }
}

