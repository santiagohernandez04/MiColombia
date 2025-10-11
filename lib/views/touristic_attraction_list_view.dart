import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/touristic_attraction.dart';
import '../services/touristic_attraction_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

/// Vista que muestra una lista de atractivos turísticos
class TouristicAttractionListView extends StatefulWidget {
  const TouristicAttractionListView({super.key});

  @override
  State<TouristicAttractionListView> createState() =>
      _TouristicAttractionListViewState();
}

class _TouristicAttractionListViewState
    extends State<TouristicAttractionListView> {
  late Future<List<TouristicAttraction>> _attractionsFuture;

  @override
  void initState() {
    super.initState();
    _attractionsFuture = TouristicAttractionService.getTouristicAttractions();
  }

  void _retry() {
    setState(() {
      _attractionsFuture = TouristicAttractionService.getTouristicAttractions();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Atractivos Turísticos'),
      ),
      body: FutureBuilder<List<TouristicAttraction>>(
        future: _attractionsFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(
                message: 'Cargando atractivos turísticos...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar los atractivos turísticos';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final attractions = snapshot.data ?? [];

          if (attractions.isEmpty) {
            return const Center(
              child: Text('No se encontraron atractivos turísticos'),
            );
          }

          return ListView.builder(
            itemCount: attractions.length,
            itemBuilder: (context, index) {
              final attraction = attractions[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF009B3A),
                    child: const Icon(Icons.landscape, color: Colors.white),
                  ),
                  title: Text(attraction.name),
                  subtitle: attraction.description != null
                      ? Text(
                          attraction.description!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                      : null,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () =>
                      context.push('/touristic-attractions/${attraction.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

