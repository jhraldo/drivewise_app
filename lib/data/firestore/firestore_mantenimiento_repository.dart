
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/mantenimiento.dart';
import '../dtos/mantenimiento_dto.dart';

class FirestoreMantenimientoRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> _coleccion(
    String vehiculoId,
  ) {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw StateError('No hay una sesión iniciada.');
    }

    return _db
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('vehiculos')
        .doc(vehiculoId)
        .collection('mantenimientos');
  }

  // Consultar mantenimientos de un vehículo.
  Future<List<Mantenimiento>> obtenerPorVehiculo(
    String vehiculoId,
  ) async {
    final consulta = await _coleccion(vehiculoId)
        .orderBy('fecha', descending: true)
        .get();

    return consulta.docs
        .map((doc) => MantenimientoDto.desdeFirestore(doc, vehiculoId).aEntidad())
        .toList();
  }

  // Guardar un mantenimiento en Firestore.
  Future<void> guardar(Mantenimiento mantenimiento) async {
    await _coleccion(mantenimiento.vehiculoId)
        .doc(mantenimiento.id)
        .set(MantenimientoDto(mantenimiento).aFirestore());
  }

  // Actualizar un mantenimiento existente.
  Future<void> actualizar(Mantenimiento mantenimiento) async {
    await _coleccion(mantenimiento.vehiculoId)
        .doc(mantenimiento.id)
        .update(MantenimientoDto(mantenimiento).aFirestore());
  }

  // Eliminar un mantenimiento de Firestore.
  Future<void> eliminar(
    String mantenimientoId,
    String vehiculoId,
  ) async {
    await _coleccion(vehiculoId)
        .doc(mantenimientoId)
        .delete();
  }
}
