import 'package:flutter/material.dart';
import '../models/touristic_attraction.dart';
import '../services/touristic_attraction_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';

/// Vista de detalle para un atractivo turístico específico
class TouristicAttractionDetailView extends StatefulWidget {
  final String attractionId;

  const TouristicAttractionDetailView({
    super.key,
    required this.attractionId,
  });

  @override
  State<TouristicAttractionDetailView> createState() =>
      _TouristicAttractionDetailViewState();
}

class _TouristicAttractionDetailViewState
    extends State<TouristicAttractionDetailView> {
  late Future<TouristicAttraction> _attractionFuture;

  @override
  void initState() {
    super.initState();
    _loadAttraction();
  }

  void _loadAttraction() {
    _attractionFuture = TouristicAttractionService.getTouristicAttractionById(
        int.parse(widget.attractionId));
  }

  void _retry() {
    setState(() {
      _loadAttraction();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Atractivo'),
      ),
      body: FutureBuilder<TouristicAttraction>(
        future: _attractionFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(
                message: 'Cargando atractivo turístico...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar el atractivo turístico';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final attraction = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Carrusel de imágenes o marcador de posición
                if (attraction.images != null && attraction.images!.isNotEmpty)
                  SizedBox(
                    height: 250,
                    child: PageView.builder(
                      itemCount: attraction.images!.length,
                      itemBuilder: (context, index) {
                        return Image.network(
                          attraction.images![index],
                          height: 250,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 250,
                              color: Colors.grey[300],
                              child: const Icon(Icons.landscape, size: 80),
                            );
                          },
                        );
                      },
                    ),
                  )
                else
                  Container(
                    height: 250,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: const Icon(Icons.landscape, size: 80),
                  ),

                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Título
                      Text(
                        attraction.name,
                        style: Theme.of(context).textTheme.displaySmall,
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
                                style:
                                    Theme.of(context).textTheme.headlineMedium,
                              ),
                              const Divider(),
                              const SizedBox(height: 8),
                              InfoRow(
                                label: 'ID',
                                value: attraction.id.toString(),
                                icon: Icons.fingerprint,
                              ),
                              if (attraction.cityId != null)
                                InfoRow(
                                  label: 'ID Ciudad',
                                  value: attraction.cityId.toString(),
                                  icon: Icons.location_city,
                                ),
                              if (attraction.hasCoordinates) ...[
                                InfoRow(
                                  label: 'Latitud',
                                  value: attraction.latitude!,
                                  icon: Icons.location_on,
                                ),
                                InfoRow(
                                  label: 'Longitud',
                                  value: attraction.longitude!,
                                  icon: Icons.location_on,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),

                      // Tarjeta de descripción
                      if (attraction.description != null)
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Descripción',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineMedium,
                                ),
                                const Divider(),
                                const SizedBox(height: 8),
                                Text(
                                  attraction.description!,
                                  style: Theme.of(context).textTheme.bodyLarge,
                                ),
                              ],
                            ),
                          ),
                        ),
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
}

