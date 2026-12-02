import 'dart:async';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../domain/entities/lista_vehiculos.dart';
import '../../domain/repositories/vehiculos_repository.dart';
import '../dtos/vehiculo_dto.dart';

// Fuente local de vehículos. Cumple el mismo contrato que
// FirestoreVehiculosRepository, por eso main.dart puede usar una u otra.
class SqliteVehiculoRepository implements VehiculosRepository {
  Database? _database;

  // Avisa a observar() cada vez que cambia la tabla. Es static para que
  // todas las instancias (Inicio, Mi vehículo) compartan los avisos.
  static final _cambios = StreamController<void>.broadcast();

  @override
  Stream<ListaVehiculos> observar() async* {
    yield await _leer();
    await for (final _ in _cambios.stream) {
      yield await _leer();
    }
  }

  Future<ListaVehiculos> _leer() async {
    final filas = await obtenerTodos();
    return ListaVehiculos(
      filas.map((fila) => VehiculoDto.desdeFila(fila).aEntidad()).toList(),
      desdeElTelefono: true,
    );
  }

  Future<Database> abrir() async {
    if (_database != null) return _database!;

    final ruta = join(
      await getDatabasesPath(),
      'drivewise_vehiculos.db',
    );

    _database = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE vehiculos (
            id TEXT PRIMARY KEY,
            tipo TEXT NOT NULL,
            marca TEXT NOT NULL,
            modelo TEXT NOT NULL,
            anio INTEGER NOT NULL,
            placa TEXT NOT NULL,
            color TEXT NOT NULL,
            kilometraje INTEGER NOT NULL,
            cilindraje TEXT NOT NULL,
            combustible TEXT NOT NULL,
            transmision TEXT NOT NULL,
            ciudad TEXT NOT NULL,
            pendiente_sincronizacion INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> guardar(Map<String, dynamic> vehiculo) async {
    final db = await abrir();

    await db.insert(
      'vehiculos',
      {
        ...vehiculo,
        'pendiente_sincronizacion': 1,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _cambios.add(null);
  }

  Future<void> guardarDesdeFirestore(
    Map<String, dynamic> vehiculo,
  ) async {
    final db = await abrir();

    await db.insert(
      'vehiculos',
      {
        ...vehiculo,
        'pendiente_sincronizacion': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    _cambios.add(null);
  }

  Future<List<Map<String, dynamic>>> obtenerTodos() async {
    final db = await abrir();

    return db.query(
      'vehiculos',
      orderBy: 'marca ASC, modelo ASC',
    );
  }

  Future<List<Map<String, dynamic>>> obtenerPendientes() async {
    final db = await abrir();

    return db.query(
      'vehiculos',
      where: 'pendiente_sincronizacion = ?',
      whereArgs: [1],
    );
  }

  Future<void> marcarComoSincronizado(String id) async {
    final db = await abrir();

    await db.update(
      'vehiculos',
      {'pendiente_sincronizacion': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
    _cambios.add(null);
  }

  Future<void> eliminar(String id) async {
    final db = await abrir();

    await db.delete(
      'vehiculos',
      where: 'id = ?',
      whereArgs: [id],
    );
    _cambios.add(null);
  }

  Future<void> cerrar() async {
    await _database?.close();
    _database = null;
  }
}
