import 'package:flutter/material.dart';
import 'package:resistencia_colores/core/theme/button_styles.dart';
import 'package:resistencia_colores/core/theme/text_styles.dart';

/// Clase para configurar el tema global de la aplicación.
///
/// Define el esquema de colores, tipografías y estilos de widgets
/// basados en Material 3.
class AppTheme {
  // Constructor privado para evitar que la clase sea instanciada.
  AppTheme._();

  /// Devuelve el [ThemeData] completo para la aplicación.
  static ThemeData get theme {
    // 1. Se define un esquema de color base a partir de un color semilla.
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF1A1A1A),
      brightness: Brightness.light, // Puedes cambiar a Brightness.dark para un tema oscuro
    );

    // 2. Se retorna el ThemeData con la configuración completa.
    return ThemeData(
      // Habilita el uso de Material 3.
      useMaterial3: true,
      // Asigna el esquema de colores generado.
      colorScheme: colorScheme,
      // Asigna el tema de texto predefinido.
      textTheme: textTheme,
      // Configura el tema para los botones principales.
      elevatedButtonTheme: elevatedButtonTheme,
      outlinedButtonTheme: outlinedButtonTheme,
      textButtonTheme: textButtonTheme,

      // TODO: Personaliza otros componentes de la UI aquí.
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2.0,
        titleTextStyle: textTheme.titleLarge?.copyWith(color: colorScheme.onPrimary),
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        filled: true,
        fillColor: colorScheme.surfaceVariant.withOpacity(0.5),
      ),
    );
  }
}
