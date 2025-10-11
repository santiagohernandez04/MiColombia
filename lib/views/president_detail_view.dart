import 'package:flutter/material.dart';
import '../models/president.dart';
import '../services/president_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';
import '../themes/app_theme.dart';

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado con gradiente
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.secondaryGradient,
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
                          // Imagen o avatar del presidente
                          Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: president.image != null
                                  ? Image.network(
                                      president.image!,
                                      width: 140,
                                      height: 140,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return Container(
                                          width: 140,
                                          height: 140,
                                          color: Colors.white,
                                          child: const Icon(
                                            Icons.person,
                                            size: 80,
                                            color: AppTheme.accentColor,
                                          ),
                                        );
                                      },
                                    )
                                  : Container(
                                      width: 140,
                                      height: 140,
                                      color: Colors.white,
                                      child: const Icon(
                                        Icons.person,
                                        size: 80,
                                        color: AppTheme.accentColor,
                                      ),
                                    ),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            president.fullName,
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withOpacity(0.3),
                                      offset: const Offset(0, 2),
                                      blurRadius: 4,
                                    ),
                                  ],
                                ),
                            textAlign: TextAlign.center,
                          ),
                          if (president.politicalParty != null) ...[
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 20,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.5),
                                  width: 2,
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.flag,
                                    color: Colors.white,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    president.politicalParty!,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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

                      // Tarjeta de información del mandato
                      _buildInfoCard(
                        context,
                        title: 'Información del Mandato',
                        icon: Icons.account_balance,
                        iconColor: AppTheme.accentColor,
                        children: [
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
                      const SizedBox(height: 12),

                      // Tarjeta de descripción
                      if (president.description != null)
                        Card(
                          elevation: 4,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [Colors.white, Colors.red.shade50],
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
                                          color: AppTheme.accentColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          Icons.description_outlined,
                                          color: AppTheme.accentColor,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        'Biografía',
                                        style: Theme.of(context).textTheme.headlineMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    president.description!,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                          ),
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

