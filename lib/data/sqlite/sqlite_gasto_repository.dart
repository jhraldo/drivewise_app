
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class SqliteGastoRepository {
  SqliteGastoRepository(this._db);

  final Database _db;

  static Future<SqliteGastoRepository> abrir() async {
    final ruta = join(
      await getDatabasesPath(),
      'drivewise_gastos.db',
    );

    final db = await openDatabase(
      ruta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE gastos (
            id TEXT PRIMARY KEY,
            categoria TEXT NOT NULL,
            descripcion TEXT NOT NULL,
            fecha TEXT NOT NULL,
            kilometraje INTEGER NOT NULL,
            valor REAL NOT NULL,
            proveedor TEXT NOT NULL,
            notas TEXT NOT NULL,
            pendiente_sincronizacion INTEGER NOT NULL DEFAULT 0
          )
        ''');
      },
    );

    return SqliteGastoRepository(db);
  }

  // Guardar un gasto localmente, pendiente de sincronización.
  Future<void> guardar(Map<String, dynamic> gasto) async {
    await _db.insert(
      'gastos',
      {
        'id': gasto['id'],
        'categoria': gasto['categoria'],
        'descripcion': gasto['descripcion'],
        'fecha': gasto['fecha'] is DateTime
            ? (gasto['fecha'] as DateTime).toIso8601String()
            : gasto['fecha'].toString(),
        'kilometraje': gasto['kilometraje'],
        'valor': gasto['valor'],
        'proveedor': gasto['proveedor'],
        'notas': gasto['notas'],
        'pendiente_sincronizacion': 1,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Guardar o actualizar una copia confirmada recibida de Firestore.
  Future<void> guardarDesdeFirestore(
    Map<String, dynamic> gasto,
  ) async {
    final id = gasto['id']?.toString();

    if (id == null || id.isEmpty) return;

    final fecha = gasto['fecha'];

    await _db.insert(
      'gastos',
      {
        'id': id,
        'categoria': gasto['categoria'] ?? 'Otros',
        'descripcion': gasto['descripcion'] ?? '',
        'fecha': fecha is DateTime
            ? fecha.toIso8601String()
            : fecha.toString(),
        'kilometraje': gasto['kilometraje'] ?? 0,
        'valor': gasto['valor'] ?? 0,
        'proveedor': gasto['proveedor'] ?? '',
        'notas': gasto['notas'] ?? '',
        'pendiente_sincronizacion': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Consultar todos los gastos locales.
  Future<List<Map<String, Object?>>> obtenerTodos() async {
    return _db.query(
      'gastos',
      orderBy: 'fecha DESC',
    );
  }

  // Consultar gastos pendientes de sincronización.
  Future<List<Map<String, Object?>>> obtenerPendientes() async {
    return _db.query(
      'gastos',
      where: 'pendiente_sincronizacion = ?',
      whereArgs: [1],
      orderBy: 'fecha ASC',
    );
  }

  // Marcar un gasto como sincronizado.
  Future<void> marcarComoSincronizado(String id) async {
    await _db.update(
      'gastos',
      {'pendiente_sincronizacion': 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Eliminar un gasto local.
  Future<void> eliminar(String id) async {
    await _db.delete(
      'gastos',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Cerrar la conexión.
  Future<void> cerrar() async {
    await _db.close();
  }
}
