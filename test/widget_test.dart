import 'package:flutter_test/flutter_test.dart';

import 'package:drivewise_app/domain/entities/usuario.dart';
import 'package:drivewise_app/domain/entities/lista_vehiculos.dart';
import 'package:drivewise_app/domain/repositories/cuenta_repository.dart';
import 'package:drivewise_app/domain/repositories/vehiculos_repository.dart';
import 'package:drivewise_app/domain/usecases/observar_vehiculos.dart';
import 'package:drivewise_app/main.dart';
import 'package:drivewise_app/presentation/cuenta/cuenta_view_model.dart';
import 'package:drivewise_app/presentation/inicio/inicio_view_model.dart';

// Repositorios falsos para probar sin Firebase.
class CuentaFalsa implements CuentaRepository {
  @override
  Stream<Usuario?> sesion() => Stream.value(null);

  @override
  Future<void> salir() async {}
}

class VehiculosFalsos implements VehiculosRepository {
  @override
  Stream<ListaVehiculos> observar() => Stream.value(const ListaVehiculos([]));
}

void main() {
  testWidgets('DriveWise inicia correctamente', (WidgetTester tester) async {
    await tester.pumpWidget(
      MainApp(
        cuenta: CuentaViewModel(CuentaFalsa()),
        inicio: InicioViewModel(observar: ObservarVehiculos(VehiculosFalsos())),
      ),
    );
    await tester.pump();

    expect(find.text('DriveWise'), findsWidgets);
  });
}
