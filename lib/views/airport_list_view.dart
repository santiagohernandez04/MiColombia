import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/airport.dart';
import '../services/airport_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../themes/app_theme.dart';

/// Vista que muestra una lista de aeropuertos
class AirportListView extends StatefulWidget {
  const AirportListView({super.key});

  @override
  State<AirportListView> createState() => _AirportListViewState();
}

class _AirportListViewState extends State<AirportListView> {
  late Future<List<Airport>> _airportsFuture;

  @override
  void initState() {
    super.initState();
    _airportsFuture = AirportService.getAirports();
  }

  void _retry() {
    setState(() {
      _airportsFuture = AirportService.getAirports();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aeropuertos'),
      ),
      body: FutureBuilder<List<Airport>>(
        future: _airportsFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Cargando aeropuertos...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar los aeropuertos';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final airports = snapshot.data ?? [];

          if (airports.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.flight_outlined,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No se encontraron aeropuertos',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: airports.length,
            itemBuilder: (context, index) {
              final airport = airports[index];
              return Hero(
                tag: 'airport_${airport.id}',
                child: Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  elevation: 4,
                  child: InkWell(
                    onTap: () => context.push('/airports/${airport.id}'),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        gradient: LinearGradient(
                          colors: [Colors.white, Colors.yellow.shade50],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          children: [
                            // Ícono del aeropuerto
                            Container(
                              padding: const EdgeInsets.all(14),
                              decoration: BoxDecoration(
                                gradient: AppTheme.yellowGradient,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.primaryColor.withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: const Icon(
                                Icons.flight_takeoff,
                                color: Colors.black87,
                                size: 32,
                              ),
                            ),
                            const SizedBox(width: 16),
                            // Información del aeropuerto
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    airport.name,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleLarge
                                        ?.copyWith(
                                          fontWeight: FontWeight.bold,
                                        ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Icon(
                                        Icons.code,
                                        size: 16,
                                        color: AppTheme.secondaryColor,
                                      ),
                                      const SizedBox(width: 6),
                                      Text(
                                        airport.codes,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                              color: AppTheme.secondaryColor,
                                            ),
                                      ),
                                    ],
                                  ),
                                  if (airport.type != null) ...[
                                    const SizedBox(height: 4),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.secondaryColor.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Text(
                                        airport.type!,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AppTheme.secondaryColor,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            // Flecha indicadora
                            Icon(
                              Icons.arrow_forward_ios,
                              size: 20,
                              color: AppTheme.secondaryColor,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

