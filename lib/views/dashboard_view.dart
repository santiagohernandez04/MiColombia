import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/dashboard_card.dart';

/// Vista del dashboard que muestra tarjetas para cada endpoint
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Colombia'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
          children: [
            DashboardCard(
              title: 'Departamentos',
              description: 'Explora los departamentos de Colombia',
              icon: Icons.map,
              color: const Color(0xFF003893),
              onTap: () => context.push('/departments'),
            ),
            DashboardCard(
              title: 'Presidentes',
              description: 'Conoce los presidentes de Colombia',
              icon: Icons.account_balance,
              color: const Color(0xFFCE1126),
              onTap: () => context.push('/presidents'),
            ),
            DashboardCard(
              title: 'Turismo',
              description: 'Descubre atractivos turísticos',
              icon: Icons.landscape,
              color: const Color(0xFF009B3A),
              onTap: () => context.push('/touristic-attractions'),
            ),
            DashboardCard(
              title: 'Aeropuertos',
              description: 'Consulta aeropuertos del país',
              icon: Icons.flight,
              color: const Color(0xFFFCD116),
              onTap: () => context.push('/airports'),
            ),
          ],
        ),
      ),
    );
  }
}

