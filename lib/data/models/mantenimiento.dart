
class Mantenimiento {
  final String id;
  final String vehiculoId;
  final String tipo;
  final String descripcion;
  final String fecha;
  final int kilometraje;
  final double costo;
  final String taller;
  final bool pendienteSincronizacion;

  const Mantenimiento({
    required this.id,
    required this.vehiculoId,
    required this.tipo,
    required this.descripcion,
    required this.fecha,
    required this.kilometraje,
    required this.costo,
    required this.taller,
    this.pendienteSincronizacion = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'vehiculo_id': vehiculoId,
      'tipo': tipo,
      'descripcion': descripcion,
      'fecha': fecha,
      'kilometraje': kilometraje,
      'costo': costo,
      'taller': taller,
      'pendiente_sincronizacion':
          pendienteSincronizacion ? 1 : 0,
    };
  }

  factory Mantenimiento.fromMap(Map<String, dynamic> map) {
    return Mantenimiento(
      id: map['id'].toString(),
      vehiculoId: map['vehiculo_id'].toString(),
      tipo: map['tipo'].toString(),
      descripcion: map['descripcion'].toString(),
      fecha: map['fecha'].toString(),
      kilometraje: (map['kilometraje'] as num).toInt(),
      costo: (map['costo'] as num).toDouble(),
      taller: map['taller']?.toString() ?? '',
      pendienteSincronizacion:
          (map['pendiente_sincronizacion'] ?? 0) == 1,
    );
  }
}
