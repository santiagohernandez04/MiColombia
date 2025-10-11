import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../widgets/dashboard_card.dart';
import '../themes/app_theme.dart';

/// Vista del dashboard que muestra tarjetas para cada endpoint
class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: const BoxDecoration(
                color: AppTheme.primaryColor,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.stars,
                color: AppTheme.secondaryColor,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            const Text('Mi Colombia'),
          ],
        ),
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: AppTheme.primaryGradient,
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppTheme.backgroundColor,
              Colors.grey.shade50,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Encabezado de bienvenida
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '¡Bienvenido!',
                        style: Theme.of(context).textTheme.displayMedium?.copyWith(
                              color: AppTheme.secondaryColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Explora la información de Colombia',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppTheme.textSecondaryColor,
                            ),
                      ),
                    ],
                  ),
                ),
                // Grid de tarjetas
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.85,
                    children: [
                      DashboardCard(
                        title: 'Departamentos',
                        description: 'Explora los departamentos de Colombia',
                        icon: Icons.map,
                        color: AppTheme.secondaryColor,
                        onTap: () => context.push('/departments'),
                      ),
                      DashboardCard(
                        title: 'Presidentes',
                        description: 'Conoce los presidentes de Colombia',
                        icon: Icons.account_balance,
                        color: AppTheme.accentColor,
                        onTap: () => context.push('/presidents'),
                      ),
                      DashboardCard(
                        title: 'Turismo',
                        description: 'Descubre atractivos turísticos',
                        icon: Icons.landscape,
                        color: AppTheme.greenColor,
                        onTap: () => context.push('/touristic-attractions'),
                      ),
                      DashboardCard(
                        title: 'Aeropuertos',
                        description: 'Consulta aeropuertos del país',
                        icon: Icons.flight,
                        color: AppTheme.primaryColor.withBlue(0).withGreen(150),
                        onTap: () => context.push('/airports'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

