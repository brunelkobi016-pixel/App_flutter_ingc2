import "package:app_flutter_ingc2/pages/accueil.dart";
import "package:app_flutter_ingc2/pages/parametre.dart";
import "package:app_flutter_ingc2/pages/profile.dart";
import "package:flutter/material.dart";
void main() {
  //permet de lancer l'application
  //l'instaciation de l'objet de la classe MonApplication
  runApp(const MonApplication());
}

//steless widget: widget qui ne change pas d'etat
//stateful widget: widget qui change d'etat
class MonApplication extends StatelessWidget {
  //super.key permet de passer la clef au constructeur de la classe mere
  const MonApplication({super.key});

  @override//methode heriter de la classe mere
  Widget build(BuildContext context) {
    //le wigget represente l'application
    //c'est dans material app qu'on definit les differentes pages de l'application
    return MaterialApp(
      title: "Premiere Application",
      home: const PageAccueil(),
      //routes qui permet de definir les differentes pages de l'application
      routes: {
        "/accueil": (context) => PageAccueil(),
        "/profil": (context) => PageProfile(),
        "/parametres": (context) => PageParametre(),

      },
      //page par defaut si la route n'existe pas
      onUnknownRoute: (context) => MaterialPageRoute(
        builder: (context) => const PageAccueil(),
      ),
    );
  }
}