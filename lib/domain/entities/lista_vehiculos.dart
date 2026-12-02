import 'vehiculo.dart';

// Lo que entrega cualquier fuente de vehículos (nube o teléfono).
class ListaVehiculos {
  const ListaVehiculos(this.vehiculos, {this.desdeElTelefono = false});

  final List<Vehiculo> vehiculos;

  // true cuando los datos no vienen del servidor sino de lo guardado
  // en el teléfono (por ejemplo, porque no hay conexión).
  final bool desdeElTelefono;
}
