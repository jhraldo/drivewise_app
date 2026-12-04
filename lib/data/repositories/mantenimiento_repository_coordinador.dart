
import '../../domain/entities/mantenimiento.dart';
import '../../domain/repositories/mantenimiento_repository.dart';
import '../firestore/firestore_mantenimiento_repository.dart';
import '../sqlite/sqlite_mantenimiento_repository.dart';

class MantenimientoRepositoryCoordinador implements MantenimientoRepository {
  MantenimientoRepositoryCoordinador({
    required this.firestore,
    required this.sqlite,
  });

  final FirestoreMantenimientoRepository firestore;
  final SqliteMantenimientoRepository sqlite;

  // Sincronizar registros nuevos o modificados.
  Future<void> _sincronizarPendientes(String vehiculoId) async {
    final pendientes = await sqlite.obtenerPendientes();

    for (final mantenimiento in pendientes) {
      if (mantenimiento.vehiculoId != vehiculoId) continue;

      await firestore.guardar(mantenimiento);

      await sqlite.marcarComoSincronizado(mantenimiento.id);
    }
  }

  // Sincronizar eliminaciones pendientes.
  Future<void> _sincronizarEliminaciones(String vehiculoId) async {
    final eliminaciones =
        await sqlite.obtenerEliminacionesPendientes(vehiculoId);

    for (final eliminacion in eliminaciones) {
      final mantenimientoId =
          eliminacion['mantenimiento_id'] as String;
      final idVehiculo = eliminacion['vehiculo_id'] as String;

      await firestore.eliminar(mantenimientoId, idVehiculo);

      await sqlite.marcarEliminacionComoSincronizada(
        mantenimientoId,
        idVehiculo,
      );
    }
  }

  // Consultar mantenimientos priorizando la información local.
  @override
  Future<List<Mantenimiento>> obtenerPorVehiculo(
    String vehiculoId,
  ) async {
    try {
      await _sincronizarPendientes(vehiculoId);
      await _sincronizarEliminaciones(vehiculoId);

      final mantenimientosNube =
          await firestore.obtenerPorVehiculo(vehiculoId);

      for (final mantenimiento in mantenimientosNube) {
        await sqlite.guardarDesdeFirestore(mantenimiento);
      }

      return await sqlite.obtenerPorVehiculo(vehiculoId);
    } catch (_) {
      return await sqlite.obtenerPorVehiculo(vehiculoId);
    }
  }

  // Guardar primero localmente y después sincronizar.
  @override
  Future<void> guardar(Mantenimiento mantenimiento) async {
    await sqlite.guardar(mantenimiento);

    try {
      await firestore.guardar(mantenimiento);

      await sqlite.marcarComoSincronizado(mantenimiento.id);
    } catch (_) {
      // Se conserva localmente como pendiente.
    }
  }

  // Eliminar localmente y después sincronizar.
  @override
  Future<void> eliminar(
    String mantenimientoId,
    String vehiculoId,
  ) async {
    await sqlite.eliminar(mantenimientoId, vehiculoId);

    try {
      await firestore.eliminar(mantenimientoId, vehiculoId);

      await sqlite.marcarEliminacionComoSincronizada(
        mantenimientoId,
        vehiculoId,
      );
    } catch (_) {
      // La eliminación queda pendiente en SQLite.
    }
  }
}
