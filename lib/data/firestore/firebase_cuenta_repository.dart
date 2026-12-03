import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../domain/entities/usuario.dart';
import '../../domain/repositories/cuenta_repository.dart';

class FirebaseCuentaRepository implements CuentaRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  final FlutterSecureStorage _almacen =
      const FlutterSecureStorage();

  @override
  Stream<Usuario?> sesion() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) {
        await _borrarToken();
        return null;
      }

      await _guardarToken(user);

      final correo = user.email ?? '';

      final nombre = await _nombreDelPerfil(user.uid) ??
          _primeraPalabra(user.displayName) ??
          (correo.isNotEmpty ? correo.split('@').first : 'Usuario');

      return Usuario(correo, nombre);
    });
  }

  @override
  Future<void> iniciarSesion({
    required String correo,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: correo,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw CuentaException(e.code);
    }
  }

  @override
  Future<void> registrar({
    required String nombre,
    required String correo,
    required String password,
  }) async {
    try {
      final resultado = await _auth.createUserWithEmailAndPassword(
        email: correo,
        password: password,
      );

      final usuario = resultado.user;

      if (usuario == null) {
        throw const CuentaException('user-not-created');
      }

      await _db.collection('usuarios').doc(usuario.uid).set({
        'uid': usuario.uid,
        'nombre': nombre,
        'correo': correo,
        'fechaRegistro': FieldValue.serverTimestamp(),
      });
    } on FirebaseAuthException catch (e) {
      throw CuentaException(e.code);
    } on FirebaseException catch (e) {
      throw CuentaException(
        e.code == 'permission-denied'
            ? 'profile-permission-denied'
            : 'profile-save-failed',
      );
    }
  }

  @override
  Future<void> recuperarPassword({
    required String correo,
  }) async {
    try {
      await _auth.sendPasswordResetEmail(email: correo);
    } on FirebaseAuthException catch (e) {
      throw CuentaException(e.code);
    }
  }

  @override
  Future<void> salir() async {
    await _auth.signOut();
  }

  Future<String?> _nombreDelPerfil(String uid) async {
    try {
      final perfil = await _db
          .collection('usuarios')
          .doc(uid)
          .snapshots()
          .firstWhere((documento) => documento.exists)
          .timeout(const Duration(seconds: 5));

      return _primeraPalabra(
        perfil.data()?['nombre']?.toString(),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _guardarToken(User user) async {
    try {
      final token = await user.getIdToken();

      if (token != null) {
        await _almacen.write(
          key: 'token',
          value: token,
        );
      }
    } catch (_) {
      // La sesión puede continuar aunque falle el almacenamiento del token.
    }
  }

  Future<void> _borrarToken() async {
    try {
      await _almacen.delete(key: 'token');
    } catch (_) {
      // No se interrumpe el cierre de sesión por este error.
    }
  }

  String? _primeraPalabra(String? texto) {
    final limpio = texto?.trim() ?? '';

    return limpio.isEmpty ? null : limpio.split(' ').first;
  }
}