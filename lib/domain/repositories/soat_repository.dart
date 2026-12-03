
import '../entities/soat.dart';

abstract interface class SoatRepository {
  Future<Soat?> obtener();

  Future<Soat?> obtenerPorVehiculo(String vehiculoId);

  Future<List<Soat>> obtenerTodos();

  Future<void> guardar(Soat soat);

  Future<void> eliminar(String? vehiculoId);
}
