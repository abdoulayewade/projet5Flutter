// Sans utiliser les provider
// C'est la partie qui gerent les Etats
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';
import 'package:app_mvvm_ingc_esmt/repositories/user_repository.dart';

class UserViewModel {
  final UserRepository repository; // Polymorphisme

  UserViewModel(this.repository);

  // Declaration des variables d'etat qui gere l'affichage
  // ce qui permet de recuperees toutes les utilisateurs
  List<UserModel> utilisateurs = [];

  String? erreur;

  bool isLoading = false;

  // Une methode chargement
  Future<void> chargementUtilisateurs() async {
    try {
      utilisateurs = await repository.fetchAllUsers(); // Une methode qui recuper les utilisateur
    } catch (e) {
      erreur = toString();
      isLoading = false;
    } finally {
      isLoading = false;
    }
  }
}