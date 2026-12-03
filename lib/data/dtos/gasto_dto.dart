import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/gasto.dart';

// Convierte los datos de Firestore y SQLite
// a la entidad Gasto y viceversa.
class GastoDto {
  const GastoDto(this.gasto);

  final Gasto gasto;

  factory GastoDto.desdeFirestore(DocumentSnapshot<Map<String, dynamic>> doc) {
    return GastoDto._desdeDatos(doc.id, doc.data() ?? {});
  }

  factory GastoDto.desdeFila(Map<String, Object?> fila) {
    return GastoDto._desdeDatos(fila['id']?.toString() ?? '', fila);
  }

  factory GastoDto._desdeDatos(String id, Map<String, dynamic> datos) {
    final fechaDato = datos['fecha'];

    DateTime fecha;

    if (fechaDato is Timestamp) {
      fecha = fechaDato.toDate();
    } else if (fechaDato is DateTime) {
      fecha = fechaDato;
    } else {
      fecha = DateTime.tryParse(fechaDato?.toString() ?? '') ?? DateTime.now();
    }

    return GastoDto(
      Gasto(
        id: id,
        categoria: datos['categoria']?.toString() ?? 'Otros',
        descripcion: datos['descripcion']?.toString() ?? '',
        fecha: fecha,
        kilometraje: (datos['kilometraje'] as num?)?.toInt() ?? 0,
        valor: (datos['valor'] as num?)?.toDouble() ?? 0,
        proveedor: datos['proveedor']?.toString() ?? '',
        notas: datos['notas']?.toString() ?? '',
      ),
    );
  }

  Gasto aEntidad() => gasto;

  // Datos para guardar en Firestore.
  Map<String, dynamic> aFirestore() {
    return {
      'categoria': gasto.categoria,
      'descripcion': gasto.descripcion,
      'fecha': Timestamp.fromDate(gasto.fecha),
      'kilometraje': gasto.kilometraje,
      'valor': gasto.valor,
      'proveedor': gasto.proveedor,
      'notas': gasto.notas,
      'fechaRegistro': FieldValue.serverTimestamp(),
    };
  }

  // Datos para guardar en SQLite.
  Map<String, dynamic> aFila() {
    return {
      'id': gasto.id,
      'categoria': gasto.categoria,
      'descripcion': gasto.descripcion,
      'fecha': gasto.fecha.toIso8601String(),
      'kilometraje': gasto.kilometraje,
      'valor': gasto.valor,
      'proveedor': gasto.proveedor,
      'notas': gasto.notas,
    };
  }
}
