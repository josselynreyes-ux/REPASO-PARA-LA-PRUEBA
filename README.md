# REPASO-PARA-LA-PRUEBA
En el siguiente repositorio se puede visualizar el repaso para la 2da prueba de la materia de desarrollo móvil

# Proyecto Climood

## Integrantes
- Justin Paladines
- Josselyn Reyes

## 1. Comparación de Alternativas

| Criterio | Climood | Asistente de estudio |
| :--- | :--- | :--- |
| **Viabilidad** | Alta | Media |
| **Dificultad** | Media-baja | Media-alta |
| **Utilidad** | Facilita la planificación de actividades diarias | Facilita el aprendizaje personalizado. |
| **Integración tecnológica** | API climática. | API de inteligencia artificial. |
| **Innovación** | Recomendaciones de actividades y sugerencias mediante reglas propias de acuerdo al clima. | Los ejercicios se adaptan según el estudiante. |
| **Ventajas** | Lógica sencilla, implementación viable y validación de resultados. | Aprendizaje personalizado y generación de ejercicios. |
| **Desventajas** | Depende del Internet y la disponibilidad de la API del clima. | Mayor dificultad para validar los resultados y respuestas de la IA. |
| **Cumplimiento de requisitos** | Viable para todos los requisitos. | Viable para todos los requisitos. |
| **Tiempo de desarrollo estimado** | Menor | Mayor |

## 2. Selección y justificación

Después de comparar **Climood** y el **Asistente de estudio**, seleccionamos **Climood** por su utilidad práctica en la planificación de actividades diarias y su menor complejidad técnica. Aunque el asistente ofrece una propuesta interesante mediante inteligencia artificial, exige mayor control y validación sobre las respuestas generadas, lo que incrementaría el tiempo de desarrollo. 

**Climood** cumple con los requisitos técnicos del proyecto al integrar el consumo de una API externa junto con una regla de negocio propia, la cual analiza las condiciones meteorológicas para generar recomendaciones y medidas preventivas antes de salir o realizar tareas al aire libre. 

Su componente diferenciador consiste en transformar datos climáticos brutos en sugerencias accionables para el usuario, en lugar de limitarse a mostrar el pronóstico del tiempo. Además, su arquitectura facilita la ejecución de pruebas, la comprensión del flujo lógico y el cumplimiento de los plazos establecidos.

## 3. Identificación del problema

En la actualidad, los jóvenes recurren al uso del celular como principal entretenimiento durante su tiempo libre. En ocasiones, esto puede deberse a la dificultad para encontrar actividades que se adapten a las condiciones climáticas del momento. Aunque las aplicaciones meteorológicas proporcionan información sobre el clima, conocer estos datos no siempre facilita la decisión sobre qué actividades realizar. Por ello, surge la necesidad de facilitar la elección de actividades que permitan aprovechar el tiempo libre y fomentar la desconexión digital.

## 4. Usuarios potenciales

Climood está pensada para jóvenes y estudiantes universitarios que desean aprovechar su tiempo libre de una manera diferente, reducir el uso del celular y descubrir actividades adecuadas a las condiciones climáticas.

## 5. Necesidad y soluciones actuales

### 5.1. Necesidad

Los jóvenes necesitan encontrar alternativas recreativas que les permitan aprovechar su tiempo libre, reducir el uso del celular y reconectar con su entorno. Asimismo, requieren conocer qué actividades pueden realizar de acuerdo con las condiciones climáticas del momento y recibir sugerencias que faciliten su planificación.

### 5.2. Soluciones actuales

Actualmente, los jóvenes pueden utilizar diferentes herramientas para satisfacer estas necesidades:

- **Aplicaciones meteorológicas:** proporcionan información sobre el clima, pero no proporciona información sobre que actividad se puede realizar.
- **Redes sociales y buscadores:** permiten encontrar ideas de actividades pero se requieren búsquedas manuales y prolongan el tiempo frente a las pantallas.
- **Aplicaciones de bienestar digital:** ayudan a reducir el uso del celular, pero no necesariamente recomiendan actividades adaptadas a las condiciones climáticas.

### 5.3. Comparación de alternativas

| Alternativa | Ventaja | Limitación |
|---|---|---|
| Aplicación meteorológica | Permite conocer las condiciones climáticas. | No contempla recomendaciones recreativas. |
| Búsqueda de actividades | Proporciona ideas para aprovechar el tiempo libre. | No considera las condiciones climáticas. |
| Climood | Integra información climática, actividades recreativas y sugerencias preventivas. | Depende de la disponibilidad y actualización de los datos climáticos. |

Se seleccionó Climood porque permite atender las necesidades identificadas mediante una sola aplicación, unificando las condiciones climáticas con el aprovechamiento del tiempo libre y la desconexión digital.

## 6. Propuesta de valor

Climood ofrece a los jóvenes una manera sencilla y rápida de descubrir actividades recreativas adecuadas a las condiciones climáticas, acompañadas de consejos y sugerencias preventivas. Su propósito es facilitar la toma de decisiones, aprovechar el tiempo libre y fomentar la desconexión digital sin necesidad de consultar diferentes aplicaciones.

## 7. Innovación preliminar

La innovación preliminar de Climood consiste en transformar los datos obtenidos de una API climática en recomendaciones de actividades recreativas mediante una lógica propia. La aplicación no se limitará a mostrar información meteorológica, sino que interpretará las condiciones climáticas para seleccionar actividades y proporcionar consejos relacionados con ellas.

De esta manera, Climood utilizará el clima como una oportunidad para motivar a los usuarios a desconectarse de las pantallas, salir de la rutina y reconectar son su entorno.

## 8. Objetivos

### 8.1. Objetivo general

Desarrollar una aplicación móvil mediante Flutter y Dart que analice las condiciones climáticas de la ubicación del usuario para recomendar actividades recreativas y consejos preventivos, fomentando el buen uso del tiempo libre y la desconexión.

### 8.2. Objetivos específicos

- Integrar una API meteorológica y la geolocalización del dispositivo para obtener las condiciones climáticas actuales del usuario.

- Implementar reglas de negocio propias que transformen los datos meteorológicos en recomendaciones de actividades y consejos preventivos.

## 9. Diseño Funcional

# funcionalidades principales

- Obtención automática de la ubicación del usuario.
- Consulta de las condiciones climáticas actuales mediante una API externa.
- Recomendación de actividades recreativas según las condiciones climáticas.
- Generación de consejos preventivos.
- Actualización de la información meteorológica y las recomendaciones.
- Gestión de errores de conexión, ubicación y permisos.

### 9.1. Pantallas de la aplicación

| Pantalla | Descripción |
| :--- | :--- |
| **Inicio** | Mostrará la temperatura, condición meteorológica e índice UV de la ubicación actual del usuario. Permitirá actualizar la información climática. |
| **Actividades** | Presentará un listado de actividades recreativas recomendadas según la clasificación climática obtenida. |
| **Consejos** | Mostrará sugerencias preventivas relacionadas con las condiciones meteorológicas actuales. |

10. Reglas de negocio

Climood analizará la temperatura, la condición meteorológica actual y el índice UV obtenidos de una API externa para generar recomendaciones mediante condiciones previamente definidas

### 10.1. Clasificación climática

| Categoría | Condición |
| :--- | :--- |
| **Clima frío** | Temperatura inferior a 15 °C. |
| **Clima agradable** | Temperatura igual o superior a 15 °C e inferior a 25 °C. |
| **Clima caluroso** | Temperatura igual o superior a 25 °C. |
| **Clima lluvioso** | Presencia de lluvia o tormenta. |

### 10.2. Prioridad de las condiciones meteorológicas

La presencia de lluvia o tormenta tiene prioridad sobre la temperatura, debido a que estas condiciones pueden limitar la realización de actividades al aire libre.

### 10.3. Recomendación de actividades

La aplicación selecciona un conjunto de actividades previamente definidas según la condición climática.

| Categoría | Ejemplos de actividades |
| :--- | :--- |
| Clima frío | Preparar chocolate caliente, leer un libro y tejer. |
| Clima agradable | Realizar un picnic, montar bicicleta y caminar por el parque. |
| Clima caluroso | Preparar bebidas refrescantes, realizar juegos con agua y preparar ensaladas de frutas. |
| Clima lluvioso | Escuchar el sonido de la lluvia, realizar juegos de mesa y practicar origami. |

### 10.4. Consejos preventivos

La aplicación proporciona un mínimo de cinco consejos preventivos según las condiciones climáticas.

| Condición | Ejemplos de consejos |
| :--- | :--- |
| Clima frío | Utilizar ropa abrigada y evitar la exposición prolongada al frío. |
| Clima agradable | Utilizar ropa cómoda y mantenerse hidratado. |
| Clima caluroso | Utilizar ropa ligera y permanecer en espacios ventilados. |
| Lluvia | Llevar paraguas y evitar caminar por zonas inundadas. |
| Tormenta | Permanecer en espacios cerrados y evitar actividades al aire libre. |
| Índice UV ≥ 3 | Utilizar protector solar, gafas con protección UV y buscar sombra. |

Los consejos relacionados con el índice UV son adicionales a los de la condición climática, permitiendo presentar entre cinco y ocho recomendaciones preventivas.

## 11. Tecnologías utilizadas

| Tecnología | Utilización |
| :--- | :--- |
| Flutter | Desarrollo de la aplicación móvil y sus interfaces. |
| Dart | Implementación de la lógica y funcionalidades. |
| Open-Meteo API | Obtención de la temperatura, condición meteorológica e índice UV. |
| Geolocator | Obtención de la ubicación y gestión de permisos. |
| HTTP | Realización de peticiones a la API meteorológica. |
| Flutter Test | Ejecución de pruebas automatizadas. |
| Git y GitHub | Control de versiones y desarrollo colaborativo. |
| Visual Studio Code | Desarrollo del código fuente. |
| Android Studio | Herramientas de compilación para Android y generación del APK. |

### 11.1. Integración tecnológica

Climood utiliza la geolocalización del dispositivo para obtener la latitud y longitud del usuario. Estas coordenadas se envían a la API Open-Meteo, la cual devuelve los datos meteorológicos en formato JSON.

La aplicación procesa estos datos mediante reglas de negocio propias para generar actividades recreativas y consejos preventivos.

**API utilizada:** https://open-meteo.com/

La API no requiere una clave de acceso para el uso realizado en este proyecto. La ubicación se utiliza para consultar las condiciones meteorológicas y no se almacena de forma persistente en la aplicación.

## 12. Arquitectura de la aplicación

Climood utiliza una arquitectura basada en la separación de responsabilidades, organizando el código en interfaces, servicios, modelos, datos y lógica de negocio. Esta estructura facilita la comprensión, mantenimiento y validación de la aplicación.

### 12.1. Organización del proyecto

| Carpeta o archivo | Responsabilidad |
| :--- | :--- |
| `models/` | Representación y validación de los datos meteorológicos. |
| `services/` | Obtención de la ubicación y comunicación con la API. |
| `logic/` | Clasificación climática y generación de recomendaciones. |
| `data/` | Listados de actividades recreativas. |
| `screens/` | Interfaces de Inicio, Actividades y Consejos. |
| `theme/` | Definición de los colores de la aplicación. |
| `main.dart` | Gestión del estado, navegación e integración de los componentes. |
| `test/` | Pruebas automatizadas de la lógica y validación de datos. |

### 12.2. Diagrama de arquitectura

El diagrama representa la comunicación entre los componentes de Climood, desde la obtención de la ubicación hasta la presentación de las recomendaciones al usuario.

```mermaid
flowchart TD
    A[GPS del dispositivo] --> B[LocationService]
    B --> C[WeatherService]
    C -->|Solicitud HTTP| D[Open-Meteo API]
    D -->|Respuesta JSON| C
    C --> E[Modelo Weather]
    E --> F[main.dart - Gestión del estado]
    F --> G[Pantalla Inicio]
    F --> H[Pantalla Actividades]
    F --> I[Pantalla Consejos]
    G --> J[RecommendationLogic]
    H --> J
    I --> J
    J --> K[ActivitiesData]
```

### 12.3. Gestión del estado y navegación

Se utiliza `StatefulWidget` junto con `setState()` para gestionar los datos meteorológicos, los estados de carga, los errores y la pantalla seleccionada.

La navegación se realiza mediante `BottomNavigationBar`, permitiendo acceder a las tres pantallas sin realizar una nueva consulta a la API cada vez que se cambia de pantalla.

## 13. Decisiones técnicas

Durante el desarrollo se analizaron diferentes alternativas para seleccionar las soluciones más adecuadas a las necesidades del proyecto.

| Decisión | Alternativas | Elección y justificación | Consecuencia |
| :--- | :--- | :--- | :--- |
| Obtención de la ubicación | Ingreso manual de ciudad o geolocalización automática. | Geolocalización automática para facilitar la consulta del clima sin ingresar información manualmente. | Requiere permisos de ubicación. |
| Generación de recomendaciones | Inteligencia artificial o reglas de negocio propias. | Reglas propias para obtener resultados predecibles, comprensibles y fáciles de validar. | Las recomendaciones se limitan a las condiciones y actividades definidas. |
| Almacenamiento de actividades | Base de datos o listados dentro de la aplicación. | Listados dentro de la aplicación, debido a que no se necesita registrar ni modificar actividades desde la interfaz. | Para incorporar nuevas actividades se requiere modificar el código. |

## 14. Instalación y ejecución

### 14.1. Requisitos previos

- Flutter SDK.
- Android SDK.
- Git.
- Dispositivo Android físico o emulador.
- Conexión a Internet.

### 14.2. Instalación del proyecto

Clonar el repositorio:

```bash
git clone https://github.com/josselynreyes-ux/REPASO-PARA-LA-PRUEBA.git
```

Ingresar a la carpeta del proyecto:

```bash
cd REPASO-PARA-LA-PRUEBA/climood
```

Instalar las dependencias:

```bash
flutter pub get
```

Ejecutar la aplicación:

```bash
flutter run
```

### 14.3. Generación del APK

Para generar el archivo instalable de Android, ejecutar:

```bash
flutter build apk --release
```

El archivo generado se encuentra en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## 15. Validación y pruebas

Se realizaron cinco pruebas automatizadas mediante Flutter Test, con el propósito de verificar el funcionamiento de las reglas de negocio y la validación de los datos meteorológicos.

### 15.1. Registro de pruebas

| N.º | Tipo | Datos de entrada | Resultado esperado | Resultado observado | Correcciones |
| :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Normal | Temperatura: 12 °C, código: 3, UV: 0. | Clasificación de clima frío y recomendación de ropa abrigada. | Resultado esperado obtenido. | No requeridas. |
| 2 | Normal | Temperatura: 20 °C, código: 0, UV: 5. | Clasificación de clima agradable y recomendación de protector solar. | Resultado esperado obtenido. | No requeridas. |
| 3 | Normal | Temperatura: 28 °C, código: 61, UV: 1. | Prioridad de la lluvia sobre la temperatura y recomendación de actividades para clima lluvioso. | Resultado esperado obtenido. | No requeridas. |
| 4 | Error | Datos meteorológicos sin índice UV. | Rechazar los datos incompletos mediante una excepción. | Excepción generada correctamente. | No requeridas. |
| 5 | Error | Índice UV negativo (-3). | Rechazar los datos inválidos mediante una excepción. | Excepción generada correctamente. | No requeridas. |

### 15.2. Ejecución de pruebas

Las pruebas se encuentran en el archivo `test/recommendation_test.dart` y se ejecutan mediante el comando:

```bash
flutter test
```

**Resultado:** las cinco pruebas automatizadas se ejecutaron satisfactoriamente.

### 15.3. Validación en dispositivo físico

La aplicación fue probada en un dispositivo Android. Se generó e instaló el APK, comprobando su funcionamiento fuera del entorno de desarrollo.

## 16. Evidencias de funcionamiento

### 16.1. Pantalla de inicio

Visualización de la temperatura, condición meteorológica, clasificación climática e índice UV.

<img src="climood/evidencias/inicio.png" width="250">

### 16.2. Pantalla de actividades

Visualización de las actividades recreativas recomendadas según las condiciones climáticas.

<img src="climood/evidencias/actividades.png" width="250">

### 16.3. Pantalla de consejos

Visualización de los consejos preventivos generados mediante las reglas de negocio.

<img src="climood/evidencias/consejos.png" width="250">

### 16.4. Actualización del clima

Comprobación de la actualización de los datos meteorológicos.

<img src="climood/evidencias/climaActualizado.png" width="250">

### 16.5. Permisos de ubicación

Solicitud del permiso de ubicación para obtener las coordenadas del dispositivo.

<img src="climood/evidencias/permisoUbicacion.png" width="250">

### 16.6. Manejo de errores

*Error de conexión a Internet*

<img src="climood/evidencias/sinConexion.png" width="250">

*Permiso de ubicación denegado*

<img src="climood/evidencias/ubicacionDenegada.png" width="250">

*Ubicación desactivada*

<img src="climood/evidencias/ubicacionDesactivada.png" width="250">
### 16.7. Pruebas automatizadas

Ejecución satisfactoria de las cinco pruebas automatizadas mediante Flutter Test.

<img src="climood/evidencias/pruebas.png" width="600">

## 17. Uso responsable de inteligencia artificial

Durante el desarrollo de Climood se utilizó ChatGPT como herramienta de apoyo para el análisis de alternativas, implementación de funcionalidades y resolución de errores.

| Consulta o problema | Evaluación de la propuesta | Decisión | Validación |
| :--- | :--- | :--- | :--- |
| Definir los datos meteorológicos necesarios. | Se consideraron diferentes variables, como temperatura, viento, probabilidad de lluvia e índice UV. | Se modificó la propuesta, utilizando únicamente temperatura, condición meteorológica e índice UV. | Consulta exitosa a Open-Meteo y visualización de los datos en la aplicación. |
| Implementar las reglas de negocio. | Se propuso clasificar las condiciones climáticas por ciudad y elección del usuario para visualizar el clima con temperatura y códigos meteorológicos. | Se propuso solamente la ubicación actual mediante longitud y latitud, además clasificar las condiciones climáticas mediante rangos de temperatura y códigos meteorológicos. | Ejecución satisfactoria de las pruebas automatizadas. |
| Mejorar los consejos preventivos. | La implementación inicial proporcionaba pocos consejos para cada condición climática. | Se modificó la lógica para proporcionar cinco consejos por condición y tres adicionales según el índice UV. | Comprobación del funcionamiento de la aplicación y generación del APK actualizado. |

## 18. Responsabilidades y aportes individuales

Ambos integrantes participaron en el análisis del problema, selección de la propuesta, diseño, implementación y validación de Climood.

| Integrante | Evidencia |
| :--- | :--- |
| Justin Paladines | Archivos y commits correspondientes. |
| Josselyn Reyes | Archivos y commits correspondientes. |

## 19. Limitaciones y mejoras futuras

### 19.1. Limitaciones

- Dependencia de la conexión a Internet y disponibilidad de la API meteorológica.
- Dependencia de los permisos de ubicación del dispositivo.
- Actividades y consejos previamente definidos dentro del código.
- Ausencia de personalización según los intereses del usuario.

### 19.2. Mejoras futuras

- Incorporar pronósticos meteorológicos para planificar actividades con anticipación.
- Permitir la selección manual de una ubicación.
- Personalizar las recomendaciones según los intereses del usuario.
- Permitir guardar actividades favoritas.

## 20. Reflexión y aprendizajes

Durante el desarrollo de Climood se presentaron dificultades relacionadas con la configuración del entorno de Flutter, la integración de servicios y la generación del APK

Se descartaron alternativas, como incorporar inteligencia artificial para generar recomendaciones o utilizar una base de datos para almacenar las actividades.

El desarrollo permitió reforzar los siguientes conocimientos:

- Desarrollo de interfaces mediante widgets de Flutter.
- Navegación entre pantallas.
- Consumo de APIs y procesamiento de datos JSON.
- Geolocalización y gestión de permisos.
- Implementación de reglas de negocio y pruebas automatizadas.
- Trabajo colaborativo mediante Git y GitHub.
- Generación e instalación de aplicaciones Android.

## 21. Entregables
### 21.1. Repositorio GitHub

https://github.com/josselynreyes-ux/REPASO-PARA-LA-PRUEBA

### 21.2. APK de Climood

[Descargar APK](https://github.com/josselynreyes-ux/REPASO-PARA-LA-PRUEBA/blob/main/Climood_Original.zip)

### 21.3. Video demostrativo

[Visualizar video demostrativo](https://youtu.be/hl1BrLOvp7w?si=Y4H6z9LCmtgKOKAV)

