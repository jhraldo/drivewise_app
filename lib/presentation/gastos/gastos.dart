import 'dart:async';

export '../../domain/entities/gasto.dart';

import 'package:flutter/material.dart';

import '../../domain/entities/gasto.dart';
import '../../domain/entities/lista_gastos.dart';
import '../../domain/repositories/gastos_repository.dart';
import 'detalle_gasto.dart';
import 'nuevo_gasto.dart';

// La pantalla depende del contrato del dominio, no de Firebase ni SQLite.
class GastosPage extends StatefulWidget {
  const GastosPage({super.key, required this.repository});

  final GastosRepository repository;

  @override
  State<GastosPage> createState() => _GastosPageState();
}

class _GastosPageState extends State<GastosPage> {
  StreamSubscription<ListaGastos>? _suscripcion;

  List<Gasto> _gastos = [];
  bool _cargando = true;
  bool _desdeElTelefono = false;
  bool _sincronizando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _observarGastos();
  }

  void _observarGastos() {
    _suscripcion?.cancel();
    setState(() {
      _cargando = true;
      _error = null;
    });

    _suscripcion = widget.repository.observar().listen(
      (ListaGastos resultado) {
        if (!mounted) return;

        final ordenados = [...resultado.gastos]
          ..sort((a, b) => b.fecha.compareTo(a.fecha));

        setState(() {
          _gastos = ordenados;
          _desdeElTelefono = resultado.desdeElTelefono;
          _cargando = false;
          _error = null;
        });
      },
      onError: (_) {
        if (!mounted) return;
        setState(() {
          _cargando = false;
          _error = 'No fue posible recuperar tus gastos.';
        });
      },
    );
  }

  @override
  void dispose() {
    _suscripcion?.cancel();
    super.dispose();
  }

  String formatoPesos(double valor) {
    return '\$${valor.toStringAsFixed(0)}';
  }

  Future<void> _sincronizar() async {
    if (_sincronizando) return;

    setState(() => _sincronizando = true);
    try {
      await widget.repository.sincronizarPendientes();
    } catch (_) {
      // Los registros permanecen almacenados localmente si no hay conexión.
    } finally {
      if (mounted) setState(() => _sincronizando = false);
    }
  }

  void _abrirNuevoGasto() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NuevoGastoPage(repository: widget.repository),
      ),
    );
  }

  IconData iconoCategoria(String categoria) {
    switch (categoria) {
      case 'Aceite':
        return Icons.oil_barrel_outlined;
      case 'Llantas':
        return Icons.tire_repair;
      case 'Combustible':
        return Icons.local_gas_station_outlined;
      case 'Reparaciones':
        return Icons.build_outlined;
      case 'Repuestos':
        return Icons.settings_outlined;
      case 'Mantenimiento':
        return Icons.car_repair;
      default:
        return Icons.receipt_long_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalGastado = _gastos.fold<double>(
      0,
      (total, gasto) => total + gasto.valor,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gastos'),
        actions: [
          IconButton(
            tooltip: 'Sincronizar gastos pendientes',
            onPressed: _sincronizando ? null : _sincronizar,
            icon: _sincronizando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.refresh),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _abrirNuevoGasto,
        icon: const Icon(Icons.add),
        label: const Text('Nuevo gasto'),
      ),
      body: _construirContenido(totalGastado),
    );
  }

  Widget _construirContenido(double totalGastado) {
    if (_cargando) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _gastos.isEmpty) {
      return _mensajeEstado(
        icono: Icons.error_outline,
        titulo: 'No pudimos cargar tus gastos',
        descripcion: _error!,
        accion: TextButton.icon(
          onPressed: _observarGastos,
          icon: const Icon(Icons.refresh),
          label: const Text('Reintentar'),
        ),
      );
    }

    return Column(
      children: [
        if (_desdeElTelefono)
          Container(
            width: double.infinity,
            color: Colors.amber.withValues(alpha: 0.25),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: const Row(
              children: [
                Icon(Icons.cloud_off_outlined, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Sin conexión: mostrando los datos guardados en el teléfono.',
                  ),
                ),
              ],
            ),
          ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined, size: 40),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Total gastado',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        formatoPesos(totalGastado),
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Historial de gastos',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: _gastos.isEmpty
              ? _mensajeEstado(
                  icono: Icons.receipt_long_outlined,
                  titulo: 'Aún no tienes gastos registrados',
                  descripcion: 'Toca "Nuevo gasto" para registrar el primero.',
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 90),
                  itemCount: _gastos.length,
                  itemBuilder: (context, index) => _filaGasto(_gastos[index]),
                ),
        ),
      ],
    );
  }

  Widget _filaGasto(Gasto gasto) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetalleGastoPage(gasto: gasto),
            ),
          );
        },
        leading: CircleAvatar(child: Icon(iconoCategoria(gasto.categoria))),
        title: Text(
          gasto.descripcion,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text('${gasto.categoria} • ${gasto.proveedor}'),
        trailing: Text(
          formatoPesos(gasto.valor),
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _mensajeEstado({
    required IconData icono,
    required String titulo,
    required String descripcion,
    Widget? accion,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icono, size: 56),
            const SizedBox(height: 12),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 6),
            Text(descripcion, textAlign: TextAlign.center),
            if (accion != null) ...[const SizedBox(height: 12), accion],
          ],
        ),
      ),
    );
  }
}
