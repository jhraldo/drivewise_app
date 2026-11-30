// Vehículo del usuario. Dart puro: sin Flutter ni Firebase.
// Las conversiones a Firestore y SQLite están en data/dtos/vehiculo_dto.dart.
class Vehiculo {
  final String id;
  final String tipo;
  final String marca;
  final String modelo;
  final int anio;
  final String placa;
  final String color;
  final int kilometraje;
  final String cilindraje;
  final String combustible;
  final String transmision;
  final String ciudad;

  const Vehiculo({
    this.id = '',
    required this.tipo,
    required this.marca,
    required this.modelo,
    required this.anio,
    required this.placa,
    required this.color,
    required this.kilometraje,
    required this.cilindraje,
    required this.combustible,
    required this.transmision,
    required this.ciudad,
  });
}
