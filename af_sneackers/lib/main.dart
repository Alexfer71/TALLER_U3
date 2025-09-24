// main.dart
import 'package:af_sneackers_application/controladores/controlador_autenticacion.dart';
import 'package:af_sneackers_application/pantallas/pantalla_inicio_sesion.dart';
import 'package:af_sneackers_application/utilidades/tema.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ControladorAutenticacion(),
      child: const AFSneackersApp(),
    ),
  );
}

class AFSneackersApp extends StatelessWidget {
  const AFSneackersApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AFSNEACKERS',
      theme: temaApp,
      home: const PANTALLA_INICIO_SESION(),
      debugShowCheckedModeBanner: false,
    );
  }
}