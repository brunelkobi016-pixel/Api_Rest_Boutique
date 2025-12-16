import 'dart:convert';

import 'package:api_rest_boutique/mes_pages/composants/end_drawer.dart';
import 'package:api_rest_boutique/mes_services/api_services.dart';
import 'package:flutter/material.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  List <Map<String, dynamic>> data = []; //création de la liste pour recupérer les données
  bool _isLoading = false; //indicateur de chargement

  @override
  void initState() { //se lance une et une seule fois lorsque la page se charge
    super.initState();
    ApiServices apiServices = ApiServices();
    
    //final result = await ApiServices().getData("https://jsonplaceholder.typicode.com/users");
    
    apiServices.getData("https://jsonplaceholder.typicode.com/users").then((result){ //fonction de callback
      _isLoading = true; // chargement en cours
      print(jsonEncode(result)); //deboggage pour voir les données recupérées à la console
      setState(() {
        _isLoading = false; //chargement terminé
        data = List<Map<String, dynamic>>.from(result); //conversion des données recupérées (Future<dynamic>) en List map <String, dynamic>
      });
    });
  }


  Widget build(BuildContext context) {
    return Scaffold(
      drawer: EndDrawer(),
      appBar: AppBar(
        title: const Text('Accueil'),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor, //va récupérer la couleur définie dans le thème
        foregroundColor: Theme.of(context).appBarTheme.foregroundColor, //va récupérer la couleur définie dans le thème
      ),
      body: SafeArea( 
        bottom: true, //éviter le bas de l'ecran comme zone de scroll
        top: true, //éviter le haut de l'ecran comme zone de scroll
        child: Center(
        child: Container(
          margin: EdgeInsets.all( 10.0 ),
          width: MediaQuery.of( context ).size.width,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of( context ).colorScheme.primary,
              width: 3.0,
            ),
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
          ),
          child: _isLoading // si le chargement est en cours
          ? Center(child: CircularProgressIndicator()) //affichage d'un indicateur de chargement
            :((data.isNotEmpty) //si la liste contient des données
            ? ListView.separated( // affichage de la liste
              itemBuilder: (context, index){ 
                return ListTile( //affichage des données
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage("http://i.pravatar.cc/150?img=${data[index]["id"]}"),
                    radius : 30,
                  ),
                  title: Text(data[index]["name"]),
                  subtitle: Text(data[index]["email"]),
                );
              }, 
              separatorBuilder: (context, index) {
                return Divider(
                  color: Theme.of(context).colorScheme.primary,
                  thickness: 4.0,
                );
              },
              itemCount: data.length,
            )

            : Text( //sinon affichage du texte indiquant que la liste est vide
              "Liste vide !", 
              style: Theme.of(context).textTheme.headlineMedium,
            )),
          ),
          ),
        ),
        );
  }
}