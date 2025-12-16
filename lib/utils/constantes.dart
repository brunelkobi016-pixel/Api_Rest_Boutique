/// Classe contenant toutes les constantes globales de l'application
///
/// Cette classe est abstraite et ne peut pas être instanciée.
/// Elle regroupe toutes les constantes utilisées dans l'application
/// pour une meilleure maintenabilité et cohérence.
abstract class Constantes {
  // Empêche l'instanciation de la classe
  Constantes._();

/// Nom de l'application affiché dans l'UI
  static const String nomDeApplication = 'INGC ESMT';
  
  /// Numéro de version actuelle de l'application
  /// Suit le format : MAJEUR.MINEUR.CORRECTION (SemVer)
  static const String versionDeApplication = '1.0.0';
  
  // Ajoutez ici d'autres constantes globales au besoin
  // Exemple :
  // static const int timeoutApi = 30; // en secondes
  // static const String defaultLocale = 'fr_FR';
}