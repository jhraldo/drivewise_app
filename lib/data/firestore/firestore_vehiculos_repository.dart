import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/vehiculo.dart';
import '../../domain/repositories/vehiculos_repository.dart';
import '../dtos/vehiculo_dto.dart';

class FirestoreVehiculosRepository implements VehiculosRepository {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  @override
  Stream<List<Vehiculo>> observar() {
    final usuario = _auth.currentUser;

    if (usuario == null) return Stream.value(const []);

    return _db
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('vehiculos')
        .snapshots()
        .map(
          (consulta) => consulta.docs
              .map((doc) => VehiculoDto.desdeFirestore(doc).aEntidad())
              .toList(),
        );
  }
}
