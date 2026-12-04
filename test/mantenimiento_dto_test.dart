import 'package:flutter_test/flutter_test.dart';

import 'package:drivewise_app/data/dtos/mantenimiento_dto.dart';
import 'package:drivewise_app/domain/entities/mantenimiento.dart';

void main() {
  const mantenimiento = Mantenimiento(
    id: 'm1',
    vehiculoId: 'v1',
    tipo: 'Cambio de aceite y filtro',
    descripcion: 'Aceite 20W-50',
    fecha: '2026-12-01',
    kilometraje: 15000,
    costo: 120000,
    taller: 'Taller Central',
  );

  test('una fila de SQLite se convierte en la entidad', () {
    final entidad = MantenimientoDto.desdeFila({
      'id': 'm1',
      'vehiculo_id': 'v1',
      'tipo': 'Cambio de aceite y filtro',
      'descripcion': 'Aceite 20W-50',
      'fecha': '2026-12-01',
      'kilometraje': 15000,
      'costo': 120000,
      'taller': null,
      'pendiente_sincronizacion': 1,
    }).aEntidad();

    expect(entidad.vehiculoId, 'v1');
    expect(entidad.costo, 120000.0);
    expect(entidad.taller, '');
    expect(entidad.pendienteSincronizacion, isTrue);
  });

  test('la entidad se convierte en fila y vuelve igual', () {
    final fila = MantenimientoDto(mantenimiento).aFila();
    final deVuelta = MantenimientoDto.desdeFila(fila).aEntidad();

    expect(fila['pendiente_sincronizacion'], 0);
    expect(deVuelta.id, mantenimiento.id);
    expect(deVuelta.kilometraje, mantenimiento.kilometraje);
    expect(deVuelta.taller, mantenimiento.taller);
  });

  test('el mapa de Firestore no lleva id ni datos de sincronización', () {
    final mapa = MantenimientoDto(mantenimiento).aFirestore();

    expect(mapa.containsKey('id'), isFalse);
    expect(mapa.containsKey('pendiente_sincronizacion'), isFalse);
    expect(mapa['tipo'], 'Cambio de aceite y filtro');
  });
}
