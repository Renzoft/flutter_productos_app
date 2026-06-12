# Flutter Productos App

Aplicación móvil en Flutter que consume la API RESTful del backend `flask_restful_json_service`. Implementada con **Arquitectura Limpia** (Clean Architecture) y el patrón **MVVM**.

## 1. Arquitectura

```text
lib/
├── core/                          # Utilidades transversales
│   ├── constants/api_constants.dart
│   ├── errors/failures.dart
│   └── theme/app_theme.dart
│
├── domain/                        # Capa de dominio (reglas de negocio)
│   ├── entities/                  # Entidades puras
│   ├── repositories/              # Contratos abstractos
│   └── usecases/                  # Casos de uso
│
├── data/                          # Capa de datos
│   ├── datasources/api_service.dart
│   ├── models/                    # DTOs (fromJson/toJson)
│   └── repositories/              # Implementaciones concretas
│
├── presentation/                  # Capa de presentación
│   ├── viewmodels/                # ViewModels (ChangeNotifier)
│   ├── screens/                   # Pantallas
│   └── widgets/                   # Widgets reutilizables
│
└── main.dart                      # Punto de entrada
```

### Capas

| Capa | Responsabilidad |
|------|-----------------|
| **Domain** | Entidades, contratos de repositorio y casos de uso. Sin dependencias de Flutter ni paquetes externos. |
| **Data** | Implementaciones de repositorios, modelos JSON (DTOs) y el cliente HTTP (`ApiService`). |
| **Presentation** | Widgets, pantallas y ViewModels (`ChangeNotifier` con Provider). |
| **Core** | Constantes, errores tipados y tema visual. |

### Patrón MVVM

- **View**: Las pantallas (`screens/`) observan al ViewModel mediante `Consumer<T>`.
- **ViewModel**: Clases que extienden `ChangeNotifier` y exponen estado reactivo.
- **Model**: Entidades de dominio y DTOs de la capa de datos.

## 2. Dependencias

| Paquete | Uso |
|---------|-----|
| `http` | Cliente HTTP para consumir la API Flask |
| `provider` | Gestión de estado (MVVM) |
| `shared_preferences` | Persistencia local del token JWT |
| `google_fonts` | Tipografía Inter |

## 3. Pantallas

1. **Splash Screen** — Verifica token almacenado, animación de entrada.
2. **Login Screen** — Autenticación con `admin` / `123456`.
3. **Productos Screen** — Listado en grid, búsqueda, pull-to-refresh.
4. **Detalle de Producto** — Vista completa con botones de editar/eliminar.
5. **Formulario de Producto** — Crear o editar con validación.

## 4. Configuración

### URL del backend

Editar `lib/core/constants/api_constants.dart`:

```dart
// Emulador Android:
static const String baseUrl = 'http://10.0.2.2:5000/api';

// Dispositivo físico (usar IP local):
// static const String baseUrl = 'http://192.168.1.XX:5000/api';
```

## 5. Ejecución

```bash
cd flutter_productos_app
flutter pub get
flutter run
```

Asegurar que el backend Flask esté ejecutándose en `python run.py`.

## 6. Endpoints consumidos

| Método | Endpoint | Auth | Pantalla |
|--------|----------|------|----------|
| GET | `/api/health` | No | Splash |
| POST | `/api/auth/login` | No | Login |
| GET | `/api/productos` | No | Listado |
| GET | `/api/productos/buscar?q=` | No | Búsqueda |
| GET | `/api/productos/{id}` | No | Detalle |
| POST | `/api/productos` | JWT | Formulario (crear) |
| PUT | `/api/productos/{id}` | JWT | Formulario (editar) |
| DELETE | `/api/productos/{id}` | JWT | Detalle (eliminar) |
