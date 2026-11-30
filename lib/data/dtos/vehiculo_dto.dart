import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/vehiculo.dart';

// Traduce entre el vehículo del dominio y los datos de Firestore o SQLite.
class VehiculoDto {
  const VehiculoDto(this.vehiculo);

  final Vehiculo vehiculo;

  factory VehiculoDto.desdeFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    return VehiculoDto._desdeDatos(doc.id, doc.data() ?? {});
  }

  factory VehiculoDto.desdeFila(Map<String, dynamic> fila) {
    return VehiculoDto._desdeDatos(fila['id'].toString(), fila);
  }

  factory VehiculoDto._desdeDatos(String id, Map<String, dynamic> datos) {
    return VehiculoDto(
      Vehiculo(
        id: id,
        tipo: datos['tipo'] ?? '',
        marca: datos['marca'] ?? '',
        modelo: datos['modelo'] ?? '',
        anio: (datos['anio'] as num?)?.toInt() ?? 0,
        placa: datos['placa'] ?? '',
        color: datos['color'] ?? '',
        kilometraje: (datos['kilometraje'] as num?)?.toInt() ?? 0,
        cilindraje: datos['cilindraje'] ?? '',
        combustible: datos['combustible'] ?? '',
        transmision: datos['transmision'] ?? '',
        ciudad: datos['ciudad'] ?? '',
      ),
    );
  }

  Vehiculo aEntidad() => vehiculo;

  // Mapa para guardar en Firestore.
  Map<String, dynamic> aFirestore() {
    return {
      'tipo': vehiculo.tipo,
      'marca': vehiculo.marca,
      'modelo': vehiculo.modelo,
      'anio': vehiculo.anio,
      'placa': vehiculo.placa,
      'color': vehiculo.color,
      'kilometraje': vehiculo.kilometraje,
      'cilindraje': vehiculo.cilindraje,
      'combustible': vehiculo.combustible,
      'transmision': vehiculo.transmision,
      'ciudad': vehiculo.ciudad,
      'fechaRegistro': FieldValue.serverTimestamp(),
    };
  }

  // Fila para guardar en SQLite.
  Map<String, dynamic> aFila() {
    return {
      'id': vehiculo.id,
      'tipo': vehiculo.tipo,
      'marca': vehiculo.marca,
      'modelo': vehiculo.modelo,
      'anio': vehiculo.anio,
      'placa': vehiculo.placa,
      'color': vehiculo.color,
      'kilometraje': vehiculo.kilometraje,
      'cilindraje': vehiculo.cilindraje,
      'combustible': vehiculo.combustible,
      'transmision': vehiculo.transmision,
      'ciudad': vehiculo.ciudad,
    };
  }
}
