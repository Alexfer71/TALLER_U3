// servicio_autenticacion.dart
import 'package:af_sneackers_application/modelos/usuario.dart';


// Base de datos simulada
final _usuariosRegistrados = <String, Usuario>{};
String? _usuarioActualUid;

class ServicioAutenticacion {
  bool get estaAutenticado => _usuarioActualUid != null;

  Usuario? obtenerUsuarioActual() {
    if (_usuarioActualUid == null) return null;
    return _usuariosRegistrados[_usuarioActualUid];
  }

  Future<String?> iniciarSesion(String email, String contrasena) async {
    final usuario = _usuariosRegistrados.values
        .firstWhere((u) => u.email == email, orElse: () => Usuario(uid: '', email: '', nombre: ''));

    if (usuario.uid.isEmpty) return "Usuario no encontrado";
    if (contrasena.length < 6) return "Contraseña inválida";

    _usuarioActualUid = usuario.uid;
    return null;
  }

  Future<String?> registrar(String email, String contrasena, String nombre) async {
    if (contrasena.length < 6) return "Contraseña debe tener al menos 6 caracteres";
    if (_usuariosRegistrados.values.any((u) => u.email == email)) return "Correo ya registrado";

    final uid = 'user_${DateTime.now().millisecondsSinceEpoch}';
    final nuevo = Usuario(uid: uid, email: email, nombre: nombre);
    _usuariosRegistrados[uid] = nuevo;
    _usuarioActualUid = uid;

    return null;
  }

  Future<void> cerrarSesion() async {
    _usuarioActualUid = null;
  }
}