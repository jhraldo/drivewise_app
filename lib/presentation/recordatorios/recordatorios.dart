
import 'package:flutter/material.dart';

import '../../domain/entities/soat.dart';
import '../../domain/repositories/avisos_repository.dart';
import '../../domain/repositories/soat_repository.dart';

import '../documentos/detalle_soat.dart';

class RecordatoriosPage extends StatefulWidget {
  final SoatRepository soatRepository;
  final AvisosRepository avisos;

  const RecordatoriosPage({
    super.key,
    required this.soatRepository,
    required this.avisos,
  });

  @override
  State<RecordatoriosPage> createState() => _RecordatoriosPageState();
}

class _RecordatoriosPageState extends State<RecordatoriosPage> {
  Soat? soat;
  bool cargando = true;
  String? errorCarga;

  @override
  void initState() {
    super.initState();
    cargar(mostrarAlerta: true);
  }

  Future<void> cargar({bool mostrarAlerta = false}) async {
    setState(() {
      cargando = true;
      errorCarga = null;
    });

    try {
      final resultado = await widget.soatRepository.obtener();

      if (!mounted) return;

      setState(() {
        soat = resultado;
        cargando = false;
      });

      // Mostrar alerta según la fecha de vencimiento.
      if (mostrarAlerta && resultado != null) {
        await _mostrarAlertaSoat(resultado);
      }
    } catch (_) {
      if (!mounted) return;

      setState(() {
        cargando = false;
        errorCarga =
            'No se pudieron consultar los recordatorios. Intenta nuevamente.';
      });
    }
  }

  Future<void> _mostrarAlertaSoat(Soat resultado) async {
    if (!resultado.recordatorioActivo ||
        (!resultado.vencido && !resultado.porVencer)) {
      return;
    }

    final titulo = resultado.vencido
        ? 'SOAT vencido'
        : 'SOAT próximo a vencer';

    final mensaje = resultado.descripcionVencimiento;

    try {
      await widget.avisos.avisar(titulo, mensaje);
    } catch (_) {
      // Un fallo de notificación no impide mostrar la alerta.
    }

    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(titulo),
          content: Text(mensaje),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Entendido'),
            ),
          ],
        );
      },
    );
  }

  Future<void> abrirSoat() async {
    final guardado = await Navigator.push<Soat>(
      context,
      MaterialPageRoute(
        builder: (context) => DetalleSoatPage(
          soatRepository: widget.soatRepository,
        ),
      ),
    );

    if (guardado == null || !mounted) return;

    // Actualizar con el SOAT recién guardado.
    setState(() {
      soat = guardado;
      errorCarga = null;
    });

    await _mostrarAlertaSoat(guardado);
  }

  Color colorSoat(Soat s) {
    if (s.vencido) return Colors.red;
    if (s.porVencer) return Colors.orange;
    return Colors.green;
  }

  String formatoFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    final anio = fecha.year.toString();

    return '$dia/$mes/$anio';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recordatorios'),
      ),
      body: RefreshIndicator(
        onRefresh: () => cargar(mostrarAlerta: true),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Próximos vencimientos',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            const Text(
              'Mantente al día con los documentos y mantenimientos de tu vehículo.',
            ),
            const SizedBox(height: 24),

            _tarjetaSoat(),

            const RecordatorioCard(
              icon: Icons.fact_check_outlined,
              titulo: 'Tecnomecánica',
              descripcion: 'Próximamente',
              colorIcono: Colors.orange,
            ),
            const RecordatorioCard(
              icon: Icons.shield_outlined,
              titulo: 'Seguro',
              descripcion: 'Próximamente',
              colorIcono: Colors.blue,
            ),
            const RecordatorioCard(
              icon: Icons.oil_barrel_outlined,
              titulo: 'Cambio de aceite',
              descripcion: 'Próximamente',
              colorIcono: Colors.amber,
            ),
            const RecordatorioCard(
              icon: Icons.tire_repair,
              titulo: 'Revisión de llantas',
              descripcion: 'Próximamente',
              colorIcono: Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _tarjetaSoat() {
    if (cargando) {
      return const Card(
        margin: EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              strokeWidth: 2,
            ),
          ),
          title: Text(
            'SOAT',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text('Cargando...'),
        ),
      );
    }

    if (errorCarga != null) {
      return Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: ListTile(
          leading: const Icon(
            Icons.error_outline,
            color: Colors.red,
          ),
          title: const Text(
            'SOAT',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(errorCarga!),
          trailing: IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => cargar(mostrarAlerta: true),
          ),
        ),
      );
    }

    final s = soat;

    if (s == null) {
      return RecordatorioCard(
        icon: Icons.description_outlined,
        titulo: 'SOAT',
        descripcion:
            'Sin registrar. Toca para ingresar la fecha de vencimiento.',
        colorIcono: Colors.grey,
        onTap: abrirSoat,
      );
    }

    return RecordatorioCard(
      icon: Icons.description_outlined,
      titulo: 'SOAT • ${s.estado}',
      descripcion:
          '${s.descripcionVencimiento} (${formatoFecha(s.fechaVencimiento)})',
      colorIcono: colorSoat(s),
      onTap: abrirSoat,
    );
  }
}

class RecordatorioCard extends StatelessWidget {
  final IconData icon;
  final String titulo;
  final String descripcion;
  final Color colorIcono;
  final VoidCallback? onTap;

  const RecordatorioCard({
    super.key,
    required this.icon,
    required this.titulo,
    required this.descripcion,
    required this.colorIcono,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: colorIcono.withValues(alpha: 0.15),
          child: Icon(icon, color: colorIcono),
        ),
        title: Text(
          titulo,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(descripcion),
        trailing: onTap == null
            ? null
            : const Icon(Icons.chevron_right),
      ),
    );
  }
}
