import 'dart:async';

import 'package:flutter/foundation.dart';

import '../../domain/entities/usuario.dart';
import '../../domain/repositories/cuenta_repository.dart';

// Coordina las operaciones de autenticación y mantiene
// el estado de la sesión del usuario.
class CuentaViewModel extends ChangeNotifier {
  CuentaViewModel(this._repository) {
    _suscripcion = _repository.sesion().listen(
      (actual) {
        usuario = actual;
        cargando = false;
        _notificar();
      },
      onError: (_) {
        cargando = false;
        error = 'No fue posible consultar la sesión.';
        _notificar();
      },
    );
  }

  final CuentaRepository _repository;

  late final StreamSubscription<Usuario?> _suscripcion;

  bool _cerrado = false;

  Usuario? usuario;
  bool cargando = true;
  String? error;

  Future<void> iniciarSesion({
    required String correo,
    required String password,
  }) {
    return _repository.iniciarSesion(
      correo: correo,
      password: password,
    );
  }

  Future<void> registrar({
    required String nombre,
    required String correo,
    required String password,
  }) {
    return _repository.registrar(
      nombre: nombre,
      correo: correo,
      password: password,
    );
  }

  Future<void> recuperarPassword({
    required String correo,
  }) {
    return _repository.recuperarPassword(
      correo: correo,
    );
  }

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
    if (!_cerrado) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _cerrado = true;
    _suscripcion.cancel();
    super.dispose();
  }
}