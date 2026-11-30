import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/usuario.dart';
import '../../domain/repositories/cuenta_repository.dart';

class FirebaseCuentaRepository implements CuentaRepository {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  @override
  Stream<Usuario?> sesion() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;

      final correo = user.email ?? '';

      // Primero el nombre del perfil (usuarios/{uid}); si no hay, el de la
      // cuenta o la parte del correo antes de la @.
      final nombre = await _nombreDelPerfil(user.uid) ??
          _primeraPalabra(user.displayName) ??
          (correo.isNotEmpty ? correo.split('@').first : 'Usuario');

      return Usuario(correo, nombre);
    });
  }

  // Al registrarse, el perfil se guarda justo después de crear la cuenta,
  // por eso se espera a que el documento exista (máximo 5 segundos).
  Future<String?> _nombreDelPerfil(String uid) async {
    try {
      final perfil = await _db
          .collection('usuarios')
          .doc(uid)
          .snapshots()
          .firstWhere((documento) => documento.exists)
          .timeout(const Duration(seconds: 5));

      return _primeraPalabra(perfil.data()?['nombre']?.toString());
    } catch (_) {
      return null;
    }
  }

  String? _primeraPalabra(String? texto) {
    final limpio = texto?.trim() ?? '';
    return limpio.isEmpty ? null : limpio.split(' ').first;
  }

  @override
  Future<void> salir() => _auth.signOut();
}
