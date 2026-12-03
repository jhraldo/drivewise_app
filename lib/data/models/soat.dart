
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/soat.dart' as domain;

class SoatModel extends domain.Soat {
  const SoatModel({
    super.vehiculoId,
    required super.fechaExpedicion,
    required super.fechaVencimiento,
    required super.aseguradora,
    required super.numeroPoliza,
    required super.recordatorioActivo,
  });

  factory SoatModel.fromEntity(domain.Soat soat) {
    return SoatModel(
      vehiculoId: soat.vehiculoId,
      fechaExpedicion: soat.fechaExpedicion,
      fechaVencimiento: soat.fechaVencimiento,
      aseguradora: soat.aseguradora,
      numeroPoliza: soat.numeroPoliza,
      recordatorioActivo: soat.recordatorioActivo,
    );
  }

  factory SoatModel.fromMap(Map<String, dynamic> data) {
    return SoatModel(
      vehiculoId: data['vehiculoId'] as String?,
      fechaExpedicion: _fechaDesdeFirestore(data['fechaExpedicion']),
      fechaVencimiento: _fechaDesdeFirestore(data['fechaVencimiento']),
      aseguradora: data['aseguradora'] as String? ?? '',
      numeroPoliza: data['numeroPoliza'] as String? ?? '',
      recordatorioActivo: data['recordatorioActivo'] as bool? ?? true,
    );
  }

  factory SoatModel.fromSqliteMap(Map<String, Object?> fila) {
    return SoatModel(
      vehiculoId: fila['vehiculo_id'] as String?,
      fechaExpedicion: DateTime.parse(fila['fecha_expedicion'] as String),
      fechaVencimiento: DateTime.parse(fila['fecha_vencimiento'] as String),
      aseguradora: fila['aseguradora'] as String,
      numeroPoliza: fila['numero_poliza'] as String,
      recordatorioActivo: (fila['recordatorio_activo'] as int) == 1,
    );
  }

  static DateTime _fechaDesdeFirestore(dynamic valor) {
    if (valor is Timestamp) return valor.toDate();
    if (valor is DateTime) return valor;
    if (valor is String) return DateTime.parse(valor);
    throw const FormatException('Fecha de SOAT no válida.');
  }

  Map<String, dynamic> toFirestoreMap() => {
        if (vehiculoId != null) 'vehiculoId': vehiculoId,
        'fechaExpedicion': Timestamp.fromDate(fechaExpedicion),
        'fechaVencimiento': Timestamp.fromDate(fechaVencimiento),
        'aseguradora': aseguradora,
        'numeroPoliza': numeroPoliza,
        'recordatorioActivo': recordatorioActivo,
      };

  Map<String, Object?> toSqliteMap() => {
        'vehiculo_id': vehiculoId,
        'fecha_expedicion': fechaExpedicion.toIso8601String(),
        'fecha_vencimiento': fechaVencimiento.toIso8601String(),
        'aseguradora': aseguradora,
        'numero_poliza': numeroPoliza,
        'recordatorio_activo': recordatorioActivo ? 1 : 0,
      };
}
