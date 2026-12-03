import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/lista_vehiculos.dart';
import '../../domain/entities/vehiculo.dart';
import '../../domain/repositories/vehiculos_repository.dart';
import '../dtos/vehiculo_dto.dart';

class FirestoreVehiculosRepository implements VehiculosRepository {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Consultar y observar los vehículos del usuario autenticado.
  @override
  Stream<ListaVehiculos> observar() {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      return Stream.value(const ListaVehiculos([]));
    }

    return _db
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('vehiculos')
        .snapshots(includeMetadataChanges: true)
        .map(
          (consulta) => ListaVehiculos(
            consulta.docs
                .map(
                  (doc) => VehiculoDto.desdeFirestore(doc).aEntidad(),
                )
                .toList(),
            desdeElTelefono: consulta.metadata.isFromCache,
          ),
        );
  }

  // Guardar un vehículo en Firestore utilizando su ID.
  Future<void> guardar(Vehiculo vehiculo) async {
    final usuario = _auth.currentUser;

    if (usuario == null) {
      throw StateError('No hay una sesión iniciada.');
    }

    if (vehiculo.id.isEmpty) {
      throw ArgumentError('El vehículo debe tener un ID válido.');
    }

    await _db
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('vehiculos')
        .doc(vehiculo.id)
        .set(
          VehiculoDto(vehiculo).aFirestore(),
        );
  }
}