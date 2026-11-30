// Usuario con sesión iniciada. Dart puro: sin Flutter ni Firebase.
class Usuario {
  const Usuario(this.correo, this.nombre);

  final String correo;

  // Primer nombre que se muestra en el saludo del inicio.
  final String nombre;
}
