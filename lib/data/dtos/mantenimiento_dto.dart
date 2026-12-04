import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/mantenimiento.dart';

// Traduce entre el mantenimiento del dominio y los datos de SQLite o Firestore.
class MantenimientoDto {
  const MantenimientoDto(this.mantenimiento);

  final Mantenimiento mantenimiento;

  // Fila de la tabla 'mantenimientos' de SQLite.
  factory MantenimientoDto.desdeFila(Map<String, dynamic> fila) {
    return MantenimientoDto(
      Mantenimiento(
        id: fila['id'].toString(),
        vehiculoId: fila['vehiculo_id'].toString(),
        tipo: fila['tipo'].toString(),
        descripcion: fila['descripcion'].toString(),
        fecha: fila['fecha'].toString(),
        kilometraje: (fila['kilometraje'] as num).toInt(),
        costo: (fila['costo'] as num).toDouble(),
        taller: fila['taller']?.toString() ?? '',
        pendienteSincronizacion: (fila['pendiente_sincronizacion'] ?? 0) == 1,
      ),
    );
  }

  // Documento de usuarios/{uid}/vehiculos/{vehiculoId}/mantenimientos.
  factory MantenimientoDto.desdeFirestore(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
    String vehiculoId,
  ) {
    return MantenimientoDto.desdeFila({
      ...doc.data(),
      'id': doc.id,
      'vehiculo_id': vehiculoId,
      'pendiente_sincronizacion': 0,
    });
  }

  Mantenimiento aEntidad() => mantenimiento;

  // Fila para guardar en SQLite.
  Map<String, dynamic> aFila() {
    return {
      'id': mantenimiento.id,
      'vehiculo_id': mantenimiento.vehiculoId,
      'tipo': mantenimiento.tipo,
      'descripcion': mantenimiento.descripcion,
      'fecha': mantenimiento.fecha,
      'kilometraje': mantenimiento.kilometraje,
      'costo': mantenimiento.costo,
      'taller': mantenimiento.taller,
      'pendiente_sincronizacion': mantenimiento.pendienteSincronizacion ? 1 : 0,
    };
  }

  // Mapa para guardar en Firestore.
  Map<String, dynamic> aFirestore() {
    return {
      'tipo': mantenimiento.tipo,
      'descripcion': mantenimiento.descripcion,
      'fecha': mantenimiento.fecha,
      'kilometraje': mantenimiento.kilometraje,
      'costo': mantenimiento.costo,
      'taller': mantenimiento.taller,
    };
  }
}
