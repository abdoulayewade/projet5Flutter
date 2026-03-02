import 'package:app_mvvm_ingc_esmt/app_state.dart';
import 'package:app_mvvm_ingc_esmt/repositories/api_user_repository.dart';
import 'package:app_mvvm_ingc_esmt/view_model/user_view_model.dart';
import 'package:flutter/material.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  late UserViewModel _uvm; // la declaration de ViewModel

  @override
  // Une methode native
  void initState() {
    super.initState();
    // TODO: implement initState
    
    _uvm = UserViewModel(ApiUserRepository());

    _recupereUsers();
  }

 Future<void> _recupereUsers() async {
  //Permet de faire rubiulder la page
  setState(() {});
  await _uvm.chargementUtilisateurs();
  setState(() {});
 }
  @override
  Widget build(BuildContext context) {

    // La widget qui representent tout une page dans le scaffold
    return Scaffold(
      appBar: AppBar(
        title: Text("Accueil"),
        actions: [
          IconButton(onPressed: (){
            print("pase en mode clair");
            AppState().themeChoisi = ThemeMode.light; // Modification de la variable

            AppState().update((){ } );// Rebiulter toutes les pages abonnees a AppState
          },
           icon: Icon(Icons.light_mode),
          ),
          IconButton(onPressed: (){
            print("passer en mode sombre");
            AppState().themeChoisi = ThemeMode.dark;
            AppState().update((){});
          },
          icon: Icon(Icons.dark_mode),
          ),
        ],
        ),
        
      body: Center(
        child: _buildBody(context)
      ),
    );
  }
  Widget _buildBody(BuildContext context){
    // 1. Chargement en cours On affiche le chargeur
    if(_uvm.isLoading){
      return CircularProgressIndicator();

    }

    // 2. Si erreur
    if (_uvm.erreur != null){
      return Text("Une erreur est survenue : ${_uvm.erreur!}",
      style: TextStyle(color: Theme.of(context).colorScheme.error),
      ); // permet de nous signalee une erreur
    }

    // 3. Si liste vide
    if(_uvm.utilisateurs.isEmpty){
      return Text("Aucun Utilisateur trouve");
    }

    // 4. Pas besoin d'un if, car a ce niveaau obligatoirement,
    //la variable de l'utilisateur contien des utilisateurs.
    // Donc on retourne la ListView
    return ListView.separated(
    itemBuilder: (context, index){
      // Recuperation de l'utilisateurs encours
      final user = _uvm.utilisateurs[index];
      return ListTile(
        title: Text(user.prenomNom),
        subtitle: Text(user.emailUtilisateur),
        leading: CircleAvatar(
          radius: 40,
          backgroundImage: NetworkImage("https://i.pravatar.cc/160?img=${user.identifiant}",
          
          ),
        ),
      );
    },
    separatorBuilder: (context, index) => Divider(height: 3),
    itemCount: _uvm.utilisateurs.length,
    );
  }
}