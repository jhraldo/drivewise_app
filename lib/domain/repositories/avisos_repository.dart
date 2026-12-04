// Contrato para mostrar un aviso (notificación) en el teléfono.
// Lo cumple AvisosLocales (flutter_local_notifications); main.dart lo crea.
abstract interface class AvisosRepository {
  Future<void> avisar(String titulo, String mensaje);
}
