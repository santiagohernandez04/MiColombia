# Mi Colombia - Parcial 2 Datos Abiertos

Aplicación Flutter que consume la API de Colombia para mostrar información sobre departamentos, presidentes, atractivos turísticos y aeropuertos del país.

<img width="975" height="490" alt="image" src="https://github.com/user-attachments/assets/42daac30-5bb8-44f6-89d2-f58b03cca405" />

## Tabla de Contenido

- [Descripción](#descripción)
- [API Utilizada](#api-utilizada)
- [Endpoints Implementados](#endpoints-implementados)
- [Arquitectura del Proyecto](#arquitectura-del-proyecto)
- [Paquetes Utilizados](#paquetes-utilizados)
- [Instalación y Configuración](#instalación-y-configuración)
- [Estados de la Aplicación](#estados-de-la-aplicación)
- [Capturas de Pantalla](#capturas-de-pantalla)
- [Estructura de Carpetas](#estructura-de-carpetas)
- [Ejemplo de Respuesta JSON](#ejemplo-de-respuesta-json)

## Descripción

**Mi Colombia** es una aplicación móvil desarrollada en Flutter que permite explorar información oficial de Colombia a través de la API pública API-Colombia. La aplicación presenta un dashboard con 4 categorías principales: Departamentos, Presidentes, Atractivos Turísticos y Aeropuertos. Cada categoría muestra un listado completo y permite ver información detallada de cada elemento.

## API Utilizada

- **Base URL**: `https://api-colombia.com/api/v1`
- **Documentación**: [API Colombia Swagger](https://api-colombia.com/swagger/index.html)
- **Sitio web**: [api-colombia.com](https://api-colombia.com/)

La API Colombia es una API REST pública que proporciona información oficial sobre Colombia, incluyendo datos geográficos, políticos, turísticos y más.

## Endpoints Implementados

### 1. Departamentos (`/Department`)
Información sobre los 32 departamentos de Colombia.

**Endpoint**: `GET /api/v1/Department`
**Endpoint detalle**: `GET /api/v1/Department/{id}`

**Datos incluidos**:
- ID
- Nombre
- Descripción
- Número de municipios
- Superficie (km²)
- Población
- Prefijo telefónico
- ID de región

### 2. Presidentes (`/President`)
Información histórica de los presidentes de Colombia.

**Endpoint**: `GET /api/v1/President`
**Endpoint detalle**: `GET /api/v1/President/{id}`

**Datos incluidos**:
- ID
- Nombre completo
- Partido político
- Fecha de inicio de período
- Fecha de fin de período
- Descripción
- Imagen (si está disponible)

### 3. Atractivos Turísticos (`/TouristicAttraction`)
Lugares turísticos destacados de Colombia.

**Endpoint**: `GET /api/v1/TouristicAttraction`
**Endpoint detalle**: `GET /api/v1/TouristicAttraction/{id}`

**Datos incluidos**:
- ID
- Nombre
- Descripción
- Imágenes
- Coordenadas (latitud y longitud)
- ID de ciudad

### 4. Aeropuertos (`/Airport`)
Aeropuertos nacionales e internacionales de Colombia.

**Endpoint**: `GET /api/v1/Airport`
**Endpoint detalle**: `GET /api/v1/Airport/{id}`

**Datos incluidos**:
- ID
- Nombre
- Código IATA
- Código OACI
- Tipo de aeropuerto
- Coordenadas (latitud y longitud)
- ID de departamento y ciudad

## Arquitectura del Proyecto

El proyecto sigue una arquitectura en capas (Layered Architecture) que separa las responsabilidades:

```
┌─────────────────────────────────────┐
│         Presentation Layer          │
│         (Views & Widgets)           │
└─────────────────────────────────────┘
                  ↕
┌─────────────────────────────────────┐
│          Navigation Layer           │
│           (go_router)               │
└─────────────────────────────────────┘
                  ↕
┌─────────────────────────────────────┐
│          Business Layer             │
│            (Services)               │
└─────────────────────────────────────┘
                  ↕
┌─────────────────────────────────────┐
│            Data Layer               │
│    (Models & API Communication)     │
└─────────────────────────────────────┘
```

### Principios Aplicados

- **Separación de responsabilidades**: Cada capa tiene una función específica
- **Reutilización**: Widgets y servicios reutilizables
- **Mantenibilidad**: Código organizado y fácil de mantener
- **Escalabilidad**: Fácil agregar nuevos endpoints o funcionalidades

## Paquetes Utilizados

### Dependencias principales

```yaml
dependencies:
  flutter:
    sdk: flutter
  
  # HTTP client for API consumption
  http: ^1.2.0
  
  # Router for navigation
  go_router: ^14.0.2
  
  # Environment variables management
  flutter_dotenv: ^5.1.0
  
  # Material icons
  cupertino_icons: ^1.0.8
```

### Descripción de paquetes

1. **http (^1.2.0)**: Cliente HTTP para realizar peticiones a la API REST. Se utiliza para consumir todos los endpoints de la API Colombia.

2. **go_router (^14.0.2)**: Librería de enrutamiento declarativo para Flutter. Maneja la navegación entre pantallas y el paso de parámetros.

3. **flutter_dotenv (^5.1.0)**: Permite cargar variables de entorno desde un archivo `.env`, manteniendo configuraciones sensibles fuera del código.

## Instalación y Configuración

### Requisitos previos

- Flutter SDK (3.9.0 o superior)
- Dart SDK (incluido con Flutter)
- Android Studio / Xcode (para emuladores)
- Git

### Pasos de instalación

1. **Clonar el repositorio**
```bash
git clone https://github.com/[tu-usuario]/parcial_2_datos_abiertos.git
cd micolombia
```

2. **Instalar dependencias**
```bash
flutter pub get
```

3. **Verificar archivo .env**

El archivo `.env` debe existir en la raíz del proyecto con:
```env
# API Colombia Base URL
API_BASE_URL=https://api-colombia.com/api/v1
```

4. **Ejecutar la aplicación**
```bash
flutter run
```

### Comandos útiles

```bash
# Verificar estado de Flutter
flutter doctor

# Limpiar el proyecto
flutter clean

# Obtener dependencias
flutter pub get

# Ejecutar en modo debug
flutter run

# Ejecutar en modo release
flutter run --release

# Construir APK
flutter build apk

# Construir para iOS
flutter build ios
```

## 🛣️ Rutas Implementadas

La aplicación utiliza `go_router` para el manejo de navegación. Las rutas implementadas son:

### Rutas principales

| Ruta | Nombre | Vista | Descripción |
|------|--------|-------|-------------|
| `/` | dashboard | DashboardView | Pantalla principal con las 4 categorías |

### Rutas de Departamentos

| Ruta | Nombre | Vista | Parámetros |
|------|--------|-------|------------|
| `/departments` | departments | DepartmentListView | - |
| `/departments/:id` | department-detail | DepartmentDetailView | id: int |

### Rutas de Presidentes

| Ruta | Nombre | Vista | Parámetros |
|------|--------|-------|------------|
| `/presidents` | presidents | PresidentListView | - |
| `/presidents/:id` | president-detail | PresidentDetailView | id: int |

### Rutas de Atractivos Turísticos

| Ruta | Nombre | Vista | Parámetros |
|------|--------|-------|------------|
| `/touristic-attractions` | touristic-attractions | TouristicAttractionListView | - |
| `/touristic-attractions/:id` | touristic-attraction-detail | TouristicAttractionDetailView | id: int |

### Rutas de Aeropuertos

| Ruta | Nombre | Vista | Parámetros |
|------|--------|-------|------------|
| `/airports` | airports | AirportListView | - |
| `/airports/:id` | airport-detail | AirportDetailView | id: int |

### Ejemplo de navegación

```dart
// Navegación a lista
context.go('/departments');

// Navegación a detalle con parámetro
context.go('/departments/5');

// Navegación usando nombre de ruta
context.goNamed('department-detail', pathParameters: {'id': '5'});
```

## Estados de la Aplicación

La aplicación maneja tres estados principales en todas las vistas de listado y detalle:

### 1. Estado de Carga (Loading)

- **Widget**: `LoadingWidget`
- **Descripción**: Se muestra mientras se realiza la petición HTTP
- **Componentes**:
  - CircularProgressIndicator
  - Mensaje descriptivo

### 2. Estado de Éxito (Success)

- **Descripción**: Se muestra cuando la petición es exitosa
- **Componentes**:
  - Lista de elementos (ListView.builder)
  - Cards con información resumida
  - Navegación a detalle al hacer tap

### 3. Estado de Error (Error)

- **Widget**: `ErrorDisplayWidget`
- **Descripción**: Se muestra cuando ocurre un error
- **Componentes**:
  - Icono de error
  - Mensaje descriptivo del error
  - Botón de reintentar

### Manejo de errores

```dart
try {
  final response = await http.get(url);
  
  if (response.statusCode == 200) {
    // Estado de éxito
    return parseData(response.body);
  } else {
    // Error HTTP
    throw ApiException(
      message: 'Error al cargar datos',
      statusCode: response.statusCode,
    );
  }
} catch (e) {
  // Error de conexión o parsing
  throw ApiException(
    message: 'Error de conexión: ${e.toString()}',
  );
}
```

## Capturas de Pantalla
### Homepage
<img width="231" height="509" alt="image" src="https://github.com/user-attachments/assets/ec3e5f28-2550-474b-b3db-6f4548c5201f" />

### Departamento 
<img width="265" height="573" alt="image" src="https://github.com/user-attachments/assets/9aca550f-4b2b-442a-97b5-c313190e3c97" />
<img width="267" height="535" alt="image" src="https://github.com/user-attachments/assets/a27fb3f8-67d1-4cf4-a3a2-63b16493b5d9" />

### Presidentes
<img width="266" height="578" alt="image" src="https://github.com/user-attachments/assets/3282572d-98fe-4eb5-b4cd-d7f4f1582890" />
<img width="264" height="581" alt="image" src="https://github.com/user-attachments/assets/d1f425fc-d6e9-43fd-9174-58f0b92af449" />

### Aeropuertos
<img width="268" height="588" alt="image" src="https://github.com/user-attachments/assets/fbde5b0d-7cfc-46aa-97db-d4345d9e7c58" />
<img width="261" height="578" alt="image" src="https://github.com/user-attachments/assets/8313d4f6-aced-4919-954f-3d11f0c2a474" />

### Atractivos Turísticos
<img width="266" height="552" alt="image" src="https://github.com/user-attachments/assets/e48c99ca-7590-46a1-866d-27f894229221" />
<img width="265" height="553" alt="image" src="https://github.com/user-attachments/assets/c6cb9a04-85b1-4512-8d67-94a4d5bf6955" />


## Estructura de Carpetas

```
lib/
├── config/
│   └── env_config.dart              # Configuración de variables de entorno
│
├── models/
│   ├── department.dart              # Modelo de Departamento
│   ├── president.dart               # Modelo de Presidente
│   ├── touristic_attraction.dart    # Modelo de Atractivo Turístico
│   └── airport.dart                 # Modelo de Aeropuerto
│
├── routes/
│   └── app_router.dart              # Configuración de rutas con go_router
│
├── services/
│   ├── api_exception.dart           # Clase de excepción personalizada
│   ├── department_service.dart      # Servicio para Departamentos
│   ├── president_service.dart       # Servicio para Presidentes
│   ├── touristic_attraction_service.dart  # Servicio para Atractivos
│   └── airport_service.dart         # Servicio para Aeropuertos
│
├── themes/
│   └── app_theme.dart               # Tema de la aplicación
│
├── views/
│   ├── dashboard_view.dart          # Vista del Dashboard
│   ├── department_list_view.dart    # Vista de lista de Departamentos
│   ├── department_detail_view.dart  # Vista de detalle de Departamento
│   ├── president_list_view.dart     # Vista de lista de Presidentes
│   ├── president_detail_view.dart   # Vista de detalle de Presidente
│   ├── touristic_attraction_list_view.dart    # Vista de lista de Atractivos
│   ├── touristic_attraction_detail_view.dart  # Vista de detalle de Atractivo
│   ├── airport_list_view.dart       # Vista de lista de Aeropuertos
│   └── airport_detail_view.dart     # Vista de detalle de Aeropuerto
│
├── widgets/
│   ├── loading_widget.dart          # Widget de carga reutilizable
│   ├── error_widget.dart            # Widget de error reutilizable
│   ├── dashboard_card.dart          # Card del dashboard reutilizable
│   └── info_row.dart                # Fila de información reutilizable
│
└── main.dart                        # Punto de entrada de la aplicación
```

### Descripción de carpetas

- **config/**: Configuraciones globales y variables de entorno
- **models/**: Clases que representan la estructura de datos con métodos `fromJson` y `toJson`
- **routes/**: Configuración del enrutamiento de la aplicación
- **services/**: Lógica de negocio y comunicación con la API
- **themes/**: Estilos globales y tema de la aplicación
- **views/**: Pantallas principales de la aplicación
- **widgets/**: Componentes reutilizables de UI

## Ejemplo de Respuesta JSON

### Department

```json
{
  "id": 5,
  "name": "Antioquia",
  "description": "Antioquia es uno de los treinta y dos departamentos que...",
  "cityCapitalId": 1,
  "municipalities": 125,
  "surface": 63612,
  "population": 6613118,
  "phonePrefix": "604",
  "countryId": 1,
  "cityCapital": null,
  "regionId": 1
}
```

### President

```json
{
  "id": 1,
  "name": "Simón",
  "lastName": "Bolívar",
  "startPeriodDate": "1819-08-07",
  "endPeriodDate": "1830-05-04",
  "politicalParty": "Ninguno",
  "description": "Simón José Antonio de la Santísima Trinidad Bolívar...",
  "image": "https://www.api-colombia.com/images/presidents/1.jpg",
  "cityId": 11
}
```

### TouristicAttraction

```json
{
  "id": 1,
  "name": "Catedral de Sal de Zipaquirá",
  "description": "La Catedral de Sal es una iglesia construida...",
  "images": [
    "https://www.api-colombia.com/images/touristic/1-1.jpg",
    "https://www.api-colombia.com/images/touristic/1-2.jpg"
  ],
  "latitude": "5.018056",
  "longitude": "-74.003611",
  "cityId": 25
}
```

### Airport

```json
{
  "id": 1,
  "name": "Aeropuerto Internacional El Dorado",
  "oaciCode": "SKBO",
  "iataCode": "BOG",
  "type": "Internacional",
  "departmentId": 11,
  "cityId": 1,
  "latitude": "4.701594",
  "longitude": "-74.146947"
}
```
