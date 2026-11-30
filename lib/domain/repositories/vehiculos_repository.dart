import '../entities/vehiculo.dart';

// Contrato de vehículos. La implementación concreta vive en data.
abstract interface class VehiculosRepository {
  // Emite la lista de vehículos del usuario cada vez que cambia.
  Stream<List<Vehiculo>> observar();
}
