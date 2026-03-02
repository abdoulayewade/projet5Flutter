import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  // Creons une singleton
static final AppState _singleton = AppState._internal();

//Creer un constructeur internal
AppState._internal();

factory AppState() => _singleton;

ThemeMode? themeChoisi;
bool estConnect = false;

void update(VoidCallback callback) {
  callback();

  notifyListeners(); // Rebiulder tout les pages abonnees
}
}