import 'package:api_rest_boutique/mes_pages/composants/end_drawer.dart';
import 'package:flutter/material.dart';

class Compteur extends StatefulWidget {
  const Compteur({super.key});

  @override
  State<Compteur> createState() => _PageCompteurState();
}

class _PageCompteurState extends State<Compteur> {
    int _compteur = 0; //devient une variable d'état

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(

      drawer: EndDrawer(),

      appBar: AppBar(
        title: const Text('Page Compteur'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor, //va récupérer la couleur définie dans le thème
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor, //va récupérer la couleur définie dans le thème
      ),

      body: Center(
        child: SafeArea(
          top: true , //éviter le haut de l'ecran comme zone de scroll
          child: Container(
            margin: EdgeInsets.all( 10.0 ), //marges autour du conteneur
            padding: EdgeInsets.all( 10.0 ), //marges à l'interieur du conteneur
            width: MediaQuery.of(context).size.width, //largeur de l'ecran
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 3.0,
              ),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center, //alignement vertical centrée ; vertical car il s'agit ici d'une colonne
              mainAxisSize: MainAxisSize.max, //taille maximale possible ;si la colonne est scrollable on risque une taille infinie
              children: [
                Text(
                  'Valeur : ',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                Text(
                  '$_compteur',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  'Cliquez sur le bouton en bas pour incrémenter la valeur du compteur',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton( //bouton pour incrémenter le compteur
        onPressed: () {
          // Logique pour incrémenter le compteur
          //print("Vous avez cliquer sur le boutton");
          //_compteur++; //incrémentation du compteur mais l'affichage ne se met pas à jour car StatelessWidget
          setState((){
            _compteur++; //incrémente la valeur du compteur
          });
          print("Valeur du compteur : $_compteur"); //affiche à la console la valeur du compteur
        },
        child: Icon(Icons.add, color: Theme.of(context).colorScheme.tertiary,), //icone du bouton
        backgroundColor: Theme.of(context).colorScheme.secondary, //couleur du bouton
      ),

    );
  }
}