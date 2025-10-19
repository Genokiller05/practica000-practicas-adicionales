
import 'package:flutter/material.dart';
import 'package:palindromo/core/theme/button_styles.dart';
import 'package:palindromo/core/theme/text_styles.dart';

/// Define el tema global de la aplicación, asegurando una apariencia consistente.
class AppTheme {
  // Constructor privado para evitar instanciación.
  AppTheme._();

  // Color semilla para generar el esquema de colores de Material 3.
  static final Color _seedColor = const Color(0xFFEEB011);

  /// Getter para obtener el tema de la aplicación.
  static ThemeData get theme {
    // Genera un esquema de colores completo a partir del color semilla.
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
    );

    return ThemeData(
      // Habilita Material 3.
      useMaterial3: true,
      // Aplica el esquema de colores generado.
      colorScheme: colorScheme,
      // Aplica el tema de texto definido en text_styles.dart.
      textTheme: textTheme,
      // Aplica los temas de botones definidos en button_styles.dart.
      elevatedButtonTheme: getElevatedButtonTheme(colorScheme),
      outlinedButtonTheme: getOutlinedButtonTheme(colorScheme),
      // Configuración para la AppBar.
      appBarTheme: AppBarTheme(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 2,
        centerTitle: true,
        titleTextStyle: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      // Configuración para campos de texto.
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        labelStyle: TextStyle(color: colorScheme.onSurface.withOpacity(0.7)),
      ),
    );
  }
}
