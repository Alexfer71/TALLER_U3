// tema.dart
import 'package:flutter/material.dart';

final ThemeData temaApp = ThemeData(
  fontFamily: 'Arial',
  primaryColor: Colors.black,
  colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.black,
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      foregroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
  ),
);