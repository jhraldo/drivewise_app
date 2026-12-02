import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/lista_vehiculos.dart';
import '../../domain/repositories/vehiculos_repository.dart';
import '../dtos/vehiculo_dto.dart';

class FirestoreVehiculosRepository implements VehiculosRepository {
  final _auth = FirebaseAuth.instance;
  final _db = FirebaseFirestore.instance;

  @override
  Stream<ListaVehiculos> observar() {
    final usuario = _auth.currentUser;

    if (usuario == null) return Stream.value(const ListaVehiculos([]));

    // includeMetadataChanges avisa también cuando cambia el origen de los
    // datos (caché del teléfono o servidor), sin que cambien los vehículos.
    return _db
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('vehiculos')
        .snapshots(includeMetadataChanges: true)
        .map(
          (consulta) => ListaVehiculos(
            consulta.docs
                .map((doc) => VehiculoDto.desdeFirestore(doc).aEntidad())
                .toList(),
            desdeElTelefono: consulta.metadata.isFromCache,
          ),
        );
  }
}
