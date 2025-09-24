// pantalla_inicio_sesion.dart
import 'package:af_sneackers_application/controladores/controlador_autenticacion.dart';
import 'package:af_sneackers_application/pantallas/pantalla_principal.dart';
import 'package:af_sneackers_application/pantallas/pantalla_registro.dart';
import 'package:af_sneackers_application/widgets/boton_personalizado.dart';
import 'package:af_sneackers_application/widgets/campo_texto.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PANTALLA_INICIO_SESION extends StatefulWidget {
  const PANTALLA_INICIO_SESION({super.key});

  @override
  State<PANTALLA_INICIO_SESION> createState() => _PANTALLA_INICIO_SESIONState();
}

class _PANTALLA_INICIO_SESIONState extends State<PANTALLA_INICIO_SESION> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _contrasenaController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<ControladorAutenticacion>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Iniciar Sesión')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('assets/logo.png', height: 100), // Añade un logo en assets
              const SizedBox(height: 20),
              CampoTexto(etiqueta: 'Correo', controlador: _emailController),
              const SizedBox(height: 10),
              CampoTexto(
                etiqueta: 'Contraseña',
                controlador: _contrasenaController,
                esContrasena: true,
              ),
              const SizedBox(height: 20),
              BotonPersonalizado(
                texto: 'Ingresar',
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    await authProvider.iniciarSesion(
                      _emailController.text,
                      _contrasenaController.text,
                    );
                    if (authProvider.usuario != null) {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const PANTALLA_PRINCIPAL()),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Error en credenciales')),
                      );
                    }
                  }
                },
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const PANTALLA_REGISTRO()),
                  );
                },
                child: const Text('¿No tienes cuenta? Regístrate'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}