
import 'package:flutter_test/flutter_test.dart';

import 'package:drivewise_app/data/repositories/catalogo_repository.dart';
import 'package:drivewise_app/data/repositories/imagenes_repository.dart';
import 'package:drivewise_app/data/repositories/llamados_repository.dart';
import 'package:drivewise_app/data/services/nhtsa_service.dart';
import 'package:drivewise_app/data/services/wikipedia_service.dart';

import 'package:drivewise_app/domain/entities/documento.dart';
import 'package:drivewise_app/domain/entities/documento_archivo.dart';
import 'package:drivewise_app/domain/entities/usuario.dart';
import 'package:drivewise_app/domain/entities/gasto.dart';
import 'package:drivewise_app/domain/entities/lista_gastos.dart';
import 'package:drivewise_app/domain/entities/lista_vehiculos.dart';
import 'package:drivewise_app/domain/entities/mantenimiento.dart';
import 'package:drivewise_app/domain/entities/soat.dart';
import 'package:drivewise_app/domain/entities/vehiculo.dart';

import 'package:drivewise_app/domain/repositories/archivos_repository.dart';
import 'package:drivewise_app/domain/repositories/avisos_repository.dart';
import 'package:drivewise_app/domain/repositories/cuenta_repository.dart';
import 'package:drivewise_app/domain/repositories/documento_repository.dart';
import 'package:drivewise_app/domain/repositories/gastos_repository.dart';
import 'package:drivewise_app/domain/repositories/mantenimiento_repository.dart';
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

class MantenimientosFalsos implements MantenimientoRepository {
  @override
  Future<List<Mantenimiento>> obtenerPorVehiculo(String vehiculoId) async {
    return [];
  }

  @override
  Future<void> guardar(Mantenimiento mantenimiento) async {}

  @override
  Future<void> eliminar(String mantenimientoId, String vehiculoId) async {}
}

class DocumentosFalsos implements DocumentoRepository {
  @override
  Future<List<Documento>> obtenerPorVehiculo(String vehiculoId) async => [];

  @override
  Future<void> guardar(Documento documento) async {}

  @override
  Future<void> actualizar(Documento documento) async {}

  @override
  Future<void> eliminar(String documentoId, String vehiculoId) async {}
}

class ArchivosFalsos implements ArchivosRepository {
  @override
  Future<DocumentoArchivo?> seleccionarPdf() async => null;

  @override
  Future<DocumentoArchivo?> seleccionarFotografia() async => null;

  @override
  Future<DocumentoArchivo?> tomarFotografia() async => null;
}

class AvisosFalsos implements AvisosRepository {
  final enviados = <String>[];

  @override
  Future<void> avisar(String titulo, String mensaje) async {
    enviados.add(titulo);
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
        mantenimientoRepository: MantenimientosFalsos(),
        documentoRepository: DocumentosFalsos(),
        archivosRepository: ArchivosFalsos(),
        // No hacen peticiones: la prueba se queda en la pantalla de login.
        catalogoRepository: CatalogoRepository(NhtsaService()),
        llamadosRepository: LlamadosRepository(NhtsaService()),
        imagenesRepository: ImagenesRepository(WikipediaService()),
        avisos: AvisosFalsos(),
      ),
    );

    await tester.pump();

    expect(find.text('DriveWise'), findsWidgets);
  });
}
