class UserModel {
  final int _identifiant;
  String _prenomNom;
  String _nomUtilisateur;
  String _emailUtilisateur;

  UserModel({
    required int identifiant,
    required String prenomNom,
    required String nomUtilisateur,
    required String emailUtilisateur
  }):

  // Core de constructeur
    _identifiant = identifiant,
    _prenomNom = prenomNom,
    _nomUtilisateur = nomUtilisateur,
    _emailUtilisateur = emailUtilisateur {
    //Regle de metier qui son en priver
    _validationIdentifiant(_identifiant);
    _validationPrenomNom(_prenomNom);
    _validationNomUtilisateur(_nomUtilisateur);
    _validationEmailUtilisateur(_emailUtilisateur);
  }

  //Regles metries privees
  _validationIdentifiant(int identifiant){
    if(identifiant < 0){
      throw Exception("Identifiant ne peut pas etre inferieur a zero");
    }
  }

  _validationPrenomNom(String prenomNom){

    //le mot trim permet de supprimer les espaces du debut a la fin
    if(prenomNom.trim().isEmpty){
      throw Exception("Le prenom et le nom ne doivent pas etre vide");
    }
  }

  _validationNomUtilisateur(String nomUtilisateur){
    if(!nomUtilisateur.trim().contains('')){
      throw Exception("le nom d'Utilisateur ne doit pas contenir de l'espace");
    }
  }

  _validationEmailUtilisateur(String emailUtilisateur){
    if (!emailUtilisateur.trim().contains("@")){
      throw Exception("l'adresse mail doit contenir de l'@");
    }
  }

  //Les getters
  int get identifiant => _identifiant;
  String get prenomNom => _nomUtilisateur;
  String get nomUtilisateur => _nomUtilisateur;
  String get emailUtilisateur => _emailUtilisateur;

  // Les methodes metiers
  void changePrenomNom(String nouveauPrenomNom){
    _validationPrenomNom(nouveauPrenomNom);
    _prenomNom = nouveauPrenomNom;
  }

  void changeNomUtilisateur(String nouveauNomUtilisateur){
    _validationNomUtilisateur(nouveauNomUtilisateur);
    _nomUtilisateur = nouveauNomUtilisateur;

  }

  void changeEmailUtilisateur(String nouveauEmailUtilisateur){
    _validationEmailUtilisateur(nouveauEmailUtilisateur);
    _emailUtilisateur = nouveauEmailUtilisateur;
  }
}
