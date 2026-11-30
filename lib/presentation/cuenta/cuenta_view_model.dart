import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/usuario.dart';
import '../../domain/repositories/cuenta_repository.dart';

// Guarda el estado de la sesión. main.dart lo usa para decidir
// si se muestra el login o la pantalla de inicio.
class CuentaViewModel extends ChangeNotifier {
  CuentaViewModel(this._repository) {
    _suscripcion = _repository.sesion().listen((actual) {
      usuario = actual;
      cargando = false;
      _notificar();
    });
  }

  final CuentaRepository _repository;
  late final StreamSubscription<Usuario?> _suscripcion;
  bool _cerrado = false;

  Usuario? usuario;
  bool cargando = true;
  String? error;

  Future<void> salir() async {
    try {
      await _repository.salir();
      error = null;
    } catch (_) {
      error = 'No fue posible cerrar la sesión.';
    }
    _notificar();
  }

  void _notificar() {
    if (!_cerrado) notifyListeners();
  }

  @override
  void dispose() {
    _cerrado = true;
    _suscripcion.cancel();
    super.dispose();
  }
}
