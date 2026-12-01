# Definición del proyecto DriveWise

## Ficha del proyecto

| Dato | Información |
|---|---|
| Proyecto | DriveWise |
| Asignatura | Programación Móvil (IF2004) |
| Grupo | 20262-IF2004-PROGRAMACIÓN MÓVIL-G602svg |
| Integrantes | Jorge Giraldo, Santiago Echeverri y Alejandra Villa |
| Versión del documento | 1.2 |
| Fecha de actualización | Noviembre de 2026 |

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
15. [Historial de cambios y referencias](#15-historial-de-cambios-y-referencias)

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

DriveWise busca permitir el registro y consulta de vehículos, gastos, combustible, mantenimientos, documentos y recordatorios. La aplicación también contempla la consulta del historial relacionado con cada vehículo.

Para la entrega académica se trabajará sobre las pantallas principales y la navegación de la aplicación, y se avanzará en el almacenamiento local de la información utilizando los contenidos vistos en clase.

El alcance se desarrollará por etapas. Las pantallas que aparecen en los mockups representan la propuesta visual del proyecto; esto no significa que todas sus funciones estén implementadas en la versión actual.

No se contemplan para esta primera etapa las compras, los pagos dentro de la aplicación ni la venta de vehículos. Las integraciones con servicios externos dependerán de que se encuentre una API adecuada y viable para el alcance de la asignatura.

## 6. Funcionalidades

Las funcionalidades previstas para DriveWise son:

- Inicio de sesión.
- Registro de usuario.
- Registro y consulta de vehículos.
- Consulta de la información del vehículo.
- Registro y consulta de gastos.
- Registro de combustible.
- Registro y consulta de mantenimientos.
- Consulta de documentos del vehículo.
- Recordatorios de fechas importantes.
- Consulta del historial del vehículo.
- Preferencia de tema claro u oscuro.

En la versión actual ya funcionan el inicio de sesión y el registro de usuario, el registro de vehículos, los gastos, los mantenimientos, los documentos del vehículo, el SOAT con su alerta de vencimiento y la consulta de llamados a revisión. La información se guarda en Firebase y también en el teléfono, para poder consultarla sin internet. El perfil del usuario sigue siendo solo una propuesta visual.

## 7. Requerimientos funcionales

Los siguientes requerimientos describen lo que se espera que permita hacer la aplicación. Su inclusión en esta definición no significa que todos estén terminados.

| ID | Requerimiento funcional |
|---|---|
| RF-01 | El usuario podrá ingresar a la aplicación desde la pantalla de inicio de sesión. |
| RF-02 | El sistema contemplará el registro de un usuario. |
| RF-03 | El usuario podrá registrar la información de un vehículo. |
| RF-04 | El usuario podrá consultar la información de sus vehículos. |
| RF-05 | El usuario podrá registrar gastos asociados a un vehículo. |
| RF-06 | El usuario podrá consultar los gastos registrados. |
| RF-07 | El usuario podrá registrar información de combustible. |
| RF-08 | El usuario podrá registrar y consultar mantenimientos. |
| RF-09 | El usuario podrá guardar y consultar información de los documentos del vehículo. |
| RF-10 | El sistema mostrará recordatorios relacionados con fechas importantes. |
| RF-11 | El usuario podrá consultar el historial de información de su vehículo. |
| RF-12 | El usuario podrá seleccionar entre el tema claro y el tema oscuro. |

## 8. Requerimientos no funcionales

| ID | Requerimiento no funcional |
|---|---|
| RNF-01 | La aplicación debe ser sencilla de utilizar. |
| RNF-02 | La navegación entre las pantallas debe ser clara y coherente. |
| RNF-03 | La aplicación debe desarrollarse utilizando Flutter y Dart. |
| RNF-04 | La información debe presentarse de forma organizada y legible. |
| RNF-05 | Los formularios deben validar los datos obligatorios antes de aceptar un registro. |
| RNF-06 | La información que se implemente con persistencia local debe mantenerse disponible al cerrar y volver a abrir la aplicación. |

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
| Combustible | Registro de consumo o carga de combustible. | Pertenece a un vehículo. |
| Mantenimiento | Registro de un mantenimiento realizado o pendiente. | Pertenece a un vehículo. |
| Documento | Información de documentos del vehículo y sus fechas. | Pertenece a un vehículo. |
| Recordatorio | Información de una fecha o actividad que el usuario debe tener presente. | Se relaciona con un vehículo. |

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
| P-04 | Mi vehículo | Muestra información general del vehículo. | Funcional. Registra vehículos, muestra la foto del modelo y los llamados a revisión. |
| P-05 | Mantenimiento | Presenta información de mantenimientos, próximos e historial. | Funcional. Registra mantenimientos y los muestra en resumen e historial. |
| P-06 | Nuevo gasto | Permite ingresar la información de un gasto. | Funcional. Valida los datos y guarda el gasto. |
| P-07 | Gastos | Muestra los gastos registrados. | Funcional. Lista los gastos guardados y el total gastado. |
| P-08 | Recordatorios | Muestra recordatorios del vehículo. | Funcional para el SOAT. Los demás recordatorios aparecen como "Próximamente". |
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

Los siguientes mockups se elaboraron como referencia visual para el diseño de DriveWise. Se incluyen directamente en este documento para que puedan consultarse sin abrir cada imagen por separado. Las imágenes se encuentran en la carpeta `docs/pantallas/` del proyecto y se muestran aquí mediante rutas relativas, por lo que deben conservarse junto con este archivo `definicion.md`.

### P-01. Inicio de sesión

Esta pantalla representa el ingreso del usuario a la aplicación.

![Mockup P-01 - Inicio de sesión](pantallas/01_login.png)

### P-02. Registro de usuario

Esta pantalla representa el formulario propuesto para crear una cuenta de usuario.

![Mockup P-02 - Registro de usuario](pantallas/02_registro.png)

### P-03. Dashboard o Inicio

Esta pantalla presenta un resumen general del vehículo y accesos a las principales funciones de la aplicación.

![Mockup P-03 - Dashboard](pantallas/03_dashboard.png)

### P-04. Mi vehículo

Esta pantalla muestra la información general del vehículo registrado.

![Mockup P-04 - Mi vehículo](pantallas/04_mi_vehiculo.png)

### P-05. Mantenimiento

Esta pantalla permite visualizar la propuesta de organización de los mantenimientos, tanto los próximos como los realizados.

![Mockup P-05 - Mantenimiento](pantallas/05_mantenimiento.png)

### P-06. Nuevo gasto

Esta pantalla representa el formulario para registrar un gasto relacionado con el vehículo.

![Mockup P-06 - Nuevo gasto](pantallas/06_nuevo_gasto.png)

### P-07. Gastos

Esta pantalla presenta la propuesta visual del listado y resumen de gastos.

![Mockup P-07 - Gastos](pantallas/07_gastos.png)

### P-08. Recordatorios

Esta pantalla reúne los recordatorios relacionados con documentos y actividades del vehículo.

![Mockup P-08 - Recordatorios](pantallas/08_recordatorios.png)

### P-09. Detalle SOAT

Esta pantalla muestra la información propuesta para consultar los datos del SOAT.

![Mockup P-09 - Detalle SOAT](pantallas/09_soat.png)

### P-10. Perfil

Esta pantalla representa la información del perfil del usuario.

![Mockup P-10 - Perfil](pantallas/10_perfil.png)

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

La versión de SDK declarada en el proyecto es Dart `^3.12.2`.

Paquetes principales:

| Paquete | Para qué se usa |
|---|---|
| `firebase_core` | Conectar la aplicación con el proyecto de Firebase. |
| `firebase_auth` | Iniciar sesión y crear cuentas con correo y contraseña. |
| `cloud_firestore` | Guardar y consultar la información en la nube. |
| `sqflite` | Guardar una copia de la información en el teléfono. |
| `flutter_local_notifications` | Mostrar el aviso de vencimiento del SOAT en la barra del teléfono. |
| `http` | Consultar las APIs de NHTSA y Wikipedia. |
| `file_picker` e `image_picker` | Adjuntar un PDF o una foto a un documento. |
| `syncfusion_flutter_pdfviewer` | Ver los PDF adjuntos dentro de la aplicación. |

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
│   ├── dtos/                   Conversión del vehículo para Firestore y SQLite
│   ├── firestore/              Lectura y escritura en Firebase
│   ├── sqlite/                 Lectura y escritura en el teléfono
│   ├── models/                 Modelos de SOAT y mantenimiento
│   ├── repositories/           Catálogo, llamados, imágenes y coordinadores
│   └── services/               APIs externas, notificaciones y archivos
├── domain/
│   ├── entities/               Vehículo, usuario y documento
│   ├── models/                 Modelo de vehículo, llamado a revisión e imagen
│   ├── repositories/           Contratos que la capa data debe cumplir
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
    ├── recordatorios/          Recordatorios
    └── widgets/                Widgets reutilizables
```

### 14.3 Descripción de los archivos principales

| Archivo | Responsabilidad |
|---|---|
| `main.dart` | Inicia Firebase y las notificaciones, configura el tema y decide si mostrar el inicio de sesión o la pantalla de inicio. |
| `presentation/auth/login.dart` | Inicio de sesión y creación de cuenta con Firebase. |
| `presentation/cuenta/cuenta_view_model.dart` | Indica si hay una sesión iniciada y permite cerrarla. |
| `presentation/inicio/inicio_pantalla.dart` | Pantalla de inicio: lista de vehículos y accesos a Gastos y Recordatorios. Al abrirse revisa el vencimiento del SOAT. |
| `presentation/inicio/inicio_view_model.dart` | Consulta los vehículos del usuario para la pantalla de inicio. |
| `presentation/vehiculos/mi_vehiculo.dart` | Información del vehículo, formulario de registro y accesos a mantenimiento, documentos y llamados a revisión. |
| `presentation/mantenimiento/mantenimiento.dart` | Registro de mantenimientos, resumen, próximos e historial. |
| `presentation/documentos/documentos_page.dart` | Registro, edición y eliminación de documentos, con foto o PDF adjunto. |
| `presentation/documentos/detalle_soat.dart` | Formulario para registrar o modificar el SOAT. |
| `presentation/gastos/gastos.dart` | Lista de gastos guardados y total gastado. |
| `presentation/gastos/nuevo_gasto.dart` | Formulario de nuevo gasto con sus validaciones. |
| `presentation/gastos/detalle_gasto.dart` | Detalle de un gasto. |
| `presentation/recordatorios/recordatorios.dart` | Tarjeta del SOAT con su estado y demás recordatorios. |
| `data/models/soat.dart` | Datos del SOAT, cálculo de días para vencer y alerta emergente. |
| `data/services/avisos.dart` | Notificación local del vencimiento del SOAT. |
| `data/repositories/*_coordinador.dart` | Deciden cuándo usar Firebase y cuándo SQLite para documentos y mantenimientos. |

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

La versión actual guarda la información en Firebase y en el teléfono. Ya funcionan el inicio de sesión, el registro de usuario, los vehículos, los gastos, los mantenimientos, los documentos, el SOAT con su alerta y la consulta de las APIs externas.

Quedan pendientes:

- Pantalla de perfil del usuario.
- Recordatorios de tecnomecánica, seguro, cambio de aceite y llantas.
- Un SOAT por cada vehículo; hoy se guarda uno solo por usuario.
- Programar la notificación del SOAT para una fecha; hoy aparece cuando el usuario abre la aplicación.
- Guardar la preferencia del tema claro u oscuro.
- Registro de combustible.
- Quitar las carpetas antiguas `lib/ui/` y `lib/widgets/`, que quedaron después de reorganizar el código. Algunas pruebas todavía usan `lib/ui/`.
- Ampliar las pruebas de la aplicación.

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

La información se guarda en dos lugares:

- **Firebase (Cloud Firestore):** la base de datos principal, en la nube. Permite ver la misma información desde otro dispositivo.
- **SQLite:** una copia en el teléfono. Permite consultar y registrar información sin internet.

**Cómo funciona:**

1. Al registrar algo, primero se guarda en el teléfono y queda marcado como "pendiente".
2. Después se envía a Firebase. Si no hay internet, se envía cuando vuelva la conexión.
3. Al consultar, se usa la información de Firebase. Si no hay internet, se muestra la copia del teléfono.
4. Lo que se borra sin internet se anota y se borra en Firebase cuando vuelve la conexión.

En Gastos, los registros que todavía no llegan a Firebase se marcan en la lista como **"(sin enviar)"**.

**Estructura en Firebase:**

Cada usuario tiene su propio espacio, identificado con su id de Firebase (`uid`):

```text
usuarios/{uid}                          Nombre, correo y fecha de registro
   ├── vehiculos/{id}                   Vehículos del usuario
   │      ├── documentos/{id}           Documentos del vehículo
   │      └── mantenimientos/{id}       Mantenimientos del vehículo
   ├── gastos/{id}                      Gastos
   └── documentos/soat                  Datos del SOAT
```

**Bases de datos en el teléfono (SQLite):**

| Archivo | Tabla | Contenido |
|---|---|---|
| `drivewise_vehiculos.db` | `vehiculos` | Vehículos registrados. |
| `drivewise_gastos.db` | `gastos` | Gastos registrados. |
| `drivewise_mantenimiento.db` | `mantenimientos` | Mantenimientos y eliminaciones pendientes. |
| `drivewise_documentos.db` | `documentos` | Documentos y eliminaciones pendientes. |
| `drivewise_soat.db` | `soat` | Creada, pero la pantalla del SOAT todavía no la usa. |

Cada tabla tiene una columna `pendiente_sincronizacion` que indica si el registro aún no se ha enviado a Firebase.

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

El aviso se revisa al abrir la aplicación, al entrar a Recordatorios y al guardar el SOAT. El usuario puede desactivarlo desde el formulario del SOAT.

### 14.9 Seguridad de los datos

El acceso a Firebase está protegido con reglas de seguridad, guardadas en el archivo `firestore.rules` del repositorio:

- Sin sesión iniciada no se puede leer ni escribir nada.
- Cada usuario solo puede ver y modificar la información de su propia carpeta `usuarios/{uid}`.
- Cualquier ruta que no esté en las reglas queda bloqueada.

Las reglas se aplican en los servidores de Firebase, no en el teléfono, por eso no se pueden saltar cambiando el código de la aplicación. Para que funcionen deben estar publicadas en la consola de Firebase (**Firestore Database → Reglas**). Si no lo están, la aplicación muestra el error `permission-denied` al guardar o consultar.

## 15. Historial de cambios y referencias

### 15.1 Historial de cambios

| Versión | Fecha | Cambio |
|---|---|---|
| 1.0 | 2026 | Creación de la documentación inicial del proyecto. |
| 1.1 | Noviembre de 2026 | Corrección de estructura y formato, actualización de pantallas y navegación, e inclusión directa de los diez mockups en el documento. |
| 1.2 | Noviembre de 2026 | Actualización del estado de las pantallas, nueva organización del código por capas, almacenamiento en Firebase y SQLite, recordatorio del SOAT y reglas de seguridad. |

### 15.2 Referencias

- Guía y materiales de la asignatura Programación Móvil (IF2004).
- Documentación oficial de Flutter: https://docs.flutter.dev/
- Documentación oficial de Dart: https://dart.dev/guides
- Documentación de Firebase para Flutter: https://firebase.google.com/docs/flutter/setup
- Paquete flutter_local_notifications: https://pub.dev/packages/flutter_local_notifications
- Paquete sqflite: https://pub.dev/packages/sqflite

### 15.3 Uso de inteligencia artificial

Se utilizó inteligencia artificial como apoyo para resolver dudas de programación, revisar errores y comprender algunos de los conceptos utilizados durante el desarrollo. También se utilizó ChatGPT para generar las imágenes que sirvieron como mockups de referencia del proyecto.

El código y la documentación fueron revisados y adaptados por los integrantes del equipo.
