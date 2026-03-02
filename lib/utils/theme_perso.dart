import 'package:flutter/material.dart';

abstract class ThemePerso {
  static final ThemeData modeClair = ThemeData(

    //couleur du base
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink,
    brightness: Brightness.light,
    ),
    useMaterial3: true,
    //Definir La couleur du theme AppBarTheme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.pink,
      // La couleur de lecritur
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
  );
  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
    seedColor: Colors.purple,
    //La limunositer
    brightness: Brightness.dark,
    ),
    useMaterial3: true,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.purple,
      centerTitle: true,
    )
  );
}