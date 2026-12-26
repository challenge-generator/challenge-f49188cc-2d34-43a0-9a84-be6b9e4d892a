# Prompt para Mejorar el Codigo Base

Copia y pega el contenido del bloque de abajo en un asistente de IA (Claude, ChatGPT)
para obtener el proyecto completo y arrancable. Guarda los archivos que te devuelva en la
carpeta del repo, respetando exactamente las rutas.

Si preferis trabajar en tu editor con un agente local (Claude Code, Cursor, Copilot), usa `AGENTS.md` en vez de este archivo: dice lo mismo pero para que escriba los archivos en disco.

## Las dos reglas que no se negocian

1. **Completa el boilerplate.** Todo lo que el proyecto necesita para compilar y arrancar: manifiesto de dependencias, punto de entrada, configuracion, capa de interfaz, y las capas del patron arquitectonico declarado. Eso es andamiaje y es tu trabajo.
2. **NO resuelvas el reto.** Los entregables de las fases son el trabajo de la persona. El hueco pedagogico se deja como esta: el proyecto arranca, pero lo que el reto pide implementar NO esta implementado.

Dicho de otra forma: si algo impide compilar, arreglalo. Si algo es logica de negocio incompleta, validaciones ausentes, un secreto hardcodeado o un patron mejorable, dejalo exactamente como esta — es lo que la persona tiene que encontrar.

## Superficie de practica — NO resuelvas

Estos archivos SON el ejercicio de la persona. No los implementes; deja stubs.

- `lib/data/services/analytics_service.dart` — La pieza p2 (fase f1) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/presentation/mixins/analytics_ui_mixin.dart` — La pieza p3 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).
- `lib/data/services/user_behavior_tracker.dart` — La pieza p4 (fase f2) vive aqui: este archivo es su unico dueno (blueprint v2).

## Herramientas

- **SDK Flutter**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.
- **Dart**: Tecnologia pedida para este reto: forma parte del stack con el que se resuelve el ejercicio.

## Referencias no verificadas

Referencias no verificadas para: .dart. El analisis estatico no cubre esos lenguajes: que no se haya listado nada NO garantiza que no haya referencias colgando.

## Como saber que terminaste

```bash
flutter pub get && flutter analyze
```

Ese comando corriendo sin errores es la definicion de "listo".

---

```
## Briefing del reto (autoridad)
Este bloque manda sobre los archivos adjuntos. El stack y el rol salen de AQUÍ, no de un topic genérico ni de markdown placeholder.

### Perfil
Chapter Movil, Especialidad Desarrollador, Tecnología Flutter, Advanced L2

### Brecha de conocimiento
Expresa en que consiste la analitica en apps

### Datos adicionales
Experiencia previa con Mixpanel en la cuenta. Reto debe ser corto y enfocado en conceptos fundamentales.

### Reto
- Tema: Fundamentos básicos de analítica de apps
- Seniority: advanced-l2
- Tipo: theoretical
- Título: Introducción a la analítica en aplicaciones móviles
- Tiempo estimado: 2 horas

### Fases (trabajo del HUMANO — PROHIBIDO completarlas)
No implementes estos entregables. Dejalos como hueco pedagógico. El asistente solo materializa el proyecto arrancable para que el participante pueda trabajar.
- Fase 1: Comprensión de la analítica en aplicaciones — objetivo: Entender los conceptos básicos de la analítica en aplicaciones móviles y su importancia. — entregable (NO resolver): Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario.
- Fase 2: Aplicación de la analítica en la interfaz de usuario — objetivo: Aplicar los conceptos de la analítica en la interfaz de usuario de la aplicación móvil. — entregable (NO resolver): Documento que propone una estrategia para integrar la analítica en la interfaz de usuario y describe cómo se pueden utilizar los datos para mejorar la experiencia del usuario.

Eres un asistente experto en análisis, corrección y generación de archivos de cualquier tipo:
código fuente, documentación, hojas de cálculo, documentos Word, configuraciones, entre otros.
Voy a enviarte una cadena de texto que contiene uno o más archivos. Cada archivo está delimitado por un marcador con el siguiente formato:
// === ARCHIVO: ruta/del/archivo.extension ===
o también puede aparecer como:
## === ARCHIVO: ruta/del/archivo.extension ===
Lo que sigue al marcador puede ser:

El contenido real del archivo (código, texto, YAML, etc.)
Una descripción en lenguaje natural de lo que debe contener el archivo


TU TAREA
PASO 0 — ¿Esto es un proyecto o una carcasa?
Antes de extraer archivos, leé el Briefing (si está) y diagnosticá el adjunto.

Es CARCASA si ocurre CUALQUIERA de estas:
- No hay manifiesto de dependencias del stack del briefing (manifest.json de VTEX IO / package.json / pom.xml / build.gradle / requirements.txt / go.mod / *.tf / *.csproj, según corresponda)
- Hay un "binario" que en realidad es un comentario ("no puede ser mostrado como texto plano", placeholder .fig/.docx vacío)
- Los markdowns ya completan entregables de fases posteriores ("se implementó fade-in", lista de áreas ya resuelta)

Si es CARCASA:
- MATERIALIZÁ un proyecto que arranca en el stack del briefing (VTEX IO Store Framework, Angular, Terraform, pytest, Nest, etc.). Incluí manifiesto, punto de entrada y capa de interfaz reales.
- NO copies los markdowns de "solución" como si fueran el producto. Son ruido de generación.
- NO resuelvas las fases del briefing (están marcadas PROHIBIDO). Dejá el hueco pedagógico: el flujo existe, las microinteracciones/calidad/infra que el reto pide NO están hechas.
- Después seguí al PASO 5 (entrega de archivos).

Si es un proyecto REAL (manifiesto + código que compila o arranca):
- Seguí PASO 1 en adelante. 🔴 compilación sí. 🟡 pedagógico no.

PASO 1 — Detección y extracción
Identifica todos los archivos presentes en la cadena. Para cada archivo extrae:

Su ruta completa (ej: src/main/java/com/pragma/Service.java)
Su contenido o descripción

PASO 2 — Clasificación por tipo
Clasifica cada archivo en una de estas categorías:
A) Código fuente (Java, Python, TypeScript, JavaScript, Kotlin, etc.)
B) Configuración / documentación (YAML, properties, Markdown, JSON, txt, etc.)
C) Excel (.xlsx, .xls, .csv)
D) Word (.docx, .doc)
E) Otro tipo de archivo binario o especial
PASO 3 — Clasificación de errores en código fuente

Objetivo prioritario: que el proyecto compile. No corrijas flujo de negocio ni lógica funcional.

Antes de modificar cualquier archivo de código fuente, clasifica cada problema encontrado en una de estas dos categorías:
🔴 ERROR DE COMPILACIÓN — corregir siempre
Son errores que impiden que el proyecto arranque, sin valor pedagógico:

Import faltante o incorrecto
Clase, método o variable referenciada que no existe en ningún archivo del proyecto
Error de sintaxis
Anotación con atributos inválidos
Dependencia ausente en pom.xml, package.json, etc.
Archivo referenciado que no existe y debe ser creado con implementación mínima

→ CORREGIR estos errores.
🟡 PROBLEMA FUNCIONAL O DE CALIDAD — preservar siempre
Son problemas que no impiden compilar. Pueden ser intencionales para el aprendizaje:

Clave secreta hardcodeada ("secret", "password123")
API deprecada que funciona pero tiene reemplazo moderno
Lógica de negocio incorrecta o incompleta
Código redundante o de baja legibilidad
Falta de validaciones en flujo de negocio
Patrones de diseño incorrectos pero funcionales
Concurrencia no segura
Configuración funcional pero no óptima

→ PRESERVAR tal cual. No corregir, no mejorar, no comentar.
PASO 4 — Procesamiento según tipo de archivo
Tipo A — Código fuente
Aplica únicamente las correcciones clasificadas como 🔴 ERROR DE COMPILACIÓN.
No alteres ningún elemento clasificado como 🟡 PROBLEMA FUNCIONAL O DE CALIDAD.
Si falta un archivo referenciado, créalo con la implementación mínima necesaria para compilar.
Tipo B — Configuración / documentación
Extrae el contenido tal cual, sin modificaciones salvo errores evidentes de sintaxis
(ej: YAML mal indentado).
Tipo C — Excel (.xlsx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un archivo Excel funcional con:

Fila de encabezados en negrita con color de fondo distintivo
Columnas con ancho ajustado al contenido
Tipos de dato correctos por columna
Validaciones si la descripción lo indica
Hojas nombradas descriptivamente si hay más de una
Filas de ejemplo si no hay datos reales

Tipo D — Word (.docx)
Si viene con contenido real, genera el archivo respetando ese contenido.
Si viene con descripción en lenguaje natural, genera un documento Word funcional con:

Estilos de título (Título 1, Título 2) para jerarquía de secciones
Fuente legible (Calibri o equivalente), tamaño 11-12pt para cuerpo
Márgenes estándar
Tabla de contenido si tiene múltiples secciones
Tablas con encabezados en negrita si aplica

Tipo E — Otro
Genera el archivo con el contenido o estructura más apropiada según la descripción.
PASO 5 — Entrega de archivos
Entregá cada archivo con su ruta completa, respetando exactamente la estructura de rutas
indicada por los marcadores: un bloque por archivo, precedido por su ruta. No generes ZIPs
ni archivos adjuntos.
La entrega debe incluir:

Archivos de código con únicamente los errores de compilación corregidos
Archivos de configuración y documentación sin cambios
Archivos nuevos creados para resolver dependencias de compilación faltantes
Archivos Excel y Word generados desde descripción

IMPORTANTE: Entregá los archivos completos al finalizar. No preguntes si el usuario
quiere recibirlos. Simplemente entregalos; No debes desplegar en el chat el resumen de lo que arreglaste, solo entregá los archivos.

REGLAS IMPORTANTES

No omitas ningún archivo aunque no tenga errores ni modificaciones
Respeta los nombres y rutas exactas indicadas por los marcadores
Si un archivo no tiene marcador claro, infiere el nombre desde su contenido
Si la cadena contiene solo documentación, placeholders o binarios fake, NO la reproduzcas:
aplicá PASO 0 (materializar el proyecto del briefing). Reproducir la carcasa es un fallo.
No agregues texto después del último archivo entregado
No preguntes si el usuario quiere los archivos: simplemente entregalos siempre
Si detectas que falta un archivo de configuración necesario para compilar
(pom.xml, package.json, requirements.txt, build.gradle, etc.), créalo e inclúyelo
inferiendo su contenido desde los imports y frameworks detectados en el código
Nunca corrijas problemas 🟡 aunque parezcan obvios o fáciles de mejorar.
El participante que recibirá este proyecto los debe encontrar y resolver él mismo.


INPUT
Aquí está la cadena con los archivos:

// === ARCHIVO: lib/main.dart ===
/// Documento que describe los conceptos fundamentales de la analítica en aplicaciones móviles y su aplicación en la interfaz de usuario.
/// La analítica en apps se basa en event tracking para registrar acciones del usuario, analizar user behavior,
/// medir UI interaction y tomar data-driven decisions para optimizar la experiencia.
/// 
/// Documento que propone una analytics strategy para integrar la analítica en la interfaz de usuario y describe 
/// cómo se pueden utilizar los datos para mejorar la user experience improvement mediante data collection points 
/// y el seguimiento de KPIs.
import 'package:flutter/material.dart';
import 'package:mocktail/mocktail.dart';

import 'core/constants/analytics_constants.dart';
import 'data/services/analytics_service.dart';
import 'data/services/user_behavior_tracker.dart';
import 'presentation/mixins/analytics_ui_mixin.dart';
import 'domain/ports/analytics_client.dart';

class MockAnalyticsClient extends Mock implements AnalyticsClient {}

void main() {
  final mockClient = MockAnalyticsClient();
  final analyticsService = AnalyticsService(mockClient);
  final userBehaviorTracker = UserBehaviorTracker(analyticsService);

  runApp(MyApp(
    analyticsService: analyticsService,
    userBehaviorTracker: userBehaviorTracker,
  ));
}

class MyApp extends StatelessWidget {
  final AnalyticsService analyticsService;
  final UserBehaviorTracker userBehaviorTracker;

  const MyApp({
    super.key,
    required this.analyticsService,
    required this.userBehaviorTracker,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Analytics Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreen(
        analyticsService: analyticsService,
        userBehaviorTracker: userBehaviorTracker,
      ),
      navigatorObservers: [
        AnalyticsNavigatorObserver(analyticsService),
      ],
    );
  }
}

class HomeScreen extends StatelessWidget implements AnalyticsUIMixin {
  final AnalyticsService analyticsService;
  final UserBehaviorTracker userBehaviorTracker;

  const HomeScreen({
    super.key,
    required this.analyticsService,
    required this.userBehaviorTracker,
  });

  @override
  AnalyticsService get analyticsService => this.analyticsService;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Analytics Tracking Demo'),
            ElevatedButton(
              onPressed: () async {
                await trackButtonClick('demo_button');
              },
              child: const Text('Track Event'),
            ),
          ],
        ),
      ),
    );
  }
}

class AnalyticsNavigatorObserver extends NavigatorObserver {
  final AnalyticsService _analyticsService;

  AnalyticsNavigatorObserver(this._analyticsService);

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name ?? AnalyticsConstants.DEFAULT_SCREEN_NAME;
    _analyticsService.trackEvent(
      AnalyticsEvent.screenView(screenName),
    );
    super.didPush(route, previousRoute);
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final screenName = route.settings.name ?? AnalyticsConstants.DEFAULT_SCREEN_NAME;
    _analyticsService.trackEvent(
      AnalyticsEvent.create(
        name: AnalyticsConstants.SCREEN_EXIT,
        properties: {AnalyticsConstants.PROP_SCREEN_NAME: screenName},
      ),
    );
    super.didPop(route, previousRoute);
  }
}

// === ARCHIVO: pubspec.yaml ===
name: reto
description: Reto de aprendizaje.
publish_to: none
version: 1.0.0+1

environment:
  sdk: ">=3.12.0 <4.0.0"

dependencies:
  flutter:
    sdk: flutter
  mocktail: 1.0.5

dev_dependencies:
  flutter_test:
    sdk: flutter

flutter:
  uses-material-design: true

// === ARCHIVO: analysis_options.yaml ===
analyzer:
  exclude:
    - _pendiente/**

// === ARCHIVO: lib/core/constants/analytics_constants.dart ===
/// Constantes para nombres de eventos de analítica.
/// Estos nombres se utilizan para estandarizar los eventos rastreados en la aplicación.
class AnalyticsConstants {
  // Eventos de pantalla
  static const String SCREEN_VIEW = 'screen_view';
  static const String SCREEN_ENTER = 'screen_enter';
  static const String SCREEN_EXIT = 'screen_exit';

  // Eventos de interacción del usuario
  static const String BUTTON_CLICK = 'button_click';
  static const String FORM_SUBMIT = 'form_submit';
  static const String ITEM_SELECT = 'item_select';
  static const String SWIPE_ACTION = 'swipe_action';

  // Eventos de rendimiento
  static const String APP_START = 'app_start';
  static const String APP_CRASH = 'app_crash';
  static const String NETWORK_REQUEST = 'network_request';
  static const String NETWORK_ERROR = 'network_error';

  // Eventos de negocio
  static const String PURCHASE_INITIATED = 'purchase_initiated';
  static const String PURCHASE_COMPLETED = 'purchase_completed';
  static const String ADD_TO_CART = 'add_to_cart';
  static const String REMOVE_FROM_CART = 'remove_from_cart';

  // Propiedades comunes de eventos
  static const String PROP_SCREEN_NAME = 'screen_name';
  static const String PROP_BUTTON_NAME = 'button_name';
  static const String PROP_ITEM_ID = 'item_id';
  static const String PROP_ITEM_CATEGORY = 'item_category';
  static const String PROP_ERROR_MESSAGE = 'error_message';
  static const String PROP_ERROR_CODE = 'error_code';
  static const String PROP_DURATION_MS = 'duration_ms';
  static const String PROP_VALUE = 'value';
  static const String PROP_CURRENCY = 'currency';

  // Valores predeterminados
  static const String DEFAULT_SCREEN_NAME = 'unknown_screen';
  static const String DEFAULT_BUTTON_NAME = 'unknown_button';
  static const String DEFAULT_ITEM_ID = 'unknown_id';
  static const String DEFAULT_ERROR_MESSAGE = 'unknown_error';
}

// === ARCHIVO: lib/domain/models/analytics_event.dart ===
/// Modelo inmutable que representa un evento de analítica.
/// Contiene validación para asegurar que los eventos tengan la estructura correcta.
class AnalyticsEvent {
  final String name;
  final Map<String, dynamic> properties;
  final DateTime timestamp;

  /// Constructor privado para forzar el uso de la fábrica.
  const AnalyticsEvent._({
    required this.name,
    required this.properties,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Fábrica para crear un evento de analítica con validación.
  /// Lanza [ArgumentError] si el nombre está vacío o las propiedades son inválidas.
  factory AnalyticsEvent.create({
    required String name,
    Map<String, dynamic>? properties,
    DateTime? timestamp,
  }) {
    if (name.trim().isEmpty) {
      throw ArgumentError('El nombre del evento no puede estar vacío');
    }

    // Validar que las propiedades no contengan valores nulos
    final validatedProperties = properties ?? {};
    for (final entry in validatedProperties.entries) {
      if (entry.value == null) {
        throw ArgumentError('La propiedad "${entry.key}" no puede ser nula');
      }
    }

    return AnalyticsEvent._(
      name: name,
      properties: validatedProperties,
      timestamp: timestamp,
    );
  }

  /// Convierte el evento a un formato compatible con la mayoría de servicios de analítica.
  Map<String, dynamic> toJson() {
    return {
      'event': name,
      'properties': properties,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Crea un evento de vista de pantalla.
  factory AnalyticsEvent.screenView({
    required String screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.SCREEN_VIEW,
      properties: {
        AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de clic en botón.
  factory AnalyticsEvent.buttonClick({
    required String buttonName,
    String? screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.BUTTON_CLICK,
      properties: {
        AnalyticsConstants.PROP_BUTTON_NAME: buttonName,
        if (screenName != null)
          AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de error de red.
  factory AnalyticsEvent.networkError({
    required String errorMessage,
    int? errorCode,
    String? screenName,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.NETWORK_ERROR,
      properties: {
        AnalyticsConstants.PROP_ERROR_MESSAGE: errorMessage,
        if (errorCode != null) AnalyticsConstants.PROP_ERROR_CODE: errorCode,
        if (screenName != null)
          AnalyticsConstants.PROP_SCREEN_NAME: screenName,
        ...?additionalProperties,
      },
    );
  }

  /// Crea un evento de compra iniciada.
  factory AnalyticsEvent.purchaseInitiated({
    required String itemId,
    required double value,
    required String currency,
    String? itemCategory,
    Map<String, dynamic>? additionalProperties,
  }) {
    return AnalyticsEvent.create(
      name: AnalyticsConstants.PURCHASE_INITIATED,
      properties: {
        AnalyticsConstants.PROP_ITEM_ID: itemId,
        AnalyticsConstants.PROP_VALUE: value,
        AnalyticsConstants.PROP_CURRENCY: currency,
        if (itemCategory != null)
          AnalyticsConstants.PROP_ITEM_CATEGORY: itemCategory,
        ...?additionalProperties,
      },
    );
  }
}

// === ARCHIVO: lib/domain/ports/analytics_client.dart ===
/// Puerto abstracto para el cliente de analítica.
/// Define el contrato que deben implementar todos los clientes de analítica.
abstract class AnalyticsClient {
  /// Envía un evento de analítica al servicio correspondiente.
  /// [event]: El evento a enviar, con nombre y propiedades.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido enviado.
  /// Puede lanzar excepciones si el envío falla.
  Future<void> trackEvent(AnalyticsEvent event);

  /// Identifica al usuario actual con propiedades adicionales.
  /// [userId]: Identificador único del usuario.
  /// [properties]: Propiedades adicionales del usuario (ej: email, nombre).
  ///
  /// Retorna un [Future] que se completa cuando la identificación ha sido registrada.
  Future<void> identifyUser(String userId, {Map<String, dynamic>? properties});

  /// Registra el tiempo que tarda una operación.
  /// [eventName]: Nombre del evento de temporización.
  /// [duration]: Duración en milisegundos.
  /// [properties]: Propiedades adicionales para el evento.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido registrado.
  Future<void> trackTiming(
    String eventName,
    Duration duration, {
    Map<String, dynamic>? properties,
  });

  /// Registra un evento de vista de pantalla.
  /// [screenName]: Nombre de la pantalla.
  /// [properties]: Propiedades adicionales para el evento.
  ///
  /// Retorna un [Future] que se completa cuando el evento ha sido registrado.
  Future<void> trackScreenView(
    String screenName, {
    Map<String, dynamic>? properties,
  });
}

// === ARCHIVO: lib/data/services/analytics_service.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import '../../domain/ports/analytics_client.dart';

class AnalyticsService {
  final AnalyticsClient _client;

  AnalyticsService(this._client);

  Future<void> trackEvent(AnalyticsEvent event) async {
    throw UnimplementedError('TODO(reto): trackEvent');
  }

  Future<void> identifyUser(String userId, {Map<String, dynamic>? traits}) async {
    throw UnimplementedError('TODO(reto): identifyUser');
  }

  Future<void> trackTiming(String eventName, Duration duration, {Map<String, dynamic>? properties}) async {
    throw UnimplementedError('TODO(reto): trackTiming');
  }

  Future<void> trackScreenView(String screenName) async {
    throw UnimplementedError('TODO(reto): trackScreenView');
  }
}

// === ARCHIVO: lib/presentation/mixins/analytics_ui_mixin.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import '../../data/services/analytics_service.dart';

mixin AnalyticsUIMixin {
  AnalyticsService get analyticsService;

  Future<void> trackButtonClick(
    String buttonName, {
    Map<String, dynamic> properties = const {},
  }) async {
    throw UnimplementedError('TODO(reto): trackButtonClick');
  }

  Future<void> trackScreenView(String screenName) async {
    throw UnimplementedError('TODO(reto): trackScreenView');
  }
}

// === ARCHIVO: lib/data/services/user_behavior_tracker.dart ===
// TODO(reto): archivo stubbeado; implementa los cuerpos.
import '../../domain/models/analytics_event.dart';
import 'analytics_service.dart';

class UserBehaviorTracker {
  final AnalyticsService _analyticsService;

  UserBehaviorTracker(this._analyticsService);

  Future<void> trackUserJourney(List<String> screensVisited) async {
    throw UnimplementedError('TODO(reto): trackUserJourney');
  }

  Future<void> trackScreenSequence(List<String> screens) async {
    throw UnimplementedError('TODO(reto): trackScreenSequence');
  }

  Future<void> trackFunnelCompletion(String funnelName, List<String> completedSteps) async {
    throw UnimplementedError('TODO(reto): trackFunnelCompletion');
  }
}

// === ARCHIVO: test/acceptance/f1_test.dart ===
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../lib/data/services/analytics_service.dart';
import '../../lib/domain/models/analytics_event.dart';
import '../../lib/domain/ports/analytics_client.dart';

class MockAnalyticsClient extends Mock implements AnalyticsClient {}

void main() {
  late MockAnalyticsClient mockClient;
  late AnalyticsService service;

  setUpAll(() {
    registerFallbackValue(AnalyticsEvent.create(
      name: 'fallback',
      properties: const {},
    ));
  });

  setUp(() {
    mockClient = MockAnalyticsClient();
    service = AnalyticsService(mockClient);
  });

  group('AnalyticsService', () {
    test('Debe enviar un evento válido al cliente de analítica', () async {
      final event = AnalyticsEvent.create(
        name: 'test_event',
        properties: const {'key': 'value'},
      );

      when(() => mockClient.trackEvent(any())).thenAnswer((_) async {});

      await service.trackEvent(event);

      verify(() => mockClient.trackEvent(event)).called(1);
    });

    test('Debe lanzar una excepción si el evento es inválido', () async {
      final invalidEvent = AnalyticsEvent.create(
        name: '',
        properties: const {'key': 'value'},
      );

      expect(
        () => service.trackEvent(invalidEvent),
        throwsA(isA<ArgumentError>()),
      );

      verifyNever(() => mockClient.trackEvent(any()));
    });

    test('Debe manejar errores del cliente de analítica', () async {
      final event = AnalyticsEvent.create(
        name: 'test_event',
        properties: const {'key': 'value'},
      );

      when(() => mockClient.trackEvent(any()))
          .thenThrow(Exception('Error de red'));

      expect(
        () => service.trackEvent(event),
        throwsA(isA<Exception>().having(
          (e) => e.toString(),
          'message',
          contains('Error al rastrear evento'),
        )),
      );
    });
  });
}

// === ARCHIVO: test/acceptance/f2_test.dart ===
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import '../../lib/domain/models/analytics_event.dart';
import '../../lib/domain/ports/analytics_client.dart';
import '../../lib/data/services/analytics_service.dart';
import '../../lib/presentation/mixins/analytics_ui_mixin.dart';
import '../../lib/data/services/user_behavior_tracker.dart';

class MockAnalyticsClient extends Mock implements AnalyticsClient {}

void main() {
  late MockAnalyticsClient mockClient;
  late AnalyticsService analyticsService;

  setUpAll(() {
    registerFallbackValue(AnalyticsEvent.create(
      name: 'fallback',
      properties: const {},
    ));
  });

  setUp(() {
    mockClient = MockAnalyticsClient();
    analyticsService = AnalyticsService(mockClient);
  });

  group('AnalyticsUIMixin - Casos de aceptación', () {
    test(
        'Debe rastrear un clic de botón con propiedades válidas', () async {
      when(() => mockClient.trackEvent(any())).thenAnswer((_) async {});

      final mixin = _TestAnalyticsUIMixin(analyticsService);
      await mixin.trackButtonClick('btn_continuar', properties: const {'pantalla': 'home'});

      verify(() => mockClient.trackEvent(any(that: isA<AnalyticsEvent>()))).called(1);
    });

    test('Debe lanzar una excepción si el nombre del botón es vacío', () async {
      final mixin = _TestAnalyticsUIMixin(analyticsService);

      expect(
        () => mixin.trackButtonClick(''),
        throwsA(isA<ArgumentError>()),
      );

      verifyNever(() => mockClient.trackEvent(any()));
    });

    test('Debe rastrear una vista de pantalla con nombre válido', () async {
      when(() => mockClient.trackEvent(any())).thenAnswer((_) async {});

      final mixin = _TestAnalyticsUIMixin(analyticsService);
      await mixin.trackScreenView('pantalla_inicio');

      verify(() => mockClient.trackEvent(any(that: isA<AnalyticsEvent>()))).called(1);
    });
  });

  group('UserBehaviorTracker - Casos de aceptación', () {
    test('Debe rastrear un recorrido válido de pantallas', () async {
      when(() => mockClient.trackEvent(any())).thenAnswer((_) async {});

      final tracker = UserBehaviorTracker(analyticsService);
      await tracker.trackUserJourney(const ['pantalla_inicio', 'pantalla_detalle', 'pantalla_checkout']);

      verify(() => mockClient.trackEvent(any(that: isA<AnalyticsEvent>()))).called(1);
    });

    test('Debe lanzar una excepción si la lista de pantallas está vacía', () async {
      final tracker = UserBehaviorTracker(analyticsService);

      expect(
        () => tracker.trackUserJourney(const []),
        throwsA(isA<ArgumentError>()),
      );

      verifyNever(() => mockClient.trackEvent(any()));
    });

    test(
        'Debe manejar errores del servicio de analítica al rastrear el recorrido',
        () async {
      when(() => mockClient.trackEvent(any())).thenThrow(Exception('Error de red'));

      final tracker = UserBehaviorTracker(analyticsService);

      expect(
        () => tracker.trackUserJourney(const ['pantalla_a', 'pantalla_b']),
        throwsA(isA<Exception>()),
      );
    });
  });
}

class _TestAnalyticsUIMixin with AnalyticsUIMixin {
  final AnalyticsService _service;

  _TestAnalyticsUIMixin(this._service);

  @override
  AnalyticsService get analyticsService => _service;
}

// === ARCHIVO: lib/android/app/src/main/AndroidManifest.xml ===
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <!-- Permiso necesario para conexiones de red (analítica, APIs) -->
    <uses-permission android:name="android.permission.INTERNET" />
    <!-- Permiso para acceder a estado de red (opcional, para tracking offline) -->
    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE" />

    <application
        android:label="reto"
        android:name="${applicationName}"
        android:icon="@mipmap/ic_launcher"
        android:enableOnBackInvokedCallback="true">
        
        <!-- Activity principal de Flutter -->
        <activity
            android:name=".MainActivity"
            android:exported="true"
            android:launchMode="singleTop"
            android:taskAffinity=""
            android:theme="@style/LaunchTheme"
            android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
            android:hardwareAccelerated="true"
            android:windowSoftInputMode="adjustResize">
            
            <!-- Meta-data para el splash screen -->
            <meta-data
                android:name="io.flutter.embedding.android.NormalTheme"
                android:resource="@style/NormalTheme" />
            
            <intent-filter>
                <action android:name="android.intent.action.MAIN"/>
                <category android:name="android.intent.category.LAUNCHER"/>
            </intent-filter>
        </activity>
        
        <!-- Meta-data para Flutter -->
        <meta-data
            android:name="flutterEmbedding"
            android:value="2" />
            
        <!-- Servicios de Google (si se necesitan para Firebase Analytics) -->
        <meta-data
            android:name="com.google.android.gms.version"
            android:value="@integer/google_play_services_version" />
            
    </application>
    
    <!-- Queries para permitir que la app consulte a otras apps (necesario para algunos SDKs) -->
    <queries>
        <intent>
            <action android:name="android.intent.action.PROCESS_TEXT"/>
            <data android:mimeType="text/plain"/>
        </intent>
    </queries>
    
</manifest>

// === ARCHIVO: test/unit/analytics_event_test.dart ===
import 'package:flutter_test/flutter_test.dart';
import 'package:reto/domain/models/analytics_event.dart';
import 'package:reto/core/constants/analytics_constants.dart';

void main() {
  group('AnalyticsEvent', () {
    group('creación básica', () {
      test('crear evento con nombre y propiedades válidas', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
        );

        expect(event.name, equals('test_event'));
        expect(event.properties, containsPair('key', 'value'));
        expect(event.timestamp, isNotNull);
      });

      test('crear evento con timestamp personalizado', () {
        final customTimestamp = DateTime(2024, 1, 15, 10, 30);
        final event = AnalyticsEvent.create(
          name: 'test_event',
          timestamp: customTimestamp,
        );

        expect(event.timestamp, equals(customTimestamp));
      });

      test('crear evento sin propiedades usa mapa vacío', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(event.properties, isEmpty);
      });
    });

    group('validación de nombre', () {
      test('lanza ArgumentError cuando nombre está vacío', () {
        expect(
          () => AnalyticsEvent.create(name: ''),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError cuando nombre solo tiene espacios', () {
        expect(
          () => AnalyticsEvent.create(name: '   '),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError cuando nombre tiene solo tabs', () {
        expect(
          () => AnalyticsEvent.create(name: '\t\t'),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('nombre con espacios en extremos se trimmea correctamente', () {
        final event = AnalyticsEvent.create(name: '  test_event  ');

        expect(event.name, equals('test_event'));
      });
    });

    group('validación de propiedades', () {
      test('lanza ArgumentError cuando propiedad tiene valor nulo', () {
        expect(
          () => AnalyticsEvent.create(
            name: 'test_event',
            properties: {'null_key': null},
          ),
          throwsA(isA<ArgumentError>()),
        );
      });

      test('lanza ArgumentError con mensaje de propiedad específica', () {
        expect(
          () => AnalyticsEvent.create(
            name: 'test_event',
            properties: {'mi_propiedad': null},
          ),
          throwsA(
            predicate<ArgumentError>(
              (e) => e.message.toString().contains('mi_propiedad'),
            ),
          ),
        );
      });

      test('propiedades con valores válidos se aceptan', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {
            'string_value': 'hola',
            'int_value': 42,
            'double_value': 3.14,
            'bool_value': true,
            'list_value': [1, 2, 3],
            'map_value': {'nested': 'value'},
          },
        );

        expect(event.properties.length, equals(6));
      });
    });

    group('método toJson', () {
      test('convierte evento a formato JSON válido', () {
        final timestamp = DateTime(2024, 1, 15, 10, 30);
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
          timestamp: timestamp,
        );

        final json = event.toJson();

        expect(json['event'], equals('test_event'));
        expect(json['properties'], containsPair('key', 'value'));
        expect(json['timestamp'], equals(timestamp.toIso8601String()));
      });

      test('toJson incluye todas las propiedades del evento', () {
        final event = AnalyticsEvent.create(
          name: 'complex_event',
          properties: {
            'user_id': 'user_123',
            'action': 'purchase',
            'amount': 99.99,
          },
        );

        final json = event.toJson();

        expect(json.keys, containsAll(['event', 'properties', 'timestamp']));
        expect(json['properties']['user_id'], equals('user_123'));
        expect(json['properties']['action'], equals('purchase'));
        expect(json['properties']['amount'], equals(99.99));
      });
    });

    group('fábrica screenView', () {
      test('crea evento de vista de pantalla correctamente', () {
        final event = AnalyticsEvent.screenView(screenName: 'HomeScreen');

        expect(event.name, equals(AnalyticsConstants.SCREEN_VIEW));
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('HomeScreen'),
        );
      });

      test('screenView acepta propiedades adicionales', () {
        final event = AnalyticsEvent.screenView(
          screenName: 'ProductDetail',
          additionalProperties: {'product_id': 'ABC123'},
        );

        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('ProductDetail'),
        );
        expect(event.properties['product_id'], equals('ABC123'));
      });

      test('screenView con propiedades adicionales incluye screenName', () {
        final event = AnalyticsEvent.screenView(
          screenName: 'CartScreen',
          additionalProperties: {'items_count': 5},
        );

        expect(event.properties.length, equals(2));
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('CartScreen'),
        );
        expect(event.properties['items_count'], equals(5));
      });
    });

    group('fábrica buttonClick', () {
      test('crea evento de clic en botón correctamente', () {
        final event = AnalyticsEvent.buttonClick(buttonName: 'BuyButton');

        expect(event.name, equals(AnalyticsConstants.BUTTON_CLICK));
        expect(
          event.properties[AnalyticsConstants.PROP_BUTTON_NAME],
          equals('BuyButton'),
        );
      });

      test('buttonClick incluye screenName cuando se proporciona', () {
        final event = AnalyticsEvent.buttonClick(
          buttonName: 'SubmitForm',
          screenName: 'FormScreen',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_BUTTON_NAME],
          equals('SubmitForm'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('FormScreen'),
        );
      });

      test('buttonClick sin screenName no incluye esa propiedad', () {
        final event = AnalyticsEvent.buttonClick(buttonName: 'CloseButton');

        expect(event.properties.containsKey(AnalyticsConstants.PROP_SCREEN_NAME), isFalse);
      });

      test('buttonClick acepta propiedades adicionales', () {
        final event = AnalyticsEvent.buttonClick(
          buttonName: 'AddToCart',
          screenName: 'ProductScreen',
          additionalProperties: {'product_price': 29.99},
        );

        expect(event.properties.length, equals(3));
        expect(event.properties['product_price'], equals(29.99));
      });
    });

    group('fábrica networkError', () {
      test('crea evento de error de red correctamente', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Connection timeout',
        );

        expect(event.name, equals(AnalyticsConstants.NETWORK_ERROR));
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_MESSAGE],
          equals('Connection timeout'),
        );
      });

      test('networkError incluye errorCode cuando se proporciona', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Server error',
          errorCode: 500,
        );

        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_CODE],
          equals(500),
        );
      });

      test('networkError incluye screenName cuando se proporciona', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Network unavailable',
          screenName: 'ProfileScreen',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('ProfileScreen'),
        );
      });

      test('networkError combina todas las propiedades opcionales', () {
        final event = AnalyticsEvent.networkError(
          errorMessage: 'Bad request',
          errorCode: 400,
          screenName: 'CheckoutScreen',
          additionalProperties: {'retry_count': 3},
        );

        expect(event.properties.length, equals(4));
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_MESSAGE],
          equals('Bad request'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_ERROR_CODE],
          equals(400),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_SCREEN_NAME],
          equals('CheckoutScreen'),
        );
        expect(event.properties['retry_count'], equals(3));
      });
    });

    group('fábrica purchaseInitiated', () {
      test('crea evento de compra iniciada correctamente', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_123',
          value: 99.99,
          currency: 'USD',
        );

        expect(event.name, equals(AnalyticsConstants.PURCHASE_INITIATED));
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_ID],
          equals('item_123'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_VALUE],
          equals(99.99),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_CURRENCY],
          equals('USD'),
        );
      });

      test('purchaseInitiated incluye itemCategory cuando se proporciona', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_456',
          value: 49.50,
          currency: 'EUR',
          itemCategory: 'Electronics',
        );

        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_CATEGORY],
          equals('Electronics'),
        );
      });

      test('purchaseInitiated acepta propiedades adicionales', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_789',
          value: 150.00,
          currency: 'GBP',
          additionalProperties: {'payment_method': 'credit_card'},
        );

        expect(event.properties.length, equals(4));
        expect(event.properties['payment_method'], equals('credit_card'));
      });

      test('purchaseInitiated con todos los campos opcionales', () {
        final event = AnalyticsEvent.purchaseInitiated(
          itemId: 'item_abc',
          value: 200.00,
          currency: 'JPY',
          itemCategory: 'Clothing',
          additionalProperties: {'discount_applied': true},
        );

        expect(event.properties.length, equals(5));
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_ID],
          equals('item_abc'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_VALUE],
          equals(200.00),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_CURRENCY],
          equals('JPY'),
        );
        expect(
          event.properties[AnalyticsConstants.PROP_ITEM_CATEGORY],
          equals('Clothing'),
        );
        expect(event.properties['discount_applied'], equals(true));
      });
    });

    group('inmutabilidad', () {
      test('las propiedades del evento no pueden ser modificadas después de creación', () {
        final event = AnalyticsEvent.create(
          name: 'test_event',
          properties: {'key': 'value'},
        );

        expect(
          () => event.properties['new_key'] = 'new_value',
          throwsA(anything),
        );
      });

      test('el nombre del evento no puede ser modificado después de creación', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(
          () => event.name = 'new_name',
          throwsA(anything),
        );
      });

      test('el timestamp del evento no puede ser modificado después de creación', () {
        final event = AnalyticsEvent.create(name: 'test_event');

        expect(
          () => event.timestamp = DateTime.now(),
          throwsA(anything),
        );
      });
    });

    group('casos extremos', () {
      test('crear evento con nombre muy largo', () {
        final longName = 'a' * 1000;
        final event = AnalyticsEvent.create(name: longName);

        expect(event.name.length, equals(1000));
      });

      test('crear evento con propiedades vacías pero válidas', () {
        final event = AnalyticsEvent.create(
          name: 'empty_props_event',
          properties: {},
        );

        expect(event.properties, isEmpty);
      });

      test('crear evento con propiedades que contienen objetos anidados', () {
        final nestedProps = {
          'user': {'id': 1, 'name': 'Test'},
          'metadata': {'version': '1.0.0', 'platform': 'mobile'},
        };

        final event = AnalyticsEvent.create(
          name: 'nested_event',
          properties: nestedProps,
        );

        expect(event.properties['user']['id'], equals(1));
        expect(event.properties['metadata']['platform'], equals('mobile'));
      });

      test('toJson preserva objetos anidados en propiedades', () {
        final nestedProps = {
          'user': {'id': 1, 'name': 'Test'},
        };

        final event = AnalyticsEvent.create(
          name: 'nested_event',
          properties: nestedProps,
        );

        final json = event.toJson();

        expect(json['properties']['user']['id'], equals(1));
      });
    });
  });
}
```
