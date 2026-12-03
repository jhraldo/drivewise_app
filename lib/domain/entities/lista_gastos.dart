import 'gasto.dart';

class ListaGastos {
  const ListaGastos(this.gastos, {this.desdeElTelefono = false});

  final List<Gasto> gastos;

  // Indica que los datos proceden de la caché local.
  final bool desdeElTelefono;
}
