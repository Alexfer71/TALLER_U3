// controlador_autenticacion.dart
import 'package:af_sneackers_application/modelos/usuario.dart';
import 'package:af_sneackers_application/servicios/servicio_autenticacion.dart';
import 'package:flutter/material.dart';


class ControladorAutenticacion extends ChangeNotifier {
  final _auth = ServicioAutenticacion();

  Usuario? get usuario => _auth.obtenerUsuarioActual();
  bool get autenticado => _auth.estaAutenticado;

  Future<String?> iniciarSesion(String email, String contrasena) async {
    final error = await _auth.iniciarSesion(email, contrasena);
    notifyListeners();
    return error;
  }

  Future<String?> registrar(String email, String contrasena, String nombre) async {
    final error = await _auth.registrar(email, contrasena, nombre);
    notifyListeners();
    return error;
  }

  Future<void> cerrarSesion() async {
    await _auth.cerrarSesion();
    notifyListeners();
  }
}