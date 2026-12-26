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