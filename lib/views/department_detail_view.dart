import 'package:flutter/material.dart';
import '../models/department.dart';
import '../services/department_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';
import '../themes/app_theme.dart';

/// Vista de detalle para un departamento específico
class DepartmentDetailView extends StatefulWidget {
  final String departmentId;

  const DepartmentDetailView({
    super.key,
    required this.departmentId,
  });

  @override
  State<DepartmentDetailView> createState() => _DepartmentDetailViewState();
}

class _DepartmentDetailViewState extends State<DepartmentDetailView> {
  late Future<Department> _departmentFuture;

  @override
  void initState() {
    super.initState();
    _loadDepartment();
  }

  void _loadDepartment() {
    _departmentFuture =
        DepartmentService.getDepartmentById(int.parse(widget.departmentId));
  }

  void _retry() {
    setState(() {
      _loadDepartment();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del Departamento'),
      ),
      body: FutureBuilder<Department>(
        future: _departmentFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Cargando departamento...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar el departamento';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final department = snapshot.data!;

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado con gradiente
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.primaryGradient,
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
                              Icons.map_outlined,
                              size: 64,
                              color: AppTheme.secondaryColor,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            department.name,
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
                      // Descripción si existe
                      if (department.description != null) ...[
                        Card(
                          elevation: 4,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              gradient: LinearGradient(
                                colors: [Colors.white, Colors.blue.shade50],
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
                                          color: AppTheme.secondaryColor.withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: const Icon(
                                          Icons.info_outline,
                                          color: AppTheme.secondaryColor,
                                          size: 24,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        'Descripción',
                                        style: Theme.of(context).textTheme.headlineMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    department.description!,
                                    style: Theme.of(context).textTheme.bodyLarge,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                      ],

                      // Tarjeta de información
                      _buildInfoCard(
                        context,
                        title: 'Información General',
                        icon: Icons.analytics_outlined,
                        iconColor: AppTheme.secondaryColor,
                        children: [
                          InfoRow(
                            label: 'ID',
                            value: department.id.toString(),
                            icon: Icons.fingerprint,
                          ),
                          if (department.municipalities != null)
                            InfoRow(
                              label: 'Municipios',
                              value: department.municipalities.toString(),
                              icon: Icons.location_city,
                            ),
                          if (department.surface != null)
                            InfoRow(
                              label: 'Superficie',
                              value: '${department.surface} km²',
                              icon: Icons.area_chart,
                            ),
                          if (department.population != null)
                            InfoRow(
                              label: 'Población',
                              value: department.population.toString(),
                              icon: Icons.people,
                            ),
                          if (department.phonePrefix != null)
                            InfoRow(
                              label: 'Prefijo telefónico',
                              value: department.phonePrefix!,
                              icon: Icons.phone,
                            ),
                          if (department.regionId != null)
                            InfoRow(
                              label: 'ID Región',
                              value: department.regionId.toString(),
                              icon: Icons.public,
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

