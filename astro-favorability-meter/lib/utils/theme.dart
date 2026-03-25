/// App theme configuration - dark mode by default

import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: Colors.grey[900],
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.grey[900],
        elevation: 0,
      ),
      textTheme: TextTheme(
        headlineSmall: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        bodyMedium: TextStyle(color: Colors.grey[300]),
        bodySmall: TextStyle(color: Colors.grey[500]),
      ),
      colorScheme: ColorScheme.dark(
        primary: Colors.purple[400]!,
        secondary: Colors.blue[400]!,
        surface: Colors.grey[800]!,
      ),
    );
  }
}
