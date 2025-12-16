import 'package:api_rest_boutique/mes_pages/compteur.dart';
import 'package:api_rest_boutique/utils/constantes.dart';
import 'package:api_rest_boutique/utils/routeur.dart';
import 'package:api_rest_boutique/utils/theme.dart';
import 'package:flutter/material.dart';

/// Point d'entrée principal de l'application
void main() {
  runApp(const MonAppli());
}

/// Classe principale de l'application qui configure et initialise le widget racine
class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Désactive la bannière de débogage en mode développement
      debugShowCheckedModeBanner: false,
      
      // Configuration du thème et du routage
      title: Constantes.nomDeApplication,
      themeMode: ThemeMode.system,  // Utilise le thème du système par défaut
      theme: AppTheme.modeclair,       // Configuration du thème clair
      darkTheme: AppTheme.modesombre,  // Configuration du thème sombre
      
      // Configuration du routage
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      
      // Gestion des routes inconnues
      onUnknownRoute: (settings) => MaterialPageRoute(
        builder: (context) => const Compteur(),
      ),
    );
  }
}