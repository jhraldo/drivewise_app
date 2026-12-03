
const int diasAvisoSoat = 30;

class Soat {
  final String? vehiculoId;
  final DateTime fechaExpedicion;
  final DateTime fechaVencimiento;
  final String aseguradora;
  final String numeroPoliza;
  final bool recordatorioActivo;

  const Soat({
    this.vehiculoId,
    required this.fechaExpedicion,
    required this.fechaVencimiento,
    required this.aseguradora,
    required this.numeroPoliza,
    required this.recordatorioActivo,
  });

  int get diasParaVencer {
    final hoy = DateTime.now();
    final hoySinHora = DateTime(hoy.year, hoy.month, hoy.day);

    final vencimiento = DateTime(
      fechaVencimiento.year,
      fechaVencimiento.month,
      fechaVencimiento.day,
    );

    return vencimiento.difference(hoySinHora).inDays;
  }

  bool get vencido => diasParaVencer < 0;

  bool get porVencer =>
      diasParaVencer >= 0 && diasParaVencer <= diasAvisoSoat;

  String get estado {
    if (vencido) return 'Vencido';
    if (porVencer) return 'Por vencer';
    return 'Vigente';
  }

  String get descripcionVencimiento {
    if (vencido) {
      return 'El SOAT está vencido desde hace ${diasParaVencer.abs()} días.';
    }

    if (diasParaVencer == 0) {
      return 'El SOAT vence hoy.';
    }

    if (porVencer) {
      return 'El SOAT vence en $diasParaVencer días.';
    }

    return 'El SOAT está vigente.';
  }
}
