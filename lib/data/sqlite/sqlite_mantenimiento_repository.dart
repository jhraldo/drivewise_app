
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../../domain/entities/mantenimiento.dart';
import '../dtos/mantenimiento_dto.dart';

class SqliteMantenimientoRepository {
  Database? _database;

  Future<Database> abrir() async {
    if (_database != null) return _database!;

    // Configurar SQLite para Flutter Web.
    if (kIsWeb) {
      databaseFactory = databaseFactoryFfiWeb;
    }

    final ruta = join(
      await getDatabasesPath(),
      'drivewise_mantenimiento.db',
    );

    _database = await openDatabase(
      ruta,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE mantenimientos (
            id TEXT PRIMARY KEY,
            vehiculo_id TEXT NOT NULL,
            tipo TEXT NOT NULL,
            descripcion TEXT NOT NULL,
            fecha TEXT NOT NULL,
            kilometraje INTEGER NOT NULL,
            costo REAL NOT NULL,
            taller TEXT NOT NULL DEFAULT '',
            pendiente_sincronizacion INTEGER NOT NULL DEFAULT 0
          )
        ''');

        await db.execute('''
          CREATE TABLE eliminaciones_pendientes (
            mantenimiento_id TEXT NOT NULL,
            vehiculo_id TEXT NOT NULL,
            PRIMARY KEY (mantenimiento_id, vehiculo_id)
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE eliminaciones_pendientes (
              mantenimiento_id TEXT NOT NULL,
              vehiculo_id TEXT NOT NULL,
              PRIMARY KEY (mantenimiento_id, vehiculo_id)
            )
          ''');
        }
      },
    );

    return _database!;
  }

  // Guardar localmente y marcar como pendiente.
  Future<void> guardar(Mantenimiento mantenimiento) async {
    final db = await abrir();

    await db.insert(
      'mantenimientos',
      {
        ...MantenimientoDto(mantenimiento).aFila(),
        'pendiente_sincronizacion': 1,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Guardar información de Firestore sin sobrescribir
  // cambios locales ni registros eliminados pendientes.
  Future<void> guardarDesdeFirestore(
    Mantenimiento mantenimiento,
  ) async {
    final db = await abrir();

    await db.transaction((txn) async {
      final eliminaciones = await txn.query(
        'eliminaciones_pendientes',
        where: 'mantenimiento_id = ? AND vehiculo_id = ?',
        whereArgs: [mantenimiento.id, mantenimiento.vehiculoId],
        limit: 1,
      );

      if (eliminaciones.isNotEmpty) return;

      final existentes = await txn.query(
        'mantenimientos',
        where: 'id = ? AND vehiculo_id = ?',
        whereArgs: [mantenimiento.id, mantenimiento.vehiculoId],
        limit: 1,
      );

      if (existentes.isNotEmpty &&
          existentes.first['pendiente_sincronizacion'] == 1) {
        return;
      }

      await txn.insert(
        'mantenimientos',
        {
          ...MantenimientoDto(mantenimiento).aFila(),
          'pendiente_sincronizacion': 0,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });
  }

  // Consultar mantenimientos de un vehículo.
  Future<List<Mantenimiento>> obtenerPorVehiculo(
    String vehiculoId,
  ) async {
    final db = await abrir();

    final resultado = await db.query(
      'mantenimientos',
      where: 'vehiculo_id = ?',
      whereArgs: [vehiculoId],
      orderBy: 'fecha DESC',
    );

    return resultado
        .map((fila) => MantenimientoDto.desdeFila(fila).aEntidad())
        .toList();
  }

  // Consultar todos los registros.
  Future<List<Mantenimiento>> obtenerTodos() async {
    final db = await abrir();

    final resultado = await db.query(
      'mantenimientos',
      orderBy: 'fecha DESC',
    );

    return resultado
        .map((fila) => MantenimientoDto.desdeFila(fila).aEntidad())
        .toList();
  }

  // Obtener registros pendientes de sincronización.
  Future<List<Mantenimiento>> obtenerPendientes() async {
    final db = await abrir();

    final resultado = await db.query(
      'mantenimientos',
      where: 'pendiente_sincronizacion = ?',
      whereArgs: [1],
    );

    return resultado
        .map((fila) => MantenimientoDto.desdeFila(fila).aEntidad())
        .toList();
  }

  // Marcar un registro como sincronizado.
  Future<void> marcarComoSincronizado(String id) async {
    final db = await abrir();

    await db.update(
      'mantenimientos',
      {'pendiente_sincronizacion': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Consultar eliminaciones pendientes.
  Future<List<Map<String, Object?>>> obtenerEliminacionesPendientes(
    String vehiculoId,
  ) async {
    final db = await abrir();

    return db.query(
      'eliminaciones_pendientes',
      where: 'vehiculo_id = ?',
      whereArgs: [vehiculoId],
    );
  }

  // Retirar una eliminación después de sincronizarla.
  Future<void> marcarEliminacionComoSincronizada(
    String mantenimientoId,
    String vehiculoId,
  ) async {
    final db = await abrir();

    await db.delete(
      'eliminaciones_pendientes',
      where: 'mantenimiento_id = ? AND vehiculo_id = ?',
      whereArgs: [mantenimientoId, vehiculoId],
    );
  }

  // Eliminar localmente y registrar la operación pendiente.
  Future<void> eliminar(
    String mantenimientoId,
    String vehiculoId,
  ) async {
    final db = await abrir();

    await db.transaction((txn) async {
      await txn.insert(
        'eliminaciones_pendientes',
        {
          'mantenimiento_id': mantenimientoId,
          'vehiculo_id': vehiculoId,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      await txn.delete(
        'mantenimientos',
        where: 'id = ? AND vehiculo_id = ?',
        whereArgs: [mantenimientoId, vehiculoId],
      );
    });
  }

  Future<void> cerrar() async {
    await _database?.close();
    _database = null;
  }
}
