# Mi Colombia - Parcial 2 Datos Abiertos

Aplicación Flutter que consume la API de Colombia para mostrar información sobre departamentos, presidentes, atractivos turísticos y aeropuertos del país.

## 📋 Tabla de Contenidos

- [Descripción](#descripción)
- [API Utilizada](#api-utilizada)
- [Endpoints Implementados](#endpoints-implementados)
- [Arquitectura del Proyecto](#arquitectura-del-proyecto)
- [Paquetes Utilizados](#paquetes-utilizados)
- [Instalación y Configuración](#instalación-y-configuración)
- [Rutas Implementadas](#rutas-implementadas)
- [Estados de la Aplicación](#estados-de-la-aplicación)
- [Capturas de Pantalla](#capturas-de-pantalla)
- [Estructura de Carpetas](#estructura-de-carpetas)
- [Ejemplo de Respuesta JSON](#ejemplo-de-respuesta-json)
- [GitFlow](#gitflow)

## 📱 Descripción

**Mi Colombia** es una aplicación móvil desarrollada en Flutter que permite explorar información oficial de Colombia a través de la API pública API-Colombia. La aplicación presenta un dashboard con 4 categorías principales: Departamentos, Presidentes, Atractivos Turísticos y Aeropuertos. Cada categoría muestra un listado completo y permite ver información detallada de cada elemento.

## 🌐 API Utilizada

- **Base URL**: `https://api-colombia.com/api/v1`
- **Documentación**: [API Colombia Swagger](https://api-colombia.com/swagger/index.html)
- **Sitio web**: [api-colombia.com](https://api-colombia.com/)

La API Colombia es una API REST pública que proporciona información oficial sobre Colombia, incluyendo datos geográficos, políticos, turísticos y más.

## 🔗 Endpoints Implementados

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

## 🏗️ Arquitectura del Proyecto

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

## 📦 Paquetes Utilizados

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

## 🚀 Instalación y Configuración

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

## 🔄 Estados de la Aplicación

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

## 📸 Capturas de Pantalla

### Dashboard
La pantalla principal presenta 4 tarjetas interactivas, cada una representando un endpoint de la API:
- Departamentos (icono de mapa, color azul)
- Presidentes (icono de edificio gubernamental, color rojo)
- Atractivos Turísticos (icono de paisaje, color verde)
- Aeropuertos (icono de avión, color amarillo)

### Lista de Departamentos
Muestra todos los departamentos de Colombia con:
- Avatar con la inicial del departamento
- Nombre del departamento
- Descripción breve
- Indicador para ver más detalles

### Detalle de Departamento
Información completa incluyendo:
- Nombre destacado
- Descripción completa
- Número de municipios
- Superficie en km²
- Población
- Prefijo telefónico
- Región a la que pertenece

### Lista de Presidentes
Muestra presidentes históricos con:
- Avatar con icono de persona
- Nombre completo
- Partido político
- Periodo presidencial

### Detalle de Presidente
Información completa incluyendo:
- Imagen del presidente (si está disponible)
- Nombre completo
- Partido político
- Fechas de inicio y fin de periodo
- Descripción biográfica
- Ciudad de nacimiento

### Lista de Atractivos Turísticos
Muestra lugares turísticos con:
- Avatar con icono de paisaje
- Nombre del atractivo
- Descripción breve

### Detalle de Atractivo Turístico
Información completa incluyendo:
- Galería de imágenes (si están disponibles)
- Nombre del atractivo
- Descripción detallada
- Coordenadas geográficas
- Ciudad donde se encuentra

### Lista de Aeropuertos
Muestra aeropuertos con:
- Avatar con icono de avión
- Nombre del aeropuerto
- Códigos IATA y OACI
- Tipo de aeropuerto

### Detalle de Aeropuerto
Información completa incluyendo:
- Nombre del aeropuerto
- Códigos IATA y OACI
- Tipo de aeropuerto
- Coordenadas geográficas
- Departamento y ciudad

## 📂 Estructura de Carpetas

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

## 📄 Ejemplo de Respuesta JSON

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

## 🔀 GitFlow

El proyecto sigue el flujo de trabajo GitFlow con las siguientes ramas:

### Estructura de ramas

```
main (producción)
  └── dev (integración)
       └── feature/parcial_api_colombia (desarrollo)
```

### Descripción de ramas

1. **main**: Rama estable que contiene el código en producción
2. **dev**: Rama de integración donde se prueban las características antes de pasar a producción
3. **feature/parcial_api_colombia**: Rama de desarrollo donde se implementa el parcial

### Flujo de trabajo

1. **Crear rama de feature desde dev**
```bash
git checkout dev
git checkout -b feature/parcial_api_colombia
```

2. **Realizar commits atómicos y descriptivos**
```bash
git add .
git commit -m "feat: add Department model and service"
git commit -m "feat: implement dashboard view with cards"
git commit -m "fix: correct error handling in API services"
git commit -m "docs: update README with installation steps"
```

3. **Abrir Pull Request de feature a dev**
- Título descriptivo del PR
- Descripción de los cambios realizados
- Capturas de pantalla o evidencias
- Lista de verificación de requisitos

4. **Revisión y merge a dev**
```bash
git checkout dev
git merge feature/parcial_api_colombia
git push origin dev
```

5. **Merge de dev a main**
```bash
git checkout main
git merge dev
git push origin main
```

### Convenciones de commits

- `feat:` Nueva funcionalidad
- `fix:` Corrección de errores
- `docs:` Cambios en documentación
- `style:` Cambios de formato, no afectan el código
- `refactor:` Refactorización de código
- `test:` Agregar o modificar tests
- `chore:` Tareas de mantenimiento

### Ejemplo de commit descriptivo

```bash
git commit -m "feat: implement president list view with loading states

- Add PresidentListView with FutureBuilder
- Implement loading, success, and error states
- Add navigation to detail view
- Use reusable LoadingWidget and ErrorDisplayWidget"
```

## 👨‍💻 Decisiones Técnicas

### ¿Por qué go_router?

- Enrutamiento declarativo y type-safe
- Soporte para deep linking
- Manejo de parámetros de ruta
- Fácil navegación programática
- Ampliamente adoptado por la comunidad

### ¿Por qué http en lugar de dio?

- Más ligero y simple para las necesidades del proyecto
- API directa y fácil de entender
- Suficiente para peticiones GET básicas
- Menor curva de aprendizaje

### ¿Por qué flutter_dotenv?

- Separación de configuración del código
- Facilita el cambio de entorno (desarrollo/producción)
- Evita hardcodear URLs y claves
- Buenas prácticas de seguridad

### Patrón de arquitectura

Se eligió una arquitectura en capas simple porque:
- Proyecto de tamaño mediano
- Separación clara de responsabilidades
- Fácil de entender y mantener
- Escalable para agregar más endpoints

## 📚 Recursos Adicionales

- [Documentación oficial de Flutter](https://docs.flutter.dev/)
- [API Colombia](https://api-colombia.com/)
- [go_router documentation](https://pub.dev/packages/go_router)
- [http package documentation](https://pub.dev/packages/http)
- [flutter_dotenv documentation](https://pub.dev/packages/flutter_dotenv)

## 📝 Licencia

Este proyecto es de código abierto y está disponible bajo la licencia MIT.

## 👤 Autor

Desarrollado como parte del Parcial 2 - Electiva Profesional
Universidad Católica de Oriente (Uceva)
Semestre 8 - 2025

---

**Mi Colombia** - Explorando los datos abiertos de Colombia 🇨🇴
