import 'package:go_router/go_router.dart';
import '../views/dashboard_view.dart';
import '../views/department_list_view.dart';
import '../views/department_detail_view.dart';
import '../views/president_list_view.dart';
import '../views/president_detail_view.dart';
import '../views/touristic_attraction_list_view.dart';
import '../views/touristic_attraction_detail_view.dart';
import '../views/airport_list_view.dart';
import '../views/airport_detail_view.dart';

/// Configuración del enrutador de la aplicación usando go_router
class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      // Ruta del Dashboard
      GoRoute(
        path: '/',
        name: 'dashboard',
        builder: (context, state) => const DashboardView(),
      ),

      // Rutas de Departamentos
      GoRoute(
        path: '/departments',
        name: 'departments',
        builder: (context, state) => const DepartmentListView(),
      ),
      GoRoute(
        path: '/departments/:id',
        name: 'department-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return DepartmentDetailView(departmentId: id);
        },
      ),

      // Rutas de Presidentes
      GoRoute(
        path: '/presidents',
        name: 'presidents',
        builder: (context, state) => const PresidentListView(),
      ),
      GoRoute(
        path: '/presidents/:id',
        name: 'president-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PresidentDetailView(presidentId: id);
        },
      ),

      // Rutas de Atractivos Turísticos
      GoRoute(
        path: '/touristic-attractions',
        name: 'touristic-attractions',
        builder: (context, state) => const TouristicAttractionListView(),
      ),
      GoRoute(
        path: '/touristic-attractions/:id',
        name: 'touristic-attraction-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return TouristicAttractionDetailView(attractionId: id);
        },
      ),

      // Rutas de Aeropuertos
      GoRoute(
        path: '/airports',
        name: 'airports',
        builder: (context, state) => const AirportListView(),
      ),
      GoRoute(
        path: '/airports/:id',
        name: 'airport-detail',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return AirportDetailView(airportId: id);
        },
      ),
    ],

    // Página de error
    errorBuilder: (context, state) => const DashboardView(),
  );
}

