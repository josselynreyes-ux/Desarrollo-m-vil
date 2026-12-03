# ⚡ DragonBall Api – Flutter

![Flutter](https://img.shields.io/badge/Flutter-SDK-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-Language-0175C2?logo=dart&logoColor=white)
![REST API](https://img.shields.io/badge/API-REST-green)
![Material Design](https://img.shields.io/badge/Material-Design%203-757575)
![Version](https://img.shields.io/badge/version-1.1.0-blue)
![Status](https://img.shields.io/badge/status-educational-orange)

## 📖 Descripción

Aplicación móvil multiplataforma desarrollada con Flutter y Dart que
consume la API REST pública de Dragón ball.

La aplicación permite consultar un listado de personajes de Dragon Ball, recuperar sus
imágenes y presentar la información mediante una interfaz gráfica
basada en Material Design.

Link API Dragon ball:

https://web.dragonball-api.com/


### Endpoint principal

```http
GET https://dragonball-api.com/api/characters?limit=5
```

# Carga Aplicación
<img width="566" height="920" alt="image" src="https://github.com/user-attachments/assets/0df63836-525b-43e3-bfe3-f54ccdc3dea5" />


# Carga Terminal:

<img width="930" height="752" alt="image" src="https://github.com/user-attachments/assets/fd53a2f9-e48c-4772-97dd-520cfb7c6dfd" />


## ✨ Funcionalidades

- Consulta de los primeros Personajes de Dragon Ball.
- Recuperación de información desde dragonball-api.
- Visualización del nombre e imagen de cada personaje.
- Construcción dinámica de listas.
- Indicador de carga durante las peticiones HTTP.
- Manejo de errores de conexión.
- Botón para actualizar la información.
- Opción para reintentar una petición fallida.
- Manejo de errores durante la carga de imágenes.
- Interfaz basada en Material Design.

## 🛠️ Tecnologías utilizadas

| Tecnología | Propósito |
|---|---|
| Flutter | Framework de desarrollo multiplataforma |
| Dart | Lenguaje de programación |
| Material UI | Componentes de interfaz gráfica |
| HTTP | Consumo de servicios REST |
| JSON | Intercambio de información |
| dragonball-api | Fuente de información de Dragon Ball |
| Git | Control de versiones |
| GitHub | Repositorio de código fuente |
| Visual Studio Code | Entorno de desarrollo |

## 📋 Requisitos previos

Antes de ejecutar el proyecto, es necesario disponer de:

- Flutter SDK.
- Dart SDK, incluido con Flutter.
- Git.
- Visual Studio Code.
- Extensión Flutter para Visual Studio Code.
- Extensión Dart para Visual Studio Code.
- Conexión a Internet.
- Android SDK, Xcode o un navegador compatible,
  dependiendo de la plataforma de ejecución.

### Verificar la instalación

```bash
flutter --version
dart --version
flutter doctor -v
```

## 🚀 Instalación y ejecución

### Instalar las dependencias

```bash
flutter pub get
```

### Verificar el código

```bash
flutter analyze
```

### Consultar los dispositivos disponibles

```bash
flutter devices
```

### Ejecutar la aplicación

```bash
flutter run
```

También es posible ejecutar la aplicación desde Visual Studio Code
presionando F5 y seleccionando el dispositivo correspondiente.

## 💻 Ejecución por plataforma

| Plataforma | Comando |
|---|---|
| Android | `flutter run -d <device-id>` |
| iOS | `flutter run -d <device-id>` |
| Chrome | `flutter run -d chrome` |
| macOS | `flutter run -d macos` |
| Windows | `flutter run -d windows` |
| Linux | `flutter run -d linux` |

La disponibilidad de cada plataforma depende del sistema operativo,
la configuración del SDK y las herramientas instaladas.

## 📂 Estructura del proyecto

```text
pokemonapi_flutter/
│
├── android/               # Configuración de Android
├── ios/                   # Configuración de iOS
├── lib/
│   └── main.dart          # Código principal de la aplicación
├── linux/                 # Configuración de Linux
├── macos/                 # Configuración de macOS
├── web/                   # Configuración Web
├── windows/               # Configuración de Windows
├── test/                  # Pruebas automatizadas
├── pubspec.yaml           # Configuración y dependencias
├── pubspec.lock           # Versiones resueltas
├── analysis_options.yaml # Reglas de análisis estático
└── README.md              # Documentación
```

## 🌐 Consumo de dragonball-api

Dragonball-api es una API REST pública que proporciona información
relacionada con el universo de Dragon Ball

No requiere una clave de acceso para las consultas utilizadas
en este proyecto.



### Ejemplo simplificado de respuesta

```json
{
  "results": [
    {
      "name": "Goku",
      "url": "https://dragonball-api.com/api/characters/1"
    },
    {
      "name": "Vegeta",
      "url": "https://dragonball-api.com/api/characters/2"
    }
  ]
}
```

### Endpoint de detalle

```http
GET https://dragonball-api.com/api/characters/1
```

El endpoint de detalle permite recuperar información adicional,
incluyendo imágenes, habilidades, tipos y estadísticas.


## 📦 Gestión de dependencias

Las dependencias del proyecto se encuentran definidas en el
archivo pubspec.yaml.

| Dependencia | Función |
|---|---|
| flutter | SDK principal |
| material_ui | Componentes Material Design |
| http | Peticiones HTTP |
| cupertino_icons | Iconografía de Cupertino |
| flutter_test | Pruebas automatizadas |
| flutter_lints | Reglas de calidad de código |

### Actualizar dependencias

Consultar las versiones disponibles:

```bash
flutter pub outdated
```

Simular una actualización de versiones mayores:

```bash
flutter pub upgrade --major-versions --dry-run
```

Actualizar las dependencias:

```bash
flutter pub upgrade --major-versions
```

### Actualizar Flutter

```bash
flutter channel stable
flutter upgrade
flutter doctor -v
```

### Migración de Material UI

Dependiendo de la versión de Flutter instalada, el SDK puede
requerir la biblioteca tradicional:

```dart
import 'package:flutter/material.dart';
```

O el paquete independiente:

```dart
import 'package:material_ui/material_ui.dart';
```

Para instalar el paquete independiente, cuando sea compatible
con el SDK utilizado:

```bash
flutter pub add material_ui
```

Es importante verificar la compatibilidad del SDK y las
dependencias antes de modificar las importaciones.

### Migración automática de código

```bash
dart fix --dry-run
dart fix --apply
dart format lib
flutter analyze
```

## 📱 Generación del APK

Para generar una versión de distribución para Android:

```bash
flutter build apk --release
```

El archivo generado normalmente se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

Para generar un Android App Bundle:

```bash
flutter build appbundle --release
```

## 🌍 Generación de la aplicación Web

```bash
flutter build web --release
```

Los archivos generados se encuentran en:

```text
build/web/
```

Estos archivos pueden desplegarse en un servicio de alojamiento
Web compatible.

## 🧪 Pruebas y calidad de código

Ejecutar el análisis estático:

```bash
flutter analyze
```

Ejecutar las pruebas automatizadas:

```bash
flutter test
```

Formatear el código:

```bash
dart format .
```

Las pruebas existentes deben mantenerse alineadas con los
widgets y funcionalidades de la aplicación.

## 🔧 Solución de problemas

### Error al resolver dependencias

```bash
flutter clean
flutter pub get
```

### Dependencias desactualizadas

```bash
flutter pub outdated
flutter pub upgrade --major-versions
```

### Error en las importaciones de Dart

Verificar la versión del SDK y las dependencias instaladas:

```bash
flutter --version
flutter pub deps
flutter analyze
```

Desde Visual Studio Code también se puede ejecutar:

```text
Dart: Restart Analysis Server
```

### No se detectan dispositivos

```bash
flutter doctor -v
flutter devices
```

### Problemas de conexión con Dragonball-api

- Verificar la conexión a Internet.
- Comprobar la disponibilidad del endpoint.
- Revisar el código de estado HTTP.
- Verificar los permisos de Internet en Android.
- Revisar los mensajes de error en la consola.

## 📚 Recursos de aprendizaje

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Documentation](https://dart.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)
- [Flutter Networking](https://docs.flutter.dev/cookbook/networking/fetch-data)
- [PokéAPI Documentation](https://pokeapi.co/docs/v2)
- [HTTP Package](https://pub.dev/packages/http)
- [Material Design](https://m3.material.io/)
- [Visual Studio Code](https://code.visualstudio.com/)
