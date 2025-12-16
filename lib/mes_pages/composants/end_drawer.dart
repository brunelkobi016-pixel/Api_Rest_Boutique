import 'package:flutter/material.dart';

class EndDrawer extends StatefulWidget {
  const EndDrawer({super.key});

  @override
  State<EndDrawer> createState() => _EndDrawerState();
}

class _EndDrawerState extends State<EndDrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        top: true, //éviter le haut de l'ecran comme zone de scroll
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 80.0,
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: Text('Menu', style: Theme.of(context).textTheme.headlineLarge,),
              ),
            ), 
            ListTile(
              leading: Icon(Icons.home),
              tileColor: Theme.of(context).colorScheme.secondary,
              title: Text('Acceuil' ,style: Theme.of(context).textTheme.headlineSmall,),
              onTap: (){
                Navigator.pushNamedAndRemoveUntil(context, "/page-acceuil", (predicate) => false);
              }, // redirect vers la page accueil 
            ),
            ListTile(
              leading: Icon(Icons.person),
              tileColor: Theme.of(context).colorScheme.secondary,
              title: Text('Compteur' ,style: Theme.of(context).textTheme.headlineSmall,),
              onTap: (){
                Navigator.pushNamedAndRemoveUntil(context, "/page-compteur", (predicate) => false);
              },
            ),
        
            Divider(
              color: Theme.of(context).colorScheme.tertiary,
              thickness: 2.0,
            ),
        
            ListTile(
              leading: Icon(Icons.logout),
              tileColor: Theme.of(context).colorScheme.secondary,
              title: Text('Boutique' ,style: Theme.of(context).textTheme.headlineSmall,),
              onTap: (){
                Navigator.pushNamedAndRemoveUntil(context, "/page-boutique", (predicate) => false);
              },
            ),
        
            Divider(
              color: Theme.of(context).colorScheme.tertiary,
              thickness: 2.0,
            ),
          ],
        ),
      ),
    );
  }
}