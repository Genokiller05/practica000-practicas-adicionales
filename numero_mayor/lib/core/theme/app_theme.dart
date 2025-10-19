import 'package:flutter/material.dart';
import 'package:numero_mayor/core/theme/button_styles.dart';
import 'package:numero_mayor/core/theme/text_styles.dart';

class AppTheme {
  static ThemeData get theme {
    // 1. Esquema de color basado en la semilla
    final colorScheme = ColorScheme.fromSeed(seedColor: const Color(0xFF340A6B));

    return ThemeData(
      // 2. Habilitar Material 3
      useMaterial3: true,
      colorScheme: colorScheme,

      // 3. Integrar TextTheme personalizado
      textTheme: AppTextStyles.textTheme.apply(
        bodyColor: colorScheme.onSurface,
        displayColor: colorScheme.onSurface,
      ),

      // 4. Integrar temas de botones
      elevatedButtonTheme: AppButtonStyles.elevatedButtonTheme(colorScheme),
      textButtonTheme: AppButtonStyles.textButtonTheme(colorScheme),
      outlinedButtonTheme: AppButtonStyles.outlinedButtonTheme(colorScheme),
      filledButtonTheme: AppButtonStyles.filledButtonTheme(colorScheme),
      
      // 5. Estilos adicionales (ej. AppBar)
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        centerTitle: true,
      ),
    );
  }
}
