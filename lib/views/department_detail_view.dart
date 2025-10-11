import 'package:flutter/material.dart';
import '../models/department.dart';
import '../services/department_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';
import '../widgets/info_row.dart';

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
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Tarjeta de encabezado
                Card(
                  color: Theme.of(context).colorScheme.primary,
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Icon(
                          Icons.map,
                          size: 64,
                          color: Colors.white,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          department.name,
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
                          'Información General',
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        const Divider(),
                        const SizedBox(height: 8),
                        if (department.description != null)
                          InfoRow(
                            label: 'Descripción',
                            value: department.description!,
                            icon: Icons.info_outline,
                          ),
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

