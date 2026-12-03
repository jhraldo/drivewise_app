
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';

// Datos: implementaciones concretas.
import 'data/firestore/firebase_cuenta_repository.dart';
import 'data/firestore/firestore_gastos_repository.dart';
import 'data/firestore/firestore_vehiculos_repository.dart';
import 'data/firestore/firestore_soat_repository.dart';

import 'data/repositories/gastos_repository_coordinador.dart';
import 'data/repositories/vehiculos_repository_coordinador.dart';
import 'data/repositories/soat_repository_coordinador.dart';

import 'data/sqlite/sqlite_gasto_repository.dart';
import 'data/sqlite/sqlite_vehiculo_repository.dart';
import 'data/sqlite/sqlite_soat_repository.dart';

import 'data/services/avisos.dart';

// Dominio: contratos y casos de uso.
import 'domain/repositories/gastos_repository.dart';
import 'domain/repositories/vehiculos_persistencia_repository.dart';
import 'domain/repositories/soat_repository.dart';
import 'domain/usecases/observar_vehiculos.dart';

// Presentación.
import 'presentation/auth/login.dart';
import 'presentation/cuenta/cuenta_view_model.dart';
import 'presentation/inicio/inicio_pantalla.dart';
import 'presentation/inicio/inicio_view_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Inicializar las notificaciones locales.
  await iniciarAvisos();

  // Recuperar la preferencia del tema.
  final temaOscuro = await prefs.getBool('temaOscuro') ?? false;
  themeNotifier.value =
      temaOscuro ? ThemeMode.dark : ThemeMode.light;

  // Repositorio de autenticación.
  final cuentaRepository = FirebaseCuentaRepository();

  // Repositorio coordinador de vehículos: Firestore + SQLite.
  final VehiculosPersistenciaRepository vehiculosRepository =
      VehiculosRepositoryCoordinador(
    firestore: FirestoreVehiculosRepository(),
    sqlite: SqliteVehiculoRepository(),
  );

  // Repositorio coordinador de gastos: Firestore + SQLite.
  final GastosRepository gastosRepository =
      GastosRepositoryCoordinador(
    firestore: FirestoreGastosRepository(),
    sqlite: await SqliteGastoRepository.abrir(),
  );

  // Repositorio coordinador de SOAT: Firestore + SQLite.
  final SoatRepository soatRepository =
      SoatRepositoryCoordinador(
    sqlite: SqliteSoatRepository(),
    remoto: FirestoreSoatRepository(),
  );

  // Iniciar la aplicación con las dependencias compartidas.
  runApp(
    MainApp(
      cuenta: CuentaViewModel(cuentaRepository),
      inicio: InicioViewModel(
        observar: ObservarVehiculos(vehiculosRepository),
      ),
      gastosRepository: gastosRepository,
      vehiculosRepository: vehiculosRepository,
      soatRepository: soatRepository,
    ),
  );
}

// Control global del tema.
final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier<ThemeMode>(ThemeMode.light);

// Preferencias locales.
final prefs = SharedPreferencesAsync();

class MainApp extends StatelessWidget {
  const MainApp({
    super.key,
    required this.cuenta,
    required this.inicio,
    required this.gastosRepository,
    required this.vehiculosRepository,
    required this.soatRepository,
  });

  final CuentaViewModel cuenta;
  final InicioViewModel inicio;
  final GastosRepository gastosRepository;
  final VehiculosPersistenciaRepository vehiculosRepository;
  final SoatRepository soatRepository;

  // Cambiar y conservar el tema seleccionado.
  void _cambiarTema(bool temaOscuro) {
    themeNotifier.value =
        temaOscuro ? ThemeMode.dark : ThemeMode.light;

    prefs.setBool('temaOscuro', temaOscuro);
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, themeMode, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'DriveWise',

          // Tema claro.
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF16A34A),
              brightness: Brightness.light,
            ).copyWith(
              primary: const Color(0xFF16A34A),
              onPrimary: Colors.white,
              secondary: const Color(0xFF15803D),
              surface: const Color(0xFFF7F9F7),
              onSurface: const Color(0xFF172017),
              outline: const Color(0xFFD7DED7),
            ),
            scaffoldBackgroundColor: const Color(0xFFF7F9F7),
            cardTheme: const CardThemeData(
              color: Colors.white,
              elevation: 0,
              margin: EdgeInsets.zero,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: Color(0xFF172017),
              elevation: 0,
              surfaceTintColor: Colors.transparent,
            ),
            dividerTheme: const DividerThemeData(
              color: Color(0xFFE1E7E1),
              thickness: 1,
              space: 1,
            ),
            switchTheme: SwitchThemeData(
              thumbColor:
                  WidgetStateProperty.resolveWith<Color?>((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                return const Color(0xFF6B7280);
              }),
              trackColor:
                  WidgetStateProperty.resolveWith<Color?>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF16A34A);
                }
                return const Color(0xFFE5E7EB);
              }),
            ),
          ),

          // Tema oscuro.
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF16A34A),
              brightness: Brightness.dark,
            ).copyWith(
              primary: const Color(0xFF16A34A),
              onPrimary: Colors.white,
              secondary: const Color(0xFF22C55E),
              surface: const Color(0xFF0F172A),
              onSurface: const Color(0xFFF8FAFC),
              outline: const Color(0xFF334155),
            ),
            scaffoldBackgroundColor: const Color(0xFF0F172A),
            cardTheme: const CardThemeData(
              color: Color(0xFF172033),
              elevation: 0,
              margin: EdgeInsets.zero,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Color(0xFF0F172A),
              foregroundColor: Color(0xFFF8FAFC),
              elevation: 0,
              surfaceTintColor: Colors.transparent,
            ),
            dividerTheme: const DividerThemeData(
              color: Color(0xFF293548),
              thickness: 1,
              space: 1,
            ),
            switchTheme: SwitchThemeData(
              thumbColor:
                  WidgetStateProperty.resolveWith<Color?>((states) {
                if (states.contains(WidgetState.selected)) {
                  return Colors.white;
                }
                return const Color(0xFF94A3B8);
              }),
              trackColor:
                  WidgetStateProperty.resolveWith<Color?>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF16A34A);
                }
                return const Color(0xFF334155);
              }),
            ),
          ),

          themeMode: themeMode,

          // Control de sesión.
          home: ListenableBuilder(
            listenable: cuenta,
            builder: (context, _) {
              if (cuenta.cargando) {
                return const Scaffold(
                  body: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              final usuario = cuenta.usuario;

              if (usuario == null) {
                return LoginPage(
                  cuenta: cuenta,
                  temaOscuro: themeMode == ThemeMode.dark,
                  onCambiarTema: _cambiarTema,
                );
              }

              return InicioPantalla(
                viewModel: inicio,
                gastosRepository: gastosRepository,
                vehiculosRepository: vehiculosRepository,
                soatRepository: soatRepository,
                temaOscuro: themeMode == ThemeMode.dark,
                onCambiarTema: _cambiarTema,
                nombreUsuario: usuario.nombre,
                onCerrarSesion: cuenta.salir,
              );
            },
          ),
        );
      },
    );
  }
}
