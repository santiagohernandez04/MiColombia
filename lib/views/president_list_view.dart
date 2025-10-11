import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../models/president.dart';
import '../services/president_service.dart';
import '../services/api_exception.dart';
import '../widgets/loading_widget.dart';
import '../widgets/error_widget.dart';

/// Vista que muestra una lista de presidentes
class PresidentListView extends StatefulWidget {
  const PresidentListView({super.key});

  @override
  State<PresidentListView> createState() => _PresidentListViewState();
}

class _PresidentListViewState extends State<PresidentListView> {
  late Future<List<President>> _presidentsFuture;

  @override
  void initState() {
    super.initState();
    _presidentsFuture = PresidentService.getPresidents();
  }

  void _retry() {
    setState(() {
      _presidentsFuture = PresidentService.getPresidents();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presidentes'),
      ),
      body: FutureBuilder<List<President>>(
        future: _presidentsFuture,
        builder: (context, snapshot) {
          // Estado de carga
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget(message: 'Cargando presidentes...');
          }

          // Estado de error
          if (snapshot.hasError) {
            final error = snapshot.error;
            final message = error is ApiException
                ? error.message
                : 'Error al cargar los presidentes';
            return ErrorDisplayWidget(
              message: message,
              onRetry: _retry,
            );
          }

          // Estado de éxito
          final presidents = snapshot.data ?? [];

          if (presidents.isEmpty) {
            return const Center(
              child: Text('No se encontraron presidentes'),
            );
          }

          return ListView.builder(
            itemCount: presidents.length,
            itemBuilder: (context, index) {
              final president = presidents[index];
              return Card(
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    child: const Icon(Icons.person, color: Colors.white),
                  ),
                  title: Text(president.fullName),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (president.politicalParty != null)
                        Text(president.politicalParty!),
                      Text(president.period),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () => context.push('/presidents/${president.id}'),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

