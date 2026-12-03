import '../entities/usuario.dart';

// Contrato de las operaciones relacionadas con la cuenta.
abstract interface class CuentaRepository {
  // Escucha los cambios de sesión.
  Stream<Usuario?> sesion();

  // Inicia sesión con correo y contraseña.
  Future<void> iniciarSesion({
    required String correo,
    required String password,
  });

  // Registra una cuenta y crea su perfil.
  Future<void> registrar({
    required String nombre,
    required String correo,
    required String password,
  });

  // Envía el correo para recuperar la contraseña.
  Future<void> recuperarPassword({
    required String correo,
  });

  // Cierra la sesión actual.
  Future<void> salir();
}

// Excepción independiente de Firebase para comunicar errores
// entre las capas de datos, dominio y presentación.
class CuentaException implements Exception {
  const CuentaException(this.codigo);

  final String codigo;
}