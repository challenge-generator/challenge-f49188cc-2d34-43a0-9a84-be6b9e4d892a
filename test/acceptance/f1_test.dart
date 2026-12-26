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