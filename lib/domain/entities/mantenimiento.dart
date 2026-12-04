// Mantenimiento de un vehículo. Dart puro: sin Flutter, Firebase ni SQLite.
// Las conversiones a Firestore y SQLite están en
// data/dtos/mantenimiento_dto.dart.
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
}
