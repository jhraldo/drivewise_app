import '../entities/lista_vehiculos.dart';

// Contrato de vehículos. Lo cumplen FirestoreVehiculosRepository (nube)
// y SqliteVehiculoRepository (teléfono): main.dart elige cuál usar.
abstract interface class VehiculosRepository {
  // Emite la lista de vehículos del usuario cada vez que cambia.
  Stream<ListaVehiculos> observar();
}
