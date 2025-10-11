import 'package:flutter/material.dart';
import '../models/airport.dart';
import '../services/airport_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';
import '../themes/app_theme.dart';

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.yellowGradient,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(32),
                      bottomRight: Radius.circular(32),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Ícono del aeropuerto con efecto de elevación
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.flight_takeoff,
                              size: 64,
                              color: Color(0xFF003893),
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Nombre del aeropuerto
                          Text(
                            airport.name,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: Colors.black87,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.1),
                                      offset: const Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 12),
                          // Códigos del aeropuerto en chips
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            children: [
                              if (airport.iataCode != null)
                                _buildCodeChip('IATA', airport.iataCode!),
                              if (airport.oaciCode != null)
                                _buildCodeChip('OACI', airport.oaciCode!),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // Tarjeta de información general
                      _buildInfoCard(
                        context,
                        title: 'Información General',
                        icon: Icons.info_outline,
                        iconColor: AppTheme.secondaryColor,
                        children: [
                          InfoRow(
                            label: 'ID',
                            value: airport.id.toString(),
                            icon: Icons.fingerprint,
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
                      const SizedBox(height: 12),

                      // Tarjeta de ubicación
                      if (airport.hasCoordinates)
                        _buildInfoCard(
                          context,
                          title: 'Ubicación',
                          icon: Icons.place,
                          iconColor: AppTheme.accentColor,
                          children: [
                            InfoRow(
                              label: 'Latitud',
                              value: airport.latitude!,
                              icon: Icons.my_location,
                            ),
                            InfoRow(
                              label: 'Longitud',
                              value: airport.longitude!,
                              icon: Icons.explore,
                            ),
                          ],
                        ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // Widget helper para chips de código
  Widget _buildCodeChip(String label, String code) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: AppTheme.secondaryColor,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: AppTheme.secondaryColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              code,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget helper para tarjetas de información con diseño mejorado
  Widget _buildInfoCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color iconColor,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [Colors.white, Colors.grey.shade50],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      icon,
                      color: iconColor,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    title,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

