
import 'package:flutter_test/flutter_test.dart';

import 'package:drivewise_app/domain/entities/usuario.dart';
import 'package:drivewise_app/domain/entities/gasto.dart';
import 'package:drivewise_app/domain/entities/lista_gastos.dart';
import 'package:drivewise_app/domain/entities/lista_vehiculos.dart';
import 'package:drivewise_app/domain/entities/soat.dart';
import 'package:drivewise_app/domain/entities/vehiculo.dart';

import 'package:drivewise_app/domain/repositories/cuenta_repository.dart';
import 'package:drivewise_app/domain/repositories/gastos_repository.dart';
import 'package:drivewise_app/domain/repositories/soat_repository.dart';
import 'package:drivewise_app/domain/repositories/vehiculos_persistencia_repository.dart';

import 'package:drivewise_app/domain/usecases/observar_vehiculos.dart';
import 'package:drivewise_app/main.dart';

import 'package:drivewise_app/presentation/cuenta/cuenta_view_model.dart';
import 'package:drivewise_app/presentation/inicio/inicio_view_model.dart';

// Repositorios falsos para ejecutar las pruebas sin depender de Firebase.

class CuentaFalsa implements CuentaRepository {
  @override
  Stream<Usuario?> sesion() => Stream.value(null);

  @override
  Future<void> iniciarSesion({
    required String correo,
    required String password,
  }) async {}

  @override
  Future<void> registrar({
    required String nombre,
    required String correo,
    required String password,
  }) async {}

  @override
  Future<void> recuperarPassword({
    required String correo,
  }) async {}

  @override
  Future<void> salir() async {}
}

class VehiculosPersistenciaFalsos
    implements VehiculosPersistenciaRepository {
  @override
  Stream<ListaVehiculos> observar() {
    return Stream.value(const ListaVehiculos([]));
  }

  @override
  Future<Vehiculo> guardar(Vehiculo vehiculo) async {
    return vehiculo;
  }

  @override
  Future<void> sincronizarPendientes() async {}
}

class GastosFalsos implements GastosRepository {
  @override
  Stream<ListaGastos> observar() {
    return Stream.value(const ListaGastos([]));
  }

  @override
  Future<void> guardar(Gasto gasto) async {}

  @override
  Future<void> sincronizarPendientes() async {}
}

class SoatFalso implements SoatRepository {
  Soat? soatGuardado;

  @override
  Future<Soat?> obtener() async {
    return soatGuardado;
  }

  @override
  Future<Soat?> obtenerPorVehiculo(String vehiculoId) async {
    if (soatGuardado?.vehiculoId == vehiculoId) {
      return soatGuardado;
    }
    return null;
  }

  @override
  Future<List<Soat>> obtenerTodos() async {
    return soatGuardado == null ? [] : [soatGuardado!];
  }

  @override
  Future<void> guardar(Soat soat) async {
    soatGuardado = soat;
  }

  @override
  Future<void> eliminar(String? vehiculoId) async {
    if (soatGuardado?.vehiculoId == vehiculoId) {
      soatGuardado = null;
    }
  }
}

void main() {
  testWidgets('DriveWise inicia correctamente', (WidgetTester tester) async {
    final vehiculosRepository = VehiculosPersistenciaFalsos();

    await tester.pumpWidget(
      MainApp(
        cuenta: CuentaViewModel(CuentaFalsa()),
        inicio: InicioViewModel(
          observar: ObservarVehiculos(vehiculosRepository),
        ),
        gastosRepository: GastosFalsos(),
        vehiculosRepository: vehiculosRepository,
        soatRepository: SoatFalso(),
      ),
    );

    await tester.pump();

    expect(find.text('DriveWise'), findsWidgets);
  });
}
