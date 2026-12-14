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

