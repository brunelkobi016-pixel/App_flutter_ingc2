import 'package:flutter/material.dart';

class PageAccueil extends StatelessWidget {
  const PageAccueil({super.key});

  @override
  Widget build(BuildContext context) {
    // La structure de base de chaque page Flutter
    return Scaffold(
      // Barre d'application en haut de l'écran
      appBar: AppBar(
        // Définit la couleur d'arrière-plan de la barre d'application
        backgroundColor: Colors.green,
        // Définit la couleur du texte et des icônes dans la barre d'application
        foregroundColor: Colors.white,
        // Titre centré dans la barre d'application
        title: const Text("App INGC2 ESMT"),
        centerTitle: true,
        
        // Bouton de navigation principal à gauche
        leading: IconButton(
          icon: const Icon(Icons.person),
          tooltip: "Aller au profil",
          onPressed: () {
            // Navigation vers l'écran de profil
            // pushNamed ajoute une nouvelle route à la pile de navigation
            Navigator.pushNamed(context, "/profil");
          },
        ),
        
        // Boutons d'action à droite de la barre d'application
        actions: [
          IconButton(
            onPressed: () {
              // Fonctionnalité de recherche
              print("page de recherche ici");
            },
            icon: Icon(Icons.settings),
          ),
          IconButton(
            onPressed: () {
              // Gestion des notifications
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      
      // Contenu principal de la page
      body: const Center(
        // Conteneur principal en colonne
        child: Column(
          // Alignement vertical des éléments au centre
          mainAxisAlignment: MainAxisAlignment.center,
          // Alignement horizontal des éléments au centre
          crossAxisAlignment: CrossAxisAlignment.center,
          // La colonne prend l'espace minimal nécessaire
          mainAxisSize: MainAxisSize.min,
          
          // Liste des widgets enfants
          children: [
            Text(
              "Bienvenue dans l'application INGC2"
            ),
            Text(
              "ceci est la page d'accueil de l'application."
            ),
          ],
        ),
      ),
    );
  }
}