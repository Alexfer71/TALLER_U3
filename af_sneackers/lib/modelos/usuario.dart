// usuario.dart
class Usuario {
  final String uid;
  final String email;
  final String nombre;

  Usuario({required this.uid, required this.email, this.nombre = ''});
}