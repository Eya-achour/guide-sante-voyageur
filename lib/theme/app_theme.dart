import 'package:flutter/material.dart';

/// Thèmes de l'application TravelHealth.
/// `AppTheme.light` est le thème utilisé par défaut.
class AppTheme {
  /// Vert-bleu associé à la santé, base de toutes les couleurs.
  static const Color couleurPrincipale = Color(0xFF00897B);

  static final ThemeData light = _construire(Brightness.light);
  static final ThemeData dark = _construire(Brightness.dark);

  static ThemeData _construire(Brightness luminosite) {
    final schema = ColorScheme.fromSeed(
      seedColor: couleurPrincipale,
      brightness: luminosite,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: schema,
      appBarTheme: const AppBarTheme(centerTitle: true),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}