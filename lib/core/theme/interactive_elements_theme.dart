
import 'package:flutter/material.dart';

/// Clase que define el tema para los elementos interactivos de la aplicación.
class AppInteractiveElementsTheme {
  /// Tema para [ElevatedButton].
  static final ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF340A6B),
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
    ),
  );

  /// Tema para [FloatingActionButton].
  static final FloatingActionButtonThemeData floatingActionButtonTheme = FloatingActionButtonThemeData(
    backgroundColor: const Color(0xFF340A6B),
    foregroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(16.0),
    ),
  );
}
