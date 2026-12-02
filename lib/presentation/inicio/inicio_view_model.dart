import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/lista_vehiculos.dart';
import '../../domain/entities/vehiculo.dart';
import '../../domain/usecases/observar_vehiculos.dart';

// Estado de la pantalla de inicio: la lista de vehículos del usuario.
// Se crea una sola vez en main.dart. La pantalla llama a cargar() al abrirse
// (cada vez que alguien inicia sesión) y a detener() al cerrarse.
class InicioViewModel extends ChangeNotifier {
  InicioViewModel({required ObservarVehiculos observar}) : _observar = observar;

  final ObservarVehiculos _observar;
  StreamSubscription<ListaVehiculos>? _suscripcion;
  bool _cerrado = false;

  List<Vehiculo> vehiculos = [];
  bool cargando = true;
  String? error;

  // true cuando la lista viene de lo guardado en el teléfono y no del
  // servidor (por ejemplo, sin conexión). La pantalla muestra un aviso.
  bool desdeElTelefono = false;

  void cargar() {
    _suscripcion?.cancel();
    cargando = true;
    error = null;
    _notificar();

    _suscripcion = _observar().listen(
      (lista) {
        vehiculos = lista.vehiculos;
        desdeElTelefono = lista.desdeElTelefono;
        cargando = false;
        error = null;
        _notificar();
      },
      onError: (_) {
        cargando = false;
        error =
            'Ocurrió un problema al consultar la información. Inténtalo nuevamente.';
        _notificar();
      },
    );
  }

  void detener() {
    _suscripcion?.cancel();
    _suscripcion = null;
    vehiculos = [];
  }

  void _notificar() {
    if (!_cerrado) notifyListeners();
  }

  @override
  void dispose() {
    _cerrado = true;
    _suscripcion?.cancel();
    super.dispose();
  }
}
