import 'package:flutter/material.dart';
import '../models/president.dart';
import '../services/president_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';

/// Vista de detalle para un presidente específico
class PresidentDetailView extends StatefulWidget {
  final String presidentId;

  const PresidentDetailView({
    super.key,
    required this.presidentId,
  });

  @override
  State<PresidentDetailView> createState() => _PresidentDetailViewState();
}

class _PresidentDetailViewState extends State<PresidentDetailView> {
  late Future<President> _presidentFuture;

  @override
  void initState() {
    super.initState();
    _loadPresident();
  }

  void _loadPresident() {
    _presidentFuture =
        PresidentService.getPresidentById(int.parse(widget.presidentId));
  }

  void _retry() {
    setState(() {
      _loadPresident();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Presidente'),
      ),
      body: FutureBuilder<President>(
        future: _presidentFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Cargando presidente...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar el presidente';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final president = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tarjeta de encabezado
                Card(
                  color: Theme.of(context).colorScheme.secondary,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        if (president.image != null)
                          ClipRRect(
                            borderRadius: BorderRadius.circular(60),
                            child: Image.network(
                              president.image!,
                              width: 120,
                              height: 120,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return const CircleAvatar(
                                  radius: 60,
                                  child: Icon(Icons.person, size: 60),
                                );
                              },
                            ),
                          )
                        else
                          const CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person, size: 60),
                          ),
                        const SizedBox(height: 16),
                        Text(
                          president.fullName,
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                color: Colors.white,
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
                          'Información del Mandato',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Divider(),
                        const SizedBox(height: 8),
                        InfoRow(
                          label: 'ID',
                          value: president.id.toString(),
                          icon: Icons.fingerprint,
                        ),
                        InfoRow(
                          label: 'Nombre',
                          value: president.name,
                          icon: Icons.person,
                        ),
                        if (president.lastName != null)
                          InfoRow(
                            label: 'Apellido',
                            value: president.lastName!,
                            icon: Icons.person_outline,
                          ),
                        if (president.politicalParty != null)
                          InfoRow(
                            label: 'Partido Político',
                            value: president.politicalParty!,
                            icon: Icons.flag,
                          ),
                        if (president.startPeriodDate != null)
                          InfoRow(
                            label: 'Inicio del Periodo',
                            value: president.startPeriodDate!,
                            icon: Icons.calendar_today,
                          ),
                        if (president.endPeriodDate != null)
                          InfoRow(
                            label: 'Fin del Periodo',
                            value: president.endPeriodDate!,
                            icon: Icons.event,
                          ),
                        if (president.cityId != null)
                          InfoRow(
                            label: 'ID Ciudad',
                            value: president.cityId.toString(),
                            icon: Icons.location_city,
                          ),
                      ],
                    ),
                  ),
                ),

                // Tarjeta de descripción
                if (president.description != null)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Descripción',
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const Divider(),
                          const SizedBox(height: 8),
                          Text(
                            president.description!,
                            style: Theme.of(context).textTheme.bodyLarge,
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

