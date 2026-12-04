import '../entities/mantenimiento.dart';

// Contrato de mantenimientos. Lo cumple MantenimientoRepositoryCoordinador
// (Firestore + SQLite); main.dart lo crea y lo entrega a las pantallas.
abstract interface class MantenimientoRepository {
  Future<List<Mantenimiento>> obtenerPorVehiculo(String vehiculoId);

  Future<void> guardar(Mantenimiento mantenimiento);

  Future<void> eliminar(String mantenimientoId, String vehiculoId);
}
