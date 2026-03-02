// C'est ici qu'on declare toutes les methode
import 'package:app_mvvm_ingc_esmt/models/user_model.dart';

abstract class UserRepository {
  // la methode qui permet de recuperee toutes les utilisateurs (future)
  Future<List<UserModel>> fetchAllUsers();

  // la methode qui permet de recuperee une seul utilisateur
  Future<UserModel>fetchUser(int identifiant);

  // Une methode qui nous retournes un Utlisateur (Metre en jour)
  Future<UserModel> updateUser(UserModel user);

  // Une methode qui supprime un Utilisateur
  Future<UserModel> deleteUser(int identifiant);
}