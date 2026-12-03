import '../entities/lista_gastos.dart';
import '../entities/gasto.dart';

abstract interface class GastosRepository {
  Stream<ListaGastos> observar();

  Future<void> guardar(Gasto gasto);

  Future<void> sincronizarPendientes();
}
