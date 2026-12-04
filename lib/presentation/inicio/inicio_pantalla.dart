
import 'package:flutter/material.dart';

import '../../data/repositories/catalogo_repository.dart';
import '../../data/repositories/imagenes_repository.dart';
import '../../data/repositories/llamados_repository.dart';

import '../../domain/entities/vehiculo.dart';
import '../../domain/repositories/archivos_repository.dart';
import '../../domain/repositories/avisos_repository.dart';
import '../../domain/repositories/documento_repository.dart';
import '../../domain/repositories/gastos_repository.dart';
import '../../domain/repositories/mantenimiento_repository.dart';
import '../../domain/repositories/vehiculos_persistencia_repository.dart';
import '../../domain/repositories/soat_repository.dart';


import '../gastos/gastos.dart';
import '../recordatorios/recordatorios.dart';
import '../vehiculos/mi_vehiculo.dart';
import 'inicio_view_model.dart';

// Pantalla principal después de iniciar sesión.
class InicioPantalla extends StatefulWidget {
  final InicioViewModel viewModel;
  final GastosRepository gastosRepository;
  final VehiculosPersistenciaRepository vehiculosRepository;
  final MantenimientoRepository mantenimientoRepository;
  final DocumentoRepository documentoRepository;
  final ArchivosRepository archivosRepository;
  final CatalogoRepository catalogoRepository;
  final LlamadosRepository llamadosRepository;
  final ImagenesRepository imagenesRepository;
  final SoatRepository soatRepository;
  final AvisosRepository avisos;
  final bool temaOscuro;
  final ValueChanged<bool> onCambiarTema;
  final String nombreUsuario;
  final VoidCallback onCerrarSesion;

  const InicioPantalla({
    super.key,
    required this.viewModel,
    required this.gastosRepository,
    required this.vehiculosRepository,
    required this.mantenimientoRepository,
    required this.documentoRepository,
    required this.archivosRepository,
    required this.catalogoRepository,
    required this.llamadosRepository,
    required this.imagenesRepository,
    required this.soatRepository,
    required this.avisos,
    required this.temaOscuro,
    required this.onCambiarTema,
    required this.nombreUsuario,
    required this.onCerrarSesion,
  });

  @override
  State<InicioPantalla> createState() => _InicioPantallaState();
}

class _InicioPantallaState extends State<InicioPantalla> {
  InicioViewModel get vm => widget.viewModel;

  @override
  void initState() {
    super.initState();

    vm.cargar();

    // Revisar el vencimiento del SOAT al abrir el inicio.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _revisarVencimientoSoat();
      }
    });
  }

  @override
  void dispose() {
    // El ViewModel vive en main.dart; aquí solo se deja de escuchar.
    vm.detener();
    super.dispose();
  }

  // Consultar SOAT mediante el contrato del dominio.
  Future<void> _revisarVencimientoSoat() async {
    try {
      final soat = await widget.soatRepository.obtener();

      if (!mounted || soat == null) return;

      if (!soat.recordatorioActivo ||
          (!soat.vencido && !soat.porVencer)) {
        return;
      }

      final titulo =
          soat.vencido ? 'SOAT vencido' : 'SOAT próximo a vencer';

      final mensaje = soat.descripcionVencimiento;

      // Enviar notificación local.
      await widget.avisos.avisar(titulo, mensaje);

      if (!mounted) return;

      // Mostrar alerta emergente.
      await showDialog<void>(
        context: context,
        builder: (dialogContext) {
          return AlertDialog(
            title: Text(titulo),
            content: Text(mensaje),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },
                child: const Text('Entendido'),
              ),
            ],
          );
        },
      );
    } catch (_) {
      // Un error al consultar el SOAT no debe impedir abrir el inicio.
    }
  }

  void _abrir(Widget pantalla) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => pantalla),
    );
  }

  Widget _accesosRapidos() {
    return Column(
      children: [
        Card(
          child: ListTile(
            leading: const Icon(Icons.receipt_long_outlined),
            title: const Text(
              'Gastos',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text(
              'Registra y consulta los gastos del vehículo',
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _abrir(
              GastosPage(
                repository: widget.gastosRepository,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          child: ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: const Text(
              'Recordatorios',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('SOAT y próximos vencimientos'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _abrir(
              RecordatoriosPage(
                soatRepository: widget.soatRepository,
                avisos: widget.avisos,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _registrarVehiculo() async {
    final resultado = await Navigator.push<Vehiculo>(
      context,
      MaterialPageRoute(
        builder: (context) => RegistroVehiculoPage(
          vehiculosRepository: widget.vehiculosRepository,
          catalogoRepository: widget.catalogoRepository,
        ),
      ),
    );

    // Si el usuario cancela el formulario, no hacemos nada.
    if (!mounted || resultado == null) {
      return;
    }

    // Abrir Mi vehículo con el repositorio compartido.
    _abrir(
      MiVehiculoPage(
        vehiculosRepository: widget.vehiculosRepository,
        mantenimientoRepository: widget.mantenimientoRepository,
        documentoRepository: widget.documentoRepository,
        archivosRepository: widget.archivosRepository,
        catalogoRepository: widget.catalogoRepository,
        llamadosRepository: widget.llamadosRepository,
        imagenesRepository: widget.imagenesRepository,
        vehiculoInicial: resultado,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: colors.primary,
                borderRadius: BorderRadius.circular(11),
              ),
              child: const Icon(
                Icons.directions_car_rounded,
                color: Colors.white,
                size: 22,
              ),
            ),
            const SizedBox(width: 11),
            const Text(
              'DriveWise',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                letterSpacing: -0.3,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Container(
              height: 42,
              padding: const EdgeInsets.symmetric(horizontal: 5),
              decoration: BoxDecoration(
                color: widget.temaOscuro
                    ? const Color(0xFF172033)
                    : const Color(0xFFF0F3F0),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    widget.temaOscuro
                        ? Icons.dark_mode_rounded
                        : Icons.light_mode_rounded,
                    size: 20,
                    color: widget.temaOscuro
                        ? const Color(0xFFF8FAFC)
                        : const Color(0xFF475569),
                  ),
                  const SizedBox(width: 2),
                  Switch(
                    value: widget.temaOscuro,
                    onChanged: widget.onCambiarTema,
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: widget.onCerrarSesion,
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: vm,
          builder: (context, _) {
            if (vm.error != null) {
              return _mensajeEstado(
                context,
                icono: Icons.error_outline,
                titulo: 'No pudimos cargar tus vehículos',
                descripcion: vm.error!,
                accion: TextButton.icon(
                  onPressed: vm.cargar,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              );
            }

            if (vm.cargando) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            final contenido = vm.vehiculos.isEmpty
                ? _sinVehiculos(context, theme, colors)
                : _inicioConVehiculos(
                    context,
                    theme,
                    colors,
                    vm.vehiculos,
                  );

            if (!vm.desdeElTelefono) return contenido;

            // Sin conexión: mostrar los últimos datos guardados.
            return Column(
              children: [
                _avisoSinConexion(colors),
                Expanded(child: contenido),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _sinVehiculos(
    BuildContext context,
    ThemeData theme,
    ColorScheme colors,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        Text(
          'Hola, ${widget.nombreUsuario}',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Te damos la bienvenida a DriveWise. Para comenzar, registra tu primer vehículo.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 32),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: theme.cardTheme.color,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: colors.outline.withValues(alpha: 0.5),
            ),
          ),
          child: Column(
            children: [
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Icon(
                  Icons.directions_car_filled_outlined,
                  size: 46,
                  color: colors.primary,
                ),
              ),
              const SizedBox(height: 22),
              Text(
                'Aún no tienes vehículos registrados',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Registra tu automóvil o motocicleta para empezar a llevar el control de su información.',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _registrarVehiculo,
                  icon: const Icon(Icons.add),
                  label: const Text('Registrar mi primer vehículo'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        _accesosRapidos(),
      ],
    );
  }

  Widget _inicioConVehiculos(
    BuildContext context,
    ThemeData theme,
    ColorScheme colors,
    List<Vehiculo> vehiculos,
  ) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
      children: [
        Text(
          'Hola, ${widget.nombreUsuario}',
          style: theme.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Estos son los vehículos que tienes registrados en DriveWise.',
          style: theme.textTheme.bodyLarge?.copyWith(
            color: colors.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 22),
        _encabezadoSeccion(
          context,
          titulo: 'Mis vehículos',
          subtitulo:
              '${vehiculos.length} ${vehiculos.length == 1 ? 'vehículo registrado' : 'vehículos registrados'}',
        ),
        const SizedBox(height: 12),
        ...vehiculos.map((vehiculo) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: _tarjetaVehiculo(
              context,
              theme,
              colors,
              vehiculo,
            ),
          );
        }),
        OutlinedButton.icon(
          onPressed: _registrarVehiculo,
          icon: const Icon(Icons.add),
          label: const Text('Agregar otro vehículo'),
        ),
        const SizedBox(height: 22),
        _accesosRapidos(),
      ],
    );
  }

  Widget _avisoSinConexion(ColorScheme colors) {
    return Container(
      width: double.infinity,
      color: colors.secondaryContainer,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: Row(
        children: [
          Icon(
            Icons.cloud_off,
            size: 18,
            color: colors.onSecondaryContainer,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Sin conexión: mostrando los datos guardados en el teléfono.',
              style: TextStyle(
                color: colors.onSecondaryContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _mensajeEstado(
    BuildContext context, {
    required IconData icono,
    required String titulo,
    required String descripcion,
    Widget? accion,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icono,
              size: 52,
              color: colors.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              descripcion,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.onSurfaceVariant,
              ),
            ),
            if (accion != null) ...[
              const SizedBox(height: 12),
              accion,
            ],
          ],
        ),
      ),
    );
  }

  Widget _encabezadoSeccion(
    BuildContext context, {
    required String titulo,
    required String subtitulo,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.2,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                subtitulo,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tarjetaVehiculo(
    BuildContext context,
    ThemeData theme,
    ColorScheme colors,
    Vehiculo vehiculo,
  ) {
    final tipo = vehiculo.tipo.isEmpty ? 'Vehículo' : vehiculo.tipo;
    final placa = vehiculo.placa.isEmpty ? 'Sin placa' : vehiculo.placa;
    final anio = vehiculo.anio == 0 ? 'Sin año' : '${vehiculo.anio}';

    return GestureDetector(
      onTap: () => _abrir(
        MiVehiculoPage(
          vehiculosRepository: widget.vehiculosRepository,
          mantenimientoRepository: widget.mantenimientoRepository,
          documentoRepository: widget.documentoRepository,
          archivosRepository: widget.archivosRepository,
          catalogoRepository: widget.catalogoRepository,
          llamadosRepository: widget.llamadosRepository,
          imagenesRepository: widget.imagenesRepository,
          vehiculoInicial: vehiculo,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.18),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Icon(
                      tipo == 'Motocicleta'
                          ? Icons.two_wheeler
                          : Icons.directions_car_rounded,
                      color: Colors.white,
                      size: 31,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${vehiculo.marca} ${vehiculo.modelo}'.trim(),
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tipo,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      placa,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _DatoVehiculo(
                        icono: Icons.speed_rounded,
                        etiqueta: 'Kilometraje',
                        valor: '${vehiculo.kilometraje} km',
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 42,
                      color: Colors.white.withValues(alpha: 0.20),
                    ),
                    Expanded(
                      child: _DatoVehiculo(
                        icono: Icons.calendar_today_rounded,
                        etiqueta: 'Año',
                        valor: anio,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DatoVehiculo extends StatelessWidget {
  final IconData icono;
  final String etiqueta;
  final String valor;

  const _DatoVehiculo({
    required this.icono,
    required this.etiqueta,
    required this.valor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icono,
          color: Colors.white.withValues(alpha: 0.90),
          size: 20,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                etiqueta,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.70),
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                valor,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
