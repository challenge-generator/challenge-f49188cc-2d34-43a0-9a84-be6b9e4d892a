# Introducción a la analítica en aplicaciones móviles

La aplicación móvil de nuestro cliente, desarrollada en Flutter, requiere la implementación de funcionalidades de analítica para comprender mejor el comportamiento del usuario. El objetivo es expresar en qué consiste la analítica en apps y cómo se puede aplicar en el contexto de nuestra aplicación. Se espera que el candidato, con experiencia previa en Mixpanel, comprenda los conceptos fundamentales de la analítica y pueda aplicarlos en la interfaz de usuario de la aplicación.

## Informacion General

| Campo | Valor |
|-------|-------|
| **Tema** | Fundamentos básicos de analítica de apps |
| **Nivel** | advanced-l2 |
| **Tipo** | theoretical |
| **Tiempo estimado** | 2 horas |

## Stack

- **Lenguaje:** Dart
- **Framework:** Flutter 3.27
- **Version:** 3.6

## Fases del Reto

### Fase 0: Configuración del Proyecto

**Objetivo:** Tener el proyecto base del reto funcionando en tu máquina: clonar el repositorio, instalar las herramientas y ejecutar el comando de verificación antes de empezar a practicar.

**Tiempo estimado:** 15-30 minutos

**Instrucciones:**

- Instala las herramientas para ejecutar el proyecto: Flutter/Dart SDK.
- Clona el repositorio del reto (el enlace viene en la entrega del reto y en la sección "Repositorio del Proyecto" del PDF) y ábrelo en tu IDE.
- Instala las dependencias y ejecuta `flutter pub get && flutter analyze` en la raíz del repositorio.
- Si el comando falla, revisa el mensaje: puede deberse a bloques de práctica (`TODO(reto)`) todavía vacíos; el resto del repositorio no debería romperlo.
- Ubica los archivos de práctica: son los que contienen `TODO(reto)` (búscalos en el repositorio). Lee el README.md y el AGENTS.md antes de empezar.

**Entregable:** Ejecuta `flutter pub get && flutter analyze`; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar código.

<details>
<summary>Pistas de conocimiento</summary>

- Los archivos con `TODO(reto)` son el ejercicio: el resto del repositorio ya está resuelto y no hace falta tocarlo.
- Si el comando de verificación falla, revisa la versión de las herramientas instaladas antes de modificar código.
- AGENTS.md describe el reto, el comando de verificación y las reglas del repositorio.

</details>

### Fase 1: Comprensión de la analítica en aplicaciones

**Objetivo:** Entender los conceptos básicos de la analítica en aplicaciones móviles y su importancia.

**Tiempo estimado:** 1 hora

**Instrucciones:**

- El documento debe estar basado en las piezas de código implementadas en esta fase.
- Debe incluir ejemplos concretos de eventos rastreados (p. ej., 'button_click', 'screen_view') y cómo estos se relacionan con las responsabilidades exclusivas de las piezas `AnalyticsEvent` y `AnalyticsService`.
- Debe explicar cómo los casos de aceptación de estas piezas validan la correcta captura de eventos y su importancia en la toma de decisiones.

**Entregable:** Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario.

<details>
<summary>Pistas de conocimiento</summary>

- Considera la experiencia previa con Mixpanel.
- Piensa en cómo la analítica puede influir en la mejora continua de la aplicación.

</details>

### Fase 2: Aplicación de la analítica en la interfaz de usuario

**Objetivo:** Aplicar los conceptos de la analítica en la interfaz de usuario de la aplicación móvil.

**Tiempo estimado:** 1 hora

**Instrucciones:**

- El documento debe estar basado en las piezas de código implementadas en esta fase.
- Debe incluir una estrategia clara para la integración de analítica en la UI, vinculada a las responsabilidades exclusivas de las piezas `AnalyticsUIMixin` y `UserBehaviorTracker`.
- Debe describir cómo los casos de aceptación de estas piezas validan la captura de eventos en la UI y su impacto en la experiencia del usuario.
- Debe proponer métricas clave (KPIs) derivadas de los datos capturados y cómo estas pueden usarse para tomar decisiones.

**Entregable:** Documento que propone una estrategia para integrar la analítica en la interfaz de usuario y describe cómo se pueden utilizar los datos para mejorar la experiencia del usuario.

<details>
<summary>Pistas de conocimiento</summary>

- Considera la experiencia previa con Mixpanel y cómo se puede aplicar en este contexto.
- Piensa en cómo presentar los datos de la analítica de manera efectiva para el usuario.

</details>

## Dimensiones Evaluadas

- **queEs**: En la fase 1, ¿qué entendiste sobre la analítica en aplicaciones móviles y por qué es importante?
- **paraQueSirve**: En la fase 1, ¿cómo crees que la analítica puede mejorar la experiencia del usuario y la toma de decisiones en la aplicación?
- **comoSeUsa**: En la fase 2, ¿cómo propones integrar la analítica en la interfaz de usuario y utilizar los datos para mejorar la experiencia del usuario?
- **erroresComunes**: En la fase 2, ¿qué posibles desafíos identificaste al integrar la analítica y cómo los abordarías?

## Criterios de Evaluacion

- Comprensión clara de los conceptos básicos de la analítica en aplicaciones móviles.
- Propuesta de una estrategia efectiva para integrar la analítica en la interfaz de usuario.
- Identificación de posibles desafíos y cómo abordarlos.

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Comprensión de la analítica en aplicaciones | Modelado de eventos de analítica | — | El documento describe al menos tres conceptos fundamentales de la analítica en aplicaciones móviles (event tracking, user behavior, data-driven decisions).; El documento incluye ejemplos concretos de eventos rastreados en la interfaz de usuario, vinculados a las piezas de código implementadas. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f1 — Comprensión de la analítica en aplicaciones | Implementación de un servicio de analítica | `lib/data/services/analytics_service.dart:AnalyticsService` | El documento describe al menos tres conceptos fundamentales de la analítica en aplicaciones móviles (event tracking, user behavior, data-driven decisions).; El documento incluye ejemplos concretos de eventos rastreados en la interfaz de usuario, vinculados a las piezas de código implementadas. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f2 — Aplicación de la analítica en la interfaz de usuario | Integración de analítica en componentes de UI | `lib/presentation/mixins/analytics_ui_mixin.dart:AnalyticsUIMixin` | El documento propone una estrategia clara para integrar analítica en la UI, con al menos tres puntos de recolección de datos (data collection points).; El documento describe cómo los datos capturados pueden usarse para mejorar la experiencia del usuario, incluyendo al menos dos KPIs concretos. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |
| f2 — Aplicación de la analítica en la interfaz de usuario | Rastreo de comportamiento del usuario en la aplicación | `lib/data/services/user_behavior_tracker.dart:UserBehaviorTracker` | El documento propone una estrategia clara para integrar analítica en la UI, con al menos tres puntos de recolección de datos (data collection points).; El documento describe cómo los datos capturados pueden usarse para mejorar la experiencia del usuario, incluyendo al menos dos KPIs concretos. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |

## Pruebas de aceptacion

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario. | chequeo estatico (code): exige `event tracking`, `user behavior`, `UI interaction`, `data-driven decisions` | Restriccion no verificada en chequeo estatico (code): exige `event tracking`, `user behavior`, `UI interaction`, `data-driven decisions` |
| Documento que propone una estrategia para integrar la analítica en la interfaz de usuario y describe cómo se pueden utilizar los datos para mejorar la experiencia del usuario. | chequeo estatico (code): exige `analytics strategy`, `user experience improvement`, `data collection points`, `KPIs` | Restriccion no verificada en chequeo estatico (code): exige `analytics strategy`, `user experience improvement`, `data collection points`, `KPIs` |

## Herramientas

- **SDK Flutter**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Dart**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Verificacion

Ejecuta este comando; debe terminar sin errores. Si falla, revisa el mensaje antes de tocar codigo:

```bash
flutter pub get && flutter analyze
```

---

*Reto generado automaticamente por Challenge Generator - Pragma*
