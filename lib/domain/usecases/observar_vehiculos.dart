import '../entities/lista_vehiculos.dart';
import '../repositories/vehiculos_repository.dart';

class ObservarVehiculos {
  ObservarVehiculos(this._repository);

  final VehiculosRepository _repository;

  Stream<ListaVehiculos> call() => _repository.observar();
}
