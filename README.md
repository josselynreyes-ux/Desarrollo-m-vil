# Taller 01: Android nativo y realidad aumentada

**Estudiante:** Josselyn Mabel Reyes Parrales  

## 1. Introducción

En este taller se desarrollaron dos aplicaciones móviles utilizando Android Studio y Kotlin, con la finalidad de conocer el desarrollo nativo de Android y la implementación de realidad aumentada mediante ARCore.

## 2. Objetivo

Desarrollar aplicaciones móviles nativas utilizando Kotlin, Jetpack Compose y ARCore, comprendiendo la configuración del entorno, la navegación entre pantallas y la integración de objetos tridimensionales en espacios reales.

## 3. Herramientas y tecnologías

| Herramienta | Descripción |
|---|---|
| Android Studio | Entorno de desarrollo |
| Kotlin | Lenguaje de programación |
| Jetpack Compose | Desarrollo de interfaces |
| Gradle | Compilación y gestión de dependencias |
| Android SDK | Herramientas de desarrollo para Android |
| ARCore SDK 1.58 | Implementación de realidad aumentada |
| Android 14, API 34 | Sistema utilizado en el emulador |
| Pixel 6 x86_64 | Dispositivo virtual |
| Google Play Services for AR | Servicio de realidad aumentada |
| GitHub | Almacenamiento del código fuente |

## 4. Primera aplicación: MiPrimeraApp

Se desarrolló una aplicación nativa utilizando Kotlin y Jetpack Compose, con una interfaz personalizada en tonalidades rosadas.

### Funcionalidades

- Presentación del nombre de la estudiante.
- Visualización de una imagen.
- Campo de texto para ingresar el nombre del usuario.
- Botón para generar un saludo personalizado.
- Validación del campo de texto vacío.
- Navegación entre dos pantallas.
- Botón para regresar a la pantalla principal.

## 5. Segunda aplicación: Mabel AR

Se utilizó como base el ejemplo oficial Hello AR Kotlin, disponible en el repositorio de ARCore de Google.

Repositorio original:

https://github.com/google-ar/arcore-android-sdk

### Funcionalidades

- Acceso a la cámara del dispositivo.
- Detección de superficies.
- Colocación de objetos tridimensionales.
- Visualización del objeto desde diferentes perspectivas.
- Anclaje del modelo 3D en el espacio.

### Personalización

Se modificó el ejemplo original mediante los siguientes cambios:

- Cambio del nombre de la aplicación a Mabel AR.
- Personalización del mensaje de error en español.
- Sustitución del personaje original por un robot 3D rosado.
- Incorporación de nuevas texturas para el personaje.

Los archivos modificados del modelo fueron:

- pawn.obj
- pawn_albedo.png
- pawn_albedo_instant_placement.png
- pawn_roughness_metallic_ao.png

El modelo personalizado fue generado con asistencia de inteligencia artificial.

## 6. Estructura del repositorio

```text
Taller_01_Android/
├── MiPrimeraApp/
├── arcore-android-sdk-main/
│   └── samples/
│       └── hello_ar_kotlin/
├── APK/
│   ├── MiPrimeraApp-debug.apk
│   └── MabelAR-debug.apk
├── Evidencias/
└── README.md
```

## 7. Instrucciones de ejecución

### MiPrimeraApp

1. Abrir Android Studio.
2. Seleccionar la carpeta MiPrimeraApp.
3. Esperar la sincronización de Gradle.
4. Seleccionar un emulador o dispositivo Android.
5. Presionar Run.

### Mabel AR

1. Abrir Android Studio.
2. Seleccionar la carpeta arcore-android-sdk-main/samples/hello_ar_kotlin.
3. Esperar la sincronización de Gradle.
4. Utilizar un dispositivo compatible con ARCore.
5. Verificar que Google Play Services for AR esté instalado.
6. Ejecutar la aplicación o instalar el APK proporcionado.
7. Conceder el permiso de acceso a la cámara.
8. Apuntar hacia una superficie plana.
9. Tocar la pantalla para colocar el robot.
10. Mover el dispositivo para observar el modelo desde diferentes perspectivas.

## 8. Dificultades encontradas y soluciones

### Error de imagen en Jetpack Compose

Durante la ejecución de la primera aplicación se presentó un error debido al uso de un recurso gráfico incompatible con painterResource.

Se solucionó utilizando el recurso ic_launcher_foreground, permitiendo ejecutar correctamente la aplicación.

### Restricción del modo desarrollador

Inicialmente se encontró una restricción de seguridad que impedía habilitar el modo desarrollador del dispositivo físico. Por este motivo, se configuró un emulador Pixel 6 con Android 14.

### Error de ARCore en el emulador

Durante la ejecución de Hello AR se presentó el siguiente error:

```text
com.google.ar.core.exceptions.FatalException
```

Mediante Logcat se identificaron los mensajes:

```text
No default camera 0 found, live AR sessions may fail.
Unable to retrieve camera characteristics for unknown device 0.
```

El problema se presentó durante el acceso a la cámara virtual del emulador, impidiendo iniciar la sesión de realidad aumentada.

Se verificó la configuración de las cámaras virtuales, la instalación de Google Play Services for AR y el inicio en frío del emulador, pero el problema persistió.

Finalmente, se instaló el APK en un dispositivo físico, donde fue posible ejecutar la realidad aumentada, detectar superficies y visualizar correctamente el robot 3D personalizado.

## 9. Preguntas de reflexión

### 1. ¿Qué diferencias encontró entre el desarrollo nativo y Flutter e Ionic?

El desarrollo nativo utiliza herramientas y lenguajes especificos del sistema como Kotlin para Android, permitiendo acceder directamente a sus funcionalidades. 

Flutter utiliza Dart para desarrollar aplicaciones multiplataforma, mientras que Ionic utiliza tecnologias web como HTML, CSS Y TypeScript.

El desarrollo nativo facilita la integración directa con herramientas especificas de Android, mientras que Flutter e Ionic permiten reutilizar gran parte del codigo en diferentes plataformas. 

### 2. ¿Qué función cumplen Gradle y Android SDK?

Grandle permite gestionar las dependencias, configuarar el proyecto, compilar el codigo y generar los archivos APK. 

Android SDK proporciona las herramientas, bibliotecas y componentes necesarios para desarrollar, probar y ejecutar aplicaciones Android.

### 3. ¿Qué sensores utiliza una aplicación de realidad aumentada?

Una aplicacion de realidad aumentada utiliza principalmente la camara, el acelerometro y el giroscopio.

La camara permite identificar caracteristicas del entorno, mientras que el acelerometro y el giroscopio ayudan a determinar el movimiento y la orientacion del dispositivo. 

### 4. ¿Qué función cumple ARCore?

ARCore es una plataforma de Google que permite desarrollar experiencias de realidad aumentada mediante el seguimiento del movimiento, la detección de superficies y la estimación de la iluminación.

Estas funcionalidades permiten integrar objetos virtuales en espacios reales y mantenerlos posicionados mientras el usuario se desplaza.

### 5. ¿Qué aplicación empresarial podría desarrollar utilizando realidad aumentada?

Se podría desarrollar una aplicación para una empresa de muebles que permita visualizar productos en los espacios reales de los clientes antes de realizar una compra.

El usuario podría colocar modelos tridimensionales de muebles en su habitación, observarlos desde diferentes perspectivas y evaluar su tamaño, diseño y ubicación.

Esto mejoraría la experiencia de compra y ayudaría a reducir las devoluciones de productos.

## 10. Evidencias

## 10. Evidencias

### 10.1. Configuración del entorno de desarrollo

#### Configuración de SDK Platforms

<img src="Evidencias/01_SDK_Platforms.png" width="700">

#### Configuración de SDK Tools

<img src="Evidencias/02_SDK_Tools.png" width="700">

#### Configuración de Gradle y JDK

<img src="Evidencias/03_Configuracion_Gradle_JDK.png" width="700">

#### Restricción del modo desarrollador

Inicialmente, el dispositivo físico presentó una restricción que impedía activar el modo desarrollador.

<img src="Evidencias/04_Restriccion_Modo_Desarrollador.png" width="250">

#### Emulador Pixel 6 funcionando

<img src="Evidencias/05_Emulador_Funcionando.png" width="300">

### 10.2. Primera aplicación: MiPrimeraApp

Se desarrolló una aplicación nativa con Kotlin y Jetpack Compose, utilizando una interfaz personalizada en tonalidades rosadas.

| Pantalla principal | Saludo personalizado | Segunda pantalla |
|:---:|:---:|:---:|
| <img src="Evidencias/06_Pantalla_Principal.png" width="220"> | <img src="Evidencias/07_Saludo_Funcionando.png" width="220"> | <img src="Evidencias/08_Segunda_Pantalla.png" width="220"> |

### 10.3. Configuración de Hello AR

#### Sincronización del proyecto

<img src="Evidencias/09_HelloAR_Sincronizacion.png" width="700">

#### Configuración del emulador para ARCore

<img src="Evidencias/10_Configuracion_Emulador_AR.png" width="500">

### 10.4. Dificultades durante la ejecución

Durante las pruebas en el emulador se presentó un error relacionado con el acceso a la cámara virtual, lo que impidió iniciar la sesión de realidad aumentada.

#### Error de ARCore

<img src="Evidencias/11_Error_ARCore.png" width="250">

#### Diagnóstico mediante Logcat

<img src="Evidencias/12_Diagnostico_ARCore.png" width="800">

### 10.5. Personalización de la aplicación

Se modificó el mensaje de error original para presentar un mensaje personalizado en español.

#### Código modificado

<img src="Evidencias/13_HelloAR_Codigo_Personalizado.png" width="800">

#### Resultado de la personalización

<img src="Evidencias/14_HelloAR_Personalizado.png" width="600">

### 10.6. Realidad aumentada en el dispositivo físico

Después de las dificultades presentadas en el emulador, se instaló la aplicación en un dispositivo físico, logrando ejecutar correctamente la realidad aumentada.

| Detección de superficie | Colocación del modelo 3D | Anclaje del modelo |
|:---:|:---:|:---:|
| <img src="Evidencias/15_Deteccion_Superficie.png" width="220"> | <img src="Evidencias/16_Modelo_3D.png" width="220"> | <img src="Evidencias/17_Anclaje_Modelo.png" width="220"> |

### 10.7. Personalización del modelo tridimensional

Se reemplazó el personaje original de Hello AR por un robot rosado, modificando el archivo del modelo tridimensional y sus respectivas texturas.

| Robot personalizado | Robot desde otra perspectiva |
|:---:|:---:|
| <img src="Evidencias/19_Modelo_Personalizado.png" width="280"> | <img src="Evidencias/20_Robot_Otra_Perspectiva.png" width="280"> |

#### Archivos del modelo personalizado

<img src="Evidencias/21_Archivos_Personalizados.png" width="600">

La ejecución en el dispositivo físico permitió comprobar la detección de superficies, la colocación del robot personalizado y su permanencia en el espacio al cambiar la perspectiva de la cámara.


## 11. Video demostrativo

Enlace: https://youtube.com/shorts/aDDqP-2PqVY?feature=share 

## 12. Conclusiones

El taller permitió comprender el proceso de desarrollo de aplicaciones nativas mediante Android Studio y Kotlin, así como la importancia de Gradle y Android SDK.

También se adquirieron conocimientos sobre la integración de realidad aumentada utilizando ARCore, la detección de superficies y la personalización de modelos tridimensionales.

Aunque se presentaron dificultades durante la ejecución en el emulador, fue posible completar las pruebas de realidad aumentada en un dispositivo físico y generar los archivos APK de ambas aplicaciones.
