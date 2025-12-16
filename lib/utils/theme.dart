import 'package:flutter/material.dart';

/// Gestionnaire des thèmes de l'application
/// 
/// Cette classe abstraite contient les définitions des thèmes clair et sombre
/// utilisés dans toute l'application.
abstract class AppTheme {
  // Empêche l'instanciation de la classe
  AppTheme._();

  // Couleurs personnalisées réutilisables
  static const Color _primaryColor = Colors.pink;
  static const Color _secondaryColor = Color(0xFFE795B1); // Rose clair
  static const Color _tertiaryColor = Color(0xFFB007FF); // Violet
  static const Color _errorColor = Colors.red;
  static const Color _appBarColor = Color(0xFFA73259); // Rouge foncé

  /// Thème clair de l'application
  static final ThemeData modeclair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.white,
      brightness: Brightness.light,
      primary: _primaryColor,
      secondary: _secondaryColor,
      tertiary: _tertiaryColor,
      error: _errorColor,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: _appBarColor,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: _buildLightTextTheme(),
    // Ajoutez d'autres personnalisations de thème ici
  );

  /// Thème sombre de l'application
  static final ThemeData modesombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E1E1E),
      brightness: Brightness.dark,
      primary: _primaryColor,
      secondary: _secondaryColor,
      tertiary: _tertiaryColor,
      error: _errorColor,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: _appBarColor,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: _buildDarkTextTheme(),
    // Ajoutez d'autres personnalisations de thème ici
  );

  /// Construit le TextTheme pour le thème clair
  static TextTheme _buildLightTextTheme() {
    return TextTheme(
      // Styles pour les titres
      titleLarge: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      titleMedium: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      titleSmall: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      // Styles pour les en-têtes
      headlineLarge: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      headlineMedium: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: Colors.black87,
      ),
      headlineSmall: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      // Styles pour le corps du texte
      bodyLarge: const TextStyle(
        fontSize: 18,
        color: Colors.black87,
        height: 1.5,
      ),
      bodyMedium: const TextStyle(
        fontSize: 16,
        color: Colors.black87,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        color: Colors.grey[800],
        height: 1.5,
      ),
    );
  }

  /// Construit le TextTheme pour le thème sombre
  static TextTheme _buildDarkTextTheme() {
    return TextTheme(
      // Styles pour les titres
      titleLarge: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      titleMedium: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      titleSmall: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      // Styles pour les en-têtes
      headlineLarge: const TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      headlineMedium: const TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      headlineSmall: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
      // Styles pour le corps du texte
      bodyLarge: const TextStyle(
        fontSize: 18,
        color: Colors.white,
        height: 1.5,
      ),
      bodyMedium: const TextStyle(
        fontSize: 16,
        color: Colors.white,
        height: 1.5,
      ),
      bodySmall: TextStyle(
        fontSize: 14,
        color: Colors.grey[400],
        height: 1.5,
      ),
    );
  }
}
