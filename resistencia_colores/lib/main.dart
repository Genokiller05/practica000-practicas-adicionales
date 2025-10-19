import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:resistencia_colores/core/di/injector.dart';
import 'package:resistencia_colores/core/theme/theme.dart';
import 'package:resistencia_colores/features/resistor/presentation/bloc/resistor_cubit.dart';
import 'package:resistencia_colores/features/resistor/presentation/pages/resistor_page.dart';

void main() {
  // Inicializa el inyector de dependencias antes de correr la app.
  init();

  // Corre la aplicación Flutter.
  runApp(const MyApp());
}

// La aplicación principal, un widget sin estado.
class MyApp extends StatelessWidget {
  // Constructor constante.
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Oculta el banner de modo debug.
      debugShowCheckedModeBanner: false,

      // Aplica el tema personalizado de la aplicación.
      // Se usa Material Design 3 (useMaterial3: true).
      // Se establece un color semilla para generar la paleta de colores.
      theme: AppTheme.theme,

      // La página de inicio de la aplicación.
      // Se envuelve con un BlocProvider para que ResistorCubit esté
      // disponible en el árbol de widgets descendiente.
      home: BlocProvider(
        // Crea una instancia de ResistorCubit obteniéndola desde el inyector.
        create: (_) => sl<ResistorCubit>(),
        // El widget hijo que tendrá acceso al Cubit.
        child: const ResistorPage(),
      ),
    );
  }
}