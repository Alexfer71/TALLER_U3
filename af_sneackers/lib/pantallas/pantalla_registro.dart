// pantalla_registro.dart
import 'package:af_sneackers_application/controladores/controlador_autenticacion.dart';
import 'package:af_sneackers_application/pantallas/pantalla_inicio_sesion.dart';
import 'package:af_sneackers_application/pantallas/pantalla_principal.dart';
import 'package:af_sneackers_application/widgets/boton_personalizado.dart';
import 'package:af_sneackers_application/widgets/campo_texto.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PANTALLA_REGISTRO extends StatefulWidget {
  const PANTALLA_REGISTRO({super.key});

  @override
  State<PANTALLA_REGISTRO> createState() => _PANTALLA_REGISTROState();
}

class _PANTALLA_REGISTROState extends State<PANTALLA_REGISTRO> {
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _contrasenaController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<ControladorAutenticacion>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Crear Cuenta')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Regístrate en AFSNEACKERS', style: TextStyle(fontSize: 20)),
              const SizedBox(height: 20),
              CampoTexto(etiqueta: 'Nombre', controlador: _nombreController),
              const SizedBox(height: 10),
              CampoTexto(etiqueta: 'Correo', controlador: _emailController),
              const SizedBox(height: 10),
              CampoTexto(
                etiqueta: 'Contraseña',
                controlador: _contrasenaController,
                esContrasena: true,
              ),
              const SizedBox(height: 20),
              BotonPersonalizado(
                texto: 'Registrarse',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await authProvider.registrar(
                      _emailController.text,
                      _contrasenaController.text,
                      _nombreController.text,
                    );
                    if (authProvider.usuario != null) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const PANTALLA_PRINCIPAL()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Error al registrar')),
                      );
                    }
                  }
                },
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const PANTALLA_INICIO_SESION()),
                  );
                },
                child: const Text('¿Ya tienes cuenta? Inicia sesión'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}