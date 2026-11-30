import '../entities/vehiculo.dart';
import '../repositories/vehiculos_repository.dart';

class ObservarVehiculos {
  ObservarVehiculos(this._repository);

  final VehiculosRepository _repository;

  Stream<List<Vehiculo>> call() => _repository.observar();
}
