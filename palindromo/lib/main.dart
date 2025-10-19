
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:palindromo/core/di/injector.dart';
import 'package:palindromo/core/theme/app_theme.dart';
import 'package:palindromo/features/palindrome/presentation/cubit/palindrome_cubit.dart';
import 'package:palindromo/features/palindrome/presentation/pages/palindrome_page.dart';

void main() async {
  // 1. Asegura que los bindings de Flutter estén inicializados.
  // Es necesario para llamar a código nativo antes de runApp.
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializa el inyector de dependencias.
  // Esto configura get_it y registra todos los casos de uso y cubits.
  await setupDependencies();

  // 3. Corre la aplicación.
  runApp(const MyApp());
}

/// El widget raíz de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Título de la aplicación para el selector de apps del S.O.
      title: 'Palindrome Checker',

      // 5. Oculta la cinta de "Debug" en la esquina superior derecha.
      debugShowCheckedModeBanner: false,

      // 6. Aplica el tema global de la aplicación.
      // Proviene de /core/theme/app_theme.dart y usa Material 3.
      theme: AppTheme.theme,

      // 7. Establece la página de inicio.
      home: BlocProvider(
        // 8. Provee PalindromeCubit al árbol de widgets.
        //    - Usa getIt para obtener una instancia (Factory) del Cubit.
        //    - Cualquier widget hijo, como PalindromePage, puede acceder a él.
        create: (context) => getIt<PalindromeCubit>(),
        child: const PalindromePage(),
      ),
    );
  }
}
