import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/utils/routeur.dart';
import 'package:app_mvvm_ingc_esmt/utils/theme_perso.dart';
import 'package:app_mvvm_ingc_esmt/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
void main(){
  AppState appState = AppState();
  // changeNotifierProvider C'est ce qui permet d'ancapsuler votre Application
  runApp(ChangeNotifierProvider(

   // create: (context) => AppState(),
    create: (context) => appState,
    child: MonApplication()));
}
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    print("Construction de l'application");
    // pour abonnees dans mon application a la page AppState
    context.watch<AppState>();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) => MaterialPageRoute(builder: (context) => PageAccueil()),
      locale: Locale('fr', 'Fr'),
      supportedLocales: [
        Locale('fr', 'FR'),
        Locale('en', 'US'),
      ],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,  //permet de gerer la position du lecture gauche a droite
        GlobalMaterialLocalizations.delegate, //permet de vous dire dans quel langue l'application est
        GlobalCupertinoLocalizations.delegate, //permet de gerer les langages du telephone en AOS
      ],

      // la mode du l'application si c'est clair ou sombre
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,

      //La selection du theme
      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}