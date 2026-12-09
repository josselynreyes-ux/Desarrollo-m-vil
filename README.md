# Space Escape

## 1. Descripción del videojuego

Space Escape es un videojuego móvil desarrollado con Flutter y Dart, en el cual el jugador controla una nave espacial mediante los movimientos físicos del dispositivo móvil.

Durante la partida, el jugador debe recolectar estrellas y evitar los meteoritos que aparecen en el escenario. La dificultad aumenta progresivamente a medida que se incrementa la puntuación.

El proyecto toma como referencia el videojuego [Flutter Gravity Ball](https://github.com/jzaldumbide/flutter_gravity_ball), incorporando nuevas mecánicas, objetivos y elementos visuales.

## 2. Objetivo del videojuego

El objetivo principal consiste en alcanzar 200 puntos recolectando estrellas y evitando perder las tres vidas disponibles.

El jugador deberá utilizar sus habilidades de coordinación y movimiento para controlar la nave espacial mediante la inclinación del dispositivo.

## 3. Reglas del videojuego

- El jugador comienza con tres vidas y cero puntos.
- Cada estrella recolectada proporciona 10 puntos.
- Cada impacto con un meteorito resta una vida, excepto durante el período de protección.
- Cada 50 puntos aumenta el nivel y la velocidad de los objetos.
- La nave puede desplazarse hacia arriba, abajo, izquierda y derecha.
- Después de una colisión, existe un período de protección de 0,8 segundos.
- El jugador gana al alcanzar 200 puntos.
- El jugador pierde cuando se agotan las tres vidas.
- Es posible pausar, continuar y reiniciar la partida.

## 4. Tecnologías utilizadas

| Tecnología | Descripción |
|---|---|
| Flutter | Desarrollo de la aplicación móvil. |
| Dart | Lenguaje de programación. |
| sensors_plus | Acceso al acelerómetro del dispositivo. |
| CustomPainter | Dibujo de los elementos gráficos. |
| Android | Plataforma de ejecución móvil. |
| Git y GitHub | Control de versiones y almacenamiento del código fuente. |

## 5. Sensor utilizado

### Acelerómetro

El acelerómetro es un sensor físico que permite medir la aceleración del dispositivo en los ejes X, Y y Z.

En Space Escape se utilizan los ejes X e Y para controlar el desplazamiento de la nave espacial.

- **Eje X:** permite controlar el movimiento horizontal hacia la izquierda y la derecha.
- **Eje Y:** permite controlar el movimiento vertical hacia arriba y abajo.

Al iniciar una partida, la aplicación registra la posición inicial del eje Y del dispositivo para establecer una referencia de movimiento.

Los datos del acelerómetro se obtienen mediante el paquete `sensors_plus` y se utilizan para actualizar continuamente la posición de la nave.

También se incorporaron botones de dirección para facilitar las pruebas en una computadora.

## 6. Funcionalidades implementadas

- Movimiento mediante el acelerómetro.
- Desplazamiento en cuatro direcciones.
- Generación aleatoria de estrellas y meteoritos.
- Sistema de puntuación.
- Sistema de tres vidas.
- Niveles de dificultad progresiva.
- Detección de colisiones.
- Animación de explosión al recibir un impacto.
- Parpadeo de la nave de color rojo.
- Mensaje visual de pérdida de vida.
- Respuesta háptica al recibir daño, según la compatibilidad del dispositivo.
- Protección temporal después de una colisión.
- Pantalla de inicio.
- Pausa y continuación de la partida.
- Pantallas de victoria y derrota.
- Reinicio del videojuego.
- Controles manuales mediante botones.

## 7. Arquitectura del proyecto

El videojuego utiliza una arquitectura sencilla basada en la separación de la lógica del juego y la interfaz gráfica.

### main.dart

Este archivo contiene:

- Interfaz gráfica del videojuego.
- Lectura de los datos del acelerómetro.
- Controles de movimiento.
- Actualización de la pantalla.
- Representación gráfica de la nave, estrellas y meteoritos.
- Animaciones y efectos visuales.
- Pantallas de inicio, pausa, victoria y derrota.

### game.dart

Este archivo contiene:

- Lógica principal del videojuego.
- Posición horizontal y vertical de la nave.
- Generación de objetos.
- Detección de colisiones.
- Control de puntuación, vidas y niveles.
- Incremento de dificultad.
- Condiciones de victoria y derrota.
- Reinicio de la partida.

### Estructura del proyecto

```
space_escape/
├── android/
├── apk/
│   └── nave_0.1.apk
├── capturas/
│   ├── inicio.jpeg
│   ├── partida.jpeg
│   ├── nivel.jpeg
│   ├── colision.jpeg
│   ├── derrota.jpeg
│   └── victoria.jpeg
├── lib/
│   ├── main.dart
│   └── game.dart
├── test/
│   └── widget_test.dart
├── pubspec.yaml
└── README.md
```

### Flujo de funcionamiento

```
Acelerómetro del dispositivo
            ↓
Lectura de los ejes X e Y
            ↓
Actualización de la posición
            ↓
Lógica del videojuego
            ↓
Detección de colisiones
            ↓
Actualización de puntos y vidas
            ↓
Interfaz gráfica
```

## 8. Niveles de dificultad

| Nivel | Puntuación | Velocidad relativa |
|---|---|---|
| 1 | 0 - 40 | 0.30 |
| 2 | 50 - 90 | 0.38 |
| 3 | 100 - 140 | 0.46 |
| 4 | 150 - 190 | 0.54 |
| 5 | 200 | Victoria |

El incremento de velocidad permite que el videojuego sea progresivamente más desafiante.

## 9. Instalación y ejecución

### Requisitos

- Flutter SDK.
- Dart SDK.
- Visual Studio Code o Android Studio.
- Dispositivo Android con acelerómetro.

### Instalar las dependencias

Desde la carpeta principal del proyecto, ejecutar:

```bash
flutter pub get
```

### Ejecutar el proyecto

```bash
flutter run
```

### Ejecutar en Chrome

```bash
flutter run -d chrome
```

En la versión web se pueden utilizar los botones de dirección para controlar la nave sin necesidad de un sensor físico.

### Generar la APK

```bash
flutter build apk --release
```

La APK generada por Flutter se encuentra en:

```
build/app/outputs/flutter-apk/app-release.apk
```

## 10. Descargar e instalar la APK

La versión 0.1 del videojuego se encuentra disponible en la carpeta `apk` del repositorio.

**[Descargar Space Escape - Versión 0.1](apk/nave_0.1.apk)**

Para instalar la aplicación:

1. Descargar el archivo `nave_0.1.apk`.
2. Transferir el archivo a un dispositivo Android.
3. Autorizar la instalación de aplicaciones de fuentes desconocidas si el dispositivo lo solicita.
4. Instalar y abrir la aplicación.
5. Sostener el dispositivo en una posición cómoda antes de iniciar la partida.
6. Presionar el botón JUGAR e inclinar el dispositivo para controlar la nave.

## 11. Capturas de pantalla

### Pantalla de inicio

Presenta las instrucciones, el objetivo del videojuego y el botón para iniciar la partida.

<img src="capturas/inicio.jpeg" width="250">

### Partida en ejecución

Muestra la nave espacial, las estrellas, los meteoritos, la puntuación y las vidas disponibles.

<img src="capturas/partida.jpeg" width="250">


### Colisión con meteorito

Cuando la nave recibe un impacto, se genera una explosión, un parpadeo de color rojo y un mensaje de pérdida de vida.

<img src="capturas/colision.jpeg" width="250">

### Pantalla de derrota

Se presenta cuando el jugador pierde las tres vidas disponibles, mostrando la puntuación obtenida y la opción de reiniciar.

<img src="capturas/derrota.jpeg" width="250">

### Pantalla de victoria

Se presenta cuando el jugador alcanza los 200 puntos establecidos como objetivo del videojuego.

<img src="capturas/victoria.jpeg" width="250">

## 12. Pruebas del videojuego

Se realizaron pruebas funcionales en un dispositivo móvil físico para verificar el comportamiento del acelerómetro y las principales funcionalidades del videojuego.

Las pruebas realizadas incluyen:

- Movimiento horizontal y vertical de la nave.
- Recolección de estrellas.
- Incremento de puntuación.
- Detección de colisiones con meteoritos.
- Disminución de vidas.
- Incremento de dificultad.
- Efectos visuales de colisión.
- Condiciones de victoria y derrota.
- Reinicio de la partida.

Además, el proyecto incorpora pruebas automatizadas para comprobar el funcionamiento de la lógica del videojuego.

Para ejecutar las pruebas:

```bash
flutter test
```

Para analizar el código fuente:

```bash
flutter analyze
```

## 13. Video demostrativo

El video demostrativo presenta el funcionamiento del videojuego en un dispositivo móvil físico, mostrando principalmente el uso del acelerómetro para controlar la nave espacial.

Video: 

https://github.com/user-attachments/assets/d66ce4b8-3733-4db0-8670-980a3ac9e6a4



## 14. Conclusiones

El desarrollo de Space Escape permitió aplicar los conocimientos adquiridos sobre programación móvil, integración de sensores físicos, interfaces gráficas y lógica de videojuegos.

La utilización del acelerómetro proporciona una experiencia interactiva, permitiendo que el jugador controle la nave mediante movimientos físicos del dispositivo.

Asimismo, la implementación de niveles, puntuación, vidas y efectos de colisión permite ofrecer una experiencia dinámica y entretenida.

La separación de la lógica del videojuego y la interfaz gráfica facilita la comprensión, el mantenimiento y la modificación del código fuente.
