import 'package:flutter/material.dart';

class PageProfile extends StatelessWidget {
  const PageProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //endDrawer pour ajouter un menu latéral à droite
      endDrawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text('Menu',
              //style pour personnaliser le texte
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            //listtile pour ajouter des elements dans le menu
            ListTile(title: Text("Accueil",style: TextStyle(
              color: Colors.blue,
            ),),
            //trailing pour ajouter une icone à droite
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              //naviguer vers la page d'accueil
              Navigator.pushNamed(context, "/accueil");
            },
            ),
            ListTile(title: Text("parametres",style: TextStyle(
              color: Colors.blue,
            ),),
            trailing: Icon(Icons.chevron_right),
            onTap: () {
              //naviguer vers la page des parametres
              print("aller aux parametres");
            },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: const Text("Page Profil"),
        centerTitle: true,
        leading: Icon(Icons.account_circle),
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Bienvenue sur la page profil"
            ),
            Text("Ceci est la page de profil de l'utilisateur."
            ),
          ],
        ),
      ),
    );
  }
}