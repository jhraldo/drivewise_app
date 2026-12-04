# DriveWise

## Sistema móvil de gestión integral del vehículo

DriveWise es una aplicación móvil desarrollada con Flutter que permite a los usuarios gestionar y consultar la información relacionada con sus vehículos desde un solo lugar.

El proyecto busca facilitar el control de los vehículos mediante el registro de gastos, combustible, mantenimientos y documentos, así como la consulta de información, el seguimiento de fechas importantes y la generación de recordatorios.

La aplicación integra servicios en la nube y almacenamiento local para ofrecer persistencia de la información y permitir el acceso a los datos cuando no se dispone de conexión a internet, de acuerdo con las funcionalidades implementadas.

## Equipo de desarrollo

| Integrante | GitHub |
|---|---|
| Jorge Giraldo | [@jhraldo](https://github.com/jhraldo) |
| Santiago Echeverri | [@Tiago013](https://github.com/Tiago013) |
| Alejandra Villa | [@Alehub23](https://github.com/Alehub23) |

## Grupo académico

**20262-IF2004-PROGRAMACIÓN MÓVIL-G602svg**

## Tecnologías y herramientas

El desarrollo de DriveWise utiliza las siguientes tecnologías:

| Tecnología | Uso en el proyecto |
|---|---|
| Flutter | Desarrollo de la aplicación móvil. |
| Dart | Lenguaje de programación. |
| Firebase Authentication | Autenticación de usuarios. |
| Cloud Firestore | Persistencia de información en la nube. |
| SQLite | Almacenamiento local de información. |
| SharedPreferences | Almacenamiento de preferencias de usuario. |
| Flutter Secure Storage | Almacenamiento seguro de información local. |
| Notificaciones locales | Recordatorios y alertas relacionadas con el vehículo. |
| API de NHTSA | Consulta de información y llamados a revisión de vehículos. |
| Wikipedia | Consulta de información complementaria de modelos de vehículos. |

## Arquitectura del proyecto

DriveWise está organizado siguiendo los principios de **Clean Architecture**, complementados con el patrón **MVVM (Model-View-ViewModel)** para separar las responsabilidades de presentación, lógica de negocio y acceso a datos.

La arquitectura se divide en tres capas principales:

### 1. Domain

Contiene la lógica central del negocio, independiente de los servicios externos y de los mecanismos de almacenamiento.

Incluye:

- Entidades que representan los conceptos principales de la aplicación.
- Contratos de repositorios que definen las operaciones disponibles.
- Abstracciones que permiten desacoplar la lógica de negocio de la infraestructura.

### 2. Data

Contiene las implementaciones necesarias para obtener, almacenar y sincronizar la información.

Incluye:

- Repositorios para Firebase y SQLite.
- Modelos y DTO para la transformación de datos.
- Coordinadores de persistencia que integran almacenamiento local y remoto.
- Servicios de acceso a APIs externas.
- Servicios relacionados con notificaciones y almacenamiento.

### 3. Presentation

Contiene las pantallas, widgets y ViewModels que conforman la interfaz de usuario.

Utiliza MVVM para separar la representación visual de la lógica de presentación y las operaciones solicitadas a los repositorios.

### Persistencia y funcionamiento sin conexión

La aplicación combina Cloud Firestore y SQLite para gestionar la información del usuario.

Los repositorios y coordinadores permiten centralizar las operaciones de almacenamiento, consulta y sincronización, evitando que las pantallas dependan directamente de Firebase.

Esta organización facilita el mantenimiento del código, la independencia entre capas y la evolución de los mecanismos de persistencia.

## Funcionalidades de la aplicación

DriveWise reúne diferentes herramientas para la gestión del vehículo:

### Usuarios y cuenta
- Registro de usuarios.
- Inicio de sesión mediante correo electrónico y contraseña.
- Gestión de la información de la cuenta.
- Preferencias de la aplicación.
- Selección entre tema claro y oscuro.

### Gestión de vehículos
- Registro y consulta de vehículos.
- Selección de modelos desde un catálogo.
- Consulta de información e imágenes de los modelos.
- Consulta de llamados a revisión.
- Persistencia local y remota de la información.

### Mantenimientos
- Registro de mantenimientos.
- Consulta del historial de mantenimiento.
- Seguimiento de actividades relacionadas con el vehículo.

### Gastos y combustible
- Registro y consulta de gastos.
- Visualización de los gastos acumulados.
- Organización de la información económica relacionada con el vehículo.
- Gestión de la información de combustible contemplada en el proyecto.

### Documentos
- Registro y consulta de documentos del vehículo.
- Asociación de evidencias mediante imágenes o archivos PDF.
- Gestión de información del SOAT.
- Consulta de fechas de vencimiento.

### Recordatorios
- Consulta de fechas importantes.
- Alertas relacionadas con el vencimiento del SOAT.
- Notificaciones locales para mantener informado al usuario.

## Estructura del proyecto

La organización general del código fuente es la siguiente:

```text
drivewise_app/
│
├── android/
├── ios/
├── web/
│
├── docs/
│   ├── definicion.md
│   ├── mockup/
│   └── presentacion/
│
├── lib/
│   ├── main.dart
│   │
│   ├── data/
│   │   ├── dtos/
│   │   ├── firestore/
│   │   ├── models/
│   │   ├── repositories/
│   │   ├── sqlite/
│   │   └── services/
│   │
│   ├── domain/
│   │   ├── entities/
│   │   └── repositories/
│   │
│   └── presentation/
│       ├── auth/
│       ├── cuenta/
│       ├── documentos/
│       ├── gastos/
│       ├── inicio/
│       ├── recordatorios/
│       ├── vehiculos/
│       └── ...
│
├── test/
│
├── firebase.json
├── firestore.rules
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

La estructura puede ampliarse a medida que se incorporen nuevos componentes y funcionalidades.

## Instalación y ejecución

### Requisitos previos

Para ejecutar el proyecto se requiere:

- Flutter instalado y configurado.
- Dart incluido con Flutter.
- Android Studio o un entorno compatible para ejecutar la aplicación.
- Un dispositivo físico o emulador.
- Configuración de un proyecto Firebase compatible con la aplicación.

### 1. Clonar el repositorio

```bash
git clone https://github.com/jhraldo/drivewise_app.git
```

Ingresar a la carpeta:

```bash
cd drivewise_app
```

### 2. Instalar dependencias

```bash
flutter pub get
```

### 3. Configurar Firebase

La aplicación utiliza Firebase Authentication y Cloud Firestore.

Para ejecutar el proyecto con una configuración propia, se debe disponer de un proyecto Firebase y de los archivos de configuración correspondientes para las plataformas que se vayan a utilizar.

También deben configurarse las reglas de seguridad de Firestore.

### 4. Ejecutar la aplicación

```bash
flutter run
```

## Pruebas y análisis de código

El proyecto incorpora pruebas automatizadas para verificar el comportamiento de sus componentes.

Para ejecutar las pruebas:

```bash
flutter test
```

Para analizar el código y detectar problemas:

```bash
flutter analyze
```

## Documentación del proyecto

La documentación completa se encuentra en:

[Documento de definición de DriveWise](docs/definicion.md)

Este documento contiene:

- Descripción del problema y justificación.
- Objetivos generales y específicos.
- Alcance y funcionalidades.
- Requerimientos funcionales y no funcionales.
- Reglas de negocio.
- Modelo de datos.
- Diseño de pantallas y mockups.
- Historias de usuario.
- Arquitectura técnica.
- Organización de las capas.
- Persistencia local y almacenamiento en la nube.
- Funcionamiento sin conexión y sincronización.
- Contribuciones e historial del proyecto.

## Repositorio y control de versiones

El código fuente y el historial de desarrollo se encuentran disponibles en GitHub:

[https://github.com/jhraldo/drivewise_app](https://github.com/jhraldo/drivewise_app)

El equipo utiliza Git y GitHub para gestionar las ramas de trabajo, registrar los cambios mediante commits y realizar la integración de funcionalidades mediante Pull Requests.

## Uso de inteligencia artificial

Durante el desarrollo se utilizó inteligencia artificial como herramienta de apoyo para resolver dudas técnicas, analizar errores, comprender conceptos de programación, revisar código y apoyar la elaboración de documentación.

Adicionalmente, se utilizó ChatGPT para generar imágenes que sirvieron como referencia visual y mockups de algunas pantallas de la aplicación.

Los integrantes revisaron, adaptaron y validaron los contenidos y las soluciones incorporadas al proyecto.

## Estado del proyecto

DriveWise es un proyecto académico desarrollado para la asignatura **Programación Móvil (IF2004)**.

El proyecto cuenta con una aplicación funcional, arquitectura organizada por capas, integración con servicios de Firebase, almacenamiento local mediante SQLite, gestión de diferentes módulos del vehículo y pruebas automatizadas.

Su desarrollo se orienta a consolidar una solución móvil que facilite la administración de la información vehicular, manteniendo una estructura que permita incorporar mejoras y nuevas funcionalidades.