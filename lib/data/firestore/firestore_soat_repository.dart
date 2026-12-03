
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../domain/entities/soat.dart';
import '../../domain/repositories/soat_repository.dart';
import '../models/soat.dart';

class FirestoreSoatRepository implements SoatRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  FirestoreSoatRepository({
    FirebaseFirestore? firestore,
    FirebaseAuth? auth,
  })  : firestore = firestore ?? FirebaseFirestore.instance,
        auth = auth ?? FirebaseAuth.instance;

  CollectionReference<Map<String, dynamic>> get _documentos {
    final usuario = auth.currentUser;

    if (usuario == null) {
      throw Exception('No hay una sesión activa.');
    }

    return firestore
        .collection('usuarios')
        .doc(usuario.uid)
        .collection('documentos');
  }

  @override
  Future<Soat?> obtener() async {
    final documento = await _documentos.doc('soat').get();

    if (!documento.exists || documento.data() == null) {
      return null;
    }

    return SoatModel.fromMap(documento.data()!);
  }

  @override
  Future<Soat?> obtenerPorVehiculo(String vehiculoId) async {
    final soat = await obtener();

    if (soat?.vehiculoId != vehiculoId) return null;

    return soat;
  }

  @override
  Future<List<Soat>> obtenerTodos() async {
    final soat = await obtener();

    return soat == null ? [] : [soat];
  }

  @override
  Future<void> guardar(Soat soat) async {
    final modelo = SoatModel.fromEntity(soat);

    await _documentos.doc('soat').set(
          modelo.toFirestoreMap(),
          SetOptions(merge: true),
        );
  }

  @override
  Future<void> eliminar(String? vehiculoId) async {
    final soat = await obtener();

    if (soat == null) return;

    if (soat.vehiculoId != vehiculoId) return;

    await _documentos.doc('soat').delete();
  }
}
