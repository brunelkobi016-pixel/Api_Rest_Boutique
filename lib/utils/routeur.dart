import 'package:api_rest_boutique/mes_pages/acceuil.dart';
import 'package:api_rest_boutique/mes_pages/compteur.dart';
import 'package:flutter/material.dart';

/// Gestionnaire de routes de l'application
///
/// Cette classe abstraite contient toutes les routes de l'application
/// ainsi que la configuration du routeur.
abstract class Routeur {
  // Empêche l'instanciation de la classe
  Routeur._();
  
  /// Route initiale de l'application
  static const String routeInitiale = '/Compteur';
  
  /// Définition des routes de l'application
  ///
  /// Chaque entrée associe un chemin à un constructeur de widget.
  /// Les noms de routes commencent par '/' et utilisent la casse CamelCase.
  static final Map<String, WidgetBuilder> routes = {
    '/Accueil': (context) => const Accueil(),
    '/Compteur': (context) => const Compteur(),
  };
}
  
  // Ajoutez ici des méthodes utilitaires de navigation si nécessaire
  // Exemple :
  // static void navigateTo(BuildContext context, String routeName) {
  //   Navigator.pushNamed(context, routeName);
  // }