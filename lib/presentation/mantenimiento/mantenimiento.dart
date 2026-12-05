import 'package:flutter/material.dart';

import '../../domain/entities/mantenimiento.dart';
import '../../domain/repositories/mantenimiento_repository.dart';

class MantenimientoPage extends StatefulWidget {
  const MantenimientoPage({
    super.key,
    required this.repositorio,
    required this.vehiculoId,
    required this.tipo,
    required this.marca,
    required this.modelo,
    required this.placa,
    required this.anio,
    required this.kilometraje,
  });

  // Contrato del dominio: la implementación concreta la crea main.dart.
  final MantenimientoRepository repositorio;
  final String vehiculoId;
  // 'Automóvil' o 'Motocicleta': define el ícono del encabezado.
  final String tipo;
  final String marca;
  final String modelo;
  final String placa;
  final int anio;
  final int kilometraje;

  @override
  State<MantenimientoPage> createState() => _MantenimientoPageState();
}

class _MantenimientoPageState extends State<MantenimientoPage> {
  MantenimientoRepository get _repositorio => widget.repositorio;

  List<Mantenimiento> _mantenimientos = [];

  bool _cargando = true;
  String? _error;

  @override
  void initState() {
    super.initState();

    _cargarMantenimientos();
  }

  Future<void> _cargarMantenimientos({
    bool mostrarCarga = true,
  }) async {
    if (!mounted) return;

    if (mostrarCarga) {
      setState(() {
        _cargando = true;
        _error = null;
      });
    }

    try {
      final registros = await _repositorio.obtenerPorVehiculo(
        widget.vehiculoId,
      );

      if (!mounted) return;

      setState(() {
        _mantenimientos = registros;
        _cargando = false;
        _error = null;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _cargando = false;
        _error = 'No se pudieron consultar los mantenimientos.';
      });
    }
  }

  Future<void> _registrarMantenimiento() async {
    final formularioKey = GlobalKey<FormState>();

    final descripcionController = TextEditingController();
    final kilometrajeController = TextEditingController(
      text: widget.kilometraje.toString(),
    );
    final costoController = TextEditingController(text: '0');
    final tallerController = TextEditingController();

    String tipo = 'Cambio de aceite y filtro';

    try {
      final mantenimiento = await showDialog<Mantenimiento>(
        context: context,
        builder: (dialogContext) {
          return StatefulBuilder(
            builder: (context, actualizarDialogo) {
              return AlertDialog(
                title: const Text('Registrar mantenimiento'),
                content: SingleChildScrollView(
                  child: Form(
                    key: formularioKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DropdownButtonFormField<String>(
                          initialValue: tipo,
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Tipo de mantenimiento',
                            border: OutlineInputBorder(),
                          ),
                          items: const [
                            'Cambio de aceite y filtro',
                            'Revisión de frenos',
                            'Cambio de llantas',
                            'Revisión de batería',
                            'Cambio de filtros',
                            'Revisión general',
                            'Otro',
                          ].map((servicio) {
                            return DropdownMenuItem(
                              value: servicio,
                              child: Text(servicio),
                            );
                          }).toList(),
                          onChanged: (valor) {
                            if (valor != null) {
                              actualizarDialogo(() {
                                tipo = valor;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: descripcionController,
                          maxLines: 2,
                          decoration: const InputDecoration(
                            labelText: 'Descripción',
                            border: OutlineInputBorder(),
                          ),
                          validator: (valor) {
                            if (valor == null || valor.trim().isEmpty) {
                              return 'Ingresa una descripción';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: kilometrajeController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Kilometraje',
                            suffixText: 'km',
                            border: OutlineInputBorder(),
                          ),
                          validator: (valor) {
                            final kilometraje = int.tryParse(
                              valor?.trim() ?? '',
                            );

                            if (kilometraje == null || kilometraje < 0) {
                              return 'Ingresa un kilometraje válido';
                            }

                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: costoController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: const InputDecoration(
                            labelText: 'Costo',
                            prefixText: '\$ ',
                            border: OutlineInputBorder(),
                          ),
                          validator: (valor) {
                            final costo = double.tryParse(
                              (valor ?? '').trim().replaceAll(',', '.'),
                            );

                            if (costo == null || costo < 0) {
                              return 'Ingresa un costo válido';
                            }

                            return null;
                          },
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: tallerController,
                          decoration: const InputDecoration(
                            labelText: 'Taller (opcional)',
                            border: OutlineInputBorder(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                    },
                    child: const Text('Cancelar'),
                  ),
                  ElevatedButton(
                    onPressed: () {
                      if (!formularioKey.currentState!.validate()) {
                        return;
                      }

                      final nuevo = Mantenimiento(
                        id: DateTime.now()
                            .microsecondsSinceEpoch
                            .toString(),
                        vehiculoId: widget.vehiculoId,
                        tipo: tipo,
                        descripcion: descripcionController.text.trim(),
                        fecha: DateTime.now().toIso8601String(),
                        kilometraje: int.parse(
                          kilometrajeController.text.trim(),
                        ),
                        costo: double.parse(
                          costoController.text.trim().replaceAll(',', '.'),
                        ),
                        taller: tallerController.text.trim(),
                        pendienteSincronizacion: true,
                      );

                      Navigator.pop(dialogContext, nuevo);
                    },
                    child: const Text('Guardar'),
                  ),
                ],
              );
            },
          );
        },
      );

      if (mantenimiento == null || !mounted) return;

      await _repositorio.guardar(mantenimiento);

      await _cargarMantenimientos(mostrarCarga: false);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Mantenimiento registrado correctamente.'),
        ),
      );
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No se pudo registrar el mantenimiento.'),
        ),
      );
    } finally {
      descripcionController.dispose();
      kilometrajeController.dispose();
      costoController.dispose();
      tallerController.dispose();
    }
  }

  String _formatearFecha(String fecha) {
    final fechaConvertida = DateTime.tryParse(fecha)?.toLocal();

    if (fechaConvertida == null) return fecha;

    final dia = fechaConvertida.day.toString().padLeft(2, '0');
    final mes = fechaConvertida.month.toString().padLeft(2, '0');
    final anio = fechaConvertida.year;

    return '$dia/$mes/$anio';
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Mantenimiento'),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.maybePop(context),
          ),
          actions: [
            IconButton(
              tooltip: 'Actualizar',
              onPressed: _cargando ? null : _cargarMantenimientos,
              icon: const Icon(Icons.refresh),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Resumen'),
              Tab(text: 'Próximos'),
              Tab(text: 'Historial'),
            ],
          ),
        ),
        body: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              color: colors.surfaceContainerHighest,
              child: Row(
                children: [
                  Icon(
                    widget.tipo == 'Motocicleta'
                        ? Icons.two_wheeler
                        : Icons.directions_car_rounded,
                    size: 56,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${widget.marca} ${widget.modelo}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('${widget.placa} • ${widget.anio}'),
                        const SizedBox(height: 4),
                        Text('${widget.kilometraje} km'),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: _construirContenido(colors),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: _registrarMantenimiento,
          icon: const Icon(Icons.add),
          label: const Text('Registrar'),
        ),
      ),
    );
  }

  Widget _construirContenido(ColorScheme colors) {
    if (_cargando) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_error != null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 48,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              Text(
                _error!,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _cargarMantenimientos,
                child: const Text('Intentar nuevamente'),
              ),
            ],
          ),
        ),
      );
    }

    return TabBarView(
      children: [
        _SummaryTab(
          mantenimientos: _mantenimientos,
          formatearFecha: _formatearFecha,
        ),
        const _UpcomingTab(),
        _HistoryTab(
          mantenimientos: _mantenimientos,
          formatearFecha: _formatearFecha,
          colors: colors,
        ),
      ],
    );
  }
}

class _SummaryTab extends StatelessWidget {
  const _SummaryTab({
    required this.mantenimientos,
    required this.formatearFecha,
  });

  final List<Mantenimiento> mantenimientos;
  final String Function(String) formatearFecha;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: colors.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Icon(
                  Icons.build_circle,
                  size: 42,
                  color: colors.onPrimaryContainer,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Mantenimientos registrados',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        mantenimientos.length.toString(),
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Último mantenimiento',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        if (mantenimientos.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                'Todavía no hay mantenimientos registrados para este vehículo.',
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          Card(
            child: ListTile(
              leading: Icon(
                Icons.check_circle,
                color: colors.primary,
                size: 32,
              ),
              title: Text(
                mantenimientos.first.tipo,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${formatearFecha(mantenimientos.first.fecha)}\n'
                '${mantenimientos.first.kilometraje} km',
              ),
              isThreeLine: true,
              trailing: Text(
                '\$${mantenimientos.first.costo.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        const SizedBox(height: 16),
        Text(
          'Información',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        const Card(
          child: ListTile(
            leading: Icon(Icons.info_outline),
            title: Text('Historial del vehículo'),
            subtitle: Text(
              'Los mantenimientos registrados se almacenan '
              'localmente y se sincronizan con Firestore cuando '
              'hay conexión.',
            ),
          ),
        ),
      ],
    );
  }
}

class _UpcomingTab extends StatelessWidget {
  const _UpcomingTab();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.event_note,
                  size: 56,
                  color: colors.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  'Próximos servicios',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                const Text(
                  'La programación automática de próximos '
                  'servicios no está habilitada en esta versión. '
                  'Puedes registrar tus mantenimientos y consultar '
                  'su historial desde esta pantalla.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HistoryTab extends StatelessWidget {
  const _HistoryTab({
    required this.mantenimientos,
    required this.formatearFecha,
    required this.colors,
  });

  final List<Mantenimiento> mantenimientos;
  final String Function(String) formatearFecha;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    if (mantenimientos.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.history,
                size: 56,
                color: Colors.grey,
              ),
              SizedBox(height: 12),
              Text(
                'No hay mantenimientos registrados.',
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'Utiliza el botón Registrar para agregar el primero.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: mantenimientos.length,
      itemBuilder: (context, index) {
        final mantenimiento = mantenimientos[index];

        return Card(
          child: ListTile(
            leading: Icon(
              Icons.check_circle,
              color: colors.primary,
            ),
            title: Text(
              mantenimiento.tipo,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              '${formatearFecha(mantenimiento.fecha)}\n'
              '${mantenimiento.kilometraje} km'
              '${mantenimiento.taller.isEmpty ? '' : '\n${mantenimiento.taller}'}\n'
              '${mantenimiento.descripcion}',
            ),
            isThreeLine: true,
            trailing: Text(
              '\$${mantenimiento.costo.toStringAsFixed(0)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      },
    );
  }
}