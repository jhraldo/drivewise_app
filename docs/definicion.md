# Definición del proyecto DriveWise

## Ficha del proyecto

| Dato | Información |
|---|---|
| Proyecto | DriveWise |
| Asignatura | Programación Móvil (IF2004) |
| Grupo | 20262-IF2004-PROGRAMACIÓN MÓVIL-G602svg |
| Integrantes | Jorge Giraldo, Santiago Echeverri y Alejandra Villa |
| Versión del documento | 1.4 |
| Fecha de actualización | 3 de diciembre de 2026 |

## Tabla de contenido

1. [Descripción general](#1-descripción-general)
2. [Problema](#2-problema)
3. [Objetivos](#3-objetivos)
4. [Stakeholders, actores y roles](#4-stakeholders-actores-y-roles)
5. [Alcance](#5-alcance)
6. [Funcionalidades](#6-funcionalidades)
7. [Requerimientos funcionales](#7-requerimientos-funcionales)
8. [Requerimientos no funcionales](#8-requerimientos-no-funcionales)
9. [Reglas de negocio](#9-reglas-de-negocio)
10. [Modelo de datos](#10-modelo-de-datos)
11. [Pantallas y mapa de navegación](#11-pantallas-y-mapa-de-navegación)
12. [Mockups de la aplicación](#12-mockups-de-la-aplicación)
13. [Historias de usuario, caso de uso, restricciones y supuestos](#13-historias-de-usuario-caso-de-uso-restricciones-y-supuestos)
14. [Arquitectura técnica y navegación implementada](#14-arquitectura-técnica-y-navegación-implementada)
15. [Almacenamiento local, nube y funcionamiento sin conexión](#15-almacenamiento-local-nube-y-funcionamiento-sin-conexión)
16. [Contribuciones, historial y referencias](#16-contribuciones-historial-y-referencias)

---

## 1. Descripción general

DriveWise es una aplicación móvil pensada para ayudar a los usuarios a llevar un mejor control de la información relacionada con sus vehículos.

La idea es reunir en un mismo lugar datos que normalmente se encuentran separados, como los gastos, el combustible, los mantenimientos y los documentos del vehículo. También se contempla una sección de recordatorios para tener presentes fechas importantes, por ejemplo, el vencimiento del SOAT y de la revisión técnico-mecánica.

El proyecto se desarrolla como parte de la asignatura Programación Móvil (IF2004), utilizando Flutter y Dart.

## 2. Problema

Muchas personas llevan el control de los gastos, mantenimientos y documentos de sus vehículos de manera manual o utilizando diferentes herramientas. Esto puede dificultar la consulta de la información y hacer que se olviden fechas importantes, como el vencimiento de un documento o la fecha de un mantenimiento.

Además, cuando no se lleva un registro organizado, puede ser complicado conocer cuánto dinero se ha invertido en el vehículo o consultar qué trabajos se le han realizado.

Por esta razón, se propone DriveWise como una aplicación que permita organizar esta información y consultarla desde un solo lugar.

## 3. Objetivos

### Objetivo general

Desarrollar una aplicación móvil que permita organizar y consultar la información principal de uno o varios vehículos, incluyendo sus gastos, mantenimientos, documentos y recordatorios.

### Objetivos específicos

- Registrar y consultar la información de los vehículos.
- Registrar los gastos relacionados con un vehículo.
- Llevar un registro de los gastos de combustible.
- Registrar los mantenimientos realizados y los que se encuentren pendientes.
- Guardar y consultar la información de los documentos del vehículo.
- Mostrar recordatorios de fechas importantes.
- Consultar el historial de información del vehículo.

## 4. Stakeholders, actores y roles

El usuario principal de DriveWise es el propietario o responsable de un vehículo, quien utilizará la aplicación para organizar y consultar su información.

También se identifica al equipo de desarrollo, encargado de construir, probar y mantener la aplicación durante el proyecto académico.

| Actor | Descripción |
|---|---|
| Usuario | Persona que utiliza la aplicación para administrar la información de sus vehículos. |
| Administrador | Rol contemplado para la administración del sistema, si se requiere en una etapa posterior. |
| Equipo de desarrollo | Grupo encargado de analizar, diseñar, desarrollar y probar la aplicación. |

## 5. Alcance

DriveWise se desarrolla para que cada usuario pueda reunir en un mismo lugar la información más importante de sus vehículos. El alcance incluye el registro y consulta de vehículos, gastos, mantenimientos y documentos, además de la consulta de llamados a revisión y el seguimiento del SOAT.

También se trabaja en que la información no dependa por completo de tener internet. Para eso se incorporaron bases de datos SQLite en el teléfono y repositorios que permiten trabajar con datos locales y con Firestore. Esta parte ya está integrada en varios módulos, aunque todavía hay diferencias entre ellos y no se debe considerar que toda la aplicación tenga un modo sin conexión terminado.

En la versión que se encuentra en la rama `main` también se incorporaron el cambio de tema claro u oscuro con preferencia guardada, el almacenamiento seguro del token de Firebase y una estructura por capas para separar la interfaz, las reglas del dominio y el acceso a los datos.

Hay funciones que siguen haciendo parte del alcance esperado, pero que todavía no están terminadas: la pantalla de perfil, el registro independiente de cargas de combustible, los recordatorios adicionales y el manejo de un SOAT por cada vehículo.

Por ahora no se contemplan compras, pagos dentro de la aplicación ni venta de vehículos. Las consultas a servicios externos se limitan a las APIs que ya se integraron para el catálogo de modelos, los llamados a revisión y las imágenes de referencia.

## 6. Funcionalidades

Desde el inicio se pensó que DriveWise fuera una aplicación sencilla: entrar, registrar el vehículo y encontrar en un solo sitio sus datos, gastos, documentos y mantenimientos. Durante el desarrollo se fueron agregando funciones y algunas ya están listas, mientras que otras siguen pendientes.

**Funciones implementadas en la versión actual:**

- Crear una cuenta e iniciar sesión con correo y contraseña.
- Registrar y consultar vehículos.
- Buscar modelos en el catálogo de NHTSA y consultar llamados a revisión.
- Consultar una imagen de referencia del modelo mediante Wikipedia, cuando está disponible.
- Registrar gastos y consultar el listado y el total gastado.
- Registrar mantenimientos y consultar el resumen y el historial.
- Registrar, editar y eliminar documentos del vehículo, con soporte para imágenes y archivos PDF.
- Registrar los datos del SOAT y consultar su estado de vigencia mediante SQLite y Firestore coordinados.
- Mostrar una alerta cuando el SOAT está próximo a vencer o ya venció.
- Cambiar entre tema claro y oscuro y conservar la preferencia al volver a abrir la aplicación.
- Guardar el token de Firebase en almacenamiento seguro y eliminarlo al cerrar la sesión.
- Consultar información desde la nube y mantener copias locales en los módulos que cuentan con esa integración.

**Funciones recortadas del alcance (solo se diseñaron como mockup):**

- Pantalla de perfil para consultar y actualizar los datos del usuario (RF-13).
- Registro e historial de cargas de combustible (RF-07). El formulario del vehículo sí guarda el tipo de combustible.

Se dejaron fuera de la demo para priorizar lo que pide el entregable final: persistencia en la nube y en el teléfono, funcionamiento sin conexión y arquitectura por capas.

**Funciones que todavía están incompletas:**

- Recordatorios para revisión técnico-mecánica, otros seguros, cambio de aceite y llantas.
- Asociar un registro de SOAT a cada vehículo, en lugar de manejar un único registro por usuario.
- Programar el aviso del SOAT para que se active en una fecha determinada, incluso cuando el usuario no haya abierto la aplicación.
- Terminar de validar el comportamiento sin conexión y la sincronización de cambios en todos los módulos.

Esta separación es importante para no presentar como terminado algo que todavía está en desarrollo. La aplicación ya cuenta con varias funciones operativas, pero el alcance completo que se planteó al comienzo aún tiene trabajo pendiente.

## 7. Requerimientos funcionales

La siguiente tabla recoge lo que DriveWise debe permitir hacer y el estado que tiene cada punto en la versión revisada de `main`. Así queda más claro qué se puede probar hoy y qué todavía hace parte de los pendientes.

La prioridad sigue este criterio: **Alta** para lo que forma el flujo principal (cuenta, vehículos, gastos, mantenimientos, documentos y aviso del SOAT); **Media** para lo que mejora la experiencia pero no bloquea el flujo; **Baja** para lo que solo se diseñó como mockup y se recortó del alcance.

| ID | Requerimiento funcional | Prioridad | Estado actual |
|---|---|---|---|
| RF-01 | El usuario podrá ingresar a la aplicación desde la pantalla de inicio de sesión. | Alta | Implementado con Firebase Authentication. |
| RF-02 | El usuario podrá crear una cuenta para utilizar la aplicación. | Alta | Implementado con correo y contraseña. |
| RF-03 | El usuario podrá registrar la información de uno o varios vehículos. | Alta | Implementado; el formulario guarda primero una copia local y luego intenta enviarla a Firestore. |
| RF-04 | El usuario podrá consultar la información de sus vehículos. | Alta | Implementado. Hay consulta en Firestore y respaldo local en el módulo Mi vehículo; el flujo completo sin conexión todavía requiere pruebas adicionales. |
| RF-05 | El usuario podrá registrar gastos asociados a su vehículo. | Alta | Implementado con Firestore y copia local en SQLite. |
| RF-06 | El usuario podrá consultar los gastos registrados y el total acumulado. | Alta | Implementado. La pantalla escucha los cambios de Firestore y muestra el aviso de datos en caché cuando corresponde. |
| RF-07 | El usuario podrá registrar y consultar cargas de combustible. | Baja | **Recortado.** Solo se diseñó como mockup; quedó fuera del alcance de la demo para priorizar la persistencia nube/teléfono, el modo sin conexión y la arquitectura por capas. El tipo de combustible sí se guarda como dato del vehículo. |
| RF-08 | El usuario podrá registrar y consultar mantenimientos realizados o pendientes. | Alta | Implementado con SQLite y Firestore mediante un coordinador de repositorios. Falta ampliar las pruebas del funcionamiento sin conexión. |
| RF-09 | El usuario podrá guardar, consultar, editar y eliminar documentos del vehículo. | Alta | Implementado con SQLite y Firestore; permite adjuntar imágenes y PDF. |
| RF-10 | El sistema mostrará recordatorios relacionados con fechas importantes. | Alta | Parcial. El recordatorio del SOAT está implementado; los demás aparecen como próximos. |
| RF-11 | El usuario podrá consultar el historial de información de su vehículo. | Media | Parcial. Hay historial de gastos y mantenimientos, pero no un historial general que reúna todos los eventos del vehículo. |
| RF-12 | El usuario podrá seleccionar entre el tema claro y el tema oscuro. | Media | Implementado. La preferencia queda guardada en el dispositivo. |
| RF-13 | El usuario podrá consultar y actualizar la información de su perfil. | Baja | **Recortado.** Solo se diseñó como mockup (P-10); quedó fuera del alcance de la demo por la misma priorización. El nombre del perfil sí se guarda al registrarse y se muestra en el saludo del inicio. |
| RF-14 | El usuario podrá registrar el SOAT de cada vehículo. | Media | Parcial. El módulo ya utiliza SQLite y Firestore mediante un coordinador, pero la pantalla todavía no completa la gestión independiente por vehículo. |

## 8. Requerimientos no funcionales

| ID | Requerimiento no funcional |
|---|---|
| RNF-01 | La aplicación debe ser sencilla de utilizar y sus opciones principales deben ser fáciles de encontrar. |
| RNF-02 | La navegación entre pantallas debe ser clara y mantener una presentación coherente. |
| RNF-03 | La aplicación debe desarrollarse utilizando Flutter y Dart. |
| RNF-04 | La información debe presentarse de forma organizada y legible en los dispositivos compatibles. |
| RNF-05 | Los formularios deben validar los datos obligatorios antes de aceptar un registro. |
| RNF-06 | Los datos que cuenten con persistencia local deben mantenerse disponibles al cerrar y volver a abrir la aplicación. |
| RNF-07 | La aplicación debe separar la información de cada usuario y proteger las operaciones en la base de datos en la nube mediante las reglas de Firestore. |
| RNF-08 | Las preferencias visuales, como el tema claro u oscuro, deben conservarse entre aperturas de la aplicación. |
| RNF-09 | Los módulos que ofrecen trabajo sin conexión deben conservar los cambios locales pendientes y permitir su sincronización posterior. Este comportamiento se encuentra implementado de forma parcial y se debe seguir validando. |

## 9. Reglas de negocio

| ID | Regla de negocio |
|---|---|
| RN-01 | Los gastos, registros de combustible y mantenimientos deben estar relacionados con un vehículo. |
| RN-02 | Los gastos deben registrar como mínimo la información necesaria para identificar el concepto y el valor. |
| RN-03 | Los documentos pueden tener una fecha de vencimiento. |
| RN-04 | Los mantenimientos pueden programarse por fecha o por kilometraje. |
| RN-05 | El kilometraje de un vehículo normalmente no debe ser inferior a un registro anterior. |
| RN-06 | Los recordatorios deben permitir identificar las fechas o actividades que requieren atención. |
| RN-07 | Los campos obligatorios de los formularios deben diligenciarse antes de guardar la información. |

## 10. Modelo de datos

La información de DriveWise se organiza alrededor del vehículo. Un usuario puede tener uno o varios vehículos y cada vehículo puede relacionarse con diferentes registros.

| Entidad | Descripción | Relación principal |
|---|---|---|
| Usuario | Persona que utiliza la aplicación. | Puede tener uno o varios vehículos. |
| Vehículo | Información básica del vehículo del usuario. | Se relaciona con gastos, combustible, mantenimientos, documentos y recordatorios. |
| Gasto | Registro de un gasto realizado en el vehículo. | Pertenece a un vehículo. |
| Combustible | Registro previsto para guardar cargas, cantidad, valor y fecha. | Pertenece a un vehículo; el historial de cargas todavía no está implementado. |
| Mantenimiento | Registro de un mantenimiento realizado o pendiente. | Pertenece a un vehículo. |
| Documento | Información de documentos del vehículo y sus fechas. | Pertenece a un vehículo. |
| Recordatorio | Información de una fecha o actividad que el usuario debe tener presente. | Se relaciona con un vehículo. |
| SOAT | Datos de la póliza y sus fechas de expedición y vencimiento. | La entidad y los repositorios contemplan `vehiculoId`, pero la pantalla actual utiliza la consulta general; la gestión completa e independiente por vehículo está pendiente. |

Relación general de las entidades:

```text
Usuario
   |
   +--- Vehículo
          |
          +--- Gastos
          |
          +--- Combustible
          |
          +--- Mantenimientos
          |
          +--- Documentos
          |
          +--- Recordatorios
```

Este modelo representa la organización conceptual de la información del proyecto. La forma en que se guarda en la versión actual se explica en el punto [14.7](#147-almacenamiento-de-la-información).

## 11. Pantallas y mapa de navegación

### 11.1 Pantallas contempladas en los mockups

| ID | Pantalla | Descripción | Estado en el código revisado |
|---|---|---|---|
| P-01 | Inicio de sesión | Permite ingresar a la aplicación. | Funcional. Valida el correo y la contraseña con Firebase. |
| P-02 | Registro de usuario | Permite crear los datos de un usuario. | Funcional. Está en la misma pantalla del inicio de sesión y crea la cuenta en Firebase. |
| P-03 | Dashboard o Inicio | Muestra un resumen y accesos a las secciones principales. | Funcional. Muestra los vehículos del usuario y accesos a Gastos y Recordatorios. |
| P-04 | Mi vehículo | Muestra información general del vehículo. | Funcional. Registra y consulta vehículos, muestra la foto del modelo y los llamados a revisión. Tiene respaldo local en SQLite y recuperación local cuando falla la consulta en Firestore; falta validar y completar el ciclo de sincronización. |
| P-05 | Mantenimiento | Presenta información de mantenimientos, próximos e historial. | Funcional. Guarda primero en SQLite y utiliza un coordinador para sincronizar con Firestore; si no hay conexión, consulta la información local. Falta ampliar las pruebas de recuperación y sincronización. |
| P-06 | Nuevo gasto | Permite ingresar la información de un gasto. | Funcional. Valida los datos y guarda el gasto. |
| P-07 | Gastos | Muestra los gastos registrados. | Funcional. Lista los gastos y el total. Escucha Firestore, muestra datos en caché y mantiene una copia en SQLite. |
| P-08 | Recordatorios | Muestra recordatorios del vehículo. | Parcial. Funciona el recordatorio del SOAT; los demás aparecen como "Próximamente". |
| P-09 | Detalle SOAT | Muestra información relacionada con el SOAT. | Funcional. Formulario para registrar las fechas y los datos del SOAT. |
| P-10 | Perfil | Presenta la información del usuario. | Mockup de referencia; no implementada como pantalla funcional. |

Además de las pantallas de los mockups, se agregaron estas:

| Pantalla | Descripción |
|---|---|
| Documentos del vehículo | Registra, edita y elimina documentos, con opción de adjuntar una foto o un PDF. |
| Llamados a revisión | Lista y detalle de los llamados a revisión del modelo (API de NHTSA). |
| Seleccionar modelo | Catálogo de modelos para llenar el campo Modelo al registrar un vehículo. |
| Detalle de gasto | Muestra todos los datos de un gasto guardado. |

### 11.2 Mapa de navegación

El flujo principal comienza en la pantalla de inicio de sesión y continúa hacia el Dashboard. Desde allí se puede acceder a las secciones principales. La pantalla de Mi vehículo permite entrar a Mantenimiento, y desde Recordatorios se puede consultar el detalle del SOAT. Desde Gastos se puede abrir el formulario Nuevo gasto.

![Diagrama de navegación de DriveWise](diagrama_navegacion.png)

### 11.3 Navegación representada de forma simplificada

```text
                  +------------------+
                  | P-01 Login       |
                  +------------------+
                           |
                           v
                  +------------------+
                  | P-03 Dashboard    |
                  +------------------+
                    /      |       \
                   v       v        v
          +------------+ +------+ +----------------+
          | P-04 Mi    | | P-07 | | P-08           |
          | vehículo   | |Gastos| | Recordatorios  |
          +------------+ +------+ +----------------+
                 |          |             |
                 v          v             v
          +------------+ +----------+ +------------+
          | P-05       | | P-06     | | P-09       |
          |Mantenimiento| |Nuevo gasto| |Detalle SOAT|
          +------------+ +----------+ +------------+
```

El perfil (P-10) forma parte de los diseños de referencia, pero no está conectado al flujo funcional actual. El registro de usuario (P-02) se hace desde la misma pantalla de inicio de sesión. La navegación completa de la versión actual está en el punto [14.4](#144-navegación-y-paso-de-información).

## 12. Mockups de la aplicación

Los siguientes mockups se elaboraron como referencia visual para el diseño de DriveWise. Se incluyen directamente en este documento para que puedan consultarse sin abrir cada imagen por separado. Las imágenes se encuentran en la carpeta `docs/mockup/` del proyecto y se muestran aquí mediante rutas relativas, por lo que deben conservarse junto con este archivo `definicion.md`.

### P-01. Inicio de sesión

Esta pantalla representa el ingreso del usuario a la aplicación.

![Mockup P-01 - Inicio de sesión](mockup/01_login.png)

### P-02. Registro de usuario

Esta pantalla representa el formulario propuesto para crear una cuenta de usuario.

![Mockup P-02 - Registro de usuario](mockup/02_registro.png)

### P-03. Dashboard o Inicio

Esta pantalla presenta un resumen general del vehículo y accesos a las principales funciones de la aplicación.

![Mockup P-03 - Dashboard](mockup/03_dashboard.png)

### P-04. Mi vehículo

Esta pantalla muestra la información general del vehículo registrado.

![Mockup P-04 - Mi vehículo](mockup/04_mi_vehiculo.png)

### P-05. Mantenimiento

Esta pantalla permite visualizar la propuesta de organización de los mantenimientos, tanto los próximos como los realizados.

![Mockup P-05 - Mantenimiento](mockup/05_mantenimiento.png)

### P-06. Nuevo gasto

Esta pantalla representa el formulario para registrar un gasto relacionado con el vehículo.

![Mockup P-06 - Nuevo gasto](mockup/06_nuevo_gasto.png)

### P-07. Gastos

Esta pantalla presenta la propuesta visual del listado y resumen de gastos.

![Mockup P-07 - Gastos](mockup/07_gastos.png)

### P-08. Recordatorios

Esta pantalla reúne los recordatorios relacionados con documentos y actividades del vehículo.

![Mockup P-08 - Recordatorios](mockup/08_recordatorios.png)

### P-09. Detalle SOAT

Esta pantalla muestra la información propuesta para consultar los datos del SOAT.

![Mockup P-09 - Detalle SOAT](mockup/09_soat.png)

### P-10. Perfil

Esta pantalla representa la información del perfil del usuario.

![Mockup P-10 - Perfil](mockup/10_perfil.png)

## 13. Historias de usuario, caso de uso, restricciones y supuestos

### 13.1 Historias de usuario

**HU-01:** Como usuario quiero registrar mi vehículo para tener su información organizada en la aplicación.

**HU-02:** Como usuario quiero registrar los gastos de mi vehículo para llevar un control del dinero que invierto en él.

**HU-03:** Como usuario quiero registrar los mantenimientos para consultar qué trabajos se le han realizado al vehículo.

**HU-04:** Como usuario quiero consultar recordatorios para no olvidar fechas importantes relacionadas con mi vehículo.

**HU-05:** Como usuario quiero consultar los documentos del vehículo para tener su información reunida en un mismo lugar.

### 13.2 Caso de uso principal: administrar la información del vehículo

El usuario ingresa a la aplicación y accede al Dashboard. Desde allí puede consultar la información general del vehículo y entrar a las secciones disponibles, como gastos, mantenimientos y recordatorios. En la sección de gastos puede abrir el formulario, diligenciar la información solicitada y regresar al listado para consultar el registro.

### 13.3 Restricciones

- La aplicación se desarrolla utilizando Flutter y Dart.
- El desarrollo debe mantenerse dentro de los conceptos, herramientas y paquetes trabajados en la asignatura.
- La navegación debe ser sencilla y permitir regresar a las pantallas anteriores.
- Las pantallas deben conservar una presentación coherente con los diseños definidos para el proyecto.
- Las funcionalidades se implementarán por etapas, de acuerdo con el tiempo y el alcance de la entrega académica.

### 13.4 Supuestos

- El usuario tendrá acceso a un dispositivo compatible con la aplicación.
- El usuario ingresará información correcta sobre su vehículo y sus registros.
- Los recordatorios dependerán de las fechas o datos que se encuentren registrados.
- Las funciones que requieran servicios externos dependerán de la disponibilidad y condiciones de las API utilizadas.
- Los mockups representan una guía visual y pueden ajustarse durante el desarrollo para mantener coherencia con las funcionalidades implementadas.

## 14. Arquitectura técnica y navegación implementada

### 14.1 Tecnologías

DriveWise está desarrollado con Flutter y Dart. La interfaz utiliza los componentes de Material de Flutter.

El proyecto utiliza Flutter y Dart. En el entorno donde se revisó esta versión se trabajó con Flutter 3.44.9 y Dart 3.12.2. En `pubspec.yaml` se declara la restricción de SDK `^3.12.2`.

Los paquetes principales que aparecen en el archivo `pubspec.yaml` son:

| Paquete | Versión declarada | Para qué se usa |
|---|---:|---|
| `firebase_core` | 5.1.0 | Inicializar Firebase en la aplicación. |
| `firebase_auth` | 7.0.1 | Crear cuentas e iniciar sesión con correo y contraseña. |
| `cloud_firestore` | 7.1.0 | Guardar y consultar información en la nube. |
| `sqflite` | 2.4.2+1 | Guardar información en una base de datos SQLite local. |
| `shared_preferences` | 2.5.5 | Conservar preferencias no sensibles, como el tema elegido. |
| `flutter_secure_storage` | 11.2.0 | Guardar el token de Firebase en el almacenamiento seguro del dispositivo. |
| `flutter_local_notifications` | 22.3.3 | Mostrar notificaciones locales, como el aviso del SOAT. |
| `http` | 1.6.0 | Consultar las APIs de NHTSA y Wikipedia. |
| `file_picker` | 13.3.3 | Seleccionar archivos desde el dispositivo. |
| `image_picker` | 1.2.4 | Seleccionar imágenes. |
| `syncfusion_flutter_pdfviewer` | 35.1.43 | Visualizar documentos PDF dentro de la aplicación. |
| `sqflite_common_ffi_web` | 1.2.2 | Permitir el uso de SQLite en la versión web. |

### 14.2 Estructura actual del código

El código está organizado en tres capas. Cada capa tiene una tarea:

- **`data`**: guarda y consulta la información (Firebase, SQLite y APIs externas).
- **`domain`**: define los datos principales de la aplicación (vehículo, usuario, documento) y las acciones que se pueden hacer con ellos. No depende de Flutter ni de Firebase.
- **`presentation`**: contiene las pantallas, sus ViewModels y los widgets reutilizables.

```text
lib/
├── main.dart                   Arranque de la aplicación y tema
├── firebase_options.dart       Configuración de Firebase
├── data/
│   ├── dtos/                   Conversión de vehículo, gasto y mantenimiento (Firestore y SQLite)
│   ├── firestore/              Implementaciones con Firebase
│   ├── sqlite/                 Implementaciones con SQLite (teléfono)
│   ├── models/                 Conversión del SOAT (soat.dart)
│   ├── repositories/           Coordinadores nube + teléfono y repositorios de las APIs
│   └── services/               NHTSA, Wikipedia, notificaciones (AvisosLocales) y archivos
├── domain/
│   ├── entities/               Vehículo, usuario, documento, archivo adjunto, gasto, SOAT y mantenimiento
│   ├── models/                 Modelo de vehículo, llamado a revisión e imagen (APIs)
│   ├── repositories/           Contratos: cuenta, vehículos, gastos, SOAT, mantenimiento,
│   │                           documentos, archivos y avisos
│   └── usecases/               Acciones: observar vehículos, guardar documento, etc.
└── presentation/
    ├── auth/                   Inicio de sesión y registro
    ├── inicio/                 Pantalla de inicio
    ├── cuenta/                 Estado de la sesión
    ├── vehiculos/              Mi vehículo y registro de vehículo
    ├── catalogo/               Selección de modelo
    ├── llamados/               Llamados a revisión
    ├── mantenimiento/          Mantenimientos
    ├── documentos/             Documentos y detalle del SOAT
    ├── gastos/                 Gastos, nuevo gasto y detalle de gasto
    └── recordatorios/          Recordatorios
```

**Regla de dependencia.** `main.dart` es el único archivo que crea las implementaciones concretas (Firestore, SQLite, coordinadores, notificaciones y servicios de las APIs) y las entrega por constructor: `MainApp` → `InicioPantalla` → `MiVehiculoPage` → Mantenimiento y Documentos. Las pantallas de cuenta, inicio, gastos, SOAT, recordatorios, mantenimiento y documentos solo conocen los contratos de `domain`. El módulo de APIs (catálogo, llamados e imagen del modelo) sigue el patrón MVVM y Repository de la semana 12: su ViewModel recibe el repositorio de `data` por constructor, también creado en `main.dart`.

### 14.3 Descripción de los archivos principales

| Archivo | Responsabilidad |
|---|---|
| `main.dart` | Inicia Firebase y las notificaciones, recupera el tema guardado, decide la pantalla inicial y es el único que crea las implementaciones concretas: coordinadores de vehículos, gastos, SOAT, mantenimiento y documentos, el selector de archivos, los avisos y los repositorios de las APIs. Las entrega por constructor como contratos de `domain`. |
| `presentation/auth/login.dart` | Inicio de sesión y creación de cuenta con Firebase. |
| `presentation/cuenta/cuenta_view_model.dart` | Indica si hay una sesión iniciada y permite cerrarla. |
| `presentation/inicio/inicio_pantalla.dart` | Pantalla de inicio: lista de vehículos y accesos a Gastos y Recordatorios. Recibe `SoatRepository` y revisa el vencimiento del SOAT. |
| `presentation/inicio/inicio_view_model.dart` | Consulta los vehículos del usuario para la pantalla de inicio. |
| `presentation/vehiculos/mi_vehiculo.dart` | Información del vehículo, formulario de registro y accesos a mantenimiento, documentos y llamados a revisión. |
| `presentation/mantenimiento/mantenimiento.dart` | Registro de mantenimientos, resumen, próximos e historial. Recibe el contrato `MantenimientoRepository`. |
| `presentation/documentos/documentos_page.dart` | Registro, edición y eliminación de documentos, con foto o PDF adjunto. Recibe los contratos `DocumentoRepository` y `ArchivosRepository`. |
| `presentation/documentos/detalle_soat.dart` | Formulario para registrar o modificar el SOAT. Recibe `SoatRepository` y no accede directamente a Firebase. |
| `presentation/gastos/gastos.dart` | Lista de gastos guardados y total gastado. |
| `presentation/gastos/nuevo_gasto.dart` | Formulario de nuevo gasto con sus validaciones. |
| `presentation/gastos/detalle_gasto.dart` | Detalle de un gasto. |
| `presentation/recordatorios/recordatorios.dart` | Tarjeta del SOAT con su estado y demás recordatorios. Recibe `SoatRepository` y `AvisosRepository`. |
| `data/models/soat.dart` | Convierte la entidad SOAT a los formatos de Firestore y SQLite y viceversa. |
| `data/dtos/mantenimiento_dto.dart` | Convierte la entidad `Mantenimiento` a fila de SQLite y a documento de Firestore, y viceversa. |
| `data/repositories/mantenimiento_repository_coordinador.dart` | Implementa `MantenimientoRepository`: guarda primero en SQLite y sincroniza con Firestore, incluidas las eliminaciones pendientes. |
| `data/repositories/documento_repository_coordinador.dart` | Implementa `DocumentoRepository` con SQLite y Firestore. |
| `data/services/documento_archivo_service.dart` | Implementa `ArchivosRepository`: elige el PDF o la foto con `file_picker` e `image_picker`. |
| `data/services/avisos.dart` | Notificación local del vencimiento del SOAT. `AvisosLocales` implementa `AvisosRepository`. |
| `data/sqlite/sqlite_vehiculo_repository.dart` | Implementación local de `VehiculosRepository`, utilizada como fuente alternativa de vehículos. |
| `data/firestore/firestore_vehiculos_repository.dart` | Consulta los vehículos del usuario en Firestore y expone los cambios mediante un `Stream`. |
| `data/firestore/firebase_cuenta_repository.dart` | Observa la sesión de Firebase, obtiene los datos básicos del usuario y gestiona el token guardado en almacenamiento seguro. |

Los archivos del módulo SOAT tienen responsabilidades separadas:

- `domain/entities/soat.dart`: entidad de dominio con los datos y reglas de negocio, incluidos los días para vencer, el estado de vigencia y su descripción.
- `domain/repositories/soat_repository.dart`: contrato con las operaciones de consulta, guardado y eliminación.
- `data/models/soat.dart`: conversión entre la entidad y los formatos de Firestore y SQLite.
- `data/firestore/firestore_soat_repository.dart`: implementación del contrato mediante Firestore.
- `data/sqlite/sqlite_soat_repository.dart`: implementación del contrato mediante SQLite.
- `data/repositories/soat_repository_coordinador.dart`: coordina las implementaciones local y remota.
- `presentation/documentos/detalle_soat.dart` y `presentation/recordatorios/recordatorios.dart`: reciben el contrato del repositorio; no necesitan acceder directamente a Firebase.

El módulo de mantenimiento sigue la misma separación:

- `domain/entities/mantenimiento.dart`: entidad en Dart puro.
- `domain/repositories/mantenimiento_repository.dart`: contrato con consultar, guardar y eliminar.
- `data/dtos/mantenimiento_dto.dart`: conversión entre la entidad y los formatos de SQLite y Firestore.
- `data/repositories/mantenimiento_repository_coordinador.dart`: implementa el contrato combinando SQLite y Firestore.
- `presentation/mantenimiento/mantenimiento.dart`: recibe el contrato desde `main.dart`.

### 14.4 Navegación y paso de información

La navegación entre pantallas se realiza principalmente con `Navigator.push` y `Navigator.pop`, utilizando `MaterialPageRoute`. La primera pantalla depende de la sesión: si el usuario no ha iniciado sesión se muestra el Login; si ya inició sesión se muestra el Inicio.

| Pantalla de origen | Acción | Pantalla de destino | Información que se pasa |
|---|---|---|---|
| Login | Iniciar sesión o crear cuenta | Inicio | El cambio de pantalla es automático al detectar la sesión. |
| Inicio | Seleccionar un vehículo | Mi vehículo | No se pasa un registro específico. |
| Inicio | Registrar vehículo | Registro de vehículo | Devuelve el `Vehiculo` guardado. |
| Inicio | Seleccionar Gastos | Gastos | No se pasa un registro específico. |
| Inicio | Seleccionar Recordatorios | Recordatorios | No se pasa un registro específico. |
| Inicio | Cerrar sesión | Login | El cambio de pantalla es automático al cerrar la sesión. |
| Registro de vehículo | Buscar modelo | Seleccionar modelo | Marca, año y tipo. Devuelve el modelo elegido. |
| Mi vehículo | Seleccionar Mantenimiento | Mantenimiento | Id, marca, modelo, placa, año y kilometraje del vehículo. |
| Mi vehículo | Seleccionar Documentos | Documentos del vehículo | Id del vehículo. |
| Mi vehículo | Seleccionar Llamados a revisión | Llamados a revisión | Marca, modelo y año. |
| Gastos | Seleccionar Nuevo gasto | Nuevo gasto | La lista se actualiza sola al guardar. |
| Gastos | Seleccionar un gasto | Detalle de gasto | El objeto `Gasto` seleccionado. |
| Recordatorios | Consultar SOAT | Detalle SOAT | Devuelve el `Soat` guardado para revisar si hay que mostrar la alerta. |

### 14.5 Estado actual y aspectos pendientes

La versión actual de DriveWise ya tiene varias funciones conectadas a servicios reales y a bases de datos. No se trata solamente de pantallas de muestra: el usuario puede crear su cuenta, registrar información y consultar sus datos. Sin embargo, todavía hay partes del alcance que no se han terminado.

**Implementado en la versión actual:**

- Inicio de sesión y registro de usuarios con Firebase Authentication.
- Registro y consulta de vehículos.
- Catálogo de modelos, llamados a revisión e imagen de referencia mediante NHTSA y Wikipedia.
- Registro y consulta de gastos.
- Registro y consulta de mantenimientos.
- Registro, edición, consulta y eliminación de documentos, con soporte para imágenes y PDF.
- Registro del SOAT y alerta cuando está próximo a vencer o vencido.
- Preferencia de tema claro u oscuro guardada en el dispositivo.
- Almacenamiento del token de Firebase mediante `flutter_secure_storage` y eliminación al cerrar la sesión.
- Repositorios SQLite y Firestore para distintos módulos, con coordinadores de sincronización en documentos, mantenimientos y SOAT.
- Inyección del contrato `SoatRepository` desde `main.dart` hasta las pantallas de Inicio, Recordatorios y Detalle SOAT.
- Contrato `VehiculosRepository` con implementaciones para Firestore y SQLite. La fuente que utiliza el inicio se selecciona desde `main.dart`.

**Recortado del alcance (solo mockup, fuera de la demo):**

- Pantalla de perfil del usuario (RF-13, mockup P-10).
- Registro e historial de cargas de combustible (RF-07).

Se priorizaron la persistencia en la nube y en el teléfono, el funcionamiento sin conexión y la arquitectura por capas, que son condiciones del entregable final.

**Pendiente o por completar:**

- Recordatorios para revisión técnico-mecánica, otros seguros, cambio de aceite y llantas.
- Manejo de un SOAT independiente para cada vehículo.
- Programación de notificaciones del SOAT para una fecha determinada, sin depender de abrir la aplicación.
- Terminar de validar el funcionamiento sin conexión y la sincronización de vehículos y mantenimientos en distintos escenarios.
- Revisar el aislamiento de los datos locales por usuario. La tabla SQLite de vehículos que está en esta versión no tiene una columna `uid`, por lo que se debe validar el comportamiento cuando más de una cuenta utiliza el mismo dispositivo.
- Aumentar la cobertura de pruebas automatizadas para persistencia, sincronización y recuperación después de una pérdida de conexión.

El detalle de qué hace cada módulo cuando no hay internet está explicado en el punto 15. Es importante tener presente que la persistencia local está integrada, pero el comportamiento no es idéntico en todos los módulos.

### 14.6 Integración con APIs externas (NHTSA y Wikipedia)

DriveWise consume dos APIs públicas de la NHTSA (National Highway Traffic Safety Administration de Estados Unidos). Además, consulta la API de Wikipedia para mostrar la foto del modelo. Ninguna de estas APIs requiere clave, por lo que el repositorio no contiene credenciales para ellas.

| API | Endpoint | Uso en la aplicación |
|---|---|---|
| Catálogo vPIC | `https://vpic.nhtsa.dot.gov/api/vehicles/GetModelsForMakeYear/make/{marca}/modelyear/{año}?format=json` | Botón de búsqueda en el campo Modelo del registro de vehículo. Para motocicletas se agrega `/vehicletype/motorcycle`. Para automóviles se piden todos los modelos y se quitan los de moto, porque las camionetas están clasificadas como otro tipo de vehículo. |
| Llamados a revisión | `https://api.nhtsa.gov/recalls/recallsByVehicle?make={marca}&model={modelo}&modelYear={año}` | Tarjeta "Llamados a revisión" en Mi vehículo, con lista y detalle de cada llamado. |
| Wikipedia (resumen de artículo) | `https://en.wikipedia.org/api/rest_v1/page/summary/{Marca_Modelo}` | Foto del modelo en la tarjeta principal de Mi vehículo. Si no hay artículo o foto, se muestra el ícono. |

La API de Wikipedia no pide clave, pero Wikimedia pide identificar la aplicación con el encabezado `User-Agent`; por eso `WikipediaService` lo envía en la petición y en la descarga de la imagen. Las imágenes tienen licencia libre y se muestran con la atribución "Imagen: Wikipedia". La foto corresponde al modelo, no necesariamente al año del vehículo.

**Organización del código (MVVM y Repository):**

```text
lib/
├── domain/models/            modelo_vehiculo.dart, llamado_revision.dart, imagen_vehiculo.dart
├── data/services/            nhtsa_service.dart, wikipedia_service.dart
├── data/repositories/        datos_exception.dart, catalogo_repository.dart, llamados_repository.dart, imagenes_repository.dart
└── presentation/
    ├── catalogo/             view_models/ y widgets/ (selección de modelo)
    ├── llamados/             view_models/ y widgets/ (lista y detalle)
    └── vehiculos/            view_models/ y widgets/ (imagen del modelo)
```

**Manejo de la petición:**

- Petición `GET` con el paquete `http` y `Uri.parse`. Los nombres con espacios se codifican con `Uri.encodeComponent`.
- Tiempo máximo de espera de 5 segundos con `.timeout`.
- Si `statusCode` es distinto de 200 se lanza `EstadoHttpException`.
- El repositorio convierte los errores en `DatosException`: `TimeoutException` → tiempo, `SocketException` → sin conexión, código 400 → vehículo no encontrado, otros códigos → servidor, JSON inválido → formato.
- El ViewModel traduce cada código a un mensaje para el usuario. Las pantallas muestran un botón **Reintentar** que vuelve a ejecutar la consulta.
- El código 400 de la API de llamados significa que NHTSA no conoce el vehículo; se muestra como "sin información" y no como error.

**Limitaciones:** la información corresponde a vehículos vendidos en Estados Unidos y los textos de los llamados llegan en inglés. Algunos modelos que solo se venden en Colombia no aparecen, por eso el campo Modelo también acepta texto escrito a mano.

**Pruebas:** `test/nhtsa_modelos_test.dart`, `test/nhtsa_repositorios_test.dart`, `test/nhtsa_view_models_test.dart` y `test/imagen_vehiculo_test.dart` prueban la conversión del JSON, el manejo de errores y los ViewModels con servicios y repositorios falsos, sin usar la red.

### 14.7 Almacenamiento de la información

DriveWise combina Firebase Cloud Firestore y SQLite. Firestore permite mantener la información en la nube asociada a la cuenta del usuario, mientras que SQLite guarda copias locales en el dispositivo. La manera en que cada módulo utiliza estos dos medios no es exactamente la misma.

Los módulos de documentos, mantenimientos y SOAT cuentan con coordinadores que guardan primero en SQLite y luego intentan sincronizar con Firestore. El registro de vehículos también conserva una copia local y deja marcados los cambios pendientes cuando no logra enviarlos a la nube. Gastos escucha los cambios de Firestore y mantiene una copia en SQLite, mientras que la pantalla también aprovecha la caché de Firestore.

La estructura de las bases de datos, los archivos utilizados, el comportamiento de cada módulo y las limitaciones que todavía se deben resolver están descritos con más detalle en el [punto 15](#15-almacenamiento-local-nube-y-funcionamiento-sin-conexión).

### 14.8 Recordatorio del SOAT

El usuario registra la fecha de expedición, la fecha de vencimiento, la aseguradora y el número de póliza. Al elegir la fecha de expedición, la de vencimiento se llena con un año después, y se puede cambiar.

Según los días que faltan para el vencimiento, el SOAT queda en uno de estos estados:

| Estado | Condición | Color |
|---|---|---|
| Vigente | Faltan más de 30 días. | Verde |
| Por vencer | Faltan 30 días o menos. | Naranja |
| Vencido | La fecha ya pasó. | Rojo |

Si el SOAT está **por vencer** o **vencido** y el recordatorio está activado, la aplicación avisa de dos formas:

1. **Ventana de alerta (`AlertDialog`)** dentro de la aplicación, con la fecha y los días que faltan o que han pasado.
2. **Notificación en la barra del teléfono**, con el paquete `flutter_local_notifications`. Desde Android 13 la aplicación pide permiso para mostrarla la primera vez que se abre.

El aviso se revisa al abrir la aplicación, al entrar a Recordatorios y al guardar el SOAT. Esto no equivale a una programación persistente que garantice la notificación en la fecha de vencimiento cuando la aplicación no se haya abierto. El usuario puede desactivarlo desde el formulario del SOAT.

### 14.9 Seguridad de los datos

El acceso a Firebase debe estar protegido mediante reglas de seguridad de Firestore. El archivo `firestore.rules` del repositorio debe revisarse y publicarse en el proyecto Firebase para confirmar las reglas efectivamente aplicadas:

- Sin sesión iniciada no se puede leer ni escribir nada.
- Cada usuario solo puede ver y modificar la información de su propia carpeta `usuarios/{uid}`.
- Cualquier ruta que no esté en las reglas queda bloqueada.

Las reglas se aplican en los servidores de Firebase, no en el teléfono. La existencia de un archivo local `firestore.rules` no demuestra por sí sola que esté desplegado. Para que protejan la base de datos deben publicarse en la consola de Firebase (**Firestore Database → Reglas**).

El repositorio incluye archivos de configuración del cliente, como `firebase_options.dart` y `google-services.json`, que son necesarios para conectar la aplicación con el proyecto de Firebase. Estos archivos no deben confundirse con una clave privada de administración. No se deben subir al repositorio claves de cuentas de servicio, contraseñas, tokens privados ni otros secretos.

Además, `FirebaseCuentaRepository` utiliza `flutter_secure_storage` para guardar el token de identificación de Firebase cuando hay una sesión activa y eliminarlo al cerrar sesión. La autenticación y la persistencia normal de la sesión siguen estando a cargo de Firebase Authentication; guardar el token en el almacenamiento seguro no significa que la aplicación haya creado un sistema de autenticación diferente. La preferencia del tema se almacena con `shared_preferences`, porque no es un dato secreto. Ninguna contraseña debe guardarse en preferencias locales ni en texto plano.

## 15. Almacenamiento local, nube y funcionamiento sin conexión

Uno de los objetivos de DriveWise es que el usuario pueda consultar la información de su vehículo sin depender todo el tiempo de una conexión a internet. Para avanzar en ese punto se incorporaron dos formas de almacenamiento: Firebase Cloud Firestore para la información en la nube y SQLite para guardar datos dentro del teléfono.

La idea es que el usuario trabaje con la aplicación normalmente, que los datos no se pierdan si se queda sin conexión y que los cambios locales puedan enviarse a Firestore cuando vuelva a tener internet. Esta idea ya está desarrollada en varios módulos, pero todavía no se comporta igual en toda la aplicación. Por eso se explica por separado lo que hace cada uno.

### 15.1 Almacenamiento en la nube: Firebase Cloud Firestore

Firestore guarda la información asociada a la cuenta que inició sesión. Para separar los datos, se utiliza el identificador de Firebase Authentication (`uid`) y cada usuario trabaja dentro de su propia ruta.

La estructura general utilizada por la aplicación es la siguiente:

```text
usuarios/{uid}
   ├── vehiculos/{vehiculoId}
   │      ├── documentos/{documentoId}
   │      └── mantenimientos/{mantenimientoId}
   ├── gastos/{gastoId}
   └── documentos/soat
```

El perfil del usuario se guarda en el documento `usuarios/{uid}`. Los vehículos, documentos, mantenimientos y gastos se guardan en las subcolecciones que corresponden. En la versión actual, los datos del SOAT se guardan en `usuarios/{uid}/documentos/soat`; esta estructura explica por qué todavía está pendiente manejar un SOAT independiente por cada vehículo.

El acceso a los documentos de Firestore se controla mediante las reglas del archivo `firestore.rules`. La regla general es que una sesión solo pueda leer y escribir los datos cuyo `uid` coincida con el usuario autenticado. Las reglas deben estar publicadas en el proyecto de Firebase para que se apliquen realmente.

### 15.2 Almacenamiento local: SQLite

SQLite permite guardar una copia de la información directamente en el dispositivo. Así los módulos que ya tienen esta integración pueden recuperar datos sin tener que consultar siempre la nube.

Los repositorios locales que existen en el proyecto son:

| Archivo de base de datos | Tabla principal | Uso actual |
|---|---|---|
| `drivewise_vehiculos.db` | `vehiculos` | Guarda los vehículos y un indicador para identificar registros pendientes de sincronización. |
| `drivewise_gastos.db` | `gastos` | Mantiene una copia local de los gastos recibidos desde Firestore y utiliza un indicador para distinguir escrituras pendientes. |
| `drivewise_mantenimiento.db` | `mantenimientos` | Guarda mantenimientos, cambios pendientes y una tabla para registrar eliminaciones pendientes. |
| `drivewise_documentos.db` | `documentos` | Guarda documentos, datos de sus archivos y operaciones de eliminación pendientes. |
| `drivewise_soat.db` | `soat` | La pantalla recibe el contrato `SoatRepository`; el coordinador guarda primero en SQLite e intenta sincronizar con Firestore. |

En las tablas que manejan sincronización se utiliza el campo `pendiente_sincronizacion`. Cuando el dato se guarda localmente y todavía no se ha confirmado en Firestore, ese campo permite identificarlo para intentar enviarlo después. En documentos y mantenimientos también se guardan las eliminaciones que no se pudieron realizar en la nube.

### 15.3 Qué ocurre en cada módulo cuando no hay conexión

Aunque la aplicación utiliza tanto Firestore como SQLite, no todos los módulos siguen el mismo recorrido. Este es el comportamiento que se observa en el código de la rama `main`:

| Módulo | Qué hace actualmente | Qué falta validar o completar |
|---|---|---|
| Vehículos | En `MiVehiculoPage`, al registrar un vehículo primero se guarda en SQLite y luego se intenta enviar a Firestore. Si falla el envío, queda marcado como pendiente. Al consultar, se intenta leer Firestore y se agregan los registros locales pendientes; si la consulta falla, se recupera la lista desde SQLite. | La pantalla de inicio usa `FirestoreVehiculosRepository` como fuente principal y muestra cuando Firestore entrega datos desde su caché. Existe también `SqliteVehiculoRepository` como fuente alternativa, pero no hay un cambio automático y global de fuente. Se debe completar y probar la sincronización de pendientes al recuperar la conexión. |
| Mantenimientos | `MantenimientoRepositoryCoordinador` guarda primero en SQLite. Después intenta guardar en Firestore; si no puede, conserva el registro como pendiente. Al consultar de nuevo, intenta sincronizar registros y eliminaciones pendientes y luego actualiza la copia local. Si Firestore falla, devuelve los datos de SQLite. | Hace falta probar de forma sistemática la pérdida de conexión durante altas, consultas y eliminaciones, y verificar la recuperación posterior. |
| Documentos | `DocumentoRepositoryCoordinador` guarda y modifica primero en SQLite. Luego intenta sincronizar con Firestore. Si la operación falla, mantiene el cambio pendiente. Cuando se vuelve a consultar el módulo, intenta enviar altas, modificaciones y eliminaciones pendientes. | Se deben ampliar las pruebas con archivos adjuntos, pérdida de conexión y recuperación. También conviene comprobar que no se sobrescriban archivos locales con datos de la nube. |
| Gastos | La pantalla escucha los cambios de Firestore, muestra un aviso cuando los datos provienen de la caché y copia los registros recibidos a SQLite. | La pantalla se alimenta del flujo de Firestore; la copia SQLite no funciona todavía como una fuente alternativa completa para recuperar la lista si ese flujo falla. Se debe completar y validar ese recorrido. |
| SOAT | La pantalla consulta y guarda mediante `SoatRepository`. El coordinador consulta Firestore con respaldo local según el resultado y guarda primero en SQLite antes de intentar la sincronización remota. | La pantalla recibe `SoatRepository`; el coordinador guarda primero en SQLite e intenta sincronizar con Firestore. Si falla la escritura remota, conserva el registro local pendiente. Las eliminaciones no quedan encoladas cuando falla Firestore, por lo que el módulo no tiene funcionamiento offline completo. |
| Sesión y preferencias | Firebase Authentication administra la sesión. `shared_preferences` conserva la preferencia de tema y `flutter_secure_storage` almacena el token de Firebase. | La autenticación inicial y el registro siguen dependiendo de Firebase. El almacenamiento seguro del token no reemplaza el mecanismo de sesión de Firebase. |

### 15.4 Repositorios y separación de responsabilidades

Para evitar que la interfaz tenga que conocer todos los detalles de la base de datos, se incorporaron repositorios. En el caso de los vehículos, el contrato `VehiculosRepository` define cómo observar la lista, y existen dos implementaciones: `FirestoreVehiculosRepository` y `SqliteVehiculoRepository`. Por eso, en `main.dart` se puede escoger cuál de las dos fuentes utiliza el inicio.

En vehículos, gastos, SOAT, documentos y mantenimientos se utiliza un coordinador que recibe los repositorios de Firestore y SQLite y cumple el contrato del dominio. Todos se crean una sola vez en `main.dart` y llegan a las pantallas por constructor, como en la guía de Clean Architecture de la semana 13. Así, ninguna pantalla crea repositorios ni accede directamente a Firebase o SQLite, y la interfaz no tiene que manejar la sincronización.

Las notificaciones y la selección de archivos también se reciben como contratos (`AvisosRepository` y `ArchivosRepository`). La única excepción documentada es el módulo de APIs externas (catálogo, llamados a revisión e imagen del modelo), que sigue el patrón MVVM y Repository de la semana 12: su ViewModel recibe el repositorio de `data`, que también se crea en `main.dart`.

### 15.5 Límites actuales del modo sin conexión

En esta versión se puede hablar de persistencia local y de funcionamiento sin conexión parcial, pero no de un modo offline completo para toda la aplicación. Todavía hay algunas limitaciones que se deben tener presentes:

- La sincronización depende del módulo: en vehículos se intenta después del registro; en documentos y mantenimientos se revisan operaciones pendientes cuando se vuelve a consultar la información; en gastos la pantalla sigue el flujo de Firestore y mantiene una copia local. No existe todavía un proceso central que revise permanentemente todos los cambios pendientes.
- Algunos módulos utilizan SQLite como respaldo y otros se apoyan principalmente en la caché que administra Firestore.
- El repositorio SQLite de vehículos tiene una tabla que no guarda el `uid` del usuario. Se debe revisar este punto para que la información local quede aislada si se utilizan varias cuentas en el mismo dispositivo.
- El SOAT ya utiliza SQLite mediante un coordinador, pero las eliminaciones offline no quedan registradas como pendientes.
- Los archivos adjuntos requieren pruebas adicionales para comprobar que se puedan consultar correctamente sin conexión y que se sincronicen cuando corresponda.
- Se debe comprobar qué sucede si la aplicación se cierra antes de completar una sincronización o si se pierde la conexión durante una operación.

Estos puntos quedan registrados como trabajo pendiente para no dar por finalizada una característica que todavía necesita pruebas y ajustes.

### 15.6 Preferencias y almacenamiento seguro

La aplicación también utiliza almacenamiento local para dos propósitos diferentes:

- **`shared_preferences`**: guarda la preferencia `temaOscuro`, que indica si el usuario eligió tema claro u oscuro. Es un dato de configuración y no contiene información confidencial.
- **`flutter_secure_storage`**: guarda el token de identificación que entrega Firebase para la sesión actual. Cuando la sesión se cierra, el repositorio intenta eliminar ese token del almacenamiento seguro.

Las contraseñas no se almacenan manualmente en SQLite ni en las preferencias. El inicio de sesión y la persistencia de la sesión siguen a cargo de Firebase Authentication.

### 15.7 Pruebas realizadas y validaciones pendientes

En la revisión realizada el 3 de diciembre de 2026, sobre el estado de código revisado:

- `flutter pub get` terminó correctamente y resolvió las dependencias declaradas en `pubspec.yaml`.
- `flutter test` terminó con **29 pruebas aprobadas**. La aplicación también se ejecutó en el emulador y se confirmó que funciona después de integrar el repositorio del SOAT.
- `flutter analyze` terminó sin errores y reportó **3 observaciones informativas**: dos recomendaciones `prefer_null_aware_operators` en `lib/presentation/documentos/documentos_page.dart` y una recomendación `prefer_initializing_formals` en `lib/presentation/inicio/inicio_view_model.dart`.
- El PR #14 registra pruebas del tema persistente, la sesión y la consulta de vehículos en modo avión. Además, la aplicación muestra un aviso cuando Firestore entrega datos desde la caché.

Las pruebas automatizadas que pasaron no cubren todos los escenarios de sincronización offline de cada módulo. Por eso sigue siendo necesario probar en el emulador el registro, consulta y eliminación de vehículos, gastos, mantenimientos y documentos, primero con conexión, luego sin conexión y finalmente al recuperar la conexión.

## 16. Contribuciones, historial y referencias

DriveWise se desarrolló entre los tres integrantes del grupo. Cada uno fue trabajando en módulos diferentes y después se fueron integrando los avances a la rama principal por medio de Pull Requests. En esta sección se resumen los aportes que se pueden identificar en el historial de GitHub del repositorio.

### 16.1 Contribuciones individuales

| Integrante | Rama de trabajo | Aportes principales | Evidencia en GitHub |
|---|---|---|---|
| **Jorge Giraldo** (`@jhraldo`) | `feature/jorge` | Integración de Firebase y autenticación, gestión de vehículos y gastos, módulo de documentos, adjuntos PDF e imágenes, conexión de documentos desde Mi vehículo, reorganización de módulos y repositorios SQLite. | [PR #6 – Integración de funcionalidades DriveWise](https://github.com/jhraldo/drivewise_app/pull/6), [PR #8 – Módulo de documentos y gestión del vehículo](https://github.com/jhraldo/drivewise_app/pull/8), [PR #11 – Mejoras y reorganización de módulos](https://github.com/jhraldo/drivewise_app/pull/11). |
| **Santiago Echeverri** (`@Tiago013`) | `feature/santiago` | Pantallas de vehículo y mantenimiento, integración de las APIs de NHTSA y Wikipedia, separación de responsabilidades de `main.dart`, contratos y repositorios por capas, persistencia del tema, almacenamiento seguro del token y fuente de vehículos intercambiable entre Firestore y SQLite. Contrato y DTO de mantenimiento, e inyección desde `main.dart` de documentos, archivos, avisos y repositorios de las APIs. | [PR #4 – Pantallas de vehículo y mantenimiento](https://github.com/jhraldo/drivewise_app/pull/4), [PR #7 – APIs externas](https://github.com/jhraldo/drivewise_app/pull/7), [PR #12 – Separación de sesión e inicio en capas](https://github.com/jhraldo/drivewise_app/pull/12), [PR #14 – Tema, almacenamiento seguro y fuente de vehículos](https://github.com/jhraldo/drivewise_app/pull/14). |
| **Alejandra Villa** (`@Alehub23`) | `feature/alejandra` | Registro y consulta de gastos en Firebase, registro del SOAT, alertas de vencimiento y ajustes de notificaciones. También realizó una actualización de la documentación, incluyendo pantallas, arquitectura, almacenamiento y reglas de seguridad. | [PR #10 – Gastos en Firebase y SOAT](https://github.com/jhraldo/drivewise_app/pull/10), [PR #13 – Actualización de la documentación](https://github.com/jhraldo/drivewise_app/pull/13). |

La tabla resume los aportes principales de los Pull Requests fusionados; no pretende asignar a una sola persona todo el desarrollo de un módulo cuando hubo ajustes posteriores de otros integrantes. En GitHub se puede consultar el detalle de los archivos modificados, los commits y las fechas de integración.

Los cambios posteriores a los Pull Requests enumerados, incluido el refactor del módulo SOAT descrito en las secciones 14 y 15, deben incorporarse a la tabla de contribuciones cuando se confirme en Git el autor de los commits y su integración. No se atribuyen aquí a un integrante ni se presentan como un Pull Request fusionado sin esa verificación.

### 16.2 Pull Requests y evidencia de integración

Los siguientes Pull Requests aparecen como fusionados en la rama `main` del repositorio:

| PR | Integrante que lo publicó | Tema principal | Commit de integración |
|---|---|---|---|
| [#4](https://github.com/jhraldo/drivewise_app/pull/4) | Santiago Echeverri | Pantallas iniciales de vehículo y mantenimiento. | `9b8c965` |
| [#6](https://github.com/jhraldo/drivewise_app/pull/6) | Jorge Giraldo | Integración de Firebase, autenticación, vehículos, gastos y documentación. | `89773dc` |
| [#7](https://github.com/jhraldo/drivewise_app/pull/7) | Santiago Echeverri | Catálogo de modelos, llamados a revisión e imágenes del vehículo mediante APIs. | `3b0ed5a` |
| [#8](https://github.com/jhraldo/drivewise_app/pull/8) | Jorge Giraldo | Módulo de documentos, adjuntos y conexión con Mi vehículo. | `09d9e4b` |
| [#10](https://github.com/jhraldo/drivewise_app/pull/10) | Alejandra Villa | Gastos en Firebase, registro del SOAT y alertas de vencimiento. | `dd65775` |
| [#11](https://github.com/jhraldo/drivewise_app/pull/11) | Jorge Giraldo | Reorganización de módulos e integración de repositorios SQLite. | `96f41e5` |
| [#12](https://github.com/jhraldo/drivewise_app/pull/12) | Santiago Echeverri | Separación de sesión e inicio de la aplicación en capas. | `0bcb97a` |
| [#13](https://github.com/jhraldo/drivewise_app/pull/13) | Alejandra Villa | Actualización del documento de definición. | `9e1cc12` |
| [#14](https://github.com/jhraldo/drivewise_app/pull/14) | Santiago Echeverri | Preferencia de tema, almacenamiento seguro y fuente de vehículos nube/teléfono. | `1d901f2` |

En el PR #14 quedaron registrados cuatro commits que muestran de manera puntual el trabajo integrado: eliminación de carpetas duplicadas, persistencia del tema, fuente de vehículos intercambiable y almacenamiento seguro del token. El historial se puede consultar directamente en [Pull Request #14](https://github.com/jhraldo/drivewise_app/pull/14/commits).

### 16.3 Ramas utilizadas

Durante el desarrollo se trabajó principalmente con las siguientes ramas:

- `main`: rama principal donde se integraron los cambios revisados y fusionados.
- `feature/jorge`: rama utilizada para los avances de Jorge Giraldo.
- `feature/santiago`: rama utilizada para los avances de Santiago Echeverri.
- `feature/alejandra`: rama utilizada para los avances de Alejandra Villa.

El flujo de trabajo consistió en desarrollar los cambios en la rama correspondiente, registrar los avances mediante commits, publicar un Pull Request hacia `main` y realizar la integración después de la revisión del equipo.

Repositorio: [https://github.com/jhraldo/drivewise_app](https://github.com/jhraldo/drivewise_app).

### 16.4 Historial de cambios del documento

| Versión | Fecha | Cambio | Por qué | Quién |
|---|---|---|---|---|
| 1.0 | Septiembre de 2026 | Creación de la documentación inicial del proyecto. | Primer entregable. | Jorge Giraldo |
| 1.1 | Noviembre de 2026 | Corrección de estructura y formato, actualización de pantallas y navegación, inclusión de los diez mockups e integración con NHTSA y Wikipedia. | Reflejar las pantallas y las APIs implementadas. | Jorge Giraldo y Santiago Echeverri |
| 1.2 | 30 de noviembre de 2026 | Estado de las pantallas, organización del código por capas, almacenamiento en Firebase y SQLite, recordatorio del SOAT y reglas de seguridad. | Documentar la persistencia y la seguridad del entregable final. | Alejandra Villa |
| 1.3 | 2 de diciembre de 2026 | Tecnologías y dependencias, estado real de las funcionalidades, persistencia local y nube, limitaciones sin conexión y aportes con evidencia de Pull Requests. | Agregar las secciones 15 y 16 pedidas en el entregable final. | Jorge Giraldo |
| 1.4 | 3 de diciembre de 2026 | Arquitectura del SOAT, separación por capas, repositorios SQLite y Firestore, coordinadores, inyección de dependencias y resultados de análisis y pruebas. | Reflejar el refactor de gastos, vehículos y SOAT. | Jorge Giraldo |
| 1.5 | 4 de diciembre de 2026 | Mantenimiento con contrato y DTO; documentos, archivos, avisos y APIs inyectados desde `main.dart`; carpeta `docs/mockup/`; perfil y combustible marcados como recortados. | Completar la regla de dependencia en todas las pantallas y justificar lo recortado del alcance. | Santiago Echeverri |

### 16.5 Referencias

- Material de clase y guías de la asignatura Programación Móvil (IF2004).
- Documentación oficial de Flutter: https://docs.flutter.dev/
- Documentación oficial de Dart: https://dart.dev/guides
- Configuración de Firebase para Flutter: https://firebase.google.com/docs/flutter/setup
- Documentación de Cloud Firestore: https://firebase.google.com/docs/firestore
- Documentación de Firebase Authentication: https://firebase.google.com/docs/auth
- Paquete `sqflite`: https://pub.dev/packages/sqflite
- Paquete `shared_preferences`: https://pub.dev/packages/shared_preferences
- Paquete `flutter_secure_storage`: https://pub.dev/packages/flutter_secure_storage
- Paquete `flutter_local_notifications`: https://pub.dev/packages/flutter_local_notifications
- API de NHTSA vPIC: https://vpic.nhtsa.dot.gov/api/
- API de llamados a revisión de NHTSA: https://api.nhtsa.gov/recalls/recallsByVehicle
- API de Wikipedia: https://en.wikipedia.org/api/rest_v1/

### 16.6 Uso de inteligencia artificial

Durante el desarrollo se utilizó inteligencia artificial como apoyo para resolver dudas, entender algunos errores, revisar alternativas de código y organizar parte de la documentación. También se utilizó ChatGPT para generar las imágenes que sirvieron como referencia para los mockups de la aplicación.

El uso de estas herramientas fue de apoyo. Los integrantes revisaron los resultados, hicieron ajustes y probaron las funcionalidades dentro del proyecto. Las decisiones finales sobre el código y la integración se fueron tomando durante el trabajo del equipo.
