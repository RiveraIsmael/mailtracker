# MailTracker

Aplicación móvil multiplataforma (Flutter) para gestionar correos de Gmail.

## Funcionalidades principales
- Autenticación con Gmail (OAuth 2.0, Google Sign-In)
- Almacenamiento seguro de token (flutter_secure_storage)
- Conexión con Gmail API y recuperación de correos categorizados
- Clasificación y filtrado por reglas personalizadas
- Eliminación automática de correos antiguos en Promociones
- Notificaciones push para correos filtrados
- UI/UX con modo claro/oscuro y pantalla de configuración
- Manejo de errores de conexión

## Estructura del proyecto
- `main.dart`: Configuración de MaterialApp y rutas
- `services/`: Gmail API y autenticación
- `models/`: Representación de correos y reglas
- `screens/`: Pantallas principales
- `widgets/`: Componentes UI reutilizables
- `providers/`: Manejo de estado con Provider

## Requisitos
- Flutter SDK
- Dependencias: provider, google_sign_in, flutter_secure_storage, http

## Instalación
1. Instala Flutter SDK
2. Ejecuta `flutter pub get`
3. Corre la app con `flutter run`

## Personalización
- Configura credenciales OAuth en Google Cloud Console
- Reemplaza placeholders en servicios y widgets según tu lógica de negocio
