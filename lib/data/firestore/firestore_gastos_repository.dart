import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/gasto.dart';
import '../../domain/entities/lista_gastos.dart';
import '../dtos/gasto_dto.dart';

// Acceso a Firestore para consultar y guardar gastos.
// Esta clase no contiene código de interfaz.
class FirestoreGastosRepository {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _coleccion {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw StateError('No hay una sesión iniciada.');
    }

    return _db.collection('usuarios').doc(usuario.uid).collection('gastos');
  }

  // Escuchar los gastos y conocer si vienen de la caché.
  Stream<ListaGastos> observar() {
    return _coleccion.snapshots(includeMetadataChanges: true).map((consulta) {
      final gastos = consulta.docs.map((documento) {
        return GastoDto.desdeFirestore(documento).aEntidad();
      }).toList();

      return ListaGastos(
        gastos,
        desdeElTelefono: consulta.metadata.isFromCache,
      );
    });
  }

  // Guardar un gasto en Firestore utilizando su ID.
  Future<void> guardar(Gasto gasto) async {
    await _coleccion.doc(gasto.id).set(GastoDto(gasto).aFirestore());
  }

  // Eliminar un gasto de Firestore.
  Future<void> eliminar(String gastoId) async {
    await _coleccion.doc(gastoId).delete();
  }
}
