
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/soat.dart';

class SqliteSoatRepository {
  Database? _database;

  Future<Database> abrir() async {
    if (_database != null) return _database!;

    final ruta = join(
      await getDatabasesPath(),
      'drivewise_soat.db',
    );

    _database = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE soat (
            id TEXT PRIMARY KEY,
            vehiculo_id TEXT,
            fecha_expedicion TEXT NOT NULL,
            fecha_vencimiento TEXT NOT NULL,
            aseguradora TEXT NOT NULL,
            numero_poliza TEXT NOT NULL,
            recordatorio_activo INTEGER NOT NULL DEFAULT 1,
            pendiente_sincronizacion INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );

    return _database!;
  }

  // Guardar localmente y marcar como pendiente.
  Future<void> guardar(Soat soat) async {
    final db = await abrir();

    await db.insert(
      'soat',
      {
        'id': soat.vehiculoId ?? 'global',
        ...soat.toSqliteMap(),
        'pendiente_sincronizacion': 1,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Guardar información recibida desde Firestore.
  Future<void> guardarDesdeFirestore(Soat soat) async {
    final db = await abrir();

    await db.insert(
      'soat',
      {
        'id': soat.vehiculoId ?? 'global',
        ...soat.toSqliteMap(),
        'pendiente_sincronizacion': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Obtener el SOAT global.
  Future<Soat?> obtener() async {
    final db = await abrir();

    final resultado = await db.query(
      'soat',
      where: 'id = ?',
      whereArgs: ['global'],
      limit: 1,
    );

    if (resultado.isEmpty) return null;

    return Soat.fromSqliteMap(resultado.first);
  }

  // Obtener el SOAT de un vehículo.
  Future<Soat?> obtenerPorVehiculo(String vehiculoId) async {
    final db = await abrir();

    final resultado = await db.query(
      'soat',
      where: 'vehiculo_id = ?',
      whereArgs: [vehiculoId],
      limit: 1,
    );

    if (resultado.isEmpty) return null;

    return Soat.fromSqliteMap(resultado.first);
  }

  // Obtener todos los registros.
  Future<List<Soat>> obtenerTodos() async {
    final db = await abrir();

    final resultado = await db.query('soat');

    return resultado
        .map((fila) => Soat.fromSqliteMap(fila))
        .toList();
  }

  // Obtener registros pendientes de sincronización.
  Future<List<Soat>> obtenerPendientes() async {
    final db = await abrir();

    final resultado = await db.query(
      'soat',
      where: 'pendiente_sincronizacion = ?',
      whereArgs: [1],
    );

    return resultado
        .map((fila) => Soat.fromSqliteMap(fila))
        .toList();
  }

  // Marcar como sincronizado.
  Future<void> marcarComoSincronizado(String? vehiculoId) async {
    final db = await abrir();

    await db.update(
      'soat',
      {'pendiente_sincronizacion': 0},
      where: 'id = ?',
      whereArgs: [vehiculoId ?? 'global'],
    );
  }

  // Eliminar un registro.
  Future<void> eliminar(String? vehiculoId) async {
    final db = await abrir();

    await db.delete(
      'soat',
      where: 'id = ?',
      whereArgs: [vehiculoId ?? 'global'],
    );
  }

  Future<void> cerrar() async {
    await _database?.close();
    _database = null;
  }
}
