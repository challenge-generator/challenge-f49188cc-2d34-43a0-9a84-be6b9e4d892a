# AGENTS.md

Instrucciones para el agente de IA que abra este repositorio (Claude Code, Cursor, Codex, Copilot, Gemini). Se cargan solas: no hay que pegar nada en ningun chat.

## Que es este repositorio

Es el codigo base de un reto de aprendizaje de Pragma: **Introducción a la analítica en aplicaciones móviles**.

| | |
|---|---|
| Tema | Fundamentos básicos de analítica de apps |
| Nivel | advanced-l2 |
| Chapter | Móvil |
| Especialidad | Flutter |
| Stack | Dart / Flutter 3.27 |
| Patron arquitectonico | clean architecture |
| Tiempo estimado | 2 horas |

## Herramientas

- **SDK Flutter**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Dart**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Receta del stack

Esqueleto obligatorio:

- `pubspec.yaml en la raiz`
- `lib/main.dart con runApp`
- `lib/domain con entidades y repositorios abstractos`
- `lib/data con las implementaciones y el cliente Dio`
- `lib/presentation con screens y blocs/notifiers`

Dependencias:

- mocktail 1.0.5

## Tu tarea

Dejar este proyecto en estado **verificable**: que el comando de verificacion corra sin errores. Escribi los archivos en disco, en este repositorio. No generes ZIPs ni archivos adjuntos.

En orden:

1. Corre `flutter pub get && flutter analyze` y mira que falla.
2. Completa lo que falte de la lista de abajo: manifiesto de dependencias, punto de entrada, capa de interfaz y las capas del patron declarado.
3. Arregla SOLO los errores que impiden compilar o arrancar.
4. Volve a correr `flutter pub get && flutter analyze` hasta que pase.
5. Pará ahí.

## Regla dura: las fases son trabajo del humano

**PROHIBIDO implementar los entregables de las fases.** El valor del reto esta en que la persona los resuelva. Tu trabajo es que tenga un proyecto que arranca; el hueco pedagogico se queda como esta.

No resuelvas nada de esto:

- **Fase 1 — Comprensión de la analítica en aplicaciones**: Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario.
- **Fase 2 — Aplicación de la analítica en la interfaz de usuario**: Documento que propone una estrategia para integrar la analítica en la interfaz de usuario y describe cómo se pueden utilizar los datos para mejorar la experiencia del usuario.

Distincion operativa:

- **Arreglar** (si): import faltante, tipo que no existe, dependencia sin declarar, error de sintaxis, archivo referenciado que no existe.
- **No tocar** (no): logica de negocio incompleta, validaciones ausentes, secretos hardcodeados, APIs deprecadas que funcionan, concurrencia insegura, patrones mejorables. Eso es lo que la persona tiene que encontrar.

## Superficie de practica (NO completes)

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs. No toques la logica que el reto pide completar.

- [ ] `lib/data/services/analytics_service.dart` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/presentation/mixins/analytics_ui_mixin.dart` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- [ ] `lib/data/services/user_behavior_tracker.dart` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Mapa de fases

La **Fase 0** es clonar el repositorio, instalar dependencias y correr las pruebas de aceptacion: todas fallan porque la logica de cada pieza esta pendiente.

| Fase | Pieza (skill) | Archivo:simbolo | Criterios | Prueba | Comando |
|------|---------------|-----------------|-----------|--------|---------|
| f1 — Comprensión de la analítica en aplicaciones | Modelado de eventos de analítica | — | El documento describe al menos tres conceptos fundamentales de la analítica en aplicaciones móviles (event tracking, user behavior, data-driven decisions).; El documento incluye ejemplos concretos de eventos rastreados en la interfaz de usuario, vinculados a las piezas de código implementadas. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f1 — Comprensión de la analítica en aplicaciones | Implementación de un servicio de analítica | `lib/data/services/analytics_service.dart:AnalyticsService` | El documento describe al menos tres conceptos fundamentales de la analítica en aplicaciones móviles (event tracking, user behavior, data-driven decisions).; El documento incluye ejemplos concretos de eventos rastreados en la interfaz de usuario, vinculados a las piezas de código implementadas. | `test/acceptance/f1_test.dart` | `flutter test test/acceptance/f1_test.dart` |
| f2 — Aplicación de la analítica en la interfaz de usuario | Integración de analítica en componentes de UI | `lib/presentation/mixins/analytics_ui_mixin.dart:AnalyticsUIMixin` | El documento propone una estrategia clara para integrar analítica en la UI, con al menos tres puntos de recolección de datos (data collection points).; El documento describe cómo los datos capturados pueden usarse para mejorar la experiencia del usuario, incluyendo al menos dos KPIs concretos. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |
| f2 — Aplicación de la analítica en la interfaz de usuario | Rastreo de comportamiento del usuario en la aplicación | `lib/data/services/user_behavior_tracker.dart:UserBehaviorTracker` | El documento propone una estrategia clara para integrar analítica en la UI, con al menos tres puntos de recolección de datos (data collection points).; El documento describe cómo los datos capturados pueden usarse para mejorar la experiencia del usuario, incluyendo al menos dos KPIs concretos. | `test/acceptance/f2_test.dart` | `flutter test test/acceptance/f2_test.dart` |

## Pruebas de aceptacion y ubicacion de la logica

Las pruebas de aceptacion (columna "Prueba" de la tabla) son de **solo lectura**: definen que significa "listo". No las edites, no las borres y no les agregues `skip`; lo que se resuelve es el codigo de cada pieza.

La logica de cada pieza va en su archivo; no la muevas a otro.

## Restricciones del pedido

| Restriccion | Donde se cumple | Estado |
|-------------|-----------------|--------|
| Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario. | chequeo estatico (code): exige `event tracking`, `user behavior`, `UI interaction`, `data-driven decisions` | Restriccion no verificada en chequeo estatico (code): exige `event tracking`, `user behavior`, `UI interaction`, `data-driven decisions` |
| Documento que propone una estrategia para integrar la analítica en la interfaz de usuario y describe cómo se pueden utilizar los datos para mejorar la experiencia del usuario. | chequeo estatico (code): exige `analytics strategy`, `user experience improvement`, `data collection points`, `KPIs` | Restriccion no verificada en chequeo estatico (code): exige `analytics strategy`, `user experience improvement`, `data collection points`, `KPIs` |

## Lo que falta y tenes que completar

Referencias no verificadas para: .dart. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando. Corre el comando de verificacion para encontrarlas.

### Presentes (13)

- `lib/main.dart`
- `pubspec.yaml`
- `analysis_options.yaml`
- `lib/core/constants/analytics_constants.dart`
- `lib/domain/models/analytics_event.dart`
- `lib/domain/ports/analytics_client.dart`
- `lib/data/services/analytics_service.dart`
- `lib/presentation/mixins/analytics_ui_mixin.dart`
- `lib/data/services/user_behavior_tracker.dart`
- `test/acceptance/f1_test.dart`
- `test/acceptance/f2_test.dart`
- `lib/android/app/src/main/AndroidManifest.xml`
- `test/unit/analytics_event_test.dart`

### Capas del patron declarado

Son las capas que la propuesta arquitectonica plantea, marcadas segun existan hoy en el repo. Orientan donde poner el codigo nuevo; no son una condicion para compilar.

- `lib/core` (presente)
- `lib/domain/models` (presente)
- `lib/domain/ports` (presente)
- `lib/data/services` (presente)
- `lib/presentation/mixins` (presente)
- `test/unit` (presente)

## Verificacion

```bash
flutter pub get && flutter analyze
```

El comando tiene que pasar SIN implementar los archivos de la superficie de practica: solo andamiaje.

Ese comando pasando es la definicion de "terminado" para vos.

## Convenciones que tenes que respetar

- Un solo ecosistema: no declares librerias de otro lenguaje ni mezcles gestores de paquetes.
- Toda libreria que uses tiene que estar declarada en el manifiesto de dependencias.
- Todo import declarado tiene que usarse; todo tipo usado tiene que existir o venir de una dependencia declarada.
- El patron es **clean architecture**: los contratos (interfaces, puertos) los define la capa interna y los implementa la externa, nunca al revés.
- Los archivos que crees llevan implementacion real, no stubs: sin `TODO`, sin cuerpos vacios, sin `// getters y setters`.

## Contexto del candidato

Sirve para calibrar el nivel del codigo, no para resolver las fases.

- Perfil: Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Advanced L2
- Brecha que el reto ataca: Expresa en que consiste la analitica en apps

---

*Generado por Challenge Generator — Pragma. `README.md` tiene el enunciado completo del reto para la persona. `PROMPT_MEJORA.md` es la variante para pegar en un chat, si se prefiere ese flujo.*
