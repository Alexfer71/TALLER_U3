// pantalla_principal.dart
import 'package:af_sneackers_application/controladores/controlador_autenticacion.dart';
import 'package:af_sneackers_application/pantallas/pantalla_catalogo.dart';
import 'package:af_sneackers_application/pantallas/pantalla_inicio_sesion.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PANTALLA_PRINCIPAL extends StatelessWidget {
  const PANTALLA_PRINCIPAL({super.key});

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<ControladorAutenticacion>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('AFSNEACKERS'),
        actions: [
          IconButton(
            onPressed: () {
              authProvider.cerrarSesion();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PANTALLA_INICIO_SESION()),
              );
            },
            icon: const Icon(Icons.logout),
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Bienvenido a AFSNEACKERS', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PANTALLA_CATALOGO()),
                );
              },
              child: const Text('Ver Catálogo'),
            )
          ],
        ),
      ),
    );
  }
}