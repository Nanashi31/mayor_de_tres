
import 'package:flutter/material.dart';
import 'package:mayor_de_tres/core/theme/interactive_elements_theme.dart';
import 'package:mayor_de_tres/core/theme/text_styles.dart';

/// Clase que define el tema principal de la aplicación.
class AppTheme {
  /// Color primario de la aplicación.
  static const Color _primaryColor = Color(0xFF340A6B);

  /// Tema claro de la aplicación.
  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primaryColor,
      primary: _primaryColor,
    ),
    scaffoldBackgroundColor: Colors.grey[100],
    appBarTheme: const AppBarTheme(
      backgroundColor: _primaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(
          color: _primaryColor,
          width: 2.0,
        ),
      ),
      labelStyle: const TextStyle(
        color: _primaryColor,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: AppTextStyles.numberInputStyle,
      headlineMedium: AppTextStyles.resultLabelStyle,
    ),
    elevatedButtonTheme: AppInteractiveElementsTheme.elevatedButtonTheme,
    floatingActionButtonTheme: AppInteractiveElementsTheme.floatingActionButtonTheme,
  );
}
