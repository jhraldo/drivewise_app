import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';

// Datos: implementaciones concretas (solo main.dart las conoce)
import 'data/firestore/firebase_cuenta_repository.dart';
import 'data/firestore/firestore_vehiculos_repository.dart';
import 'data/services/avisos.dart';

// Dominio
import 'domain/repositories/vehiculos_repository.dart';
import 'domain/usecases/observar_vehiculos.dart';

// Presentación
import 'presentation/auth/login.dart';
import 'presentation/cuenta/cuenta_view_model.dart';
import 'presentation/inicio/inicio_pantalla.dart';
import 'presentation/inicio/inicio_view_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Prepara las notificaciones locales y pide el permiso (Android 13+).
  await iniciarAvisos();

  // Recupera el tema que el usuario eligió la última vez.
  final temaOscuro = await prefs.getBool('temaOscuro') ?? false;
  themeNotifier.value = temaOscuro ? ThemeMode.dark : ThemeMode.light;

  // Los repositorios se crean una sola vez y se entregan a los ViewModels.
  final cuenta = FirebaseCuentaRepository();

  // Fuente de los vehículos del inicio. Las dos cumplen VehiculosRepository,
  // así que cambiar de fuente es cambiar solo esta línea:
  //   FirestoreVehiculosRepository()  -> nube (Firestore)
  //   SqliteVehiculoRepository()      -> teléfono (SQLite)
  final VehiculosRepository vehiculos = FirestoreVehiculosRepository();

  runApp(
    MainApp(
      cuenta: CuentaViewModel(cuenta),
      inicio: InicioViewModel(observar: ObservarVehiculos(vehiculos)),
    ),
  );
}

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier<ThemeMode>(

  ThemeMode.light,

);

// Preferencias locales: el tema se conserva entre aperturas de la app.
final prefs = SharedPreferencesAsync();

class MainApp extends StatelessWidget {

  const MainApp({super.key, required this.cuenta, required this.inicio});

  final CuentaViewModel cuenta;

  final InicioViewModel inicio;

  void _cambiarTema(bool temaOscuro) {

    themeNotifier.value = temaOscuro ? ThemeMode.dark : ThemeMode.light;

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


          theme: ThemeData(

            useMaterial3: true,

            colorScheme:

                ColorScheme.fromSeed(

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

              thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {

                if (states.contains(WidgetState.selected)) {

                  return Colors.white;

                }

                return const Color(0xFF6B7280);

              }),

              trackColor: WidgetStateProperty.resolveWith<Color?>((states) {

                if (states.contains(WidgetState.selected)) {

                  return const Color(0xFF16A34A);

                }

                return const Color(0xFFE5E7EB);

              }),

            ),

          ),

          // ==================================================================

          // TEMA OSCURO

          // ==================================================================

          darkTheme: ThemeData(

            useMaterial3: true,

            colorScheme:

                ColorScheme.fromSeed(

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

              thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {

                if (states.contains(WidgetState.selected)) {

                  return Colors.white;

                }

                return const Color(0xFF94A3B8);

              }),

              trackColor: WidgetStateProperty.resolveWith<Color?>((states) {

                if (states.contains(WidgetState.selected)) {

                  return const Color(0xFF16A34A);

                }

                return const Color(0xFF334155);

              }),

            ),

          ),

          // Tema actualmente seleccionado.

          themeMode: themeMode,

          // Pantalla inicial: depende de si hay sesión iniciada.
          home: ListenableBuilder(
            listenable: cuenta,
            builder: (context, _) {
              if (cuenta.cargando) {
                return const Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              final usuario = cuenta.usuario;

              if (usuario == null) {
                return LoginPage(
                  temaOscuro: themeMode == ThemeMode.dark,
                  onCambiarTema: _cambiarTema,
                );
              }

              return InicioPantalla(
                viewModel: inicio,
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
