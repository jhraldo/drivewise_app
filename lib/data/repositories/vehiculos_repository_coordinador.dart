import 'dart:async';
import 'dart:math';

import '../../domain/entities/lista_vehiculos.dart';
import '../../domain/entities/vehiculo.dart';
import '../../domain/repositories/vehiculos_persistencia_repository.dart';

import '../dtos/vehiculo_dto.dart';
import '../firestore/firestore_vehiculos_repository.dart';
import '../sqlite/sqlite_vehiculo_repository.dart';

class VehiculosRepositoryCoordinador
    implements VehiculosPersistenciaRepository {
  VehiculosRepositoryCoordinador({
    required this.firestore,
    required this.sqlite,
  });

  final FirestoreVehiculosRepository firestore;
  final SqliteVehiculoRepository sqlite;

  final Set<String> _sincronizandoIds = {};

  static const String _caracteres =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  // Genera un identificador único para utilizarlo
  // tanto en SQLite como en Firestore.
  String _generarId() {
    final random = Random.secure();

    return List.generate(
      20,
      (_) => _caracteres[random.nextInt(_caracteres.length)],
    ).join();
  }

  Vehiculo _asegurarId(Vehiculo vehiculo) {
    if (vehiculo.id.isNotEmpty) return vehiculo;

    return Vehiculo(
      id: _generarId(),
      tipo: vehiculo.tipo,
      marca: vehiculo.marca,
      modelo: vehiculo.modelo,
      anio: vehiculo.anio,
      placa: vehiculo.placa,
      color: vehiculo.color,
      kilometraje: vehiculo.kilometraje,
      cilindraje: vehiculo.cilindraje,
      combustible: vehiculo.combustible,
      transmision: vehiculo.transmision,
      ciudad: vehiculo.ciudad,
    );
  }

  // Observa los vehículos y conserva una copia local.
  @override
  Stream<ListaVehiculos> observar() async* {
    // Primero recupera los datos de SQLite.
    final locales = await sqlite.obtenerTodos();

    yield ListaVehiculos(
      locales
          .map((fila) => VehiculoDto.desdeFila(fila).aEntidad())
          .toList(),
      desdeElTelefono: true,
    );

    // Intenta sincronizar los registros pendientes.
    unawaited(sincronizarPendientes());

    try {
      // Escucha los cambios provenientes de Firestore.
      await for (final resultado in firestore.observar()) {
        final pendientes = await sqlite.obtenerPendientes();

        final idsPendientes = pendientes
            .map((fila) => fila['id']?.toString())
            .whereType<String>()
            .toSet();

        // Actualiza SQLite sin reemplazar cambios locales pendientes.
        for (final vehiculo in resultado.vehiculos) {
          if (idsPendientes.contains(vehiculo.id)) continue;

          await sqlite.guardarDesdeFirestore(
            VehiculoDto(vehiculo).aFila(),
          );
        }

        // Recupera la información local ya actualizada.
        final actualizados = await sqlite.obtenerTodos();

        yield ListaVehiculos(
          actualizados
              .map((fila) => VehiculoDto.desdeFila(fila).aEntidad())
              .toList(),
          desdeElTelefono: resultado.desdeElTelefono,
        );
      }
    } catch (_) {
      // Si Firestore falla, conserva los datos del dispositivo.
      final registrosLocales = await sqlite.obtenerTodos();

      yield ListaVehiculos(
        registrosLocales
            .map((fila) => VehiculoDto.desdeFila(fila).aEntidad())
            .toList(),
        desdeElTelefono: true,
      );
    }
  }

  // Guarda primero en SQLite y después intenta sincronizar.
  @override
  Future<Vehiculo> guardar(Vehiculo vehiculo) async {
    final vehiculoConId = _asegurarId(vehiculo);

    await sqlite.guardar(
      VehiculoDto(vehiculoConId).aFila(),
    );

    // No bloquea el formulario si no hay conexión.
    unawaited(_sincronizarVehiculo(vehiculoConId));

    return vehiculoConId;
  }

  // Recupera y sincroniza los vehículos pendientes.
  @override
  Future<void> sincronizarPendientes() async {
    final pendientes = await sqlite.obtenerPendientes();

    for (final fila in pendientes) {
      final vehiculo = VehiculoDto.desdeFila(fila).aEntidad();

      await _sincronizarVehiculo(vehiculo);
    }
  }

  Future<void> _sincronizarVehiculo(Vehiculo vehiculo) async {
    if (_sincronizandoIds.contains(vehiculo.id)) return;

    _sincronizandoIds.add(vehiculo.id);

    try {
      await firestore.guardar(vehiculo);

      await sqlite.marcarComoSincronizado(vehiculo.id);
    } catch (_) {
      // Si falla la conexión, permanece pendiente en SQLite.
    } finally {
      _sincronizandoIds.remove(vehiculo.id);
    }
  }
}