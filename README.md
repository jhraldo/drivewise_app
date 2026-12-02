# DriveWise

## Sistema móvil de gestión del vehículo

DriveWise es una aplicación móvil creada para ayudar a los usuarios a organizar la información de sus vehículos.

La aplicación busca reunir en un solo lugar información como gastos, combustible, mantenimientos, documentos y recordatorios.

## Equipo

| Integrante | GitHub |
|---|---|
| Jorge Giraldo | [@jhraldo](https://github.com/jhraldo) |
| Santiago Echeverri | https://github.com/Tiago013 |
| Alejandra Villa | [@Alehub23](https://github.com/Alehub23) |

## Grupo

**20262-IF2004-PROGRAMACIÓN MÓVIL-G602svg**

## Tecnología

- Flutter
- Dart
- Firebase (inicio de sesión y base de datos Cloud Firestore)
- SQLite (copia de la información en el teléfono)
- Notificaciones locales
- APIs de NHTSA y Wikipedia

## Estado del proyecto

Proyecto académico para la asignatura **Programación Móvil (IF2004)**.

La aplicación ya guarda la información del usuario en Firebase y mantiene una copia en el teléfono para usarla sin internet.

## Pantallas principales

- Login y registro de usuario
- Inicio
- Mi vehículo
- Mantenimiento
- Documentos del vehículo
- Llamados a revisión
- Gastos
- Nuevo gasto
- Recordatorios
- Detalle SOAT

## Funciones disponibles

- Crear una cuenta e iniciar sesión con correo y contraseña.
- Registrar vehículos y elegir el modelo desde un catálogo.
- Ver la foto del modelo y sus llamados a revisión.
- Registrar mantenimientos y consultar su historial.
- Registrar documentos del vehículo con foto o PDF.
- Registrar gastos y ver el total gastado.
- Registrar el SOAT y recibir una alerta cuando está por vencer o ya venció.
- Cambiar entre tema claro y oscuro.

## Alcance inicial

DriveWise busca permitir que el usuario pueda:

- Registrar y consultar vehículos.
- Consultar información del vehículo.
- Registrar gastos.
- Registrar combustible.
- Registrar mantenimientos.
- Consultar documentos.
- Tener recordatorios de fechas importantes.

Las funciones se irán desarrollando durante el semestre.

## Documentación

La definición completa del proyecto se encuentra en:

[Documento de definición](docs/definicion.md)

En este documento se encuentran el problema, objetivos, alcance, funcionalidades, requerimientos, reglas de negocio, modelo de datos, pantallas, mapa de navegación, historias de usuario y la arquitectura básica del proyecto.

## Cómo ejecutar el proyecto

Primero se debe tener instalado Flutter.

Desde la carpeta del proyecto se puede ejecutar:

```bash
flutter pub get
```

Después se inicia la aplicación con:

```bash
flutter run
```

## Estructura básica

```text
drivewise_app/
├── docs/
│   ├── definicion.md
│   ├── mockup/
│   └── presentacion/
├── lib/
│   ├── main.dart
│   ├── data/            Firebase, SQLite, APIs y notificaciones
│   ├── domain/          Datos principales y acciones de la aplicación
│   └── presentation/    Pantallas y widgets
├── test/
├── firestore.rules      Reglas de seguridad de Firebase
├── pubspec.yaml
└── README.md
```

El detalle de cada carpeta está en el punto 14 del [documento de definición](docs/definicion.md).

## Capturas y mockups

Los mockups y materiales visuales del proyecto se encuentran en la carpeta:

docs/pantallas/


## Repositorio

El proyecto se encuentra en GitHub:

https://github.com/jhraldo/drivewise_app

## Uso de inteligencia artificial

Se utilizó inteligencia artificial como apoyo para resolver dudas, revisar errores y comprender algunos conceptos durante el desarrollo. También por medio de esta, específicamente Chat GPT se crearon la simágenes que sirvieron como mockups del proyecto

Los integrantes revisaron y adaptaron el contenido utilizado en el proyecto.
