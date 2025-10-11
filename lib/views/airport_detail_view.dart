import 'package:flutter/material.dart';
import '../models/airport.dart';
import '../services/airport_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';

/// Vista de detalle para un aeropuerto específico
class AirportDetailView extends StatefulWidget {
  final String airportId;

  const AirportDetailView({
    super.key,
    required this.airportId,
  });

  @override
  State<AirportDetailView> createState() => _AirportDetailViewState();
}

class _AirportDetailViewState extends State<AirportDetailView> {
  late Future<Airport> _airportFuture;

  @override
  void initState() {
    super.initState();
    _loadAirport();
  }

  void _loadAirport() {
    _airportFuture = AirportService.getAirportById(int.parse(widget.airportId));
  }

  void _retry() {
    setState(() {
      _loadAirport();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Aeropuerto'),
      ),
      body: FutureBuilder<Airport>(
        future: _airportFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Cargando aeropuerto...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar el aeropuerto';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final airport = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tarjeta de encabezado
                Card(
                  color: const Color(0xFFFCD116),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.flight,
                          size: 64,
                          color: Colors.black87,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          airport.name,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: Colors.black87,
                                fontWeight: FontWeight.bold,
                              ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Tarjeta de información
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Información General',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Divider(),
                        const SizedBox(height: 8),
                        InfoRow(
                          label: 'ID',
                          value: airport.id.toString(),
                          icon: Icons.fingerprint,
                        ),
                        if (airport.iataCode != null)
                          InfoRow(
                            label: 'Código IATA',
                            value: airport.iataCode!,
                            icon: Icons.code,
                          ),
                        if (airport.oaciCode != null)
                          InfoRow(
                            label: 'Código OACI',
                            value: airport.oaciCode!,
                            icon: Icons.code,
                          ),
                        if (airport.type != null)
                          InfoRow(
                            label: 'Tipo',
                            value: airport.type!,
                            icon: Icons.category,
                          ),
                        if (airport.departmentId != null)
                          InfoRow(
                            label: 'ID Departamento',
                            value: airport.departmentId.toString(),
                            icon: Icons.map,
                          ),
                        if (airport.cityId != null)
                          InfoRow(
                            label: 'ID Ciudad',
                            value: airport.cityId.toString(),
                            icon: Icons.location_city,
                          ),
                      ],
                    ),
                  ),
                ),

                // Tarjeta de ubicación
                if (airport.hasCoordinates)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Ubicación',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const Divider(),
                          const SizedBox(height: 8),
                          InfoRow(
                            label: 'Latitud',
                            value: airport.latitude!,
                            icon: Icons.location_on,
                          ),
                          InfoRow(
                            label: 'Longitud',
                            value: airport.longitude!,
                            icon: Icons.location_on,
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

