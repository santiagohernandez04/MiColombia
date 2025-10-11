import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/airport.dart';
import '../services/airport_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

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
            return const Center(
              child: Text('No se encontraron aeropuertos'),
            );
          }

          return ListView.builder(
            itemCount: airports.length,
            itemBuilder: (context, index) {
              final airport = airports[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFFFCD116),
                    child: const Icon(Icons.flight, color: Colors.black87),
                  ),
                  title: Text(airport.name),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(airport.codes),
                      if (airport.type != null) Text(airport.type!),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => context.push('/airports/${airport.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

