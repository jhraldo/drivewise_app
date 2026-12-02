import 'dart:async';

import 'package:flutter_test/flutter_test.dart';

import 'package:drivewise_app/domain/entities/lista_vehiculos.dart';
import 'package:drivewise_app/domain/entities/vehiculo.dart';
import 'package:drivewise_app/domain/repositories/vehiculos_repository.dart';
import 'package:drivewise_app/domain/usecases/observar_vehiculos.dart';
import 'package:drivewise_app/presentation/inicio/inicio_view_model.dart';

// Fuente falsa: la prueba decide qué emite y cuándo.
class VehiculosEnMemoria implements VehiculosRepository {
  final controlador = StreamController<ListaVehiculos>.broadcast();

  @override
  Stream<ListaVehiculos> observar() => controlador.stream;
}

const carro = Vehiculo(
  id: '1',
  tipo: 'Automóvil',
  marca: 'Mazda',
  modelo: '3',
  anio: 2020,
  placa: 'ABC123',
  color: 'Rojo',
  kilometraje: 15000,
  cilindraje: '2000',
  combustible: 'Gasolina',
  transmision: 'Manual',
  ciudad: 'Medellín',
);

void main() {
  late VehiculosEnMemoria fuente;
  late InicioViewModel vm;

  setUp(() {
    fuente = VehiculosEnMemoria();
    vm = InicioViewModel(observar: ObservarVehiculos(fuente));
  });

  tearDown(() => vm.dispose());

  test('empieza cargando y luego muestra los vehículos', () async {
    vm.cargar();
    expect(vm.cargando, isTrue);

    fuente.controlador.add(const ListaVehiculos([carro]));
    await Future<void>.delayed(Duration.zero);

    expect(vm.cargando, isFalse);
    expect(vm.vehiculos, hasLength(1));
    expect(vm.desdeElTelefono, isFalse);
  });

  test('avisa cuando los datos vienen del teléfono (sin conexión)', () async {
    vm.cargar();

    fuente.controlador.add(
      const ListaVehiculos([carro], desdeElTelefono: true),
    );
    await Future<void>.delayed(Duration.zero);

    expect(vm.desdeElTelefono, isTrue);
    expect(vm.vehiculos, hasLength(1));
  });

  test('un error de la fuente se muestra como mensaje', () async {
    vm.cargar();

    fuente.controlador.addError(Exception('falla'));
    await Future<void>.delayed(Duration.zero);

    expect(vm.cargando, isFalse);
    expect(vm.error, isNotNull);
  });
}
