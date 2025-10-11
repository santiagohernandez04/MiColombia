import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'routes/app_router.dart';
import 'themes/app_theme.dart';

/// Punto de entrada principal de la aplicación
void main() async {
  // Asegurar que los bindings de Flutter estén inicializados
  WidgetsFlutterBinding.ensureInitialized();

  // Cargar variables de entorno
  await dotenv.load(fileName: '.env');

  // Ejecutar la aplicación
  runApp(const MiColombiaApp());
}

/// Widget raíz de la aplicación
class MiColombiaApp extends StatelessWidget {
  const MiColombiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      // Título de la aplicación
      title: 'Mi Colombia',

      // Tema de la aplicación
      theme: AppTheme.lightTheme,

      // Deshabilitar banner de depuración
      debugShowCheckedModeBanner: false,

      // Configuración del router
      routerConfig: AppRouter.router,
    );
  }
}
