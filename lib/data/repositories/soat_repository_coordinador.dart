
import '../../domain/entities/soat.dart';
import '../../domain/repositories/soat_repository.dart';
import '../sqlite/sqlite_soat_repository.dart';

class SoatRepositoryCoordinador implements SoatRepository {
  final SqliteSoatRepository sqlite;
  final SoatRepository remoto;

  SoatRepositoryCoordinador({
    required this.sqlite,
    required this.remoto,
  });

  @override
  Future<Soat?> obtener() async {
    try {
      final soatRemoto = await remoto.obtener();

      if (soatRemoto != null) {
        await sqlite.guardarDesdeFirestore(soatRemoto);
        return soatRemoto;
      }
    } catch (_) {
      // Si no hay conexión, se consulta SQLite.
    }

    return sqlite.obtener();
  }

  @override
  Future<Soat?> obtenerPorVehiculo(String vehiculoId) async {
    try {
      final soatRemoto = await remoto.obtenerPorVehiculo(vehiculoId);

      if (soatRemoto != null) {
        await sqlite.guardarDesdeFirestore(soatRemoto);
        return soatRemoto;
      }
    } catch (_) {
      // Se utiliza la copia local.
    }

    return sqlite.obtenerPorVehiculo(vehiculoId);
  }

  @override
  Future<List<Soat>> obtenerTodos() async {
    try {
      final registros = await remoto.obtenerTodos();

      for (final soat in registros) {
        await sqlite.guardarDesdeFirestore(soat);
      }

      return registros;
    } catch (_) {
      return sqlite.obtenerTodos();
    }
  }

  @override
  Future<void> guardar(Soat soat) async {
    await sqlite.guardar(soat);

    try {
      await remoto.guardar(soat);
      await sqlite.marcarComoSincronizado(soat.vehiculoId);
    } catch (_) {
      // Se conserva el registro local pendiente de sincronización.
    }
  }

  @override
  Future<void> eliminar(String? vehiculoId) async {
    await sqlite.eliminar(vehiculoId);

    try {
      await remoto.eliminar(vehiculoId);
    } catch (_) {
      // La eliminación remota podrá requerir sincronización posterior.
    }
  }

  Future<void> sincronizarPendientes() async {
    final pendientes = await sqlite.obtenerPendientes();

    for (final soat in pendientes) {
      try {
        await remoto.guardar(soat);
        await sqlite.marcarComoSincronizado(soat.vehiculoId);
      } catch (_) {
        // Se mantiene pendiente si falla la sincronización.
      }
    }
  }
}
