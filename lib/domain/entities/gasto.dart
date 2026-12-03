class Gasto {
  final String id;
  final String categoria;
  final String descripcion;
  final DateTime fecha;
  final int kilometraje;
  final double valor;
  final String proveedor;
  final String notas;

  const Gasto({
    this.id = '',
    required this.categoria,
    required this.descripcion,
    required this.fecha,
    required this.kilometraje,
    required this.valor,
    required this.proveedor,
    required this.notas,
  });
}
