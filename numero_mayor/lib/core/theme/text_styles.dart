import 'package:flutter/material.dart';

/// Material 3 Text Theme
class AppTextStyles {
  static TextTheme get textTheme {
    return const TextTheme(
      displayLarge: TextStyle(fontSize: 57.0, fontWeight: FontWeight.bold),
      displayMedium: TextStyle(fontSize: 45.0, fontWeight: FontWeight.bold),
      displaySmall: TextStyle(fontSize: 36.0, fontWeight: FontWeight.bold),
      headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold),
      titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(fontSize: 16.0, fontWeight: FontWeight.w500),
      titleSmall: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
      bodyLarge: TextStyle(fontSize: 16.0),
      bodyMedium: TextStyle(fontSize: 14.0),
      bodySmall: TextStyle(fontSize: 12.0),
      labelLarge: TextStyle(fontSize: 14.0, fontWeight: FontWeight.w500),
      labelMedium: TextStyle(fontSize: 12.0, fontWeight: FontWeight.w500),
      labelSmall: TextStyle(fontSize: 11.0, fontWeight: FontWeight.w500),
    );
  }
}
