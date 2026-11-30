import '../entities/usuario.dart';

// Contrato de la cuenta. La implementación concreta vive en data.
abstract interface class CuentaRepository {
  // Emite el usuario actual cada vez que la sesión cambia (null = sin sesión).
  Stream<Usuario?> sesion();

  Future<void> salir();
}
