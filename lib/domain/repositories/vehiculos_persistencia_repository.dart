import '../entities/vehiculo.dart';
import 'vehiculos_repository.dart';

abstract interface class VehiculosPersistenciaRepository
    implements VehiculosRepository {

  // Guarda primero en el dispositivo y gestiona la sincronización.
  Future<Vehiculo> guardar(Vehiculo vehiculo);

  // Intenta sincronizar los registros pendientes.
  Future<void> sincronizarPendientes();
}