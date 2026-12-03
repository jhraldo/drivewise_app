import 'dart:async';
import 'dart:math';

import '../../domain/entities/gasto.dart';
import '../../domain/entities/lista_gastos.dart';
import '../../domain/repositories/gastos_repository.dart';
import '../dtos/gasto_dto.dart';
import '../firestore/firestore_gastos_repository.dart';
import '../sqlite/sqlite_gasto_repository.dart';

class GastosRepositoryCoordinador implements GastosRepository {
  GastosRepositoryCoordinador({required this.firestore, required this.sqlite});

  final FirestoreGastosRepository firestore;
  final SqliteGastoRepository sqlite;

  final Set<String> _enviandoIds = {};

  static const String _caracteres =
      'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

  String _generarId() {
    final random = Random.secure();

    return List.generate(
      20,
      (_) => _caracteres[random.nextInt(_caracteres.length)],
    ).join();
  }

  Gasto _asegurarId(Gasto gasto) {
    if (gasto.id.isNotEmpty) return gasto;

    return Gasto(
      id: _generarId(),
      categoria: gasto.categoria,
      descripcion: gasto.descripcion,
      fecha: gasto.fecha,
      kilometraje: gasto.kilometraje,
      valor: gasto.valor,
      proveedor: gasto.proveedor,
      notas: gasto.notas,
    );
  }

  @override
  Stream<ListaGastos> observar() async* {
    final locales = await sqlite.obtenerTodos();

    yield ListaGastos(
      locales.map((fila) => GastoDto.desdeFila(fila).aEntidad()).toList(),
      desdeElTelefono: true,
    );

    unawaited(sincronizarPendientes());

    try {
      await for (final resultado in firestore.observar()) {
        final pendientes = await sqlite.obtenerPendientes();

        final idsPendientes = pendientes
            .map((fila) => fila['id']?.toString())
            .whereType<String>()
            .toSet();

        for (final gasto in resultado.gastos) {
          if (idsPendientes.contains(gasto.id)) continue;

          await sqlite.guardarDesdeFirestore(GastoDto(gasto).aFila());
        }

        final actualizados = await sqlite.obtenerTodos();

        yield ListaGastos(
          actualizados
              .map((fila) => GastoDto.desdeFila(fila).aEntidad())
              .toList(),
          desdeElTelefono: resultado.desdeElTelefono,
        );
      }
    } catch (_) {
      final localesActualizados = await sqlite.obtenerTodos();

      yield ListaGastos(
        localesActualizados
            .map((fila) => GastoDto.desdeFila(fila).aEntidad())
            .toList(),
        desdeElTelefono: true,
      );
    }
  }

  @override
  Future<void> guardar(Gasto gasto) async {
    final gastoConId = _asegurarId(gasto);

    await sqlite.guardar(GastoDto(gastoConId).aFila());

    unawaited(_sincronizarGasto(gastoConId));
  }

  @override
  Future<void> sincronizarPendientes() async {
    final pendientes = await sqlite.obtenerPendientes();

    for (final fila in pendientes) {
      final gasto = GastoDto.desdeFila(fila).aEntidad();
      await _sincronizarGasto(gasto);
    }
  }

  Future<void> _sincronizarGasto(Gasto gasto) async {
    if (_enviandoIds.contains(gasto.id)) return;

    _enviandoIds.add(gasto.id);

    try {
      await firestore.guardar(gasto);
      await sqlite.marcarComoSincronizado(gasto.id);
    } catch (_) {
      // Se conserva en SQLite como pendiente.
    } finally {
      _enviandoIds.remove(gasto.id);
    }
  }
}
