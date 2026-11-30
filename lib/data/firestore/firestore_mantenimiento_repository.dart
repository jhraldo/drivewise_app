
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/mantenimiento.dart';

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

    return consulta.docs.map((doc) {
      return Mantenimiento.fromMap({
        ...doc.data(),
        'id': doc.id,
        'vehiculo_id': vehiculoId,
        'pendiente_sincronizacion': 0,
      });
    }).toList();
  }

  // Guardar un mantenimiento en Firestore.
  Future<void> guardar(Mantenimiento mantenimiento) async {
    await _coleccion(mantenimiento.vehiculoId)
        .doc(mantenimiento.id)
        .set({
      'tipo': mantenimiento.tipo,
      'descripcion': mantenimiento.descripcion,
      'fecha': mantenimiento.fecha,
      'kilometraje': mantenimiento.kilometraje,
      'costo': mantenimiento.costo,
      'taller': mantenimiento.taller,
    });
  }

  // Actualizar un mantenimiento existente.
  Future<void> actualizar(Mantenimiento mantenimiento) async {
    await _coleccion(mantenimiento.vehiculoId)
        .doc(mantenimiento.id)
        .update({
      'tipo': mantenimiento.tipo,
      'descripcion': mantenimiento.descripcion,
      'fecha': mantenimiento.fecha,
      'kilometraje': mantenimiento.kilometraje,
      'costo': mantenimiento.costo,
      'taller': mantenimiento.taller,
    });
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
